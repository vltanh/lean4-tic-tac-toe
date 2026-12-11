"""Bounded H8 candidate filling for the four last4 equal-turn H7 fibers.

Saved coverage is scheduling data only. Resume reconstructs from original
rows; every new row is publicly checked on actual X/O before journal fsync
and staged native commit. Only a separate full source gate can prove coverage.
"""
if not __debug__:
    raise RuntimeError("Assertions required.")
import argparse
from collections import Counter
from contextlib import contextmanager
import fcntl
import hashlib
import json
import os
from pathlib import Path
import random
import re
import resource
import signal
import time
import fiber_domains as d
from fiber_common import engine, proof, engine_paths, proof_paths
import marking_extensions as marking


class Budget(Exception):
    pass


def timeout(*_):
    raise Budget("wall budget")


def rss():
    return next(int(line.split()[1]) for line in Path("/proc/self/status").read_text().splitlines()
                if line.startswith("VmRSS:"))


@contextmanager
def protected():
    old = signal.pthread_sigmask(signal.SIG_BLOCK, {signal.SIGALRM})
    try:
        yield
    finally:
        signal.pthread_sigmask(signal.SIG_SETMASK, old)


def journal(path, repair=False):
    raw = path.read_bytes() if path.exists() else b""
    if raw and not raw.endswith(b"\n"):
        assert repair
        raw = raw[:raw.rfind(b"\n")+1]
        with path.open("wb") as stream:
            assert stream.write(raw) == len(raw)
            stream.flush()
            os.fsync(stream.fileno())
    records, offset = [], 0
    for line in raw.splitlines(keepends=True):
        offset += len(line)
        records.append((json.loads(line, object_pairs_hook=d.unique,
                                   parse_constant=d.bad_constant), offset))
    return records, raw


def append(path, value):
    raw = d.encoded(value)
    with path.open("ab", buffering=0) as stream:
        assert stream.write(raw) == len(raw)
        os.fsync(stream.fileno())
    return len(raw)


def trusted_prefix(folder, pins, raw):
    if not (folder/"latest.json").is_file():
        return 0
    pointer = d.read(folder/"latest.json")
    snap = (folder/pointer["snapshot"]).resolve()
    snap.relative_to(folder.resolve())
    assert d.meta(snap/"manifest.json") == pointer["manifest"]
    manifest = d.read(snap/"manifest.json")
    assert manifest["candidate_only"] is True and manifest["complete_source"] is False
    assert manifest["inputs"] == pins
    for name, pin in manifest["files"].items():
        path = (snap/name).resolve()
        path.relative_to(snap)
        assert d.meta(path) == pin
    prefix = manifest["approved_journal_prefix"]
    length = prefix["bytes"]
    assert type(length) is int and 0 <= length <= len(raw)
    assert not length or raw[length-1] == 10
    assert hashlib.sha256(raw[:length]).hexdigest() == prefix["sha256"]
    return length


