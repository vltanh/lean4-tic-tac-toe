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
STREAM_MANIFEST_PIN = {"git_blob":"966d9a1dd1fcb3db9ea60ec7619568a4efd014f1","bytes":9099,"sha256":"992da2aa1fa6d04e53a6643bb117fe93063742c604e6ae0b6fe08a5430b2c558"}
AUTHORITY_COMMIT = "fa8e1b5e0f8b377fcf3c66488dcfad24c9f982ae"
HISTORICAL_PREFLIGHT_COMMIT = "c17c8c6ae76d26d4b8faf058810dad208aca775e"
HISTORICAL_PREFLIGHT_JOB = 150562802772
PREFLIGHT_PATH = "exploration/recovery_checkpoint/progress044/main24_remote_preflight.json"
PREFLIGHT_PIN = {"bytes": 7143, "sha256": "e727ee9b373ad6d45f9e9cb324e35e56c0906616d076648dde250cdf5cf36914",
                 "git_blob": "fa9df7225e114658bd51ee027bef46caa2bd1faf"}
JOURNALS = [
    {"path": "exploration/recovery_checkpoint/progress058/main24_positive_union004.jsonl",
     "bytes": 5109127, "sha256": "8a3954b8df721714caba7b8f48737564272b610b466bde0916420129ce4fc4a3",
     "git_blob": "c6d69bb351f10d852babd7adb399f0d3b73f6533", "records": 16005},
]
UNION_PIN = {"bytes": 5109127, "sha256": "8a3954b8df721714caba7b8f48737564272b610b466bde0916420129ce4fc4a3"}
ATTEMPT_SEED = {
    "path": "exploration/recovery_checkpoint/progress058/main24_attempts_union004.jsonl",
    "bytes": 7978643, "sha256": "a2163b65a007d3b2eed4fc67a172d75c09d2c61a5134ad4251a81a9ec32fd5ec",
    "git_blob": "ef4d6eab18a770558a2ce3dbf32c1ca5d01bbdbe", "records": 19044}
SEED_RECORDS = 16005
ATTEMPT_RECORDS = 19044
TOTAL_WALL_CAP = 6100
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
    "reply90_axis2": {"seed": 90401, "axes": [2, 0, 1],
                     "preferred": [90, 41, 43, 83, 81, 92, 94, 119, 120]},
    "reply92_axis1": {"seed": 92401, "axes": [1, 0, 2],
                     "preferred": [92, 94, 90, 41, 43, 81, 83, 119, 120]},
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
    assert count == len(rows) == 16005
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

def validate_attempt(item):
    assert item["frame_sha256"] == FRAME_SHA256
    assert item["result"] in ("UNKNOWN", "POSITIVE")
    validate_x(item["x"], item["index"])
    q = item["reply"]
    assert type(q) is int and q in set(range(125)) - set(item["x"]) - BEFORE

def attempt_seed_bytes():
    raw = checked(local(ATTEMPT_SEED["path"]).read_bytes(), ATTEMPT_SEED)
    assert raw.endswith(b"\n")
    lines = raw.splitlines()
    assert len(lines) == ATTEMPT_RECORDS
    for line in lines:
        validate_attempt(read_json(line))
    return raw

def file_pin(path):
    h = hashlib.sha256()
    size = 0
    with Path(path).open("rb") as stream:
        for block in iter(lambda: stream.read(1 << 20), b""):
            h.update(block)
            size += len(block)
    return {"bytes": size, "sha256": h.hexdigest()}

