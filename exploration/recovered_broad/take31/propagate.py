"""Bounded candidate propagation from original allocations, never saved tokens."""
if not __debug__:
    raise RuntimeError("Assertions are required.")
import argparse
from contextlib import contextmanager
import fcntl
import json
import os
from pathlib import Path
import resource
import signal
import sys
import time

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import domains as d
import remote as r
from coverage import Coverage, little_endian, native_inputs

@contextmanager
def commit_section():
    old = signal.pthread_sigmask(signal.SIG_BLOCK, {signal.SIGALRM})
    try:
        yield
    finally:
        signal.pthread_sigmask(signal.SIG_SETMASK, old)

def original_rows(value):
    if isinstance(value, dict) and isinstance(value.get("records"), list):
        return [r.normalize(record["row"]) for record in value["records"]]
    if isinstance(value, dict) and isinstance(value.get("supports"), list):
        return [r.normalize(row) for row in value["supports"]]
    raise ValueError("Expected original supports or explicit candidate records.")

def unique(rows):
    answer, seen = [], set()
    for value in rows:
        row = r.normalize(value)
        key = r.encoded(row)
        if key not in seen:
            seen.add(key)
            answer.append(row)
    return answer

def write_bytes(path, raw):
    assert not path.exists()
    with path.open("xb") as stream:
        assert stream.write(raw) == len(raw)
        stream.flush()
        os.fsync(stream.fileno())

