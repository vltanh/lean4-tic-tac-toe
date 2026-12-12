#!/usr/bin/env python3
"""Continue main24 candidate discovery from authenticated original journals only."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import base64
from contextlib import contextmanager
import gzip
import hashlib
import json
from math import comb
import os
from pathlib import Path, PurePosixPath
import signal
import subprocess
import sys
import time
import tempfile
import traceback

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p / "ordinary-5x5x5/FiveCube/Board.lean").is_file())
OLD = HERE.parent / "recovery_candidate001"
AUTHORITY_COMMIT = "258e2944b6c144a9041b21cd7e825f80555af3c4"
HISTORICAL_PREFLIGHT_COMMIT = "c17c8c6ae76d26d4b8faf058810dad208aca775e"
HISTORICAL_PREFLIGHT_JOB = 150562802772
PREFLIGHT_PATH = "exploration/recovery_checkpoint/progress044/main24_remote_preflight.json"
PREFLIGHT_PIN = {"bytes": 7143, "sha256": "e727ee9b373ad6d45f9e9cb324e35e56c0906616d076648dde250cdf5cf36914",
                 "git_blob": "fa9df7225e114658bd51ee027bef46caa2bd1faf"}
JOURNALS = [
    {"path": "exploration/recovery_checkpoint/progress044/main24_axis0_positive001.jsonl",
     "bytes": 596855, "sha256": "c1b3fb8281ac5b7f872f609d06be8ce0578f77429ea7a7fa062168fdce769b0c",
     "git_blob": "43fededcd062cfef3e10a9750ae69cca9ed63c0a", "records": 1868},
    {"path": "exploration/recovery_checkpoint/progress044/main24_axis1_positive001.jsonl",
     "bytes": 705638, "sha256": "ce398ad6323a6dfa4ecaf45441c842b9a8cef08c51cfdd63e3e89a3838debdb9",
     "git_blob": "78b7464458ba27463447294369e621f650eb1b90", "records": 2209},
]
UNION_PIN = {"bytes": 1302493, "sha256": "515b8473913ed6e15d2d1d123edb65ee16f9b8f205c07475a3cf13dd7f69732f"}
FRAME_SHA256 = "e278f73476f432d708c948d1b33772a37ff96e585672c65baaadc56df8b9fb2c"
BASE = {1, 91, 93}
BEFORE = {0, 24, 31, 33, 62, 124}
VARIABLES = sorted(set(range(125)) - BASE - BEFORE)
RANK = {p: i for i, p in enumerate(VARIABLES)}
TOOL_PINS = {
    "exploration/recovered_second_frontier001/adversarial/generic_early91_001/recovery_candidate001/prepare.py": {
        "bytes": 11436,
        "sha256": "300419cdc0f8e101e4f4be1ff763432caccdf178b8c2238fdf54a5c0ef983324",
        "git_blob": "dd62256a4838926c0e32d5fa7b23b5d67d87859d"
    },
    "exploration/recovered_second_frontier001/adversarial/generic_early91_001/recovery_candidate001/domains_template.py": {
        "bytes": 2709,
        "sha256": "876b41ec898dc70725b62a632f5619f1a28093d84b203a0de57bce0dfe8ff287",
        "git_blob": "449c096ba4bd7ac779d8cb2f2c5dd5aeac705185"
    },
    "exploration/recovered_second_frontier001/adversarial/generic_early91_001/recovery_candidate001/preflight.py": {
        "bytes": 4751,
        "sha256": "0a96226f73f17530ea58b51d520270de66efae93f8593d06f9fb83c4b995fa6d",
        "git_blob": "b7e9df9c5081947e73e4e6c15d6587f347173173"
    },
    "exploration/recovered_second_frontier001/adversarial/generic_early91_001/recovery_candidate001/run_bounded.py": {
        "bytes": 8259,
        "sha256": "50a741ba3d86b40d48c5566a6d6ce0c0bcb878774aac963e2963a7e65f9071bd",
        "git_blob": "791ff41c23669b8df8196bfb93aed38c0466c29d"
    }
}
PROFILES = {
    "reply43_axis2": {"seed": 43101, "axes": [2, 0, 1],
                     "preferred": [43, 83, 81, 41, 119, 40, 87, 120]},
    "reply41_axis1": {"seed": 41101, "axes": [1, 0, 2],
                     "preferred": [41, 81, 43, 83, 87, 119, 4, 120]},
}

_STOP_REQUEST = None
_LAUNCHING = False
_CLEANING = False

class Termination(BaseException):
    pass

def request_stop(signum, frame):
    global _STOP_REQUEST
    _STOP_REQUEST = signum
    # Popen must finish returning its handle before cleanup can reap the child.
    # Final exports run only after all managed children have been stopped.
    if not _LAUNCHING and not _CLEANING:
        raise Termination("Termination signal " + str(signum))


_CLEANUP_CASES = None

def stop(proc):
    # The group can outlive its leader; stop descendants before exporting.
    try:os.killpg(proc.pid,signal.SIGKILL)
    except ProcessLookupError:pass
    try:proc.wait(timeout=20)
    except subprocess.TimeoutExpired:pass
@contextmanager
def managed_process(argv, **kwargs):
    global _LAUNCHING, _CLEANING
    assert not _LAUNCHING
    proc = None
    try:
        _LAUNCHING = True
        try:
            kwargs["start_new_session"] = True
            proc = subprocess.Popen(argv, **kwargs)
        finally:
            _LAUNCHING = False
        if _STOP_REQUEST is not None:
            raise Termination("Deferred termination signal " + str(_STOP_REQUEST))
        yield proc
    finally:
        previous_cleanup = _CLEANING
        _CLEANING = True
        try:
            if proc is not None:
                stop(proc)
        finally:
            _CLEANING = previous_cleanup
        if _STOP_REQUEST is not None and not previous_cleanup:
            raise Termination("Termination signal " + str(_STOP_REQUEST))

def termination_preflight():
    """Isolated real-signal regression; no candidate files or source premises."""
    global _STOP_REQUEST, _CLEANING, _LAUNCHING
    assert _STOP_REQUEST is None and not _CLEANING and not _LAUNCHING
    handlers = {s: signal.getsignal(s) for s in (signal.SIGTERM, signal.SIGINT)}
    real_popen = subprocess.Popen
    passed = []
    try:
        for sig in handlers:
            signal.signal(sig, request_stop)
        for phase in ("registration", "wait"):
            spawned = []
            def interrupted_popen(*args, **kwargs):
                proc = real_popen(*args, **kwargs)
                spawned.append(proc)
                if phase == "registration":
                    os.kill(os.getpid(), signal.SIGTERM)
                return proc
            subprocess.Popen = interrupted_popen
            try:
                with managed_process(
                    [sys.executable, "-c", "import time; time.sleep(30)"],
                    stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL
                ) as proc:
                    assert phase == "wait", "Deferred signal was not raised"
                    os.kill(os.getpid(), signal.SIGTERM)
                    raise AssertionError("Signal did not interrupt wait")
            except Termination:
                assert _STOP_REQUEST == signal.SIGTERM
            finally:
                subprocess.Popen = real_popen
            assert len(spawned) == 1 and spawned[0].poll() is not None
            assert not _LAUNCHING
            passed.append(phase)
            _STOP_REQUEST = None
        # The frozen supervisor waits for workers in its own group. Verify
        # cleanup still stops an inherited worker after its leader has exited.
        with tempfile.TemporaryDirectory(prefix="shared91-group-cleanup-") as temp:
            pidfile = Path(temp) / "worker.pid"
            child_code = (
                "import subprocess,sys\n"
                "from pathlib import Path\n"
                "child=subprocess.Popen([sys.executable,'-c','import time; time.sleep(30)'],"
                "stdout=subprocess.DEVNULL,stderr=subprocess.DEVNULL)\n"
                "Path(sys.argv[1]).write_text(str(child.pid))\n"
            )
            with managed_process([sys.executable, "-c", child_code, str(pidfile)],
                                 stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL) as leader:
                assert leader.wait(timeout=10) == 0
                worker = int(pidfile.read_text())
                assert worker != leader.pid
                stop(leader)
                deadline = time.monotonic() + 5
                while True:
                    try:
                        state = Path("/proc", str(worker), "stat").read_text().rsplit(")", 1)[1].split()[0]
                    except FileNotFoundError:
                        break
                    if state in ("Z", "X"):
                        break
                    assert time.monotonic() < deadline, "Inherited worker still running after group cleanup"
                    time.sleep(0.01)
                assert leader.poll() is not None
                passed.append("inherited_worker_after_leader_exit")
    finally:
        subprocess.Popen = real_popen
        for sig, handler in handlers.items():
            signal.signal(sig, handler)
        _STOP_REQUEST = None
        _LAUNCHING = False
        _CLEANING = False
    emit("SHARED91_TERMINATION_PREFLIGHT",
         {"candidate_only": True, "complete_source": False,
          "cases": passed, "all_managed_leaders_reaped": True,
          "all_test_writers_stopped": True})
    return passed

def encoded(value):
    return (json.dumps(value, sort_keys=True, separators=(",", ":"), allow_nan=False) + "\n").encode()

def read_json(raw):
    def pairs(items):
        result = dict(items)
        assert len(result) == len(items), "Duplicate JSON keys"
        return result
    def bad(value):
        raise ValueError(value)
    return json.loads(raw, object_pairs_hook=pairs, parse_constant=bad)

def meta(raw):
    return {"bytes": len(raw), "sha256": hashlib.sha256(raw).hexdigest(),
            "git_blob": hashlib.sha1(b"blob " + str(len(raw)).encode() + b"\0" + raw).hexdigest()}

def checked(raw, pin):
    found = meta(raw)
    for key in ("bytes", "sha256", "git_blob"):
        if key in pin:
            assert found[key] == pin[key], (key, found[key], pin[key])
    return raw

def emit(label, value):
    print(label + " " + encoded(value).decode().rstrip("\n"), flush=True)

def local(name):
    rel = PurePosixPath(name)
    assert str(rel) == name and not rel.is_absolute() and ".." not in rel.parts
    path = (ROOT / Path(*rel.parts)).resolve()
    assert path.is_relative_to(ROOT) and path.relative_to(ROOT).as_posix() == name
    return path

def exact(path, raw):
    assert not path.is_symlink()
    path.parent.mkdir(parents=True, exist_ok=True)
    if path.exists():
        assert path.is_file() and path.read_bytes() == raw, str(path)
        return
    with path.open("xb") as stream:
        assert stream.write(raw) == len(raw)
        stream.flush()
        os.fsync(stream.fileno())

def commit():
    value = subprocess.check_output(["git", "-C", str(ROOT), "rev-parse", "HEAD"], timeout=30).decode().strip()
    assert len(value) == 40
    if os.environ.get("GITHUB_SHA"):
        assert value == os.environ["GITHUB_SHA"]
    return value

def seed_bytes():
    pieces = []
    rows = set()
    count = 0
    for pin in JOURNALS:
        raw = checked(local(pin["path"]).read_bytes(), pin)
        assert raw.endswith(b"\n")
        records = [read_json(line) for line in raw.splitlines()]
        assert len(records) == pin["records"]
        for item in records:
            validate_positive(item)
            key = encoded(item["row"])
            assert key not in rows
            rows.add(key)
        count += len(records)
        pieces.append(raw)
    result = checked(b"".join(pieces), UNION_PIN)
    assert count == len(rows) == 4077
    return result, rows

def validate_x(x, index):
    assert isinstance(x, list) and len(x) == 7 and x == sorted(set(x))
    assert all(type(p) is int and 0 <= p < 125 for p in x)
    assert BASE <= set(x) and not set(x) & BEFORE
    extras = sorted(set(x) - BASE)
    assert len(extras) == 4 and all(p in RANK for p in extras)
    assert type(index) is int and index == sum(comb(RANK[p], j + 1) for j, p in enumerate(extras))

def validate_positive(item):
    assert item["candidate_only"] is True and item["public_checked"] is True
    assert item["frame_sha256"] == FRAME_SHA256
    validate_x(item["witness_x"], item["witness"])
    row = item["row"]
    assert isinstance(row, list) and len(row) == 3
    o, axis, masks = row
    assert isinstance(o, list) and len(o) == 7 and o == sorted(set(o))
    assert all(type(p) is int and 0 <= p < 125 for p in o)
    assert BEFORE <= set(o) and not set(o) & set(item["witness_x"])
    assert type(axis) is int and axis in range(3)
    assert isinstance(masks, list) and len(masks) == 5
    assert all(type(mask) is int and 0 <= mask < 1 << 25 for mask in masks)

def current_pins():
    for name, pin in TOOL_PINS.items():
        checked(local(name).read_bytes(), pin)
    old_raw = checked(local(PREFLIGHT_PATH).read_bytes(), PREFLIGHT_PIN)
    old = read_json(old_raw)
    assert old["format"] == "SHARED91-RECOVERY-CANDIDATE-PREFLIGHT-V1"
    assert old["candidate_only"] is True and old["complete_source"] is False
    assert old["old_boolean_coverage_equivalent"] is True
    assert old["freshly_rebuilt_candidate_coverage"] == 6555318
    assert old["input_original_rows"] == old["retained_original_rows"] == 17283
    assert old["historical_local_games_replayed"] is False
    assert old["saved_selectors_used_as_proof"] is False and old["runtime_restored"] is True
    assert hashlib.sha256(encoded(old["frame"])).hexdigest() == FRAME_SHA256
    assert old["frame"]["base_x"] == sorted(BASE) and old["frame"]["before_o"] == sorted(BEFORE)
    assert old["frame"]["variables"] == VARIABLES and old["frame"]["degree"] == 4
    assert old["frame"]["total"] == 7160245 and old["frame"]["required"] == 7141138
    assert len(old["inputs"]) == 34
    for name, pin in old["inputs"].items():
        checked(local(name).read_bytes(), pin)
    # Additional package initializers may change imported code. Preserve the
    # already recorded ancestor set; do not add namespace initializers.
    ancestors = {}
    candidate_prefix = str((OLD / "candidate").relative_to(ROOT)) + "/"
    paths = [local(name) for name in old["inputs"]
             if name.startswith(candidate_prefix) and name.endswith(".py")] + [Path(__file__).resolve()]
    for path in paths:
        for parent in path.parents:
            if parent == ROOT:
                break
            if not parent.is_relative_to(ROOT):
                break
            init = parent / "__init__.py"
            name = init.relative_to(ROOT).as_posix()
            if init.exists():
                assert name in old["inputs"], ("Unbound ancestor initializer", name)
                ancestors[name] = meta(checked(init.read_bytes(), old["inputs"][name]))
            else:
                ancestors[name] = None
    raw_seed, seed_rows = seed_bytes()
    baseline_name = next(name for name in old["inputs"] if name.endswith("/pass048/table.json"))
    baseline = read_json(local(baseline_name).read_bytes())
    assert baseline["frame"] == old["frame"]
    assert baseline["candidate_only"] is True and baseline["complete_source"] is False
    originals = {encoded(row) for row in baseline["supports"]}
    assert len(originals) == len(baseline["supports"]) == 17283
    return {
        "format": "SHARED91-CONTINUATION-AUTHORITY-V1", "candidate_only": True, "complete_source": False,
        "operational_cleanup_cases_passed": _CLEANUP_CASES,
        "checkout_commit": commit(), "seed_authority_commit": AUTHORITY_COMMIT,
        "historical_preflight": {"path": PREFLIGHT_PATH, **PREFLIGHT_PIN,
                                "commit": HISTORICAL_PREFLIGHT_COMMIT, "job": HISTORICAL_PREFLIGHT_JOB},
        "historical_preflight_reused": True, "new_full_preflight_executed": False,
        "all_34_current_preflight_input_pins_rechecked": True, "current_inputs": old["inputs"],
        "frozen_candidate_tools": TOOL_PINS, "continuation_driver": meta(Path(__file__).read_bytes()),
        "ancestor_initializer_state": ancestors,
        "frame_sha256": FRAME_SHA256, "journals": JOURNALS, "seed_union": {**meta(raw_seed), "records": 4077},
        "seed_rows_distinct": 4077, "baseline_original_rows": 17283,
        "seed_overlap_with_baseline": len(originals & seed_rows),
        "combined_distinct_original_rows": len(originals | seed_rows),
        "saved_selectors_seeded": False, "old_local_games_replayed": False,
        "profiles": PROFILES, "rounds_per_profile": 6, "kind": "quiet",
        "search_seconds_per_round": 170, "reconstruction_seconds_per_round": 600,
        "worker_timeout_per_round": 900, "supervisor_wall_cap": 5700,
        "queries_per_round": 1024, "options": 128, "growth": 0,
        "local_calls": 500000, "per_query_seconds": 0.75,
        "union_candidate_coverage_claimed": False,
        "completed_source_or_strategy_claim": False,
    }

def authenticated_prepare():
    global _CLEANUP_CASES
    assert _CLEANUP_CASES is None
    _CLEANUP_CASES = termination_preflight()
    assert _CLEANUP_CASES == ["registration", "wait", "inherited_worker_after_leader_exit"]
    for name, pin in TOOL_PINS.items():
        checked(local(name).read_bytes(), pin)
    command = [sys.executable, "-B", "-u", str(OLD / "prepare.py")]
    with managed_process(command, cwd=ROOT) as process:
        result = process.wait(timeout=600)
        assert result == 0, ("Authenticated preparation failed", result)
    return current_pins()

def validate(a):
    report = authenticated_prepare()
    raw = encoded(report)
    exact(a.report.resolve(), raw)
    compressed = gzip.compress(raw, compresslevel=9, mtime=0)
    emit("SHARED91_CONTINUATION_AUTHORITY", report)
    emit("SHARED91_CONTINUATION_AUTHORITY_PIN", meta(raw))
    if a.github_output:
        with a.github_output.open("a", encoding="utf-8") as stream:
            stream.write("authority_sha256=" + meta(raw)["sha256"] + "\n")
            stream.write("authority_gzip_base64=" + base64.b64encode(compressed).decode() + "\n")

def authority_from_environment():
    compressed = base64.b64decode(os.environ["SHARED91_AUTHORITY_GZIP_BASE64"], validate=True)
    assert len(compressed) <= 131072
    raw = gzip.decompress(compressed)
    assert len(raw) <= 262144
    expected = os.environ["SHARED91_AUTHORITY_SHA256"]
    assert len(expected) == 64 and meta(raw)["sha256"] == expected
    value = read_json(raw)
    assert value["format"] == "SHARED91-CONTINUATION-AUTHORITY-V1"
    assert value["checkout_commit"] == commit()
    return raw, value

def owned_run(path, profile):
    path = path.resolve()
    root = (HERE / "actions_runs").resolve()
    assert path.is_relative_to(root) and path != root and path.name == profile
    assert not path.is_symlink()
    return path

def export_journal(destination, name, raw, profile, role):
    compressed = gzip.compress(raw, compresslevel=6, mtime=0)
    exact(destination / (name + ".gz"), compressed)
    pin = {"path": str((destination / (name + ".gz")).relative_to(ROOT)),
           "compressed": meta(compressed), "uncompressed": meta(raw)}
    text = base64.b64encode(compressed).decode()
    chunks = [text[n:n + 16384] for n in range(0, len(text), 16384)]
    emit("SHARED91_CONTINUATION_JOURNAL", {"profile": profile, "role": role,
                                        "candidate_only": True, "complete_source": False,
                                        **pin, "chunks": len(chunks)})
    for index, chunk in enumerate(chunks):
        emit("SHARED91_CONTINUATION_JOURNAL_CHUNK",
             {"profile": profile, "role": role, "index": index, "total": len(chunks),
              "compressed_sha256": pin["compressed"]["sha256"], "base64": chunk})
    return pin

def export_run(run_dir, profile):
    """Always preserve raw journals; complete-line exports are candidate hints."""
    destination = run_dir / "continuation_export"
    destination.mkdir(parents=True, exist_ok=True)
    seed, _ = seed_bytes()
    paths = {"positive": run_dir / "candidate/positive.jsonl",
             "attempts": run_dir / "candidate/attempts.jsonl"}
    previous = destination / "manifest.json"
    if previous.is_file():
        report = read_json(previous.read_bytes())
        assert report["profile"] == profile and report["candidate_only"] is True
        assert report["complete_source"] is False
        if report["seed_installed"]:
            checked(paths["positive"].read_bytes(), report["raw_positive"])
            attempts_now = paths["attempts"].read_bytes() if paths["attempts"].is_file() else b""
            checked(attempts_now, report["raw_attempts"])
            for pin in report["journals"].values():
                checked(local(pin["path"]).read_bytes(), pin["compressed"])
        else:
            assert not paths["positive"].exists()
        emit("SHARED91_CONTINUATION_EXPORT_RECHECKED", {
            "profile": profile, "manifest": meta(previous.read_bytes()),
            "candidate_only": True, "complete_source": False})
        return
    if not paths["positive"].is_file():
        report = {"format": "SHARED91-CONTINUATION-EXPORT-V1", "profile": profile,
                  "candidate_only": True, "complete_source": False,
                  "seed_installed": False, "completed_source_or_strategy_claim": False}
        exact(destination / "manifest.json", encoded(report))
        emit("SHARED91_CONTINUATION_EXPORT", report)
        return
    raw_all = paths["positive"].read_bytes()
    assert raw_all.startswith(seed), "The original seed bytes must remain an exact prefix"
    complete_end = raw_all.rfind(b"\n") + 1
    complete = raw_all[:complete_end]
    fresh = complete[len(seed):]
    all_records = [read_json(line) for line in complete.splitlines()]
    for item in all_records:
        validate_positive(item)
    assert len(all_records) >= 4077
    attempt_raw = paths["attempts"].read_bytes() if paths["attempts"].is_file() else b""
    attempt_end = attempt_raw.rfind(b"\n") + 1
    attempts = attempt_raw[:attempt_end]
    attempt_records = [read_json(line) for line in attempts.splitlines()]
    for item in attempt_records:
        assert item["frame_sha256"] == FRAME_SHA256 and item["result"] in ("UNKNOWN", "POSITIVE")
        validate_x(item["x"], item["index"])
    exact(destination / "positive.raw.jsonl", raw_all)
    exact(destination / "attempts.raw.jsonl", attempt_raw)
    journals = {
        "all_positive": export_journal(destination, "positive.complete.jsonl", complete, profile, "all_saved_originals_including_4077_seed_records"),
        "new_positive": export_journal(destination, "positive.new.jsonl", fresh, profile, "new_originals_after_exact_seed_prefix"),
        "new_attempts": export_journal(destination, "attempts.complete.jsonl", attempts, profile, "new_discovery_attempt_history"),
    }
    for name in ("authority.json", "seed_receipt.json", "run_status.json"):
        path = run_dir / name
        if path.is_file():
            exact(destination / name, path.read_bytes())
    log = run_dir / "bounded.log"
    if log.is_file():
        tail = log.read_bytes()[-262144:]
        exact(destination / "bounded.tail.log", tail)
    report = {
        "format": "SHARED91-CONTINUATION-EXPORT-V1", "profile": profile,
        "candidate_only": True, "complete_source": False, "seed_installed": True,
        "seed_union": {**UNION_PIN, "records": 4077}, "historical_preflight": PREFLIGHT_PIN,
        "historical_preflight_reused": True, "new_full_preflight_executed": False,
        "all_saved_original_records": len(all_records), "new_original_records": len(all_records) - 4077,
        "new_attempt_records": len(attempt_records), "journals": journals,
        "raw_positive": meta(raw_all), "raw_attempts": meta(attempt_raw),
        "partial_positive_tail_bytes": len(raw_all) - complete_end,
        "partial_attempt_tail_bytes": len(attempt_raw) - attempt_end,
        "legacy_export_record_count_includes_seed": True,
        "UNKNOWN_attempts_are_not_losing_certificates": True,
        "saved_selectors_seeded": False, "old_local_games_replayed": False,
        "completed_source_or_strategy_claim": False,
    }
    exact(destination / "manifest.json", encoded(report))
    emit("SHARED91_CONTINUATION_EXPORT", report)

def run(a):
    global _CLEANING
    run_dir = owned_run(a.run_dir, a.profile)
    assert not run_dir.exists(), "Fresh isolated profile output required"
    run_dir.mkdir(parents=True)
    proc = None
    status = {"candidate_only": True, "complete_source": False, "profile": a.profile}
    try:
        authority_raw, authority = authority_from_environment()
        actual = authenticated_prepare()
        assert encoded(actual) == authority_raw, "Changed same-commit authority or current input pins"
        exact(run_dir / "authority.json", authority_raw)
        seed, _ = seed_bytes()
        output = run_dir / "candidate"
        output.mkdir()
        exact(output / "positive.jsonl", seed)
        seed_receipt = {
            "format": "SHARED91-CONTINUATION-SEED-V1", "profile": a.profile,
            "candidate_only": True, "complete_source": False,
            "authority": meta(authority_raw), "seed_union": {**meta(seed), "records": 4077},
            "journal_order": [p["path"] for p in JOURNALS], "journal_pins": JOURNALS,
            "historical_preflight": authority["historical_preflight"],
            "historical_preflight_reused": True, "new_full_preflight_executed": False,
            "saved_selectors_seeded": False, "attempt_history_seeded": False,
            "old_local_games_replayed": False,
            "seeded_original_union_requires_unchanged_worker_reconstruction": True,
            "union_candidate_coverage_claimed_before_reconstruction": False,
        }
        exact(run_dir / "seed_receipt.json", encoded(seed_receipt))
        emit("SHARED91_CONTINUATION_SEED", seed_receipt)
        profile = PROFILES[a.profile]
        command = [sys.executable, "-B", "-u", str(OLD / "run_bounded.py"),
                   "--preflight", str(local(PREFLIGHT_PATH)),
                   "--output", str(output), "--export", str(run_dir / "bounded_export"),
                   "--rounds", "6", "--queries", "1024", "--kind", "quiet",
                   "--seed", str(profile["seed"]), "--axes", *map(str, profile["axes"]),
                   "--preferred", *map(str, profile["preferred"]),
                   "--per-query", "0.75", "--options", "128", "--growth", "0",
                   "--local-calls", "500000"]
        # The frozen supervisor's optional raw-journal stdout is replaced here
        # only by the labelled lossless full/new/attempt exports below.
        emit("SHARED91_CONTINUATION_COMMAND", {"profile": a.profile, "command": command,
                                             "candidate_only": True, "complete_source": False})
        started = time.monotonic()
        deadline = started + 5700
        env = dict(os.environ)
        env.update(PYTHONDONTWRITEBYTECODE="1", PYTHONNOUSERSITE="1", PYTHONHASHSEED="0")
        env.pop("PYTHONOPTIMIZE", None)
        with (run_dir / "bounded.log").open("xb") as stream:
            with managed_process(command, cwd=ROOT, env=env, stdout=stream,
                                 stderr=subprocess.STDOUT) as proc:
                while True:
                    remaining = deadline - time.monotonic()
                    assert remaining > 0, "Bounded supervisor wall cap exhausted"
                    try:
                        code = proc.wait(timeout=min(60, remaining))
                        break
                    except subprocess.TimeoutExpired:
                        emit("SHARED91_CONTINUATION_HEARTBEAT", {
                            "profile": a.profile, "seconds": time.monotonic() - started,
                            "positive_journal_bytes": (output / "positive.jsonl").stat().st_size,
                            "candidate_only": True, "complete_source": False})
            stream.flush()
        status["exitcode"] = code
        status["elapsed_seconds"] = time.monotonic() - started
        assert code == 0, ("Frozen bounded supervisor failed", code)
        assert encoded(current_pins()) == authority_raw
        status["current_pins_restored_and_rechecked"] = True
    except BaseException as error:
        status["error"] = repr(error)
        traceback.print_exc()
        raise
    finally:
        # Every managed group has stopped before this export. Further signals
        # are deferred through the finite journal/manifest write.
        previous = _CLEANING
        _CLEANING = True
        try:
            if proc is not None:
                assert proc.poll() is not None
            exact(run_dir / "run_status.json", encoded(status))
            export_run(run_dir, a.profile)
        finally:
            _CLEANING = previous

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest="action", required=True)
    check = sub.add_parser("validate")
    check.add_argument("--report", type=Path, required=True)
    check.add_argument("--github-output", type=Path)
    for name in ("run", "export"):
        p = sub.add_parser(name)
        p.add_argument("--profile", choices=sorted(PROFILES), required=True)
        p.add_argument("--run-dir", type=Path, required=True)
    args = parser.parse_args()
    handlers = {sig: signal.getsignal(sig) for sig in (signal.SIGTERM, signal.SIGINT)}
    for sig in handlers:
        signal.signal(sig, request_stop)
    try:
        if args.action == "validate":
            validate(args)
        elif args.action == "run":
            run(args)
        else:
            _CLEANING = True
            export_run(owned_run(args.run_dir, args.profile), args.profile)
    finally:
        for sig, handler in handlers.items():
            signal.signal(sig, handler)
