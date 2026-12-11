"""Bounded candidate-only H7 pilot for the two last4 primary frames."""
if not __debug__:
    raise RuntimeError("Assertions are required.")
import argparse
import fcntl
import hashlib
import json
import os
from pathlib import Path
import random
import resource
import signal
import sys
import time
from contextlib import contextmanager
from itertools import product
from math import comb

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE = ROOT/"ordinary-5x5x5"
TOOLS = ROOT/"exploration/recovered_source_tools"
sys.path[:0] = [str(TOOLS), str(CASE), str(CASE/"strategy_extensions")]
import engine
from early81_guard import proof
BOARD = frozenset(range(125))

def unique(items):
    out = {}
    for key, value in items:
        if key in out:
            raise ValueError("Duplicate JSON key")
        out[key] = value
    return out

def read(path):
    with Path(path).open("rb") as source:
        raw = source.read((64 << 20)+1)
    assert len(raw) <= 64 << 20
    def reject(value):
        raise ValueError("Nonfinite JSON: "+value)
    return json.loads(raw, object_pairs_hook=unique, parse_constant=reject)

def encode(value):
    return (json.dumps(value, sort_keys=True, separators=(",", ":"), allow_nan=False)+"\n").encode()

def meta(path):
    digest = hashlib.sha256()
    size = 0
    with Path(path).open("rb") as source:
        for block in iter(lambda: source.read(1 << 20), b""):
            size += len(block)
            digest.update(block)
    return {"bytes": size, "sha256": digest.hexdigest()}

def atomic(path, value):
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    temporary = path.with_name(path.name+".next")
    with temporary.open("wb") as stream:
        stream.write(encode(value))
        stream.flush()
        os.fsync(stream.fileno())
    temporary.replace(path)

def lines():
    answer = set()
    for direction in product((-1, 0, 1), repeat=3):
        if next((d for d in direction if d), 0) != 1:
            continue
        for start in product(range(5), repeat=3):
            if all(0 <= a+4*d < 5 for a, d in zip(start, direction)):
                answer.add(frozenset(sum((start[j]+k*direction[j])*(25, 5, 1)[j]
                                          for j in range(3)) for k in range(5)))
    assert len(answer) == 109
    return tuple(answer)

LINES = lines()

def status(x, o):
    live = [e for e in LINES if not e & o]
    assert not any(e <= x for e in live)
    holes = {next(iter(e-x)) for e in live if len(e & x) == 4}
    tails = [e-x for e in live if len(e & x) == 3]
    fork = any(a != b and a & b for i, a in enumerate(tails) for b in tails[:i])
    return holes, fork

def flat(cert):
    assert isinstance(cert, list) and len(cert) == 2
    assert type(cert[0]) is int and cert[0] in range(3)
    assert isinstance(cert[1], list) and len(cert[1]) == 5
    assert all(type(m) is int and 0 <= m < 1 << 25 for m in cert[1])

def masks_from(value, masks):
    if isinstance(value, list):
        if (len(value) == 2 and type(value[0]) is int and value[0] in range(3)
                and isinstance(value[1], list) and len(value[1]) == 5
                and all(type(m) is int and 0 <= m < 1 << 25 for m in value[1])):
            masks.update(value[1])
            return
        if (len(value) == 3 and isinstance(value[0], list)
                and type(value[1]) is int and value[1] in range(3)
                and isinstance(value[2], list) and len(value[2]) == 5
                and all(type(m) is int and 0 <= m < 1 << 25 for m in value[2])):
            masks.update(value[2])
            return
        for child in value:
            if isinstance(child, (dict, list)):
                masks_from(child, masks)
    elif isinstance(value, dict):
        for child in value.values():
            if isinstance(child, (dict, list)):
                masks_from(child, masks)

class BudgetStop(Exception):
    pass

@contextmanager
def transaction():
    old = signal.pthread_sigmask(signal.SIG_BLOCK, {signal.SIGALRM})
    try:
        yield
    finally:
        signal.pthread_sigmask(signal.SIG_SETMASK, old)

def append(path, value):
    with path.open("ab") as stream:
        stream.write(encode(value))
        stream.flush()
        os.fsync(stream.fileno())

def journal(path):
    if not path.exists():
        return []
    raw = path.read_bytes()
    assert len(raw) <= 16 << 20
    if raw and not raw.endswith(b"\n"):
        raw = raw[:raw.rfind(b"\n")+1]
        with path.open("r+b") as stream:
            stream.truncate(len(raw))
            stream.flush()
            os.fsync(stream.fileno())
    return [json.loads(line, object_pairs_hook=unique) for line in raw.splitlines()]