def run_locked(args):
    started = time.monotonic()
    public_rows, _, pins = r.inputs(args.mask_file)
    extra_rows = []
    for filename in args.source:
        path = Path(filename).resolve()
        path.relative_to(d.ROOT)
        value = r.read(path)
        extra_rows.extend(original_rows(value))
        pins[r.relative(path)] = r.engine.meta(path)
    # New explicitly supplied originals are examined before the fixed public pool.
    candidates = unique(extra_rows + public_rows)
    pool_sha = r.digest(r.encoded(candidates))
    for path in (HERE/"coverage.py", HERE/"coverage.cpp", Path(__file__)):
        pins[r.relative(path)] = r.engine.meta(path)
    pins.update(native_inputs())
    lease_path = args.destination/"inputs.json"
    if lease_path.exists():
        previous = r.read(lease_path)["inputs"]
        # Immutable inputs may be added, but no already-pinned byte may change.
        for name, pin in previous.items():
            assert r.engine.meta(d.ROOT/name) == pin, ("Old input changed", name)
        pins = {**previous, **pins}
    r.atomic(lease_path, {"format": "TAKE31-PROPAGATION-INPUTS-V1", "inputs": pins})
    journal_path = args.destination/"positive.jsonl"
    saved = []
    cursor = 0
    latest_path = args.destination/"latest.json"
    if latest_path.exists():
        latest = r.read(latest_path)
        directory = (d.ROOT/latest["snapshot"]).resolve()
        assert directory.parent == args.destination/"snapshots"
        manifest = r.read(directory/"manifest.json")
        assert r.engine.meta(directory/"manifest.json") == latest["manifest"]
        for name, pin in manifest["files"].items():
            assert r.engine.meta(directory/name) == pin
        table = r.read(directory/"table.json")
        assert table["format"] == "TAKE31-PROPAGATION-CANDIDATES-V1"
        assert table["frame"] == d.frame() and table["complete_source_claim"] is False
        saved.extend(original_rows(table))
        if table["seed_pool_sha256"] == pool_sha:
            cursor = table["seed_cursor"]
    history = r.journal(journal_path, repair=True)
    for record in history:
        index = record["witness"]
        assert type(index) is int and 0 <= index < d.TOTAL
        assert record["x"] == sorted(d.decode(index))
        row = r.normalize(record["row"])
        assert not frozenset(row[0]) & d.decode(index)
        geometry = d.status(d.decode(index))
        assert geometry["kind"] != "X_win"
        q, = frozenset(row[0])-d.BEFORE
        assert not geometry["holes"] or geometry["holes"] == [q]
        assert record["candidate_only"] is True
        saved.append(row)
    saved = unique(saved)
    assert len(saved) <= 50000 and 0 <= cursor <= len(candidates)
    new_originals = rejected = scanned = 0
    budget_stopped = False
    with r.engine.limits(), Coverage() as coverage:
        supports = coverage.reconstruct(saved, fresh=False)
        seen = {r.encoded(row) for row in supports}
        _, before_count = coverage.copy()
        print(json.dumps({"phase": "reconstructed_from_originals",
                          "candidate_positions": before_count,
                          "retained_originals": len(supports),
                          "saved_bitmap_used": False}), flush=True)
        try:
            with r.engine.source_runtime(), r.deadline(args.seconds):
                while cursor < len(candidates) and scanned < args.rows:
                    if resource.getrusage(resource.RUSAGE_SELF).ru_maxrss > 240*1024:
                        raise r.BudgetStop()
                    row = candidates[cursor]
                    key = r.encoded(row)
                    if key in seen:
                        cursor += 1
                        scanned += 1
                        continue
                    ticket = coverage.probe(row)
                    if not ticket["gain"]:
                        coverage.discard(ticket)
                        cursor += 1
                        scanned += 1
                        continue
                    try:
                        coverage.check(ticket)
                    except AssertionError:
                        coverage.discard(ticket)
                        rejected += 1
                        cursor += 1
                        scanned += 1
                        continue
                    record = {"row": ticket["row"], "witness": ticket["witness"],
                              "x": sorted(d.decode(ticket["witness"])),
                              "candidate_gain": ticket["gain"], "candidate_only": True,
                              "seed_pool_sha256": pool_sha, "seed_row": cursor}
                    # The only mutation follows the fresh actual public check.
                    # A killed process can recover this complete journal row.
                    with commit_section():
                        r.append(journal_path, record)
                        token = coverage.commit(ticket)
                        supports.append(ticket["row"])
                        assert token == len(supports)
                        seen.add(key)
                        new_originals += 1
                        cursor += 1
                        scanned += 1
                    if new_originals % 16 == 0:
                        print(json.dumps({"phase": "fresh_original_propagation",
                                          "new_originals": new_originals,
                                          "seed_cursor": cursor,
                                          "seconds": time.monotonic()-started}), flush=True)
        except r.BudgetStop:
            budget_stopped = True
        finally:
            values, count = coverage.copy()
            assert all(token <= len(supports) for token in values)
            assert all(flag != 1 or not token for flag, token in zip(coverage.flags, values))
            for name, pin in pins.items():
                assert r.engine.meta(d.ROOT/name) == pin, ("Input changed", name)
            snapshot_root = args.destination/"snapshots"
            snapshot_root.mkdir(exist_ok=True)
            number = 1
            while (snapshot_root/f"pass{number:03d}").exists():
                number += 1
            snap = snapshot_root/f"pass{number:03d}"
            snap.mkdir()
            table = {"format": "TAKE31-PROPAGATION-CANDIDATES-V1",
                     "candidate_only": True, "complete_source_claim": False,
                     "frame": d.frame(), "supports": supports,
                     "candidate_positions": count, "required_nonwinning": 246904,
                     "seed_cursor": cursor, "seed_pool_sha256": pool_sha,
                     "saved_bitmap_used": False,
                     "old_originals_replayed_this_pass": False, "inputs": pins}
            r.immutable(snap/"table.json", table)
            write_bytes(snap/"table.coverage", little_endian(values))
            write_bytes(snap/"classification.bin", coverage.flags)
            report = {"candidate_only": True, "complete_source_claim": False,
                      "before_positions": before_count, "candidate_positions": count,
                      "new_originals": new_originals, "retained_originals": len(supports),
                      "seed_rows_scanned": scanned, "seed_rows_rejected": rejected,
                      "seed_cursor": cursor, "seed_rows": len(candidates),
                      "budget_stopped": budget_stopped,
                      "statistics": coverage.statistics,
                      "seconds": time.monotonic()-started,
                      "peak_rss_kib": resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
            r.immutable(snap/"pass.json", report)
            files = ["table.json", "table.coverage", "classification.bin", "pass.json"]
            if args.task_count:
                missing = [i for i, token in enumerate(values)
                           if not token and coverage.flags[i] == 0][:args.task_count]
                if missing:
                    r.immutable(snap/"next_task.json", {
                        "format": "TAKE31-FINITE-TASK-V1", "frame": d.frame(),
                        "indices": missing, "classification": "quiet",
                        "candidate_search_only": True,
                        "candidate_baseline": r.engine.meta(snap/"table.json")})
                    files.append("next_task.json")
            r.immutable(snap/"manifest.json", {
                "format": "TAKE31-PROPAGATION-SNAPSHOT-V1", "candidate_only": True,
                "complete_source_claim": False,
                "files": {name: r.engine.meta(snap/name) for name in files},
                "inputs": pins})
            r.atomic(latest_path, {"snapshot": r.relative(snap),
                                  "manifest": r.engine.meta(snap/"manifest.json")})
            print(json.dumps({"snapshot": r.relative(snap), **report}), flush=True)

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--destination", type=Path, required=True)
    parser.add_argument("--source", action="append", default=[])
    parser.add_argument("--mask-file", action="append", default=[])
    parser.add_argument("--seconds", type=float, default=170)
    parser.add_argument("--rows", type=int, default=4096)
    parser.add_argument("--task-count", type=int, default=64)
    args = parser.parse_args()
    assert 1 <= args.seconds <= 180 and 1 <= args.rows <= 20000
    assert 0 <= args.task_count <= 4096
    args.destination = args.destination.resolve()
    args.destination.relative_to(d.ROOT)
    args.destination.mkdir(parents=True, exist_ok=True)
    with (args.destination/"writer.lock").open("a+") as lock:
        fcntl.flock(lock.fileno(), fcntl.LOCK_EX | fcntl.LOCK_NB)
        run_locked(args)

if __name__ == "__main__":
    main()
