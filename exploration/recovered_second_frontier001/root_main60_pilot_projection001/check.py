"""Bounded literal public checks for projected H7 allocation proposals.

No source certificate validity is transferred. There is no Finder, native
engine, selector, or whole-source claim. The cold command is a fresh process.
"""
from __future__ import annotations
import argparse
import base64
import gzip
import hashlib
import json
import math
import os
from pathlib import Path
import resource
import signal
import sys
import time

if not __debug__:
    raise RuntimeError("Assertions required")
PREFIX = "exploration/recovered_second_frontier001/root_main60_pilot_projection001"
B = frozenset((0, 1, 120))
D = frozenset((4, 31, 33, 60, 62, 91))
VARIABLES = tuple(p for p in range(125) if p not in B | D)
ROOT = Path(__file__).resolve().parents[3]
MEMORY = 240 * 1024 * 1024
FORMATS = {
    "scan": "MAIN60-PILOT-PROJECTION-SCAN-V1",
    "cold": "MAIN60-PILOT-PROJECTION-COLD-V1",
}
def require(value, message):
    if not value:
        raise ValueError(message)

def unique(pairs):
    result = dict(pairs)
    require(len(result) == len(pairs), "Duplicate JSON key")
    return result

def reject(value):
    raise ValueError("Non-finite number: " + value)

def decode(raw):
    return json.loads(raw, object_pairs_hook=unique, parse_constant=reject)

def encoded(value):
    return (json.dumps(value, sort_keys=True, separators=(",", ":"), allow_nan=False) + "\n").encode("ascii")

def pin(data):
    return {"bytes": len(data), "sha256": hashlib.sha256(data).hexdigest(),
            "git_blob": hashlib.sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest()}

def checked_path(name):
    relative = Path(name)
    require(bool(name) and not relative.is_absolute() and str(relative) == name and
            ".." not in relative.parts, "Unsafe path")
    path = ROOT / relative
    require(path.is_file() and not path.is_symlink() and path.resolve() == path, "Not an exact regular file")
    return path

def read_limited(path, cap=4 * 1024 * 1024):
    require(path.stat().st_size <= cap, "Oversized input")
    return path.read_bytes()

def authenticate(expected):
    auth_path = checked_path(PREFIX + "/authority.json")
    raw = read_limited(auth_path)
    require(hashlib.sha256(raw).hexdigest() == expected, "Authority mismatch")
    auth = decode(raw)
    require(auth["format"] == "MAIN60-PILOT-PROJECTION-AUTHORITY-V1" and
            auth["candidate_only"] is True and auth["complete_source"] is False, "Authority scope")
    require(auth["prefix"] == PREFIX and auth["basis"] == "65c3b3f51ff6d101e1ced6532d15b6993b129ddb", "Authority context")
    require(len(auth["files"]) == 9 and len(auth["existing_files"]) == 4 and
            len(auth["new_files"]) == 5 and
            sorted(auth["existing_files"] + auth["new_files"]) == sorted(auth["files"]), "Input closure")
    for name, expected_pin in auth["files"].items():
        require(pin(read_limited(checked_path(name))) == expected_pin, "Input changed: " + name)
    closure = dict(auth["files"])
    closure[PREFIX + "/authority.json"] = pin(raw)
    require(len(closure) == 10, "Ten exact inputs")
    return auth, closure

def public_checker():
    import importlib.util
    import types
    case = ROOT / "ordinary-5x5x5"
    for name in ("four_round", "three_round"):
        require(name not in sys.modules and name + ".verify" not in sys.modules, "Fresh public modules")
        package = types.ModuleType(name)
        package.__path__ = []
        sys.modules[name] = package
    def load_file(name, path):
        spec = importlib.util.spec_from_file_location(name, path)
        require(spec is not None and spec.loader is not None, "Public loader")
        module = importlib.util.module_from_spec(spec)
        sys.modules[name] = module
        spec.loader.exec_module(module)
        require(Path(module.__file__).resolve() == path, "Exact public file")
        return module
    planar = load_file("four_round.verify", case / "four_round/verify.py")
    verifier = load_file("three_round.verify", case / "three_round/verify.py")
    require(verifier.defender is planar.defender and verifier.covers_twice is planar.covers_twice,
            "Unchanged public checker")
    loaded = sorted({str(Path(m.__file__).resolve().relative_to(ROOT))
                     for m in tuple(sys.modules.values())
                     if getattr(m, "__file__", None) and
                     Path(m.__file__).resolve().is_relative_to(ROOT)})
    require(loaded == sorted([PREFIX + "/check.py", "ordinary-5x5x5/four_round/verify.py",
                              "ordinary-5x5x5/three_round/verify.py"]), "Loaded project closure")
    return verifier

