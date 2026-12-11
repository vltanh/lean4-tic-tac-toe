"""Bounded H6 sample discovery for the unresolved {0,1,4} third.

Every retained original is checked on its exact equal-turn X6/O6 board by
the published literal planar recurrence and a fresh crossing matching.
A completed sample is not a completed source or an earlier-opening proof.
"""
if not __debug__:
    raise RuntimeError("Assertions are required.")

import argparse
from collections import Counter
from contextlib import contextmanager
import fcntl
import hashlib
import importlib
import importlib.util
from itertools import product
import json
import os
from pathlib import Path
import resource
import signal
import subprocess
import sys
import tarfile
import time

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents
            if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE = ROOT/"ordinary-5x5x5"
BOARD = frozenset(range(125))
SPEC_SHA = "b7163c5d530669e5d53e7e6cb0261380b541d9e59451a01806fed482416d668d"
GENERATOR_SHA = "e29fc7efa2da491f0d5c644b8d998d74d6116366223ea64564c25a7d89f59d91"
NATIVE = {
    "engine.py": {"bytes": 5752, "sha256":
        "177edddacd2e7be800efb85621c6ddcf49e67c0559cbad1ca12b7c584afb4024"},
    "native_finder.cpp": {"bytes": 11823, "sha256":
        "9c373cc016b4dda0d3023f0a428604db4d8f075e0ff4fffc30c13f362973ed5d"},
}
DEFAULT_HINTS = (
    CASE/"broad_counter_sources/ghost41/extension/source.json",
    CASE/"broad_counter_sources/ghost83/extension/core.json",
    CASE/"broad_counter_sources/ghost83/extension/h8.json",
)
FORMAT = "LAST4-H6-BOUNDED-PILOT-V1"


def digest(raw):
    return hashlib.sha256(raw).hexdigest()


def meta(path):
    raw = Path(path).read_bytes()
    return {"bytes": len(raw), "sha256": digest(raw)}


def canonical(value):
    return (json.dumps(value, sort_keys=True, separators=(",", ":"))+"\n").encode()


def unique(pairs):
    result = {}
    for key, value in pairs:
        if key in result:
            raise ValueError("Duplicate JSON key: "+key)
        result[key] = value
    return result


def parse(raw):
    def reject(value):
        raise ValueError("Nonfinite JSON: "+value)
    return json.loads(raw, object_pairs_hook=unique, parse_constant=reject)


def atomic(path, raw):
    temporary = path.with_name(path.name+".next")
    with temporary.open("wb") as stream:
        stream.write(raw)
        stream.flush()
        os.fsync(stream.fileno())
    temporary.replace(path)


def atomic_json(path, value):
    atomic(path, canonical(value))


@contextmanager
def journal_section():
    previous = signal.pthread_sigmask(signal.SIG_BLOCK, {signal.SIGALRM})
    try:
        yield
    finally:
        signal.pthread_sigmask(signal.SIG_SETMASK, previous)


def append(path, record):
    with path.open("ab") as stream:
        stream.write(canonical(record))
        stream.flush()
        os.fsync(stream.fileno())


def journal(path):
    """Only a truncated final line is discarded, under the output lease."""
    if not path.exists():
        return []
    raw = path.read_bytes()
    assert len(raw) <= 16 << 20
    if raw and not raw.endswith(b"\n"):
        end = raw.rfind(b"\n")+1
        with path.open("r+b") as stream:
            stream.truncate(end)
            stream.flush()
            os.fsync(stream.fileno())
        raw = raw[:end]
    return [parse(line) for line in raw.splitlines()]


def lines():
    result = set()
    for direction in product((-1, 0, 1), repeat=3):
        if next((d for d in direction if d), 0) != 1:
            continue
        for start in product(range(5), repeat=3):
            if all(0 <= p+4*d < 5 for p, d in zip(start, direction)):
                result.add(frozenset(sum((start[a]+t*direction[a])*(25, 5, 1)[a]
                                         for a in range(3)) for t in range(5)))
    assert len(result) == 109
    return tuple(sorted(result, key=lambda e: tuple(sorted(e))))