def private_stream_inputs(install=False):
    path=HERE/"stream_manifest.json"
    manifest=read_json(checked(path.read_bytes(),STREAM_MANIFEST_PIN))
    assert manifest["format"]=="MAIN24-PRIVATE-SNAPSHOT-STREAM-V1"
    assert manifest["candidate_only"] is True and manifest["complete_source"] is False
    assert manifest["excluded_flags"]==[1,4]
    assert set(manifest["files"])=={
        "worker_snapshot_v4.py","snapshot_stream001.py","stream_preflight.py","run_bounded_stream.py"}
    assert file_pin(OLD/"candidate/worker.py")==manifest["frozen_worker"]
    sources={}
    for name,pin in manifest["files"].items():
        source=HERE/name
        assert source.is_file() and not source.is_symlink()
        checked(source.read_bytes(),pin)
        sources[str(source.relative_to(ROOT))]=file_pin(source)
    generated={}
    for name in ("worker_snapshot_v4.py","snapshot_stream001.py"):
        target=OLD/"candidate"/name
        if install:
            exact(target,(HERE/name).read_bytes())
        assert target.is_file() and not target.is_symlink()
        assert target.read_bytes()==(HERE/name).read_bytes()
        generated[str(target.relative_to(ROOT))]=file_pin(target)
    return {"manifest":{"path":str(path.relative_to(ROOT)),**STREAM_MANIFEST_PIN},
            "sources":sources,"generated":generated,"excluded_flags":[1,4],
            "native_and_actual_admission_unchanged":True,
            "fresh_frame_byte_RSS_runtime_gate_required":True}

def snapshot_observation(output, require_reconstruction=False):
    latest = output / "latest.json"
    if not latest.is_file():
        assert not require_reconstruction, "Fresh reconstruction did not produce a snapshot"
        return {"snapshot_available": False, "candidate_only": True, "complete_source": False}
    raw_latest = latest.read_bytes()
    reference = read_json(raw_latest)
    folder = local(reference["snapshot"])
    assert folder.parent == output / "snapshots"
    manifest_raw = checked((folder / "manifest.json").read_bytes(), reference["manifest"])
    manifest = read_json(manifest_raw)
    assert manifest["candidate_only"] is True and manifest["complete_source"] is False
    assert set(manifest["files"]) == {"table.json", "table.coverage", "classification.bin", "report.json"}
    for name, pin in manifest["files"].items():
        assert file_pin(folder / name) == pin, ("Fresh snapshot file changed", name)
    assert manifest["files"]["table.coverage"]["bytes"] == 4 * 7160245
    assert manifest["files"]["classification.bin"]["bytes"] == 7160245
    table = read_json((folder / "table.json").read_bytes())
    report = read_json((folder / "report.json").read_bytes())
    lease_raw = (output / "inputs.json").read_bytes()
    lease = read_json(lease_raw)
    assert table["candidate_only"] is report["candidate_only"] is True
    assert table["complete_source"] is report["complete_source"] is False
    assert table["saved_selectors_used"] is False
    assert table["frame"] == lease["frame"]
    assert hashlib.sha256(encoded(table["frame"])).hexdigest() == FRAME_SHA256
    assert table["inputs"] == lease["inputs"]
    for name in ("worker_snapshot_v4.py","snapshot_stream001.py"):
        path=OLD/"candidate"/name
        assert table["inputs"].get(str(path.relative_to(ROOT)))==file_pin(path)
    assert table["import_pool_sha256"] == lease["import_pool_sha256"]
    assert report["covered"] == table["covered"] and type(table["covered"]) is int
    assert 6555318 <= table["covered"] <= 7141138
    assert report["retained_originals"] == len(table["supports"])
    assert sum(report["remaining_by_flag"].values()) == 7160245 - table["covered"]
    if require_reconstruction:
        assert report["queries"] == report["positive_queries"] == report["new_originals"] == 0
        assert report["before"] == report["covered"]
        assert report["imports_done"] is True
        assert report["import_cursor"] == report["import_rows"] == table["import_cursor"] == 0
        old = read_json(checked(local(PREFLIGHT_PATH).read_bytes(), PREFLIGHT_PIN))
        baseline_name = next(name for name in old["inputs"] if name.endswith("/pass048/table.json"))
        baseline = read_json(checked(local(baseline_name).read_bytes(), old["inputs"][baseline_name]))
        seed, _ = seed_bytes()
        proposed = {encoded(row) for row in baseline["supports"]}
        proposed.update(encoded(read_json(line)["row"]) for line in seed.splitlines())
        retained = {encoded(row) for row in table["supports"]}
        assert len(retained) == len(table["supports"]) and retained <= proposed
        assert report["statistics"]["probes"] == len(proposed)
        assert report["statistics"]["committed_originals"] == len(retained)
    return {
        "snapshot_available": True, "candidate_only": True, "complete_source": False,
        "latest_reference": reference, "latest_pin": meta(raw_latest),
        "snapshot_manifest": manifest, "snapshot_manifest_pin": meta(manifest_raw),
        "input_lease_pin": meta(lease_raw), "snapshot_report": report,
        "candidate_coverage_from_fresh_original_reconstruction": table["covered"],
        "source_certificate_replay_performed": False, "saved_selectors_seeded": False,
        "zero_query_phase_checked": require_reconstruction}