def main(a):
    assert 0 < a.seconds <= 180 and 0 < a.query_seconds <= 8
    assert 0 <= a.queries <= 5000 and 1 <= a.replies <= 12
    assert 0 <= a.growth <= 32 and 1 <= a.nodes <= 2_000_000
    assert 1 <= a.options <= 2048 and 1 <= a.local_calls <= 2_000_000
    assert re.fullmatch(r"[A-Za-z0-9_-]+", a.snapshot)
    folder = (a.destination or d.HERE/"extensions"/a.frame).resolve()
    folder.relative_to(d.ROOT)
    folder.mkdir(parents=True, exist_ok=True)
    with (folder/"writer.lock").open("a+b") as lease:
        fcntl.flock(lease, fcntl.LOCK_EX | fcntl.LOCK_NB)
        snap = folder/"snapshots"/a.snapshot
        assert not snap.exists()
        f = d.frame(a.frame)
        paths = [Path(__file__).resolve(), d.HERE/"fiber_domains.py",
                 d.HERE/"fiber_common.py", d.HERE/"marking_extensions.py",
                 a.masks.resolve(), a.seed_data.resolve()]+engine_paths()+proof_paths()
        pins = {str(p.relative_to(d.ROOT)): d.meta(p) for p in sorted(set(paths))}
        pins.update(marking.inputs())
        # Preparation has its own compiler timeout where supplied by the
        # primitive wrapper. --seconds bounds reconstruction/search below.
        engine.build()
        marking.build()
        settings = {"format": "LAST4-FIBER-H8-INPUTS-V1", "frame": a.frame,
                    "base_x": sorted(f["base"]), "before_o7": sorted(f["before"]),
                    "inputs": pins}
        if (folder/"inputs.json").exists():
            assert d.read(folder/"inputs.json") == settings
        else:
            d.atomic(folder/"inputs.json", settings, immutable=True)
        previous, raw = journal(folder/"positive.jsonl", repair=True)
        trusted = trusted_prefix(folder, pins, raw)
        attempts, _ = journal(folder/"attempts.jsonl", repair=True)
        tried = Counter(row["index"] for row, _ in attempts)
        hints = d.read(a.masks)
        pool = set(hints["masks"] if isinstance(hints, dict) else hints)
        assert all(type(x) is int and 0 <= x < 1 << 25 for x in pool)
        pool.update((0, (1 << 25)-1))
        seeds = d.read(a.seed_data)
        assert seeds["format"] == "LAST4-LITERAL-H8-REFRAME-SEEDS-V1"
        assert seeds["candidate_only"] is True and seeds["complete_source"] is False
        seed_rows = []
        for row in seeds["records"]:
            if row["frame"] != a.frame:
                continue
            assert row["base_x"] == sorted(f["base"])
            assert row["before_o7"] == sorted(f["before"])
            q, cert = row["reply"], row["certificate"]
            assert type(q) is int and q in d.BOARD-f["base"]-f["before"]
            seed_rows.append([sorted(f["before"] | {q}), cert[0], list(cert[1])])
        stats = Counter()
        retained = []
        approved = 0
        initial = None
        reconstruction_finished = False
        orderly = False
        reason = "visited planned roots"
        finder = None
        started = time.monotonic()
        deadline = started+a.seconds
        old_handler = signal.getsignal(signal.SIGALRM)
        old_timer = signal.getitimer(signal.ITIMER_REAL)
        with engine.limits(), proof.source_runtime():
            with marking.Coverage(f["base"], f["before"], f["roots"]) as cover:
                signal.signal(signal.SIGALRM, timeout)
                signal.setitimer(signal.ITIMER_REAL, a.seconds)
                try:
                    def alive():
                        if time.monotonic() >= deadline:
                            raise Budget("wall budget")
                        if rss() > 240*1024:
                            raise Budget("RSS soft ceiling")

                    def save(ticket, index, origin):
                        nonlocal approved
                        marking_key = d.encoded(ticket["row"])
                        assert hashlib.sha256(marking_key).hexdigest() == ticket["row_sha256"]
                        record = {"frame": a.frame, "index": index,
                                  "x": sorted(f["roots"][index]), "row": ticket["row"],
                                  "row_sha256": ticket["row_sha256"],
                                  "public_checked": True, "candidate_only": True,
                                  "origin": origin}
                        with protected():
                            approved += append(folder/"positive.jsonl", record)
                            cover.commit(ticket)
                            retained.append(ticket["row"])
                            assert cover.get(index)
                        stats["new_originals"] += 1
                        if a.log_positives:
                            print("FIBER_H8_ORIGINAL "+json.dumps(record, sort_keys=True), flush=True)

                    for record, offset in previous:
                        alive()
                        assert record["frame"] == a.frame
                        assert record["public_checked"] is True and record["candidate_only"] is True
                        index = record["index"]
                        assert type(index) is int and 0 <= index < cover.n
                        assert record["x"] == sorted(f["roots"][index])
                        row = record["row"]
                        assert hashlib.sha256(d.encoded(row)).hexdigest() == record["row_sha256"]
                        ticket = cover.probe(row)
                        if ticket["gain"]:
                            if offset > trusted:
                                cover.check(ticket, index)
                                stats["prior_replayed"] += 1
                            else:
                                stats["prior_originals_only"] += 1
                            cover.commit(ticket, restored_original=offset <= trusted)
                            retained.append(ticket["row"])
                        else:
                            cover.discard(ticket)
                            if offset > trusted:
                                engine.check_certificate(f["roots"][index], row[0], row[1:])
                                stats["prior_replayed"] += 1
                        approved = offset
                    assert approved == len(raw)
                    reconstruction_finished = True
                    initial = cover.copy()[1]

                    for row in seed_rows:
                        alive()
                        ticket = cover.probe(row)
                        if not ticket["gain"]:
                            cover.discard(ticket)
                            continue
                        cover.check(ticket)
                        save(ticket, ticket["witness"], {"kind": "literal_reframe_then_public_actual"})
                        stats["seed_originals"] += 1
                    pool.update(v for row in retained for v in row[2])
                    finder = engine.Finder(pool, seed=a.seed, local_calls=a.local_calls,
                                           options=a.options)
                    bounds = {q: [d.capacity(f["before"] | {q}, axis) for axis in range(3)]
                              for q in d.BOARD-f["base"]-f["before"]}
                    preferred = [91,124,24,100,120,31,61,26,52,78,112,20,104,43,81]
                    priority = {q: i for i, q in enumerate(preferred)}
                    pending = [i for i in range(cover.n) if not cover.get(i)]
                    random.Random(a.seed).shuffle(pending)
                    pending.sort(key=lambda i: (tried[i], not cover.flags[i]))
                    for index in pending:
                        alive()
                        if cover.get(index):
                            continue
                        x = f["roots"][index]
                        holes = d.status(x, f["before"])["holes"]
                        choices = holes or sorted(d.BOARD-x-f["before"],
                            key=lambda q: (min(bounds[q]), priority.get(q,len(priority)), q))
                        choices = [q for q in choices if min(bounds[q]) <= 109]
                        if not choices:
                            stats["flat_capacity_excluded"] += 1
                            continue
                        offset = (tried[index]*a.replies) % len(choices)
                        choices = choices[offset:]+choices[:offset]
                        solved = False
                        for q in choices[:a.replies]:
                            alive()
                            if stats["native_queries"] >= a.queries:
                                raise Budget("query budget")
                            axes = tuple(sorted(range(3), key=lambda axis: (bounds[q][axis], axis)))
                            certificate = finder.fixed(
                                x, f["before"] | {q},
                                seconds=min(a.query_seconds, max(.001,deadline-time.monotonic())),
                                growth=a.growth, nodes=a.nodes, axes=axes, check=False)
                            stats["native_queries"] += 1
                            if certificate is None:
                                continue
                            row = [sorted(f["before"] | {q}), certificate[0], list(certificate[1])]
                            ticket = cover.probe(row)
                            assert ticket["gain"] > 0
                            cover.check(ticket, index)
                            save(ticket, index, {"kind": "native_then_public_actual", "seed": a.seed,
                                                 "statistics": finder.statistics})
                            solved = True
                            break
                        with protected():
                            append(folder/"attempts.jsonl",
                                   {"index": index, "status": "POSITIVE" if solved else "UNKNOWN",
                                    "seed": a.seed, "candidate_only": True})
                        stats["UNKNOWN"] += not solved
                        if stats["native_queries"] % 10 == 0:
                            print(json.dumps({"frame": a.frame, "covered": cover.copy()[1],
                                              "queries": stats["native_queries"]}), flush=True)
                    orderly = True
                except Budget as exc:
                    reason = str(exc)
                    orderly = True
                finally:
                    signal.setitimer(signal.ITIMER_REAL, 0)
                    signal.signal(signal.SIGALRM, old_handler)
                    signal.setitimer(signal.ITIMER_REAL, *old_timer)
                    if finder is not None:
                        finder.close()

                if not reconstruction_finished:
                    print(json.dumps({"frame": a.frame, "candidate_only": True,
                                      "complete_source": False, "snapshot_written": False,
                                      "stop": reason, "prior_snapshot_preserved": True}), flush=True)
                    return
                assert orderly
                for name, pin in pins.items():
                    assert d.meta(d.ROOT/name) == pin
                values, count = cover.copy()
                _, raw = journal(folder/"positive.jsonl")
                assert approved == len(raw)
                assert len(retained) == len(cover.rows)
                snap.mkdir(parents=True)
                table = {"format": "LAST4-FIBER-H8-ORIGINAL-CANDIDATES-V1",
                         "candidate_only": True, "complete_source": False, "frame": a.frame,
                         "base_x": sorted(f["base"]), "before_o7": sorted(f["before"]),
                         "required": 6216, "supports": retained}
                progress = {"frame": a.frame, "candidate_only": True, "complete_source": False,
                            "covered": count, "required": 6216, "initial": initial,
                            "stats": dict(stats), "remaining": [i for i,t in enumerate(values) if not t],
                            "forced": f["forced"], "stop": reason,
                            "seconds": time.monotonic()-started,
                            "peak_rss_kib": resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
                d.atomic(snap/"table.json", table, immutable=True)
                d.atomic(snap/"coverage.json", values, immutable=True)
                d.atomic(snap/"progress.json", progress, immutable=True)
                manifest = {"candidate_only": True, "complete_source": False, "inputs": pins,
                            "files": {n: d.meta(snap/n) for n in
                                      ("table.json","coverage.json","progress.json")},
                            "approved_journal_prefix":
                                {"bytes": approved, "sha256": hashlib.sha256(raw).hexdigest()}}
                d.atomic(snap/"manifest.json", manifest, immutable=True)
                d.atomic(folder/"latest.json", {"snapshot": str(snap.relative_to(folder)),
                                               "manifest": d.meta(snap/"manifest.json"),
                                               "candidate_covered": count, "required": 6216})
                print(json.dumps(progress), flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--frame", choices=sorted(d.FRAMES), required=True)
    parser.add_argument("--destination", type=Path)
    parser.add_argument("--masks", type=Path, required=True)
    parser.add_argument("--seed-data", type=Path, default=d.HERE/"extension_seeds.json")
    parser.add_argument("--snapshot", required=True)
    parser.add_argument("--seconds", type=float, default=170)
    parser.add_argument("--query-seconds", type=float, default=1.5)
    parser.add_argument("--queries", type=int, default=160)
    parser.add_argument("--replies", type=int, default=2)
    parser.add_argument("--growth", type=int, default=8)
    parser.add_argument("--nodes", type=int, default=500000)
    parser.add_argument("--options", type=int, default=512)
    parser.add_argument("--local-calls", type=int, default=200000)
    parser.add_argument("--seed", type=int, default=630831)
    parser.add_argument("--log-positives", action="store_true")
    main(parser.parse_args())