def loaded_public_files():
    return ["ordinary-5x5x5/four_round/verify.py", "ordinary-5x5x5/three_round/verify.py"]

def unrank(index):
    require(type(index) is int and 0 <= index < math.comb(len(VARIABLES), 4), "Index")
    remainder, top, chosen = index, len(VARIABLES) - 1, []
    for k in range(4, 0, -1):
        while math.comb(top, k) > remainder:
            top -= 1
        chosen.append(VARIABLES[top])
        remainder -= math.comb(top, k)
        top -= 1
    x = frozenset(B | set(chosen))
    require(remainder == 0 and len(x) == 7, "Colex decoding")
    extras = sorted(x - B)
    require(sum(math.comb(VARIABLES.index(p), k + 1) for k, p in enumerate(extras)) == index, "Colex roundtrip")
    return x

def trials(auth, verifier):
    screen = decode(read_limited(checked_path(PREFIX + "/screen.json")))
    quiet = decode(read_limited(checked_path(auth["quiet_screen"])))["remaining_indices"]["quiet"]
    require(len(quiet) == 3962 and len(set(quiet)) == 3962, "Quiet premise")
    quiet = set(quiet)
    require(screen["format"] == "MAIN60-PILOT-TO-H7-PROJECTION-SCREEN-V1" and
            screen["candidate_only"] is True and screen["complete_source"] is False and
            screen["actual_certificate_checks"] is False, "Proposal scope")
    require(screen["base_x"] == sorted(B) and screen["before_o6"] == sorted(D), "Fixed frame")
    rows = screen["rows"]
    require(len(rows) == screen["allocation_rows"] == 169, "Row count")
    seen_rows, seen_pairs, indices, output = set(), set(), set(), []
    for row_id, entry in enumerate(rows):
        row = entry["row"]
        require(type(row) is list and len(row) == 3, "Row shape")
        final_o, axis, masks = row
        require(type(final_o) is list and all(type(p) is int and 0 <= p < 125 for p in final_o) and
                final_o == sorted(set(final_o)), "O set")
        o = frozenset(final_o)
        require(len(o) == 7 and D < o and len(o - D) == 1, "One O reply")
        require(type(axis) is int and axis in range(3) and type(masks) is list and len(masks) == 5 and
                all(type(m) is int and 0 <= m < 1 << 25 for m in masks), "Flat certificate")
        row_key = encoded(row)
        require(row_key not in seen_rows, "Duplicate row")
        seen_rows.add(row_key)
        targets = entry["targets"]
        require(type(targets) is list and targets and targets == sorted(set(targets)), "Target ordering")
        for index in targets:
            require(type(index) is int and index in quiet, "Exact quiet target")
            x = unrank(index)
            require(not x & o and not verifier.won(x) and not verifier.won(o), "Actual nonterminal board")
            pair = row_id, index
            require(pair not in seen_pairs, "Duplicate trial")
            seen_pairs.add(pair)
            indices.add(index)
            output.append({"row": row_id, "index": index, "x": sorted(x),
                           "o": sorted(o), "reply": next(iter(o - D)), "certificate": [axis, list(masks)]})
    require(len(output) == screen["allocation_target_bindings"] == 193 and
            len(indices) == screen["quiet_targets"] == 65 and
            sorted(indices) == screen["quiet_indices"], "Exact literal domain")
    return output