def main(args):
    assert 0 < args.seconds <= 180 and 0 < args.query_seconds <= 8
    assert 0 <= args.queries <= 1000 and args.ghost in (0, 41, 83)
    assert 1 <= args.options <= 1024 and 0 <= args.growth <= 32
    assert 1 <= args.nodes <= 1000000 and 1000 <= args.mask_cap <= 500000
    destination = args.destination.resolve()
    destination.relative_to(HERE)
    destination.mkdir(parents=True, exist_ok=True)
    with (destination/"writer.lock").open("a+") as lock:
        fcntl.flock(lock.fileno(), fcntl.LOCK_EX | fcntl.LOCK_NB)
        started = time.monotonic()
        finish = started+args.seconds
        old_handler = signal.getsignal(signal.SIGALRM)
        old_timer = signal.getitimer(signal.ITIMER_REAL)
        def alarm(*_):
            raise BudgetStop()
        def budget():
            if time.monotonic() >= finish:
                raise BudgetStop()
            if resource.getrusage(resource.RUSAGE_SELF).ru_maxrss > 240*1024:
                raise BudgetStop()
        signal.signal(signal.SIGALRM, alarm)
        signal.setitimer(signal.ITIMER_REAL, args.seconds)
        finder = None
        accepted = {}
        pins = {}
        inputs = None
        cases = {}
        queries = misses = replayed = 0
        loaded = False
        mask_count = 0
        masks_sha256 = None
        parameters = {"seed": args.seed, "growth": args.growth, "nodes": args.nodes,
                      "options": args.options, "mask_cap": args.mask_cap,
                      "query_seconds": args.query_seconds, "seconds": args.seconds,
                      "queries": args.queries, "ghost": args.ghost}
        stop, error = "preparation", None
        try:
            with engine.limits(), proof.response_runtime():
                assert set(LINES) == set(map(frozenset, proof.v.LINES))
                spec = read(args.spec)
                assert spec["format"] == "LAST4-BODY-COUNTER-H7-PILOT-V1"
                assert spec["candidate_only"] is True and spec["complete_source"] is False
                assert len(spec["cases"]) == 40 and spec["source_round"] == 7
                for case in spec["cases"]:
                    ghost = case["ghost"]
                    if args.ghost and ghost != args.ghost:
                        continue
                    assert ghost in (41, 83)
                    mate = 83 if ghost == 41 else 41
                    base = frozenset({0, 1, 4, ghost})
                    x = frozenset(proof.v.cells(case["x7"]))
                    o = frozenset(proof.v.cells(case["before_o6"]))
                    assert o == frozenset({3, 20, 33, 62, 104, mate})
                    assert len(x) == 7 and base <= x and not x & o
                    variables = tuple(sorted(BOARD-base-o))
                    assert len(variables) == 115
                    i, j, k = sorted(variables.index(p) for p in x-base)
                    index = i+comb(j, 2)+comb(k, 3)
                    assert index == case["index"] and case["id"] == str(ghost)+":"+str(index)
                    holes, fork = status(x, o)
                    assert not fork
                    assert (case["kind"] == "four") == bool(holes)
                    assert holes == ({case["forced_reply"]} if holes else set())
                    assert case["forced_reply"] is None if not holes else len(holes) == 1
                    assert len(case["replies"]) == (1 if holes else 3)
                    for choice in case["replies"]:
                        q = choice["reply"]
                        assert type(q) is int and q in BOARD-x-o
                        assert not holes or holes == {q}
                        assert choice["axes"] and len(set(choice["axes"])) == len(choice["axes"])
                        assert all(type(a) is int and a in range(3) for a in choice["axes"])
                    assert case["id"] not in cases
                    cases[case["id"]] = case
                assert len(cases) == (20 if args.ghost else 40)
                paths = sorted(set(p.resolve() for p in args.original+args.mask_file))
                masks = {0, (1 << 25)-1}
                for path in args.original:
                    path.resolve().relative_to(ROOT)
                    masks_from(read(path), masks)
                    budget()
                for path in args.mask_file:
                    path.resolve().relative_to(ROOT)
                    data = read(path)
                    assert isinstance(data, list)
                    assert all(type(m) is int and 0 <= m < 1 << 25 for m in data)
                    masks.update(data)
                    budget()
                code = [Path(__file__).resolve(), args.spec.resolve(),
                        TOOLS/"engine.py", TOOLS/"native_finder.cpp",
                        CASE/"early81_guard/proof.py", CASE/"early81_guard/__init__.py"]
                code += [CASE/name for name in proof.SHARED]
                pins = {str(path.relative_to(ROOT)): meta(path)
                        for path in sorted(set(paths+code))}
                inputs = {"format": "LAST4-H7-PILOT-INPUTS-V1", "pins": pins,
                          "ghost": args.ghost, "candidate_only": True}
                key = hashlib.sha256(encode(inputs)).hexdigest()
                if (destination/"inputs.json").exists():
                    assert read(destination/"inputs.json") == inputs
                else:
                    atomic(destination/"inputs.json", inputs)
                for record in journal(destination/"positive.jsonl"):
                    budget()
                    assert record["inputs"] == key and record["public_checked"] is True
                    case = cases[record["id"]]
                    assert record["id"] not in accepted
                    x, before = frozenset(case["x7"]), frozenset(case["before_o6"])
                    q = record["reply"]
                    assert q in {choice["reply"] for choice in case["replies"]}
                    assert q in BOARD-x-before
                    assert record["x"] == sorted(x) and record["o"] == sorted(before | {q})
                    flat(record["certificate"])
                    engine.check_certificate(x, before | {q}, record["certificate"])
                    accepted[record["id"]] = record
                    masks.update(record["certificate"][1])
                    replayed += 1
                loaded = True
                if len(masks) > args.mask_cap:
                    masks = set(random.Random(args.seed).sample(sorted(masks), args.mask_cap))
                mask_count = len(masks)
                masks_sha256 = hashlib.sha256(encode(sorted(masks))).hexdigest()
                finder = engine.Finder(masks, seed=args.seed, local_calls=200000,
                                       options=args.options)
                for round_index in range(3):
                    for name, case in cases.items():
                        if name in accepted or round_index >= len(case["replies"]):
                            continue
                        budget()
                        if queries >= args.queries:
                            raise BudgetStop()
                        choice = case["replies"][round_index]
                        x = frozenset(case["x7"])
                        q = choice["reply"]
                        o = frozenset(case["before_o6"]) | {q}
                        queries += 1
                        cert = finder.fixed(x, o, seconds=min(args.query_seconds,
                                            max(.001, finish-time.monotonic())),
                                            growth=args.growth, nodes=args.nodes,
                                            axes=tuple(choice["axes"]), check=False)
                        if cert is None:
                            misses += 1
                            with transaction():
                                append(destination/"attempts.jsonl",
                                       {"inputs": key, "id": name, "reply": q,
                                        "status": "UNKNOWN", "candidate_only": True})
                            continue
                        flat(cert)
                        engine.check_certificate(x, o, cert)
                        record = {"inputs": key, "id": name, "ghost": case["ghost"],
                                  "index": case["index"], "x": sorted(x), "o": sorted(o),
                                  "reply": q, "certificate": cert, "public_checked": True,
                                  "search_parameters": parameters,
                                  "candidate_only": True}
                        with transaction():
                            append(destination/"positive.jsonl", record)
                            accepted[name] = record
                        print(json.dumps({"id": name, "reply": q,
                                          "checked_samples": len(accepted),
                                          "complete_source": False}), flush=True)
                stop = "sample_pass_finished"
        except BudgetStop:
            stop = "budget"
        except MemoryError:
            stop = "memory_budget"
        except BaseException as exc:
            stop, error = "error", type(exc).__name__+": "+str(exc)
        finally:
            signal.setitimer(signal.ITIMER_REAL, 0)
            if finder is not None:
                finder.close()
            signal.signal(signal.SIGALRM, old_handler)
            if inputs is not None:
                try:
                    for path, pin in pins.items():
                        assert meta(ROOT/path) == pin
                except BaseException as exc:
                    stop, error = "error", "Input changed: "+repr(exc)
            snapshots = destination/"snapshots"
            snapshots.mkdir(exist_ok=True)
            number = 1
            while (snapshots/f"pass{number:03d}").exists():
                number += 1
            out = snapshots/f"pass{number:03d}"
            out.mkdir()
            data = {"format": "LAST4-H7-PILOT-CANDIDATES-V1", "candidate_only": True,
                    "complete_source": False, "records": list(accepted.values()),
                    "unresolved_samples": sorted(set(cases)-set(accepted))}
            report = {"format": "LAST4-H7-PILOT-REPORT-V1", "candidate_only": True,
                      "complete_source": False, "complete_third": False,
                      "native_queries": queries, "UNKNOWN_attempts": misses,
                      "replayed_positive_rows": replayed, "checked_samples": len(accepted),
                      "declared_samples": len(cases), "journal_fully_reloaded": loaded,
                      "stop": stop, "error": error, "inputs": inputs,
                      "search_parameters": parameters, "mask_count": mask_count,
                      "actual_mask_pool_sha256": masks_sha256,
                      "seconds": time.monotonic()-started,
                      "peak_rss_kib": resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
            atomic(out/"candidates.json", data)
            atomic(out/"report.json", report)
            files = {p.name: meta(p) for p in out.iterdir() if p.is_file()}
            atomic(out/"manifest.json", {"candidate_only": True, "complete_source": False,
                                        "files": files})
            print("LAST4_H7_STATUS "+json.dumps(report, sort_keys=True), flush=True)
            if old_timer[0] or old_timer[1]:
                signal.setitimer(signal.ITIMER_REAL, *old_timer)
        return 2 if stop == "error" else 0

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--spec", type=Path, default=HERE/"last4_h7_pilot.json")
    parser.add_argument("--destination", type=Path, required=True)
    parser.add_argument("--original", type=Path, action="append", default=[])
    parser.add_argument("--mask-file", type=Path, action="append", default=[])
    parser.add_argument("--ghost", type=int, choices=[0, 41, 83], default=0)
    parser.add_argument("--seconds", type=float, default=170)
    parser.add_argument("--query-seconds", type=float, default=1.5)
    parser.add_argument("--queries", type=int, default=88)
    parser.add_argument("--growth", type=int, default=4)
    parser.add_argument("--nodes", type=int, default=300000)
    parser.add_argument("--options", type=int, default=384)
    parser.add_argument("--mask-cap", type=int, default=150000)
    parser.add_argument("--seed", type=int, default=314120104)
    raise SystemExit(main(parser.parse_args()))
