#!/usr/bin/env python3
"""Isolated bounded attack job and lossless stopped-writer export."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import base64
import fcntl
import gzip
import hashlib
import json
import os
from pathlib import Path
import resource
import signal
import time

from authority import HERE, ROOT, authority, metadata

STOP = False


def stop(signum, frame):
    global STOP
    STOP = True


def atomic(path, raw):
    path.parent.mkdir(parents=True, exist_ok=True)
    temporary = path.with_name(path.name + ".tmp")
    with temporary.open("wb") as stream:
        stream.write(raw)
        stream.flush()
        os.fsync(stream.fileno())
    os.replace(temporary, path)


def encode(value):
    return json.dumps(value, sort_keys=True, separators=(",", ":")).encode() + b"\n"


def event(folder, value):
    raw = encode(value)
    with (folder / "attempts.jsonl").open("ab", buffering=0) as stream:
        offset = 0
        while offset < len(raw):
            used = stream.write(raw[offset:])
            assert used
            offset += used
        os.fsync(stream.fileno())


def recover_attempts(path):
    if not path.exists():
        return []
    raw = path.read_bytes()
    end = raw.rfind(b"\n") + 1
    records = [json.loads(line) for line in raw[:end].splitlines()]
    if end < len(raw):
        suffix = path.with_name("attempt_suffix." +
                                hashlib.sha256(raw[end:]).hexdigest() + ".bin")
        if not suffix.exists():
            atomic(suffix, raw[end:])
        with path.open("r+b") as stream:
            stream.truncate(end)
            stream.flush()
            os.fsync(stream.fileno())
    return records


def emit_bundle(label, files, meta):
    payload = {"format": "CENTER-X-PILOT-RECOVERY-BUNDLE-V1", "label": label,
               "metadata": meta,
               "files": {name: {**metadata(raw), "encoding": "base64",
                                "content": base64.b64encode(raw).decode()}
                         for name, raw in sorted(files.items())}}
    raw = encode(payload)
    compressed = gzip.compress(raw, compresslevel=9, mtime=0)
    text = base64.b64encode(compressed).decode()
    digest = hashlib.sha256(raw).hexdigest()
    print("CENTER_ATTACK_BUNDLE_BEGIN " + json.dumps(
        {"label": label, "json": metadata(raw), "gzip": metadata(compressed),
         "base64_bytes": len(text), "chunks": (len(text)+5999)//6000,
         "source_proof_claimed": False}, sort_keys=True), flush=True)
    for number, offset in enumerate(range(0, len(text), 6000)):
        print("CENTER_ATTACK_BUNDLE_CHUNK " + label + " " + str(number) +
              " " + text[offset:offset+6000], flush=True)
    print("CENTER_ATTACK_BUNDLE_END " + label + " " + digest, flush=True)


def output_path(value):
    path = value.resolve()
    assert path.is_relative_to(ROOT / "_center_attack_runs"), "Use the isolated output subtree"
    assert path != ROOT / "_center_attack_runs"
    path.mkdir(parents=True, exist_ok=True)
    return path


def locked(path):
    stream = (path / "writer.lock").open("a+b")
    fcntl.flock(stream.fileno(), fcntl.LOCK_EX | fcntl.LOCK_NB)
    return stream


def raw_export(folder, pins, label):
    files = {}
    for path in sorted(folder.rglob("*")):
        if path.is_file() and path.name not in {"writer.lock", "last_export.json"}:
            assert not path.is_symlink()
            files[str(path.relative_to(folder))] = path.read_bytes()
    emit_bundle(label, files, {"input_pins": pins, "raw_recovery_only": True,
                              "root_status": "Only a freshly checked proof.json confers a positive result"})
    atomic(folder / "last_export.json", encode({"label": label,
           "files": {name: metadata(raw) for name, raw in files.items()}}))


def run(args, folder, pins):
    import search
    import verify
    check = json.loads(args.preflight.read_bytes())
    assert check["format"] == "CENTER-X-PILOT-PREFLIGHT-V1"
    assert check["preflight_passed"] is True and check["input_pins"] == pins
    geometry = json.loads((HERE / "geometry.json").read_bytes())
    verify.geometry_check(geometry)
    root_row = next(row for row in geometry["roots"] if row["o"] == [args.o])
    lease = {"format": "CENTER-X-PILOT-LEASE-V1", "o_representative": args.o,
             "input_pins": pins, "positive_only": True,
             "geometry": metadata((HERE / "geometry.json").read_bytes())}
    lease_path = folder / "lease.json"
    if lease_path.exists():
        assert args.resume and json.loads(lease_path.read_bytes()) == lease
    else:
        assert not args.resume and not (folder / "positive.jsonl").exists()
        atomic(lease_path, encode(lease))
    prior_attempts = recover_attempts(folder / "attempts.jsonl")
    started = time.monotonic()
    end = started + args.seconds
    stopped = lambda: STOP or time.monotonic() >= end
    engine = search.Attack(geometry, folder / "positive.jsonl", stopped)
    root_key = (1 << 62, 1 << args.o)
    last_export = [started, 0, 0]
    attempts_done = 0
    replay_complete = False
    failed = None

    def snapshot(reason):
        assert authority(args.manifest_sha256)[1] == pins
        found = engine.proved.get(root_key)
        proof = {"format": "CENTER-X-ORDINARY-WIN-DAG-V1",
                 "o_representative": args.o, "root": found[0] if found else None,
                 "status": "PROVED_X_WIN" if found else "UNKNOWN",
                 "nodes": engine.nodes, "input_pins": pins,
                 "scope": "Single first-O orbit; unused lemmas concern their exact occupied boards."}
        report = verify.proof_check(proof)
        atomic(folder / "proof.json", encode(proof))
        atomic(folder / "verified.json", encode({**report, "input_pins": pins,
               "proof_file": metadata(encode(proof)), "complete_center_opening_claimed": False}))
        progress = {"reason": reason, "o_representative": args.o,
                    "root_status": report["status"], "root_certificate": proof["root"],
                    "proof_nodes": len(engine.nodes), "attempts_this_run": attempts_done,
                    "fresh_replay_complete": replay_complete,
                    "fresh_replay_bytes": engine.recovered_bytes,
                    "visits_this_run": engine.total_visits,
                    "elapsed_seconds": time.monotonic() - started,
                    "input_pins": pins, "whole_opening_claimed": False}
        atomic(folder / "progress.json", encode(progress))
        print("CENTER_ATTACK_PROGRESS " + json.dumps(
            {k:v for k,v in progress.items() if k != "input_pins"}, sort_keys=True), flush=True)

    def incremental():
        now = time.monotonic()
        if now - last_export[0] < 60:
            return
        snapshot("bounded incremental checkpoint")
        data = (folder / "positive.jsonl").read_bytes() if (folder / "positive.jsonl").exists() else b""
        complete = data.rfind(b"\n") + 1
        begin = last_export[1]
        assert begin <= complete
        label = f"o{args.o}_delta{last_export[2]:04d}"
        emit_bundle(label, {"positive_suffix.jsonl": data[begin:complete],
                            "progress.json": (folder / "progress.json").read_bytes()},
                    {"input_pins": pins, "journal_start": begin, "journal_end": complete,
                     "journal_prefix": metadata(data[:complete]), "candidate_resume_only": True})
        last_export[:] = [now, complete, last_export[2] + 1]

    engine.callback = incremental
    try:
        resumed = engine.replay()
        replay_complete = True
        atomic(folder / "fresh_replay.json", encode({**resumed, "input_pins": pins}))
        trace = geometry["regressions"]["greedy_counterplay"]["trace"]
        if args.o == 0:
            for count in (25, 24, 23, 22):
                if stopped():
                    break
                prefix = trace[:2*count]
                x = sum(1 << p for p in prefix[::2])
                o = sum(1 << p for p in prefix[1::2])
                engine.preferred[(x, o)] = [trace[2*count]]
                result = engine.attempt(x, o, min(10, 40-count), 12, args.seed,
                                        max(0.01, min(5, end-time.monotonic())), 10000)
                event(folder, {"phase": "known_trace_lemma", "x": hex(x), "o": hex(o),
                               "result": result, "opening_proof": False})
        ranked = engine.order(*root_key)
        reps = {row["representative"] for row in root_row["x2_orbits"]}
        choices = [p for p in ranked if p in reps]
        if args.o == 0:
            choices = [39] + [p for p in choices if p != 39]
        plan = [{"x2": p, "absolute_x_horizon": horizon, "beam": beam,
                 "seed": args.seed + 1009*i + p}
                for p in choices for i, (horizon, beam) in
                enumerate(((12, 8), (18, 12), (27, 24), (40, 32)))]
        plan_hash = hashlib.sha256(encode(plan)).hexdigest()
        next_task = 0
        for record in prior_attempts:
            if record.get("plan_sha256") == plan_hash:
                index = record["task_index"]
                assert type(index) is int and 0 <= index < len(plan)
                assert record["task"] == plan[index]
                next_task = max(next_task, index + 1)
        atomic(folder / "plan.json", encode({"tasks": plan, "sha256": plan_hash,
               "next_task": next_task, "unknown_attempts_are_not_refutations": True}))
        for index in range(next_task, len(plan)):
            if stopped() or root_key in engine.proved:
                break
            task = plan[index]
            engine.root_choices[root_key] = {task["x2"]}
            result = engine.attempt(*root_key, task["absolute_x_horizon"] - 1,
                                    task["beam"], task["seed"],
                                    max(0.01, min(args.attempt_seconds, end-time.monotonic())),
                                    args.nodes)
            event(folder, {"phase": "root", "plan_sha256": plan_hash, "task_index": index,
                           "task": task, "result": result})
            attempts_done += 1
            incremental()
    except search.Budget as error:
        failed = {"scope": "Budget only; no negative game value", "reason": str(error)}
    except BaseException as error:
        failed = {"scope": "Operational failure", "reason": repr(error)}
        raise
    finally:
        snapshot("finished" if not failed else failed)
        assert authority(args.manifest_sha256)[1] == pins


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("mode", choices=("run", "export"))
    parser.add_argument("--manifest-sha256", required=True)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--preflight", type=Path)
    parser.add_argument("--o", type=int, choices=(0, 1, 2, 7, 12))
    parser.add_argument("--seconds", type=float, default=900)
    parser.add_argument("--attempt-seconds", type=float, default=20)
    parser.add_argument("--nodes", type=int, default=50000)
    parser.add_argument("--seed", type=int, default=62001)
    parser.add_argument("--resume", action="store_true")
    args = parser.parse_args()
    assert 0 < args.seconds <= 900 and 0 < args.attempt_seconds <= 30
    assert 0 < args.nodes <= 200000
    _, pins = authority(args.manifest_sha256)
    folder = output_path(args.output)
    lock = locked(folder)
    old_handlers = {sig: signal.getsignal(sig) for sig in (signal.SIGTERM, signal.SIGINT)}
    old_limit = resource.getrlimit(resource.RLIMIT_AS)
    try:
        if args.mode == "export":
            raw_export(folder, pins, "stopped_raw_fallback")
            return
        assert args.preflight and args.o is not None
        for sig in old_handlers:
            signal.signal(sig, stop)
        cap = 512 << 20
        hard = old_limit[1]
        if hard != resource.RLIM_INFINITY:
            cap = min(cap, hard)
        resource.setrlimit(resource.RLIMIT_AS, (cap, hard))
        try:
            run(args, folder, pins)
        finally:
            resource.setrlimit(resource.RLIMIT_AS, old_limit)
            for sig, handler in old_handlers.items():
                signal.signal(sig, handler)
            raw_export(folder, pins, f"o{args.o}_final")
    finally:
        resource.setrlimit(resource.RLIMIT_AS, old_limit)
        for sig, handler in old_handlers.items():
            signal.signal(sig, handler)
        lock.close()


if __name__ == "__main__":
    main()