def atomic(path, value):
    raw = encoded(value)
    require(len(raw) <= 4 * 1024 * 1024, "Oversized output")
    temporary = path.with_name(path.name + ".tmp")
    with temporary.open("xb") as stream:
        stream.write(raw)
        stream.flush()
        os.fsync(stream.fileno())
    os.replace(temporary, path)
    fd = os.open(path.parent, os.O_RDONLY)
    try:
        os.fsync(fd)
    finally:
        os.close(fd)

def source():
    return {"run": os.environ.get("GITHUB_RUN_ID", "local"),
            "attempt": os.environ.get("GITHUB_RUN_ATTEMPT", "local"),
            "head": os.environ.get("GITHUB_SHA", "local")}

def output_path(name, create=False):
    wanted = PREFIX + "/runs/actions-" + source()["run"] + "-" + source()["attempt"]
    require(name == wanted, "Output/run binding")
    path = ROOT / name
    require(path.resolve() == path and not path.is_symlink(), "Output path")
    if create:
        path.mkdir(parents=True, exist_ok=False)
    else:
        require(path.is_dir(), "Missing output directory")
    return path

class TrialLimit(Exception):
    pass

def timed_out(signum, frame):
    raise TrialLimit("Public check time limit")

def check_one(verifier, trial, deadline):
    remaining = deadline - time.monotonic()
    if remaining <= 0:
        return "UNKNOWN", "total time budget"
    signal.setitimer(signal.ITIMER_REAL, min(10.0, remaining))
    try:
        verifier.check_cert(set(trial["x"]), set(trial["o"]), trial["certificate"])
        return "VALID", None
    except AssertionError:
        return "INVALID", "public checker rejected"
    except (TrialLimit, MemoryError, RecursionError) as error:
        return "UNKNOWN", type(error).__name__
    finally:
        signal.setitimer(signal.ITIMER_REAL, 0)
        verifier.local_setup.cache_clear()
        verifier.defender.cache_clear()

def run_scan(auth, closure, output):
    verifier = public_checker()
    work = trials(auth, verifier)
    started = time.monotonic()
    deadline = started + 300
    report = {"format": FORMATS["scan"], "candidate_only": True, "complete_source": False,
              "source": source(), "inputs": closure, "loaded_public_files": loaded_public_files(), "expected_trials": 193,
              "expected_targets": 65, "records": [], "finished": False,
              "native_queries": 0, "finder_queries": 0, "whole_source_complete": False}
    atomic(output / "scan.json", report)
    for ordinal, trial in enumerate(work):
        status, reason = check_one(verifier, trial, deadline)
        report["records"].append({**trial, "ordinal": ordinal, "status": status, "reason": reason})
        report["seconds"] = time.monotonic() - started
        atomic(output / "scan.json", report)
        if (ordinal + 1) % 25 == 0:
            print(json.dumps({"literal_trials": ordinal + 1, "valid": sum(r["status"] == "VALID" for r in report["records"])}), flush=True)
    report["finished"] = True
    report["valid_trials"] = sum(r["status"] == "VALID" for r in report["records"])
    report["invalid_trials"] = sum(r["status"] == "INVALID" for r in report["records"])
    report["unknown_trials"] = sum(r["status"] == "UNKNOWN" for r in report["records"])
    report["certified_indices"] = sorted({r["index"] for r in report["records"] if r["status"] == "VALID"})
    report["seconds"] = time.monotonic() - started
    report["max_rss_kib"] = resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
    require(report["max_rss_kib"] <= 245760, "Resident memory budget")
    atomic(output / "scan.json", report)
    return report

