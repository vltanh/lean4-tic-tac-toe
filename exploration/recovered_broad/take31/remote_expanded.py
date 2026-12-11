"""Bounded allocation-only recovery for the broad ordinary take31 source.

No bitmap is consumed or produced. Every saved positive is one fresh actual
X7/O7 certificate. UNKNOWNs are retained; there is no complete-source claim.
"""
if not __debug__:
    raise RuntimeError("Assertions are required.")
import argparse
from collections import Counter
from contextlib import contextmanager
import fcntl
import hashlib
import importlib.util
import json
from math import gcd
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
ROOT, CASE = d.ROOT, d.CASE
engine_path = ROOT / "exploration/recovered_source_tools/engine.py"
spec = importlib.util.spec_from_file_location("take31_recovered_engine", engine_path)
engine = importlib.util.module_from_spec(spec)
sys.modules[spec.name] = engine
spec.loader.exec_module(engine)
from early81_guard import data as old_data, proof
v = engine.v
assert set(d.LINES) == set(map(frozenset, v.LINES))

def read(path):
    raw = Path(path).read_bytes()
    assert len(raw) <= 32 << 20
    def reject(_):
        raise ValueError("Nonfinite JSON")
    return json.loads(raw, object_pairs_hook=v.unique_object, parse_constant=reject)

def encoded(value):
    return (json.dumps(value, sort_keys=True, separators=(",", ":")) + "\n").encode()

def digest(raw):
    return hashlib.sha256(raw).hexdigest()

def atomic(path, value):
    path = Path(path)
    temporary = path.with_name(path.name + ".next")
    raw = encoded(value)
    with temporary.open("wb") as stream:
        stream.write(raw)
        stream.flush()
        os.fsync(stream.fileno())
    temporary.replace(path)

def immutable(path, value):
    path = Path(path)
    raw = encoded(value)
    if path.exists():
        assert path.read_bytes() == raw, ("Immutable checkpoint differs", str(path))
    else:
        atomic(path, value)

def append(path, value):
    with Path(path).open("ab", buffering=0) as stream:
        raw = encoded(value)
        assert stream.write(raw) == len(raw)
        os.fsync(stream.fileno())

def journal(path, repair=False):
    if not path.exists():
        return []
    raw = path.read_bytes()
    # A killed append may leave only its last line incomplete.
    if raw and not raw.endswith(b"\n"):
        raw = raw[:raw.rfind(b"\n")+1]
        if repair:
            with path.open("r+b") as stream:
                stream.truncate(len(raw))
                stream.flush()
                os.fsync(stream.fileno())
    return [json.loads(line, object_pairs_hook=v.unique_object)
            for line in raw.splitlines() if line]

def relative(path):
    return str(Path(path).resolve().relative_to(ROOT))

def valid_certificate(cert):
    assert isinstance(cert, list) and len(cert) == 2
    axis, masks = cert
    assert type(axis) is int and axis in range(3)
    assert isinstance(masks, list) and len(masks) == 5
    assert all(type(h) is int and 0 <= h < 1 << 25 for h in masks)

def normalize(row):
    assert isinstance(row, list) and len(row) == 3
    o, axis, masks = row
    assert isinstance(o, list) and o == sorted(set(o))
    o = frozenset(o)
    assert len(o) == 7 and d.BEFORE < o
    q, = o-d.BEFORE
    assert q in d.BOARD-d.BASE-d.BEFORE
    valid_certificate([axis, masks])
    return [sorted(o), axis, list(masks)]

def hints(obj, result):
    if isinstance(obj, dict):
        if "masks" in obj and isinstance(obj["masks"], list):
            result.update(h for h in obj["masks"]
                          if type(h) is int and 0 <= h < 1 << 25)
        for key in ("supports", "pure_supports", "h8_supports", "records", "certificate"):
            if key in obj:
                hints(obj[key], result)
    elif isinstance(obj, list):
        cert = obj if len(obj) == 2 else obj[1:] if len(obj) == 3 else None
        if cert is not None:
            try:
                valid_certificate(cert)
            except (AssertionError, TypeError):
                pass
            else:
                result.update(cert[1])
                return
        for value in obj:
            hints(value, result)