def geometry(spec, ghost):
    frame, = [f for f in spec["frames"] if f["ghost"] == ghost]
    mate = 83 if ghost == 41 else 41
    base = frozenset((0, 1, 4, ghost))
    occupied = frozenset((3, 20, 33, 62, 104, mate))
    assert frame["base_x"] == sorted(base)
    assert frame["final_o6"] == sorted(occupied)
    assert frame["preferred_axes"] == ([2, 0, 1] if ghost == 41 else [0, 1, 2])
    variables = sorted(BOARD-base-occupied)
    assert len(variables) == frame["variables"] == 115
    live = [e for e in lines() if not e & occupied]
    assert max(len(e & base) for e in live) == frame["base_live_max"] == 1
    all_rows = []
    counts = dict(total=0, wins=0, fours=0, doubleFours=0,
                  quietForks=0, withLiveTriple=0, maxLive=0)
    for j in range(1, 115):
        for i in range(j):
            x = base | {variables[i], variables[j]}
            holes, tails, maximum = set(), [], 0
            for edge in live:
                n = len(edge & x)
                maximum = max(maximum, n)
                if n == 4:
                    holes.update(edge-x)
                if n == 3:
                    tails.append(edge-x)
            fork = any(n > 1 for n in Counter(p for t in tails for p in t).values())
            counts["total"] += 1
            counts["wins"] += int(maximum == 5)
            counts["fours"] += int(bool(holes))
            counts["doubleFours"] += int(len(holes) > 1)
            counts["quietForks"] += int(not holes and fork)
            counts["withLiveTriple"] += int(maximum == 3)
            counts["maxLive"] = max(counts["maxLive"], maximum)
            index = i+j*(j-1)//2
            assert index == len(all_rows)
            all_rows.append({"index": index, "pair": [variables[i], variables[j]],
                             "x6": sorted(x), "liveTriple": maximum == 3})
    assert counts == frame["counts"] == {
        "total": 6555, "wins": 0, "fours": 0, "doubleFours": 0,
        "quietForks": 0, "withLiveTriple": 84, "maxLive": 3}
    selected = {all_rows[i*6554//11]["index"]: all_rows[i*6554//11]
                for i in range(12)}
    for pair in ([24, 100], [2, 12], [31, 121], [63, 123]):
        row, = [r for r in all_rows if r["pair"] == pair]
        selected[row["index"]] = row
    assert len(selected) == 16
    assert [selected[i] for i in sorted(selected)] == frame["pilot"]
    return frame, selected, counts


def masks_from(value, result):
    if isinstance(value, list):
        if (len(value) in (2, 3) and type(value[-2]) is int
                and value[-2] in range(3) and isinstance(value[-1], list)
                and len(value[-1]) == 5
                and all(type(m) is int and 0 <= m < 1 << 25 for m in value[-1])):
            result.update(value[-1])
        for child in value:
            if isinstance(child, (list, dict)):
                masks_from(child, result)
    elif isinstance(value, dict):
        if (isinstance(value.get("masks"), list)
                and all(type(m) is int and 0 <= m < 1 << 25 for m in value["masks"])):
            result.update(value["masks"])
        for child in value.values():
            if isinstance(child, (list, dict)):
                masks_from(child, result)


def native_bytes():
    """Read fixed original tooling; never rewrite the shared source directory."""
    folder = ROOT/"exploration/recovered_source_tools"
    answer = {}
    if all((folder/name).is_file() for name in NATIVE):
        answer = {name: (folder/name).read_bytes() for name in NATIVE}
    else:
        archive = ROOT/"exploration/recovery_checkpoint/sources.tar.gz"
        names = {"exploration/recovered_source_tools/"+name: name for name in NATIVE}
        with tarfile.open(archive, "r:gz") as tar:
            for member in tar:
                if member.name not in names:
                    continue
                name = names[member.name]
                assert name not in answer and member.isfile() and not member.issym()
                assert member.size == NATIVE[name]["bytes"]
                answer[name] = tar.extractfile(member).read()
    assert set(answer) == set(NATIVE)
    for name, raw in answer.items():
        assert {"bytes": len(raw), "sha256": digest(raw)} == NATIVE[name]
    return answer


def flat(certificate):
    assert isinstance(certificate, list) and len(certificate) == 2
    axis, masks = certificate
    assert type(axis) is int and axis in range(3)
    assert isinstance(masks, list) and len(masks) == 5
    assert all(type(m) is int and 0 <= m < 1 << 25 for m in masks)


class StopBudget(Exception):
    pass


def run(args):
    started = time.monotonic()
    deadline = started+args.seconds
    destination = args.destination.resolve()
    assert destination.is_relative_to(HERE/"results"), "Write only this pilot\'s results tree."
    destination.mkdir(parents=True, exist_ok=True)
    lease = (destination/"writer.lock").open("a+b")
    try:
        fcntl.flock(lease, fcntl.LOCK_EX | fcntl.LOCK_NB)
    except BlockingIOError:
        lease.close()
        print(json.dumps({"status": "busy", "source_complete": False}), flush=True)
        return 75

    passes = destination/"passes"
    passes.mkdir(exist_ok=True)
    previous = [int(p.name[4:]) for p in passes.iterdir()
                if p.is_dir() and p.name.startswith("pass") and p.name[4:].isdigit()]
    pass_number = max(previous, default=0)+1
    out = passes/f"pass{pass_number:04d}"
    out.mkdir()
    positives = {}
    verified_prior = set()
    input_sha = None
    inputs = None
    journal_loaded = False
    frame = None
    sample = {}
    pins = {}
    native_copies = {}
    attempts = 0
    native_positive = 0
    new_positive = 0
    stop = "preparation"
    error = None
    active = None
    finder = None
    engine = None
    hints = []
    hint_paths = []
    census = None
    latest_statistics = None
    finder_inputs = None
    effective_mask_sha256 = None
    attempted_indices = set()
    unknown_indices = set()
    finder_seed = (args.seed + 104729*pass_number + args.ghost) & 0xffffffff
    old_limit = resource.getrlimit(resource.RLIMIT_AS)
    old_handler = signal.getsignal(signal.SIGALRM)
    old_term_handler = signal.getsignal(signal.SIGTERM)
    old_timer = signal.getitimer(signal.ITIMER_REAL)
    caps = [512 << 20] + [value for value in old_limit if value != resource.RLIM_INFINITY]
    soft = min(caps)

    def alarm(_signum, _frame):
        raise StopBudget("whole_pass_wall_budget" if _signum == signal.SIGALRM else "termination_requested")

    def remaining():
        left = deadline-time.monotonic()
        if left <= 0:
            raise StopBudget("whole_pass_wall_budget")
        if resource.getrusage(resource.RUSAGE_SELF).ru_maxrss > 240*1024:
            raise StopBudget("peak_rss_target")
        return left

    def retain(index, certificate, origin):
        nonlocal new_positive
        assert index not in positives
        flat(certificate)
        x, o = sample[index]["x6"], frame["final_o6"]
        # This is deliberately separate from the native candidate recurrence.
        engine.check_certificate(x, o, certificate)
        record = {"kind": "positive", "input_sha256": input_sha,
                  "index": index, "x6": x, "o6": o,
                  "certificate": certificate, "origin": origin,
                  "pass_number": pass_number, "query_number": attempts,
                  "finder_seed": finder_seed, "fresh_public_check": True}
        with journal_section():
            append(destination/"positives.jsonl", record)
            positives[index] = record
            new_positive += 1
        print(json.dumps({"positive": index, "samples_checked": len(positives),
                          "sample_total": 16, "source_complete": False}), flush=True)

    try:
        resource.setrlimit(resource.RLIMIT_AS, (soft, old_limit[1]))
        signal.signal(signal.SIGALRM, alarm)
        signal.signal(signal.SIGTERM, alarm)
        signal.setitimer(signal.ITIMER_REAL, remaining())

        assert meta(HERE/"pilot.json")["sha256"] == SPEC_SHA
        assert meta(HERE/"geometry.cjs")["sha256"] == GENERATOR_SHA
        spec = parse((HERE/"pilot.json").read_bytes())
        assert spec["format"] == "LAST4-BODY-COUNTER-H6-PILOT-V1"
        assert spec["complete"] is False and spec["source_certificates_proved"] is False
        frame, sample, census = geometry(spec, args.ghost)

        runtime = destination/"runtime"
        runtime.mkdir(exist_ok=True)
        for name, raw in native_bytes().items():
            path = runtime/name
            if path.exists():
                assert path.read_bytes() == raw
            else:
                atomic(path, raw)
            native_copies[name] = path
        module_spec = importlib.util.spec_from_file_location("_last4_h6_engine", runtime/"engine.py")
        engine = importlib.util.module_from_spec(module_spec)
        sys.modules[module_spec.name] = engine
        module_spec.loader.exec_module(engine)
        public_proof = importlib.import_module("early81_guard.proof")
        remaining()

        hint_paths = sorted(set(Path(p).resolve() for p in (*DEFAULT_HINTS, *args.mask_file)))
        mask_set = {0, (1 << 25)-1}
        for path in hint_paths:
            assert path.is_relative_to(ROOT) and path.is_file()
            assert path.stat().st_size <= 16 << 20
            masks_from(parse(path.read_bytes()), mask_set)
            remaining()
        hints = sorted(mask_set)
        assert 2 < len(hints) <= 200000
        pin_paths = [HERE/"pilot.py", HERE/"pilot.json", HERE/"geometry.cjs",
                     CASE/"early81_guard/proof.py"]
        pin_paths += [CASE/name for name in public_proof.SHARED]
        pin_paths += hint_paths
        pins = {str(p.relative_to(ROOT)): meta(p) for p in sorted(set(pin_paths))}
        inputs = {"format": FORMAT, "ghost": args.ghost, "frame": frame,
                  "pins": pins, "native_originals": NATIVE,
                  "hint_masks": len(hints), "hint_masks_sha256": digest(canonical(hints)),
                  "acceptance": "Fresh public check_certificate at exact X6/O6.",
                  "source_complete": False, "earlier_opening_claimed": False}
        input_sha = digest(canonical(inputs))
        input_path = destination/"inputs.json"
        if input_path.exists():
            assert parse(input_path.read_bytes()) == inputs, "Resume input lease changed."
        else:
            atomic_json(input_path, inputs)

        for record in journal(destination/"positives.jsonl"):
            assert set(record) == {
                "kind", "input_sha256", "index", "x6", "o6", "certificate",
                "origin", "pass_number", "query_number", "finder_seed", "fresh_public_check"}
            index = record["index"]
            assert type(index) is int and index in sample and index not in positives
            assert record["kind"] == "positive" and record["input_sha256"] == input_sha
            assert record["fresh_public_check"] is True
            assert record["x6"] == sample[index]["x6"] and record["o6"] == frame["final_o6"]
            assert record["origin"] in ("native", "within_sample_reuse")
            flat(record["certificate"])
            positives[index] = record
        journal(destination/"attempts.jsonl")
        journal_loaded = True
        atomic_json(out/"started.json", {"format": FORMAT, "input_sha256": input_sha,
                    "ghost": args.ghost, "pass_number": pass_number,
                    "source_complete": False, "sample_size": 16})

        with engine.source_runtime():
            for index, record in sorted(positives.items()):
                remaining()
                engine.check_certificate(record["x6"], record["o6"], record["certificate"])
                verified_prior.add(index)

            # Include prior accepted originals as mask hints, without transferring
            # their earlier success to any different actual board.
            for record in positives.values():
                mask_set.update(record["certificate"][1])
            hints = sorted(mask_set)

            # Build in this output's leased runtime directory. The source is
            # pinned, and compilation is inside the whole-pass time/AS budget.
            library = runtime/"native_finder.so"
            temporary = runtime/"native_finder.next.so"
            command = ["g++", "-std=c++20", "-O3", "-DNDEBUG", "-shared", "-fPIC",
                       str(runtime/"native_finder.cpp"), "-o", str(temporary)]
            subprocess.run(command, check=True, timeout=min(60, remaining()))
            temporary.replace(library)
            engine.build = lambda: library
            finder = engine.Finder(hints, seed=finder_seed, local_calls=200000, options=256)
            finder_inputs = dict(finder.inputs)
            finder_inputs["compiled_library"] = meta(library)
            effective_mask_sha256 = digest(canonical(hints))

            order = sorted(sample)
            for index in (order*2):
                if index in positives:
                    continue
                if attempts >= args.queries:
                    break
                left = remaining()
                active = {"index": index, "query_number": attempts+1}
                attempts += 1
                attempted_indices.add(index)
                certificate = finder.fixed(sample[index]["x6"], frame["final_o6"],
                    seconds=min(4.0, left), growth=2, nodes=300000,
                    axes=tuple(frame["preferred_axes"]), check=False)
                latest_statistics = dict(finder.statistics)
                if certificate is None:
                    unknown_indices.add(index)
                    with journal_section():
                        append(destination/"attempts.jsonl", {
                            "kind": "attempt", "input_sha256": input_sha,
                            "pass_number": pass_number, "finder_seed": finder_seed,
                            "index": index, "query_number": attempts,
                            "status": "UNKNOWN", "reason": "bounded_native_no_certificate",
                            "native": latest_statistics})
                        active = None
                    continue
                # A malformed or invalid positive is a fatal checker failure,
                # never silently reclassified as an unsuccessful search.
                retain(index, certificate, "native")
                native_positive += 1
                active = None
                for other in order:
                    if other in positives:
                        continue
                    remaining()
                    try:
                        engine.check_certificate(sample[other]["x6"], frame["final_o6"], certificate)
                    except AssertionError:
                        continue
                    retain(other, certificate, "within_sample_reuse")
                remaining()
            stop = "all_16_samples_checked" if len(positives) == 16 else "query_budget"
    except (StopBudget, subprocess.TimeoutExpired) as exc:
        stop = "budget"
        error = type(exc).__name__+": "+str(exc)
    except MemoryError:
        stop = "memory_budget"
        error = "MemoryError: no unchecked certificate retained"
    except BaseException as exc:
        stop = "error"
        error = type(exc).__name__+": "+str(exc)
    finally:
        signal.setitimer(signal.ITIMER_REAL, 0)
        if finder is not None:
            finder.close()
        signal.signal(signal.SIGALRM, old_handler)
        signal.signal(signal.SIGTERM, old_term_handler)
        resource.setrlimit(resource.RLIMIT_AS, old_limit)
        if active is not None and input_sha is not None and active["index"] not in positives:
            if stop != "error":
                unknown_indices.add(active["index"])
            append(destination/"attempts.jsonl", {
                "kind": "attempt", "input_sha256": input_sha,
                "pass_number": pass_number, "finder_seed": finder_seed,
                **active, "status": "ERROR" if stop == "error" else "UNKNOWN",
                "reason": "checker_or_driver_failure" if stop == "error"
                          else "interrupted_before_completed_public_acceptance"})
        if inputs is not None:
            try:
                assert all(meta(ROOT/p) == value for p, value in pins.items())
                assert all(meta(native_copies[name]) == value for name, value in NATIVE.items())
            except BaseException as exc:
                stop, error = "error", "Input lease failed: "+repr(exc)
        sample_indices = sorted(sample) if sample else [
            0, 28, 595, 1191, 1787, 2383, 2979, 3574, 4114, 4170,
            4766, 5362, 5958, 6131, 6383, 6554]
        allocations = {"format": FORMAT, "ghost": args.ghost, "input_sha256": input_sha,
                       "scope": "Only the listed 16 H6 sample boards.",
                       "records": [positives[i] for i in sorted(positives)],
                       "unproved_sample_indices": [i for i in sample_indices if i not in positives],
                       "whole_source_complete": False, "earlier_opening_claimed": False}
        report = {"format": FORMAT, "ghost": args.ghost, "input_sha256": input_sha,
                  "pass_number": pass_number, "finder_seed": finder_seed,
                  "stop": stop, "detail": error, "geometry": census,
                  "sample_size": 16, "fresh_native_queries": attempts,
                  "native_positives": native_positive, "new_checked_samples": new_positive,
                  "retained_checked_sample_records": len(positives),
                  "attempted_indices_this_pass": sorted(attempted_indices),
                  "UNKNOWN_indices_this_pass": sorted(unknown_indices),
                  "unattempted_indices_this_pass": [i for i in sample_indices if i not in attempted_indices],
                  "prior_journal_loaded": journal_loaded,
                  "prior_records_replayed_this_pass": sorted(verified_prior),
                  "prior_records_all_replayed_this_pass":
                      journal_loaded and len(verified_prior) == len(positives)-new_positive,
                  "unproved_sample_indices": allocations["unproved_sample_indices"],
                  "source_complete": False, "ordinary_third_closed": False,
                  "full_domain_source_replay": False,
                  "unproved_other_branches": [
                      "early104 setup interception",
                      "both primary counter endpoints already X-owned",
                      "early outer setup branches"],
                  "native_statistics_last_query": latest_statistics,
                  "finder_inputs": finder_inputs,
                  "effective_mask_sha256": effective_mask_sha256,
                  "seconds": time.monotonic()-started,
                  "peak_rss_kib": resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
                  "limits": {"whole_active_pass_seconds": args.seconds,
                             "native_queries": args.queries, "per_query_seconds": 4,
                             "address_space_MiB": 512, "peak_rss_target_MiB": 240},
                  "saved_coverage_used": False}
        atomic_json(out/"allocations.json", allocations)
        atomic_json(out/"report.json", report)
        snapshot_files = {str(p.relative_to(out)): meta(p) for p in sorted(out.iterdir())
                          if p.is_file() and not p.name.endswith(".next")}
        atomic_json(out/"manifest.json", {"format": FORMAT, "input_sha256": input_sha,
                    "files": snapshot_files, "candidate_only": True,
                    "whole_source_complete": False})
        # A preparation interruption must not replace an older complete
        # snapshot pointer with an incompletely loaded journal.
        if journal_loaded or not (destination/"latest.json").exists():
            atomic_json(destination/"latest.json", {
                "pass": str(out.relative_to(destination)), "manifest": meta(out/"manifest.json"),
                "checked_samples": len(positives), "source_complete": False})
        print(json.dumps(report, sort_keys=True), flush=True)
        if old_timer[0] or old_timer[1]:
            signal.setitimer(signal.ITIMER_REAL, *old_timer)
        fcntl.flock(lease, fcntl.LOCK_UN)
        lease.close()
    return 2 if stop == "error" else 0


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--ghost", type=int, choices=(41, 83), required=True)
    parser.add_argument("--destination", type=Path)
    parser.add_argument("--seconds", type=float, default=170)
    parser.add_argument("--queries", type=int, default=32)
    parser.add_argument("--seed", type=int, default=140032)
    parser.add_argument("--mask-file", type=Path, action="append", default=[])
    args = parser.parse_args()
    if not (0 < args.seconds <= 170 and 0 <= args.queries <= 32):
        parser.error("Use at most170 seconds and32 native queries per pass.")
    if args.destination is None:
        args.destination = HERE/"results"/("ghost"+str(args.ghost))
    return run(args)


if __name__ == "__main__":
    raise SystemExit(main())