def run_cold(auth, closure, output):
    raw = read_limited(output / "scan.json")
    scan = decode(raw)
    require(scan["format"] == FORMATS["scan"] and scan["candidate_only"] is True and
            scan["complete_source"] is False and scan["whole_source_complete"] is False and
            scan["source"] == source() and scan["inputs"] == closure and scan["finished"] is True and
            scan["loaded_public_files"] == loaded_public_files(), "Scan scope")
    verifier = public_checker()
    work = trials(auth, verifier)
    require(len(scan["records"]) == 193 and scan["expected_trials"] == 193 and scan["expected_targets"] == 65 and
            scan["finder_queries"] == scan["native_queries"] == 0, "Complete literal scan")
    positive = []
    for ordinal, (expected, actual) in enumerate(zip(work, scan["records"])):
        require(set(actual) == set(expected) | {"ordinal", "status", "reason"} and
                all(actual[k] == v for k, v in expected.items()) and actual["ordinal"] == ordinal, "Exact ordered trial")
        require(actual["status"] in {"VALID", "INVALID", "UNKNOWN"}, "Trial outcome")
        if actual["status"] == "VALID":
            require(actual["reason"] is None, "Valid reason")
            positive.append(actual)
        else:
            require(type(actual["reason"]) is str and bool(actual["reason"]), "Failure reason")
    for status, name in (("VALID", "valid_trials"), ("INVALID", "invalid_trials"), ("UNKNOWN", "unknown_trials")):
        require(scan[name] == sum(r["status"] == status for r in scan["records"]), "Outcome count")
    wanted = sorted({r["index"] for r in positive})
    require(scan["certified_indices"] == wanted, "Positive indices")
    started = time.monotonic()
    deadline = started + 300
    replayed = []
    for trial in positive:
        status, reason = check_one(verifier, trial, deadline)
        require(status == "VALID", "Cold check did not finish: " + str(reason))
        replayed.append({k: trial[k] for k in ("row", "index", "x", "o", "reply", "certificate")})
    report = {"format": FORMATS["cold"], "candidate_only": True, "complete_source": False,
              "source": source(), "inputs": closure, "loaded_public_files": loaded_public_files(), "scan": pin(raw), "complete": True,
              "expected_trials": 193, "expected_targets": 65, "checked_certificates": len(replayed),
              "certified_indices": wanted, "records": replayed,
              "checked_bindings_sha256": hashlib.sha256(encoded(replayed)).hexdigest(),
              "seconds": time.monotonic() - started,
              "max_rss_kib": resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
              "native_queries": 0, "finder_queries": 0, "whole_source_complete": False}
    require(report["max_rss_kib"] <= 245760, "Resident memory budget")
    atomic(output / "cold.json", report)
    return report

def export(closure, output):
    members = {}
    for name in ("scan.json", "cold.json"):
        path = output / name
        if path.is_file():
            raw = read_limited(path)
            members[name] = {**pin(raw), "encoding": "base64", "content": base64.b64encode(raw).decode("ascii")}
    complete = "cold.json" in members and decode(read_limited(output / "cold.json")).get("complete") is True
    bundle = {"format": "MAIN60-PILOT-PROJECTION-EXPORT-V1", "candidate_only": True,
              "complete_source": False, "source": source(), "inputs": closure,
              "cold_complete": complete, "files": members}
    raw = encoded(bundle)
    packed = gzip.compress(raw, mtime=0)
    text = base64.b64encode(packed).decode("ascii")
    header = {"format": "MAIN60-PILOT-PROJECTION-ENVELOPE-V1",
              "candidate_only": True, "complete_source": False, "cold_complete": complete,
              "members": len(members), "gzip": pin(packed), "json": pin(raw)}
    print("MAIN60_PILOT_PROJECTION_BEGIN " + encoded(header).decode().strip(), flush=True)
    for number, at in enumerate(range(0, len(text), 4096)):
        print("MAIN60_PILOT_PROJECTION_CHUNK " + str(number) + " " + text[at:at + 4096], flush=True)
    print("MAIN60_PILOT_PROJECTION_END " + header["gzip"]["sha256"], flush=True)

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("command", choices=("scan", "cold", "export"))
    parser.add_argument("--authority-sha256", required=True)
    parser.add_argument("--output", required=True)
    args = parser.parse_args()
    resource.setrlimit(resource.RLIMIT_AS, (MEMORY, MEMORY))
    signal.signal(signal.SIGALRM, timed_out)
    auth, closure = authenticate(args.authority_sha256)
    output = output_path(args.output, create=args.command == "scan")
    if args.command == "scan":
        result = run_scan(auth, closure, output)
    elif args.command == "cold":
        result = run_cold(auth, closure, output)
    else:
        export(closure, output)
        return
    print(json.dumps({k: result[k] for k in result if k not in {"inputs", "records"}}), flush=True)

if __name__ == "__main__":
    main()