def inputs(mask_files):
    original_path = old_data.root() / "interception104_take31/table.json"
    early = read(original_path)
    marker_path = CASE / "marker114_guard/take31/source.json"
    marker = read(marker_path)
    assert early["base_o"] == marker["base_o"] == sorted(d.BEFORE)
    rows, seen, masks = [], set(), set()
    for table in (early, marker):
        for value in table["supports"]:
            row = normalize(value)
            key = encoded(row)
            if key not in seen:
                seen.add(key)
                rows.append(row)
            masks.update(row[2])
    paths = [HERE/"domains.py", Path(__file__), engine_path,
             engine_path.with_name("native_finder.cpp"),
             CASE/"early81_guard/__init__.py", CASE/"early81_guard/proof.py",
             CASE/"early81_guard/data.py", CASE/"early81_guard/manifest.json",
             CASE/"early81_guard/data.tar.gz", marker_path]
    paths += [CASE/name for name in proof.SHARED]
    for filename in mask_files:
        path = Path(filename).resolve()
        path.relative_to(ROOT)
        hints(read(path), masks)
        paths.append(path)
    pins = {relative(p): engine.meta(p) for p in sorted(set(paths))}
    return rows, sorted(masks), pins

def compile_row(row):
    o, axis, masks = row
    o = frozenset(o)
    q, = o-d.BEFORE
    mapped = v.ORIENTED[axis]
    local = frozenset(p for p in d.BOARD
                      if masks[mapped[p] % 5] >> (mapped[p] // 5) & 1)
    crossing = tuple(e for e in d.LINES if not e & o
                     and len({mapped[p] % 5 for p in e}) != 1)
    return q, o, [axis, list(masks)], local, crossing

def task(args):
    assert 0 <= args.start < d.TOTAL and 1 <= args.count <= 4096
    assert 1 <= args.stride < d.TOTAL and gcd(args.stride, d.TOTAL) == 1
    selected = []
    for offset in range(d.TOTAL):
        index = (args.start + offset*args.stride) % d.TOTAL
        status = d.status(d.decode(index))
        if status["kind"] == "X_win" or (args.kind != "any" and status["kind"] != args.kind):
            continue
        selected.append(index)
        if len(selected) == args.count:
            break
    assert len(selected) == args.count
    value = {"format": "TAKE31-FINITE-TASK-V1", "frame": d.frame(),
             "indices": sorted(selected), "classification": args.kind,
             "candidate_search_only": True}
    args.output.parent.mkdir(parents=True, exist_ok=True)
    immutable(args.output, value)
    print(json.dumps({"task": relative(args.output), "positions": len(selected),
                      "pin": engine.meta(args.output)}), flush=True)

class BudgetStop(Exception):
    pass

@contextmanager
def deadline(seconds):
    assert 0 < seconds <= 180
    old_handler = signal.getsignal(signal.SIGALRM)
    old_timer = signal.getitimer(signal.ITIMER_REAL)
    assert old_timer == (0.0, 0.0), "Run as a standalone bounded worker."
    def stop(_signal, _frame):
        raise BudgetStop()
    signal.signal(signal.SIGALRM, stop)
    signal.setitimer(signal.ITIMER_REAL, seconds)
    try:
        yield
    finally:
        signal.setitimer(signal.ITIMER_REAL, 0.0)
        signal.signal(signal.SIGALRM, old_handler)

def validate_record(record, task_indices):
    index = record["index"]
    assert type(index) is int and index in task_indices
    x = d.decode(index)
    assert record["x"] == sorted(x) and d.index_of(x) == index
    row = normalize(record["row"])
    q, = frozenset(row[0])-d.BEFORE
    assert q in d.BOARD-x-d.BEFORE and record["reply"] == q
    assert d.status(x)["kind"] != "X_win"
    hs = d.status(x)["holes"]
    assert not hs or hs == [q]
    assert record["candidate_only"] is True
    return index

def run_locked(args):
    started = time.monotonic()
    task_value = read(args.task)
    assert task_value["format"] == "TAKE31-FINITE-TASK-V1"
    assert task_value["frame"] == d.frame() and task_value["candidate_search_only"] is True
    indices = task_value["indices"]
    assert isinstance(indices, list) and indices == sorted(set(indices))
    assert 0 < len(indices) <= 4096
    for index in indices:
        assert d.index_of(d.decode(index)) == index
        assert d.status(d.decode(index))["kind"] != "X_win"
    rows, masks, pins = inputs(args.mask_file)
    pins[relative(args.task)] = engine.meta(args.task)
    lease_path = args.destination/"inputs.json"
    lease = {"format": "TAKE31-DISCOVERY-INPUTS-V1", "frame": d.frame(), "inputs": pins,
             "original_seed_rows": len(rows), "mask_hints": len(masks)}
    immutable(lease_path, lease)
    positive_path = args.destination/"positive.jsonl"
    attempts_path = args.destination/"attempts.jsonl"
    old_records = journal(positive_path, repair=True)
    accepted = {validate_record(row, set(indices)) for row in old_records}
    old_attempts = journal(attempts_path, repair=True)
    attempted = Counter(row["index"] for row in old_attempts)
    for row in old_attempts:
        assert row["index"] in indices and row["status"] in ("CANDIDATE", "UNKNOWN")
    compiled = [compile_row(row) for row in rows]
    preferred = [q for q, _ in Counter(next(iter(set(row[0])-d.BEFORE))
                                      for row in rows).most_common()]
    preferred = list(dict.fromkeys(args.preferred + preferred))
    order = sorted(set(indices)-accepted, key=lambda i: (attempted[i], i))
    stats = {"seed_trials": 0, "seed_positives": 0, "native_queries": 0,
             "native_positives": 0, "UNKNOWNs": 0, "budget_stopped": False}
    appended = []
    def accept(index, q, cert, origin):
        x = d.decode(index)
        assert q in d.BOARD-x-d.BEFORE
        hs = d.status(x)["holes"]
        assert not hs or hs == [q]
        valid_certificate(cert)
        # This literal public check is independent of the discovery finder.
        engine.check_certificate(x, d.BEFORE | {q}, cert)
        record = {"index": index, "x": sorted(x), "reply": q,
                  "row": [sorted(d.BEFORE | {q}), cert[0], list(cert[1])],
                  "origin": origin, "candidate_only": True}
        append(positive_path, record)
        appended.append(record)
        accepted.add(index)
    try:
        with engine.limits(), engine.source_runtime(), deadline(args.seconds):
            with engine.Finder(masks, seed=args.seed, local_calls=200000,
                               options=128) as finder:
                for index in order:
                    if resource.getrusage(resource.RUSAGE_SELF).ru_maxrss > 240*1024:
                        raise BudgetStop()
                    x = d.decode(index)
                    hs = d.status(x)["holes"]
                    done, trials = False, 0
                    # Rotate the immutable original rows across resumed passes.
                    start = (attempted[index]*args.seed_trials) % max(1, len(compiled))
                    for offset in range(len(compiled)):
                        q, o, cert, local, crossing = compiled[(start+offset) % len(compiled)]
                        if q not in d.BOARD-x-d.BEFORE or (hs and hs != [q]) or local & (x | o):
                            continue
                        if trials >= args.seed_trials:
                            break
                        trials += 1
                        stats["seed_trials"] += 1
                        if not v.covers_twice(crossing, d.BOARD-x-o-local):
                            continue
                        try:
                            engine.check_certificate(x, o, cert)
                        except AssertionError:
                            # The seed is only a candidate, never a prior proof.
                            continue
                        accept(index, q, cert, "published_original")
                        stats["seed_positives"] += 1
                        done = True
                        break
                    if not done:
                        for q in d.replies(x, preferred)[:args.max_replies]:
                            if stats["native_queries"] >= args.queries:
                                break
                            stats["native_queries"] += 1
                            cert = finder.fixed(x, d.BEFORE | {q}, seconds=args.query_seconds,
                                                growth=args.growth, nodes=args.nodes,
                                                axes=tuple(args.axes), check=False)
                            if cert is None:
                                continue
                            # A native positive that fails acceptance is fatal.
                            accept(index, q, cert, "native_freshly_checked")
                            stats["native_positives"] += 1
                            done = True
                            break
                    append(attempts_path, {"index": index, "status": "CANDIDATE" if done else "UNKNOWN",
                                          "native_seed": args.seed})
                    if not done:
                        stats["UNKNOWNs"] += 1
                    if done or (stats["UNKNOWNs"] and stats["UNKNOWNs"] % 10 == 0):
                        print(json.dumps({"index": index, "task_witnesses": len(accepted),
                                          "task_size": len(indices), **stats}), flush=True)
    except BudgetStop:
        stats["budget_stopped"] = True
    finally:
        # No mutable bitmap is ever read. Only complete positive journal rows
        # survive an interruption, and none is a source-completeness receipt.
        records = journal(positive_path)
        accepted = {validate_record(row, set(indices)) for row in records}
        for filename, pin in pins.items():
            assert engine.meta(ROOT/filename) == pin, ("Input changed", filename)
        snapshot_root = args.destination/"snapshots"
        snapshot_root.mkdir(exist_ok=True)
        sequence = 1
        while (snapshot_root/f"pass{sequence:03d}").exists():
            sequence += 1
        snap = snapshot_root/f"pass{sequence:03d}"
        snap.mkdir()
        state = {"format": "TAKE31-ORIGINAL-CANDIDATES-V1", "frame": d.frame(),
                 "candidate_only": True, "complete_source_claim": False,
                 "coverage_bitmap_used": False, "records": records,
                 "task_indices": indices, "positions_with_candidates": len(accepted),
                 "remaining_task_indices": sorted(set(indices)-accepted),
                 "prior_candidates_replayed_in_this_pass": False, "inputs": pins}
        immutable(snap/"allocations.json", state)
        immutable(snap/"pass.json", {**stats, "new_records": len(appended),
                                    "seconds": time.monotonic()-started,
                                    "peak_rss_kib": resource.getrusage(resource.RUSAGE_SELF).ru_maxrss})
        immutable(snap/"manifest.json", {"format": "TAKE31-CANDIDATE-SNAPSHOT-V1",
                    "candidate_only": True, "complete_source_claim": False,
                    "files": {name: engine.meta(snap/name)
                              for name in ("allocations.json", "pass.json")},
                    "inputs": pins})
        atomic(args.destination/"latest.json", {"snapshot": relative(snap),
                                              "manifest": engine.meta(snap/"manifest.json")})
        print(json.dumps({"snapshot": relative(snap), "positions_with_candidates": len(accepted),
                          "remaining": len(indices)-len(accepted),
                          "complete_source_claim": False, **stats}), flush=True)

def run(args):
    assert 1 <= args.seconds <= 180 and 0 <= args.queries <= 8192
    assert 0 < args.query_seconds <= 8 and 1 <= args.max_replies <= 125
    assert 0 <= args.growth <= 32 and 1 <= args.nodes <= 1000000
    assert 0 <= args.seed_trials <= 4096
    assert args.axes and all(a in range(3) for a in args.axes)
    args.destination = args.destination.resolve()
    args.destination.relative_to(ROOT)
    args.destination.mkdir(parents=True, exist_ok=True)
    with (args.destination/"writer.lock").open("a+") as lock:
        # The lease covers source collection, preparation, and every native call.
        fcntl.flock(lock.fileno(), fcntl.LOCK_EX | fcntl.LOCK_NB)
        run_locked(args)

def main():
    parser = argparse.ArgumentParser()
    commands = parser.add_subparsers(dest="command", required=True)
    p = commands.add_parser("census")
    p = commands.add_parser("task")
    p.add_argument("--output", type=Path, required=True)
    p.add_argument("--start", type=int, default=0)
    p.add_argument("--stride", type=int, default=1)
    p.add_argument("--count", type=int, default=64)
    p.add_argument("--kind", choices=("any", "quiet", "four", "fork"), default="quiet")
    p = commands.add_parser("run")
    p.add_argument("task", type=Path)
    p.add_argument("--destination", type=Path, required=True)
    p.add_argument("--seconds", type=float, default=170)
    p.add_argument("--queries", type=int, default=24)
    p.add_argument("--query-seconds", type=float, default=3)
    p.add_argument("--seed", type=int, default=31001)
    p.add_argument("--growth", type=int, default=0)
    p.add_argument("--nodes", type=int, default=80000)
    p.add_argument("--seed-trials", type=int, default=96)
    p.add_argument("--max-replies", type=int, default=6)
    p.add_argument("--axes", type=int, nargs="+", default=[0, 1, 2])
    p.add_argument("--preferred", type=int, nargs="*", default=[])
    p.add_argument("--mask-file", action="append", default=[])
    args = parser.parse_args()
    if args.command == "census":
        print(json.dumps(d.census(), sort_keys=True), flush=True)
    elif args.command == "task":
        task(args)
    else:
        run(args)

if __name__ == "__main__":
    main()