def current_pins():
    stream_inputs=private_stream_inputs()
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
    raw_attempts = attempt_seed_bytes()
    baseline_name = next(name for name in old["inputs"] if name.endswith("/pass048/table.json"))
    baseline = read_json(local(baseline_name).read_bytes())
    assert baseline["frame"] == old["frame"]
    assert baseline["candidate_only"] is True and baseline["complete_source"] is False
    originals = {encoded(row) for row in baseline["supports"]}
    assert len(originals) == len(baseline["supports"]) == 17283
    return {
        "format": "SHARED91-CONTINUATION004-STREAM001-AUTHORITY-V1", "candidate_only": True, "complete_source": False,
        "operational_cleanup_cases_passed": _CLEANUP_CASES,
        "checkout_commit": commit(), "seed_authority_commit": AUTHORITY_COMMIT,
        "historical_preflight": {"path": PREFLIGHT_PATH, **PREFLIGHT_PIN,
                                "commit": HISTORICAL_PREFLIGHT_COMMIT, "job": HISTORICAL_PREFLIGHT_JOB},
        "historical_preflight_reused": True, "new_full_preflight_executed": False,
        "all_34_current_preflight_input_pins_rechecked": True, "current_inputs": old["inputs"],
        "frozen_candidate_tools": TOOL_PINS, "continuation_driver": meta(Path(__file__).read_bytes()),
        "private_snapshot_stream":stream_inputs,
        "ancestor_initializer_state": ancestors,
        "frame_sha256": FRAME_SHA256, "frame": old["frame"], "journals": JOURNALS,
        "seed_union": {**meta(raw_seed), "records": SEED_RECORDS},
        "attempt_seed": {**ATTEMPT_SEED, "current_content": meta(raw_attempts)},
        "attempt_seed_is_search_order_hint_only": True,
        "source_candidate_run": 48967180181,
        "source_candidate_head": "0c7719faa9c0f5d079e1d9336fa7dc3a09d2ad9e",
        "seed_rows_distinct": 16005, "baseline_original_rows": 17283,
        "seed_overlap_with_baseline": len(originals & seed_rows),
        "combined_distinct_original_rows": len(originals | seed_rows),
        "saved_selectors_seeded": False, "old_local_games_replayed": False,
        "profiles": PROFILES, "rounds_per_profile": 6, "kind": "quiet",
        "search_seconds_per_round": 170, "reconstruction_seconds_per_round": 600,
        "worker_timeout_per_round": 900, "wrapper_wall_cap": TOTAL_WALL_CAP,
        "zero_query_reconstruction_required_before_search": True,
        "reconstruction_phase_timeout": 900,
        "fresh_stream_equivalence_timeout":900,"stream_scan_limit_seconds":60,"rss_limit_mib":240,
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
    private_stream_inputs(install=True)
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
    assert value["format"] == "SHARED91-CONTINUATION004-STREAM001-AUTHORITY-V1"
    assert value["checkout_commit"] == commit()
    return raw, value

def owned_run(path, profile):
    path = path.resolve()
    root = (HERE / "actions_runs").resolve()
    assert path.is_relative_to(root) and path != root and path.name == profile
    assert not path.is_symlink()
    return path

def export_journal(destination, name, raw, profile, role, emit_payload):
    compressed = gzip.compress(raw, compresslevel=6, mtime=0)
    exact(destination / (name + ".gz"), compressed)
    pin = {"path": str((destination / (name + ".gz")).relative_to(ROOT)),
           "compressed": meta(compressed), "uncompressed": meta(raw)}
    if not emit_payload:
        emit("SHARED91_CONTINUATION_ARTIFACT_JOURNAL", {
            "profile": profile, "role": role, "candidate_only": True,
            "complete_source": False, "payload_in_stdout": False, **pin})
        return pin
    text = base64.b64encode(compressed).decode()
    chunks = [text[n:n + 16384] for n in range(0, len(text), 16384)]
    emit("SHARED91_CONTINUATION_JOURNAL", {
        "profile": profile, "role": role, "candidate_only": True, "complete_source": False,
        "payload_in_stdout": True, **pin, "chunks": len(chunks)})
    for index, chunk in enumerate(chunks):
        emit("SHARED91_CONTINUATION_JOURNAL_CHUNK",
             {"profile": profile, "role": role, "index": index, "total": len(chunks),
              "compressed_sha256": pin["compressed"]["sha256"], "base64": chunk})
    return pin

def export_run(run_dir, profile):
    """Stop writers first; emit only new journal suffixes and compact final metadata."""
    destination = run_dir / "continuation_export"
    destination.mkdir(parents=True, exist_ok=True)
    seed, _ = seed_bytes()
    attempt_seed = attempt_seed_bytes()
    paths = {"positive": run_dir / "candidate/positive.jsonl",
             "attempts": run_dir / "candidate/attempts.jsonl"}
    previous = destination / "manifest.json"
    if previous.is_file():
        report = read_json(previous.read_bytes())
        assert report["profile"] == profile and report["candidate_only"] is True
        assert report["complete_source"] is False
        if report["seed_installed"]:
            checked(paths["positive"].read_bytes(), report["raw_positive"])
            checked(paths["attempts"].read_bytes(), report["raw_attempts"])
            for pin in report["journals"].values():
                checked(local(pin["path"]).read_bytes(), pin["compressed"])
            checked(local(report["observation"]["path"]).read_bytes(),
                    report["observation"]["compressed"])
        else:
            assert not paths["positive"].exists()
        emit("SHARED91_CONTINUATION_EXPORT_RECHECKED", {
            "profile": profile, "manifest": meta(previous.read_bytes()),
            "candidate_only": True, "complete_source": False})
        return
    if not paths["positive"].is_file():
        report = {"format": "SHARED91-CONTINUATION004-STREAM001-EXPORT-V1", "profile": profile,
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
    assert len(all_records) >= SEED_RECORDS
    attempt_raw = paths["attempts"].read_bytes()
    assert attempt_raw.startswith(attempt_seed), "Attempt hints must remain an exact prefix"
    attempt_end = attempt_raw.rfind(b"\n") + 1
    attempts = attempt_raw[:attempt_end]
    fresh_attempts = attempts[len(attempt_seed):]
    attempt_records = [read_json(line) for line in attempts.splitlines()]
    for item in attempt_records:
        validate_attempt(item)
    assert len(attempt_records) >= ATTEMPT_RECORDS
    exact(destination / "positive.raw.jsonl", raw_all)
    exact(destination / "attempts.raw.jsonl", attempt_raw)
    journals = {
        "all_positive": export_journal(destination, "positive.complete.jsonl", complete, profile,
            "all_saved_originals_including_16005_seed_records", False),
        "all_attempts": export_journal(destination, "attempts.complete.jsonl", attempts, profile,
            "all_saved_attempts_including_19044_seed_records", False),
        "new_positive": export_journal(destination, "positive.new.jsonl", fresh, profile,
            "new_originals_after_exact_seed_prefix", True),
        "new_attempts": export_journal(destination, "attempts.new.jsonl", fresh_attempts, profile,
            "new_attempts_after_exact_seed_prefix", True),
    }
    copied_metadata = {}
    for name in ("authority.json", "seed_receipt.json", "run_status.json", "reconstruction.json", "stream_preflight.json"):
        path = run_dir / name
        if path.is_file():
            value = path.read_bytes()
            exact(destination / name, value)
            copied_metadata[name] = {"pin": meta(value), "value": read_json(value)}
    log = run_dir / "bounded.log"
    tail_pin = None
    tail = b""
    if log.is_file():
        with log.open("rb") as stream:
            stream.seek(max(0, log.stat().st_size - 65536))
            tail = stream.read()
        exact(destination / "bounded.tail.log", tail)
        tail_pin = meta(tail)
    try:
        observation = snapshot_observation(run_dir / "candidate")
    except Exception as error:
        observation = {"snapshot_available": False, "candidate_only": True,
                       "complete_source": False, "snapshot_error": repr(error)}
    observed = {
        "format": "SHARED91-CONTINUATION004-STREAM001-FINAL-OBSERVATION-V1",
        "profile": profile, "candidate_only": True, "complete_source": False,
        "metadata": copied_metadata, "latest": observation,
        "bounded_tail_log_pin": tail_pin,
        "bounded_tail_log_utf8":tail.decode("utf-8",errors="replace"),
        "full_bounded_log_retained_in_artifact": log.is_file(),
        "coverage_numbers_not_added_between_profiles": True,
        "source_gates_replayed": False}
    observed_raw = encoded(observed)
    exact(destination / "observation.json", observed_raw)
    observation_pin = export_journal(destination, "observation.json", observed_raw, profile,
                                     "final_candidate_observation", True)
    report = {
        "format": "SHARED91-CONTINUATION004-STREAM001-EXPORT-V1", "profile": profile,
        "candidate_only": True, "complete_source": False, "seed_installed": True,
        "seed_union": {**UNION_PIN, "records": SEED_RECORDS},
        "attempt_seed": ATTEMPT_SEED, "historical_preflight": PREFLIGHT_PIN,
        "historical_preflight_reused": True, "new_full_preflight_executed": False,
        "all_saved_original_records": len(all_records),
        "new_original_records": len(all_records) - SEED_RECORDS,
        "all_saved_attempt_records": len(attempt_records),
        "new_attempt_records": len(attempt_records) - ATTEMPT_RECORDS,
        "journals": journals, "observation": observation_pin,
        "raw_positive": meta(raw_all), "raw_attempts": meta(attempt_raw),
        "partial_positive_tail_bytes": len(raw_all) - complete_end,
        "partial_attempt_tail_bytes": len(attempt_raw) - attempt_end,
        "legacy_export_record_count_includes_seed": True,
        "stdout_contains_only_incremental_journals_and_final_observation": True,
        "UNKNOWN_attempts_are_not_losing_certificates": True,
        "attempt_seed_used_only_for_search_order": True,
        "saved_selectors_seeded": False, "old_local_games_replayed": False,
        "completed_source_or_strategy_claim": False}
    exact(destination / "manifest.json", encoded(report))
    emit("SHARED91_CONTINUATION_EXPORT", report)

def wait_managed(process, deadline, run_dir, profile, phase):
    while True:
        remaining = deadline - time.monotonic()
        assert remaining > 0, "Bounded continuation wall cap exhausted"
        try:
            return process.wait(timeout=min(60, remaining))
        except subprocess.TimeoutExpired:
            positive = run_dir / "candidate/positive.jsonl"
            emit("SHARED91_CONTINUATION_HEARTBEAT", {
                "profile": profile, "phase": phase,
                "remaining_wall_seconds": max(0, remaining),
                "positive_journal_bytes": positive.stat().st_size if positive.is_file() else 0,
                "candidate_only": True, "complete_source": False})

def run(a):
    global _CLEANING
    run_dir = owned_run(a.run_dir, a.profile)
    assert not run_dir.exists(), "Fresh isolated profile output required"
    run_dir.mkdir(parents=True)
    started = time.monotonic()
    deadline = started + TOTAL_WALL_CAP
    proc = None
    status = {"candidate_only": True, "complete_source": False, "profile": a.profile}
    try:
        authority_raw, authority = authority_from_environment()
        actual = authenticated_prepare()
        assert encoded(actual) == authority_raw, "Changed same-commit authority or current input pins"
        exact(run_dir / "authority.json", authority_raw)
        seed, _ = seed_bytes()
        attempt_seed = attempt_seed_bytes()
        output = run_dir / "candidate"
        output.mkdir()
        # No prior lease, cursor, snapshot or selector is copied into this fresh directory.
        exact(output / "attempts.jsonl", attempt_seed)
        exact(output / "positive.jsonl", seed)
        seed_receipt = {
            "format": "SHARED91-CONTINUATION004-STREAM001-SEED-V1", "profile": a.profile,
            "candidate_only": True, "complete_source": False,
            "authority": meta(authority_raw), "seed_union": {**meta(seed), "records": SEED_RECORDS},
            "journal_order": [p["path"] for p in JOURNALS], "journal_pins": JOURNALS,
            "attempt_seed": {**ATTEMPT_SEED, "installed_content": meta(attempt_seed)},
            "historical_preflight": authority["historical_preflight"],
            "historical_preflight_reused": True, "new_full_preflight_executed": False,
            "saved_selectors_seeded": False, "attempt_history_seeded": True,
            "attempts_only_affect_search_order": True,
            "old_local_games_replayed": False,
            "seeded_original_union_requires_fresh_private_worker_reconstruction": True,
            "union_candidate_coverage_claimed_before_reconstruction": False}
        exact(run_dir / "seed_receipt.json", encoded(seed_receipt))
        emit("SHARED91_CONTINUATION_SEED", seed_receipt)
        profile = PROFILES[a.profile]
        env = dict(os.environ)
        env.update(PYTHONDONTWRITEBYTECODE="1", PYTHONNOUSERSITE="1", PYTHONHASHSEED="0")
        env.pop("PYTHONOPTIMIZE", None)
        reconstruction = [
            sys.executable, "-B", "-u", str(OLD / "candidate/worker_snapshot_v4.py"),
            "--output", str(output), "--kind", "quiet", "--queries", "0",
            "--seconds", "1", "--reconstruct-seconds", "600",
            "--seed", str(profile["seed"]), "--axes", *map(str, profile["axes"]),
            "--preferred", *map(str, profile["preferred"]),
            "--per-query", "0.75", "--options", "128", "--growth", "0",
            "--local-calls", "500000"]
        command = [
            sys.executable, "-B", "-u", str(HERE / "run_bounded_stream.py"),
            "--private-manifest-sha256",STREAM_MANIFEST_PIN["sha256"],
            "--stream-report",str(run_dir/"stream_preflight.json"),
            "--preflight", str(local(PREFLIGHT_PATH)),
            "--output", str(output), "--export", str(run_dir / "bounded_export"),
            "--rounds", "6", "--queries", "1024", "--kind", "quiet",
            "--seed", str(profile["seed"]), "--axes", *map(str, profile["axes"]),
            "--preferred", *map(str, profile["preferred"]),
            "--per-query", "0.75", "--options", "128", "--growth", "0",
            "--local-calls", "500000"]
        with (run_dir / "bounded.log").open("xb") as stream:
            emit("SHARED91_CONTINUATION_COMMAND", {
                "profile": a.profile, "phase": "zero_query_reconstruction",
                "command": reconstruction, "candidate_only": True, "complete_source": False})
            with managed_process(reconstruction, cwd=ROOT, env=env, stdout=stream,
                                 stderr=subprocess.STDOUT) as proc:
                code = wait_managed(proc, min(deadline, time.monotonic() + 900),
                                    run_dir, a.profile, "zero_query_reconstruction")
            stream.flush()
            assert code == 0, ("Private snapshot reconstruction worker failed", code)
            rebuilt = snapshot_observation(output, require_reconstruction=True)
            assert (output / "positive.jsonl").read_bytes() == seed
            assert (output / "attempts.jsonl").read_bytes() == attempt_seed
            assert encoded(current_pins()) == authority_raw
            exact(run_dir / "reconstruction.json", encoded(rebuilt))
            status["zero_query_reconstruction_checked"] = True
            status["reconstructed_candidate_coverage"] = rebuilt[
                "candidate_coverage_from_fresh_original_reconstruction"]
            emit("SHARED91_CONTINUATION_RECONSTRUCTED", {
                "profile": a.profile, "candidate_only": True, "complete_source": False,
                "covered_candidates": status["reconstructed_candidate_coverage"],
                "remaining_by_flag": rebuilt["snapshot_report"]["remaining_by_flag"],
                "retained_originals": rebuilt["snapshot_report"]["retained_originals"],
                "actual_source_certificate_replay": False})
            stream_gate=[
                sys.executable,"-B","-u",str(HERE/"stream_preflight.py"),
                "--output",str(output),"--report",str(run_dir/"stream_preflight.json"),
                "--manifest-sha256",STREAM_MANIFEST_PIN["sha256"]]
            emit("SHARED91_CONTINUATION_COMMAND",{
                "profile":a.profile,"phase":"fresh_stream_equivalence","command":stream_gate,
                "candidate_only":True,"complete_source":False})
            with managed_process(stream_gate,cwd=ROOT,env=env,stdout=stream,
                                 stderr=subprocess.STDOUT) as proc:
                code=wait_managed(proc,min(deadline,time.monotonic()+900),
                                  run_dir,a.profile,"fresh_stream_equivalence")
            stream.flush()
            assert code==0,("Fresh main24 byte/count/RSS/runtime regression failed",code)
            memory=read_json((run_dir/"stream_preflight.json").read_bytes())
            assert memory["format"]=="MAIN24-SNAPSHOT-STREAM-EQUIVALENCE-V1"
            assert memory["candidate_only"] is True and memory["complete_source"] is False
            assert memory["all_bytes_compared"] is True and memory["runtime_restored"] is True
            assert memory["covered"]==status["reconstructed_candidate_coverage"]
            assert memory["excluded_flags"]==[1,4] and memory["rss_limit_mib"]==240
            assert memory["reference_copy"]==memory["streamed"]==memory["private_worker_snapshot"]
            assert memory["reference_copy"]["bytes"]==28640980
            assert 0<=memory["stream_scan_seconds"]<=memory["stream_scan_limit_seconds"]==60
            assert (output/"positive.jsonl").read_bytes()==seed
            assert (output/"attempts.jsonl").read_bytes()==attempt_seed
            assert encoded(current_pins())==authority_raw
            status["fresh_stream_equivalence_checked"]=True
            status["stream_regression_pin"]=meta((run_dir/"stream_preflight.json").read_bytes())
            emit("SHARED91_CONTINUATION_COMMAND", {
                "profile": a.profile, "phase": "six_bounded_quiet_rounds",
                "command": command, "candidate_only": True, "complete_source": False})
            with managed_process(command, cwd=ROOT, env=env, stdout=stream,
                                 stderr=subprocess.STDOUT) as proc:
                code = wait_managed(proc, deadline, run_dir, a.profile, "six_bounded_quiet_rounds")
            stream.flush()
        status["exitcode"] = code
        status["elapsed_seconds"] = time.monotonic() - started
        assert code == 0, ("Private bounded supervisor failed", code)
        final_observation = snapshot_observation(output)
        assert final_observation["snapshot_available"]
        status["final_candidate_coverage"] = final_observation[
            "candidate_coverage_from_fresh_original_reconstruction"]
        assert status["final_candidate_coverage"] >= status["reconstructed_candidate_coverage"]
        assert encoded(current_pins()) == authority_raw
        status["current_pins_restored_and_rechecked"] = True
    except BaseException as error:
        status["error"] = repr(error)
        traceback.print_exc()
        raise
    finally:
        # Managed groups have stopped before export; further signals are deferred
        # through the finite journal/manifest write, including inherited workers.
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
