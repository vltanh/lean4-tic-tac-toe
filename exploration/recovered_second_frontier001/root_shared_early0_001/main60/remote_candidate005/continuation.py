"""Bounded main60 continuation from authenticated original journals.

The frozen 003 baseline preflight is called unchanged. A separate fresh process
and the frozen 004 27,639-row union is freshly replayed unchanged. A separate
process reconstructs the extended 005 union without a saved selector or querying
the finder. All resulting data remain candidates for the independent cold gate.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
from collections import Counter
from contextlib import contextmanager
from pathlib import Path
import argparse
import ast
import base64
import fcntl
import gc
import gzip
import hashlib
import importlib.util
import io
import json
import os
import signal
import subprocess
import sys
import tarfile
import time

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
MAIN = HERE.parent
OLD = MAIN/"remote_candidate003"
PRIOR = MAIN/"remote_candidate004"
MEMORY = MAIN/"snapshot_stream_preflight001"
MEMORY_DIAGNOSTIC = ROOT/"exploration/recovery_checkpoint/progress060/main60_snapshot_regression_diagnostics.json"
OUT = HERE/"output"
EXPORT = HERE/"export"
FRAME = "960fe8dbe1d9d637abd6f27e9c6e95fef6d6dd7af25a18130d3e410852c05e31"
POSITIVE_COUNT = 28284
ATTEMPT_COUNT = 24733
REQUIRED = 7160234
FLAGS = (7154957, 11, 5223, 54)
MIN_COVERAGE = 7039343
PROFILES = {
    "axis1": {"seed": 669000, "axes": [1, 0, 2]},
    "axis0": {"seed": 679000, "axes": [0, 1, 2]},
}
_DONOR = None
_PRIOR = None

def encoded(value):
    return (json.dumps(value, sort_keys=True, separators=(",", ":"), allow_nan=False)+"\n").encode()

def read(raw):
    def pairs(items):
        obj = dict(items)
        assert len(obj) == len(items), "Duplicate JSON keys"
        return obj
    def bad(value):
        raise ValueError(value)
    return json.loads(raw, object_pairs_hook=pairs, parse_constant=bad)

def raw_meta(raw):
    return {"bytes": len(raw), "sha256": hashlib.sha256(raw).hexdigest()}

def meta(path):
    path = Path(path)
    assert path.is_file() and not path.is_symlink()
    h = hashlib.sha256()
    size = 0
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1 << 20), b""):
            h.update(block)
            size += len(block)
    return {"bytes": size, "sha256": h.hexdigest()}

def relative(path):
    return str(Path(path).resolve().relative_to(ROOT))

def safe(name):
    assert isinstance(name, str) and not Path(name).is_absolute()
    path = ROOT/name
    assert path.resolve().is_relative_to(ROOT) and not path.is_symlink()
    return path

def check_pins(pins):
    assert isinstance(pins, dict) and pins
    for name, pin in pins.items():
        assert meta(safe(name)) == pin, name

def exact(path, raw):
    path = Path(path)
    assert path.resolve().is_relative_to(HERE) and not path.is_symlink()
    path.parent.mkdir(parents=True, exist_ok=True)
    if path.exists():
        assert path.read_bytes() == raw
        return
    with path.open("xb") as stream:
        assert stream.write(raw) == len(raw)
        stream.flush()
        os.fsync(stream.fileno())

def prior():
    global _PRIOR
    path = PRIOR/"continuation.py"
    assert meta(path) == {
        "bytes": 30569, "sha256": "628e263ade8a9cbf15a32bba2874b894e3520e890cf8c7b5bc4689ac2cf5688c"}
    if _PRIOR is None:
        spec = importlib.util.spec_from_file_location("main60_frozen_continuation004", path)
        module = importlib.util.module_from_spec(spec)
        sys.modules[spec.name] = module
        spec.loader.exec_module(module)
        assert module.ROOT == ROOT and module.MAIN == MAIN and module.HERE == PRIOR
        assert (module.POSITIVE_COUNT, module.ATTEMPT_COUNT) == (27639, 23890)
        _PRIOR = module
    return _PRIOR

def authority():
    spec = read((HERE/"seed_manifest.json").read_bytes())
    assert spec["format"] == "MAIN60-CONTINUATION005-SEED-AUTHORITY-V1"
    assert spec["candidate_only"] is True and spec["complete_source"] is False
    assert spec["source_checkpoint"] == "fa8e1b5e0f8b377fcf3c66488dcfad24c9f982ae"
    assert spec["source_run"] == 48969066528
    assert spec["source_head"] == "f42a04b350b452da41f0342fef42ad37f263fcff"
    assert spec["prior_helper"] == relative(OLD/"driver.py")
    assert spec["prior_continuation"] == relative(PRIOR/"continuation.py")
    assert spec["frame_sha256"] == FRAME
    assert spec["prior_strict_preflight"] == {
        "original_records": 15137, "attempt_records": 8854, "candidate_coverage": 6672833}
    assert spec["prior_strict_union"] == {
        "original_records": 27639, "attempt_records": 23890,
        "retained_originals": 27469, "candidate_coverage": 7039343}
    assert spec["positive_union"]["records"] == POSITIVE_COUNT
    assert spec["attempt_union"]["records"] == ATTEMPT_COUNT
    assert len(spec["files"]) == 14
    for name, pin in spec["files"].items():
        raw = safe(name).read_bytes()
        assert raw_meta(raw) == {k: pin[k] for k in ("bytes", "sha256")}, name
        assert hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest() == pin["git_blob"]
        if name.endswith(".py"):
            ast.parse(raw, filename=name)
    base = prior().authority()
    assert spec["base_positive"] == base["positive_union"]
    assert spec["base_attempts"] == base["attempt_union"]
    for key in ("positive_suffixes", "attempt_suffixes"):
        assert len(spec[key]) == 2 and all(name in spec["files"] for name in spec[key])
    return spec

def memory_checked():
    # This is the exact successful 059 operational regression, not a new run.
    # Its generated reports are authenticated from the full diagnostic envelope;
    # executable/data pins must still match the current prepared checkout.
    assert meta(MEMORY_DIAGNOSTIC) == {
        "bytes": 55119, "sha256": "83ef95b56eef64f37e6bef80b88519fbe523506d4ade2ed91378532afe18c9cd"}
    diag = read(MEMORY_DIAGNOSTIC.read_bytes())
    assert diag["format"] == "MAIN60-SNAPSHOT-REGRESSION-DIAGNOSTICS-V1"
    assert diag["candidate_only"] is True and diag["complete_source"] is False
    assert diag["equivalence_report_present"] is True and diag["private_worker_smoke_report_present"] is True
    assert len(diag["files"]) == 6
    archived = {}
    for name, item in diag["files"].items():
        assert item["tail_only"] is False
        raw = item["content"].encode()
        assert raw_meta(raw) == {k: item[k] for k in ("bytes", "sha256")}
        archived[name] = raw
    expected = {
        MEMORY/"verified.json": {
            "bytes": 13649, "sha256": "0e206b79f3575c9dc04c5ffeef9688cdfa40cbc62f7de91caee07865aa7844e6"},
        MEMORY/"worker_smoke_verified.json": {
            "bytes": 1286, "sha256": "0bd9ab6d7f3860ff14c50ab0997dacf2c9719bb764e03f11d4e2abdf1e3320f4"},
    }
    for path, pin in expected.items():
        assert meta(path) == pin and path.read_bytes() == archived[relative(path)]
    checked = read((MEMORY/"verified.json").read_bytes())
    assert checked["format"] == "MAIN60-SNAPSHOT-STREAM-EQUIVALENCE-V1"
    assert checked["candidate_only"] is True and checked["complete_source"] is False
    assert checked["old_baseline_and_union_unchanged"] is True
    assert (checked["consumed_originals"], checked["retained_originals"], checked["covered"]) == (27639,27469,7039343)
    assert checked["all_bytes_compared"] is True and checked["runtime_restored"] is True
    assert checked["finder_queries"] == 0
    assert checked["reference_copy"] == checked["streamed"] == {
        "bytes": 28640980, "sha256": "0ab4d5bc9c0f63f897e4b320a0eff497b18202730b0a07fc56bdde0f25f0b6e3"}
    assert checked["stream_scan_seconds"] <= checked["stream_scan_limit_seconds"] == 60
    assert checked["streaming"]["max_buffer_bytes"] == 65536
    assert len(checked["streaming"]["live_chunk_rss_samples"]) == 8
    assert all(p["current_rss_kib"] <= 240*1024 for p in checked["streaming"]["live_chunk_rss_samples"])
    generated = {relative(OLD/"preflight.json"),relative(PRIOR/"seed_receipt.json"),
                 relative(PRIOR/"union_preflight.json")}
    assert generated <= archived.keys()
    for name, pin in checked["inputs"].items():
        if name in generated:
            assert raw_meta(archived[name]) == pin
        else:
            assert meta(safe(name)) == pin, name
    smoke = read((MEMORY/"worker_smoke_verified.json").read_bytes())
    assert smoke["format"] == "MAIN60-PRIVATE-SNAPSHOT-SMOKE-V1"
    assert smoke["candidate_only"] is True and smoke["complete_source"] is False
    assert smoke["finder_queries"] == smoke["report"]["queries"] == 0
    assert smoke["private_worker_and_helper_pinned"] is True
    assert smoke["report"]["before"] == smoke["report"]["covered"] == 7039343
    assert smoke["report"]["retained_originals"] == 27469
    assert smoke["report"]["current_rss_kib"] <= 240*1024
    return {
        "historical_run": 48973675842, "historical_job": 150630027268,
        "fresh_replay_claim": False, "diagnostic": meta(MEMORY_DIAGNOSTIC),
        "equivalence": expected[MEMORY/"verified.json"],
        "private_worker_smoke": expected[MEMORY/"worker_smoke_verified.json"],
        "generated_reports_authenticated_from_archive": sorted(generated),
        "all_other_inputs_currently_rehashed": True,
    }

def donor():
    global _DONOR
    spec = authority()
    if _DONOR is None:
        path = safe(spec["prior_helper"])
        module_spec = importlib.util.spec_from_file_location("main60_frozen_remote003", path)
        module = importlib.util.module_from_spec(module_spec)
        sys.modules[module_spec.name] = module
        module_spec.loader.exec_module(module)
        assert module.ROOT == ROOT and module.MAIN == MAIN and module.HERE == OLD
        assert (module.EXPECTED_ORIGINALS, module.EXPECTED_ATTEMPTS,
                module.EXPECTED_COVERAGE) == (15137, 8854, 6672833)
        _DONOR = module
    return _DONOR

def own_inputs():
    spec = authority()
    pins = {name: {k: pin[k] for k in ("bytes", "sha256")}
            for name, pin in spec["files"].items()}
    for path in (Path(__file__), HERE/"seed_manifest.json", HERE/"README.md",
                 HERE/"proposal_manifest.json"):
        pins[relative(path)] = meta(path)
    return pins

def seed_bytes(kind):
    assert kind in ("positive", "attempts")
    spec, old = authority(), donor()
    raw = prior().seed_bytes(kind)
    names = spec["positive_suffixes" if kind == "positive" else "attempt_suffixes"]
    parts = [raw, *(safe(name).read_bytes() for name in names)]
    assert all(part.endswith(b"\n") for part in parts)
    raw = b"".join(parts)
    pin = spec["positive_union" if kind == "positive" else "attempt_union"]
    assert raw_meta(raw) == {k: pin[k] for k in ("bytes", "sha256")}
    assert len(raw.splitlines()) == pin["records"]
    return raw

def baseline_checked():
    old = donor()
    old.load_baseline()
    record = read((OLD/"preflight.json").read_bytes())
    assert record["format"] == "MAIN60-ACTIONS-CANDIDATE-PREFLIGHT-V1"
    assert record["candidate_only"] is True and record["complete_source"] is False
    assert record["original_journal_records"] == record["retained_originals"] == 15137
    assert record["attempt_journal_records"] == 8854
    assert record["freshly_rebuilt_candidate_coverage"] == 6672833
    assert {int(k): v for k, v in record["remaining_by_flag"].items()} == old.EXPECTED_REMAINING
    assert record["runtime_restored"] is True and record["saved_selectors_used"] is False
    assert record["historical_local_games_replayed"] is False
    assert {item["kind"] for item in record["fresh_public_admission_smoke"]} == {0, 2, 3}
    check_pins(record["inputs"])
    assert (old.OUT/"positive.jsonl").read_bytes() == old.positive_seed()
    assert (old.OUT/"attempts.jsonl").read_bytes() == old.attempt_seed()
    return record

def fresh_candidate_imports():
    # Each workflow phase is a fresh interpreter. Never reuse a different
    # package's generic module names from a previous reconstruction.
    assert all(name not in sys.modules for name in ("domains", "common", "marking_v2"))
    sys.path.insert(0, str(MAIN))
    import common as r
    import marking_v2 as marking
    assert Path(r.__file__).resolve() == MAIN/"common.py"
    assert Path(r.d.__file__).resolve() == MAIN/"domains.py"
    assert Path(marking.__file__).resolve() == MAIN/"marking_v2.py"
    assert marking.d is r.d and marking.r is r
    assert r.digest(r.encoded(r.d.frame())) == FRAME
    return r, marking

def validate_positive(raw, r, *, expected=None):
    d = r.d
    rows, seen = [], set()
    lines = raw.splitlines()
    if expected is not None:
        assert len(lines) == expected
    for line in lines:
        item = read(line)
        assert item["candidate_only"] is True and item["public_checked"] is True
        assert item["frame_sha256"] == FRAME
        x = d.decode(item["witness"])
        assert item["witness_x"] == sorted(x)
        row = r.normalize(item["row"])
        assert not set(row[0]) & x and not d.won(x)
        q, = set(row[0])-d.BEFORE
        assert q in d.BOARD-x-d.BEFORE
        hs = d.holes(x)
        assert not hs or hs == {q}
        key = r.encoded(row)
        assert key not in seen, "Duplicate original allocation"
        seen.add(key)
        rows.append(row)
    return rows

def validate_attempts(raw, d, *, expected=None):
    lines = raw.splitlines()
    if expected is not None:
        assert len(lines) == expected
    counts = Counter()
    for line in lines:
        item = read(line)
        assert item["frame_sha256"] == FRAME
        x = d.decode(item["index"])
        assert item["x"] == sorted(x)
        assert type(item["reply"]) is int and item["reply"] in d.BOARD-x-d.BEFORE
        assert item["result"] in ("UNKNOWN", "POSITIVE")
        counts[item["result"]] += 1
    return dict(counts)

@contextmanager
def lock(path):
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("a+b") as stream:
        fcntl.flock(stream.fileno(), fcntl.LOCK_EX | fcntl.LOCK_NB)
        try:
            yield
        finally:
            fcntl.flock(stream.fileno(), fcntl.LOCK_UN)

def prepare():
    assert not OUT.exists(), "A fresh output is required"
    assert not prior().OUT.exists(), "Fresh frozen004 union output required"
    donor().prepare()  # Same frozen003 helper owns this phase and its signal handler.

def baseline():
    donor().preflight()  # Unchanged exact 15,137 retained / 6,672,833 coverage gate.
    baseline_checked()

def base_union():
    prior().seed()
    prior().union()
    old = prior().checked_union()
    assert old['freshly_rebuilt_candidate_coverage'] == 7039343 and old['retained_originals'] == 27469
    memory_checked()

def seed():
    old_report = baseline_checked()
    prior_report = prior().checked_union()
    assert prior_report['freshly_rebuilt_candidate_coverage'] == 7039343
    memory_record = memory_checked()
    assert not OUT.exists()
    positive, attempts = seed_bytes("positive"), seed_bytes("attempts")
    OUT.mkdir()
    exact(OUT/"positive.jsonl", positive)
    exact(OUT/"attempts.jsonl", attempts)
    assert not (OUT/"inputs.json").exists() and not (OUT/"latest.json").exists()
    record = {
        "format": "MAIN60-CONTINUATION005-SEED-RECEIPT-V1",
        "candidate_only": True, "complete_source": False,
        "source_authority_checkpoint": authority()["source_checkpoint"],
        "checkout_sha": os.environ.get("GITHUB_SHA"),
        "historical_004_run": 48969066528,
        "prior_004_fresh_union": meta(PRIOR/"union_preflight.json"),
        "memory_regression": memory_record,
        "frame_sha256": FRAME, "old_baseline_preflight": meta(OLD/"preflight.json"),
        "old_baseline_coverage": old_report["freshly_rebuilt_candidate_coverage"],
        "positive": {**raw_meta(positive), "records": POSITIVE_COUNT},
        "attempts": {**raw_meta(attempts), "records": ATTEMPT_COUNT},
        "coverage_of_union_not_yet_computed": True,
        "saved_selectors_used": False, "copied_worker_lease": False,
        "copied_import_cursor": False, "attempts_scheduling_only": True,
        "inputs": own_inputs(),
    }
    exact(HERE/"seed_receipt.json", encoded(record))
    print("MAIN60_CONTINUE005_SEED "+encoded(record).decode().strip(), flush=True)

def union():
    old_report = baseline_checked()
    prior_record = prior().checked_union()
    assert prior_record['freshly_rebuilt_candidate_coverage'] == 7039343
    memory_record = memory_checked()
    seed_record = read((HERE/"seed_receipt.json").read_bytes())
    assert seed_record["positive"] == authority()["positive_union"]
    assert seed_record["attempts"] == authority()["attempt_union"]
    check_pins(seed_record["inputs"])
    assert (OUT/"positive.jsonl").read_bytes() == seed_bytes("positive")
    assert (OUT/"attempts.jsonl").read_bytes() == seed_bytes("attempts")
    assert not (OUT/"inputs.json").exists() and not (OUT/"latest.json").exists()
    r, marking = fresh_candidate_imports()
    rows = validate_positive(seed_bytes("positive"), r, expected=POSITIVE_COUNT)
    outcomes = validate_attempts(seed_bytes("attempts"), r.d, expected=ATTEMPT_COUNT)
    pins = {**old_report["inputs"], **r.inputs(), **marking.native_inputs(), **own_inputs()}
    for path in (OLD/"preflight.json", OLD/"historical_preflight_checked.json", HERE/"seed_receipt.json", PRIOR/"union_preflight.json"):
        pins[relative(path)] = meta(path)
    saved = r.runtime.state()
    with lock(OUT/"writer.lock"), marking.Coverage() as cover:
        with r.runtime.bounded_runtime():
            retained = cover.reconstruct(rows, fresh=False)
            # The complete return and exact probe count bind all original rows;
            # an interrupted reconstruction can never install this report.
            assert cover.statistics["probes"] == POSITIVE_COUNT
            values, covered = cover.copy()
            assert MIN_COVERAGE <= covered <= REQUIRED
            assert 27469 <= len(retained) <= POSITIVE_COUNT
            assert tuple(cover.flags.count(k) for k in range(4)) == FLAGS
            assert {i for i, flag in enumerate(cover.flags) if flag == 1} == set(r.d.WINS)
            remaining = dict(Counter(int(flag) for token, flag in zip(values, cover.flags) if not token))
            assert sum(remaining.values()) == r.d.TOTAL-covered and remaining.get(1) == 11
            samples = []
            for kind in (0, 2, 3):
                index = next(i for i, (token, flag) in enumerate(zip(values, cover.flags)) if token and flag == kind)
                row = retained[values[index]-1]
                x = r.d.decode(index)
                q, = set(row[0])-r.d.BEFORE
                assert q in r.d.BOARD-x-r.d.BEFORE
                hs = r.d.holes(x)
                assert not hs or hs == {q}
                r.check_certificate(x, row[0], row[1:])
                samples.append({"index": index, "kind": kind, "reply": q})
            assert {item["kind"] for item in samples} == {0, 2, 3}
            statistics = dict(cover.statistics)
            flag_pin = raw_meta(cover.flags)
            retained_count = len(retained)
            del values, retained
            rows.clear()
            gc.collect()
            performance = r.runtime.collect_and_check()
    assert r.runtime.state() == saved
    check_pins(pins)
    assert (OUT/"positive.jsonl").read_bytes() == seed_bytes("positive")
    assert (OUT/"attempts.jsonl").read_bytes() == seed_bytes("attempts")
    record = {
        "format": "MAIN60-CONTINUATION005-UNION-PREFLIGHT-V1",
        "candidate_only": True, "complete_source": False, "frame_sha256": FRAME,
        "original_journal_records": POSITIVE_COUNT, "consumed_original_records": POSITIVE_COUNT,
        "attempt_journal_records": ATTEMPT_COUNT, "attempt_outcomes": outcomes,
        "retained_originals": retained_count, "freshly_rebuilt_candidate_coverage": covered,
        "remaining_by_flag": remaining, "classification": flag_pin, "classification_counts": list(FLAGS),
        "finder_queries": 0, "saved_selectors_used": False, "copied_worker_lease": False,
        "historical_local_games_replayed": False, "fresh_public_admission_smoke": samples,
        "baseline_preflight_unchanged": meta(OLD/"preflight.json"),
        "prior_004_fresh_union": meta(PRIOR/"union_preflight.json"),
        "memory_regression": memory_record,
        "seed_receipt": meta(HERE/"seed_receipt.json"), "statistics": statistics,
        "runtime_restored": True, "inputs": pins, "performance": performance,
    }
    exact(HERE/"union_preflight.json", encoded(record))
    print("MAIN60_CONTINUE005_UNION "+encoded(record).decode().strip(), flush=True)

def checked_union():
    baseline_checked()
    base = prior().checked_union()
    assert base['freshly_rebuilt_candidate_coverage'] == 7039343
    memory_record = memory_checked()
    record = read((HERE/"union_preflight.json").read_bytes())
    assert record["format"] == "MAIN60-CONTINUATION005-UNION-PREFLIGHT-V1"
    assert record["candidate_only"] is True and record["complete_source"] is False
    assert record["frame_sha256"] == FRAME
    assert record["original_journal_records"] == record["consumed_original_records"] == POSITIVE_COUNT
    assert record["attempt_journal_records"] == ATTEMPT_COUNT and record["finder_queries"] == 0
    assert record["classification_counts"] == list(FLAGS)
    assert record["runtime_restored"] is True and record["saved_selectors_used"] is False
    assert record["historical_local_games_replayed"] is False
    assert MIN_COVERAGE <= record["freshly_rebuilt_candidate_coverage"] <= REQUIRED
    assert meta(OLD/"preflight.json") == record["baseline_preflight_unchanged"]
    assert meta(HERE/"seed_receipt.json") == record["seed_receipt"]
    assert meta(PRIOR/"union_preflight.json") == record["prior_004_fresh_union"]
    assert record["memory_regression"] == memory_record
    check_pins(record["inputs"])
    for kind in ("positive", "attempts"):
        assert (OUT/(kind+".jsonl")).read_bytes().startswith(seed_bytes(kind))
    return record

def latest():
    ref = read((OUT/"latest.json").read_bytes())
    folder = safe(ref["snapshot"]).resolve()
    assert folder.parent == OUT/"snapshots" and not folder.is_symlink()
    assert meta(folder/"manifest.json") == ref["manifest"]
    manifest = read((folder/"manifest.json").read_bytes())
    assert manifest["candidate_only"] is True and manifest["complete_source"] is False
    assert set(manifest["files"]) == {"table.json", "table.coverage", "classification.bin", "report.json"}
    for name, pin in manifest["files"].items():
        assert meta(folder/name) == pin
    report = read((folder/"report.json").read_bytes())
    table = read((folder/"table.json").read_bytes())
    lease = read((OUT/"inputs.json").read_bytes())
    assert lease["format"] == "SHARED-EARLY0-MAIN60-DISCOVERY-INPUTS-V1"
    assert raw_meta(encoded(table["frame"]))["sha256"] == FRAME
    assert table["frame"] == lease["frame"] and table["inputs"] == lease["inputs"]
    assert table["import_pool_sha256"] == lease["import_pool_sha256"]
    assert table["candidate_only"] is True and table["complete_source"] is False
    assert table["saved_selectors_used"] is False
    assert report["candidate_only"] is True and report["complete_source"] is False
    assert table["covered"] == report["covered"] and len(table["supports"]) == report["retained_originals"]
    assert MIN_COVERAGE <= report["covered"] <= REQUIRED
    check_pins(lease["inputs"])
    for path in (MAIN/"worker_snapshot_v4.py", MAIN/"snapshot_stream001.py"):
        assert lease["inputs"][relative(path)] == meta(path)
    return ref, folder, manifest, report

def run(profile, rounds, budget):
    old = donor()
    assert profile in PROFILES and 1 <= rounds <= 16 and 990 <= budget <= 4200
    config = PROFILES[profile]
    baseline_record = checked_union()
    assert not (HERE/"run_result.json").exists()
    exact(HERE/"run_lease.json", encoded({
        "format": "MAIN60-CONTINUATION005-RUN-LEASE-V1", "candidate_only": True, "complete_source": False,
        "profile": profile, **config, "union_preflight": meta(HERE/"union_preflight.json"),
        "rounds_requested": rounds, "run_budget_seconds": budget, "queries_per_round": 1024,
        "search_seconds_per_round": 170, "reconstruction_seconds_per_round": 600,
        "worker_outer_timeout_seconds": 900, "query_seconds": 1,
        "growth": 8, "options": 256, "local_calls": 300000, "kind": "all",
        "attempts_scheduling_only": True,
        "private_worker": meta(MAIN/"worker_snapshot_v4.py"),
        "snapshot_helper": meta(MAIN/"snapshot_stream001.py"),
        "memory_regression": memory_checked(),
    }))
    logs = HERE/"logs"
    logs.mkdir(exist_ok=True)
    started = time.monotonic()
    passed, budget_stopped, error = 0, False, None
    try:
        with lock(HERE/"run.lock"):
            for number in range(rounds):
                if budget-(time.monotonic()-started) < 990:
                    budget_stopped = True
                    break
                checked_union()
                before = meta(OUT/"latest.json") if (OUT/"latest.json").is_file() else None
                command = [str(v) for v in [
                    sys.executable, "-B", "-u", MAIN/"worker_snapshot_v4.py", "--output", OUT,
                    "--imports", MAIN/"recovered_originals001.json", "--seconds", 170,
                    "--reconstruct-seconds", 600, "--queries", 1024, "--seed", config["seed"]+number,
                    "--per-query", 1, "--growth", 8, "--options", 256, "--local-calls", 300000,
                    "--kind", "all", "--axes", *config["axes"]]]
                with (logs/("round_%02d.log" % (number+1))).open("xb") as stream:
                    with old.managed_process(command, cwd=ROOT, stdout=stream, stderr=subprocess.STDOUT) as proc:
                        code = proc.wait(timeout=900)
                        if code:
                            raise subprocess.CalledProcessError(code, command)
                checked_union()
                assert (OUT/"latest.json").is_file() and meta(OUT/"latest.json") != before
                ref, folder, manifest, report = latest()
                assert report["before"] >= baseline_record["freshly_rebuilt_candidate_coverage"]
                assert report["parameters"]["axes"] == config["axes"]
                assert report["parameters"]["seed"] == config["seed"]+number
                passed = number+1
                print("MAIN60_CONTINUE005_ROUND "+encoded({
                    "candidate_only": True, "complete_source": False,
                    "profile": profile, "round": passed, "elapsed_seconds": time.monotonic()-started,
                    **{k: report[k] for k in ("covered", "remaining_by_flag", "retained_originals",
                                             "queries", "positive_queries", "budget_stopped", "imports_done")},
                }).decode().strip(), flush=True)
                if report["covered"] == REQUIRED:
                    break
    except BaseException as exc:
        error = type(exc).__name__+": "+str(exc)
        raise
    finally:
        previous = old._CLEANING
        old._CLEANING = True
        try:
            # managed_process has killed/reaped its whole group before this lock.
            with lock(OUT/"writer.lock"):
                exact(HERE/"run_result.json", encoded({
                    "format": "MAIN60-CONTINUATION005-RUN-RESULT-V1",
                    "candidate_only": True, "complete_source": False, "profile": profile,
                    "rounds_requested": rounds, "rounds_passed": passed,
                    "budget_stopped": budget_stopped, "error": error,
                    "elapsed_seconds": time.monotonic()-started,
                }))
        finally:
            old._CLEANING = previous

def journal(kind):
    seed_raw = seed_bytes(kind)
    path = OUT/(kind+".jsonl")
    if not path.is_file():
        return seed_raw, b"", b""
    raw = path.read_bytes()
    assert raw.startswith(seed_raw)
    end = raw.rfind(b"\n")+1
    full, partial = raw[:end], raw[end:]
    assert len(partial) <= 65536
    for line in full.splitlines():
        item = read(line)
        assert item["frame_sha256"] == FRAME
        if kind == "positive":
            assert item["candidate_only"] is True and item["public_checked"] is True
        else:
            assert item["result"] in ("UNKNOWN", "POSITIVE")
    return seed_raw, full, partial

def print_export(manifest):
    old = donor()
    print("MAIN60_CONTINUE005_EXPORT "+encoded(manifest).decode().strip(), flush=True)
    for kind in ("positive", "attempts"):
        pin = manifest["journals"][kind]
        path = EXPORT/("new_"+kind+".jsonl.gz")
        assert meta(path) == pin["new_compressed"]
        old.emit_base64("BEGIN_MAIN60_CONTINUE005_NEW_"+kind.upper()+"_BASE64",
                       "END_MAIN60_CONTINUE005_NEW_"+kind.upper()+"_BASE64", pin, path.read_bytes())
    path = EXPORT/"observation.json.gz"
    assert meta(path) == manifest["observation"]["compressed"]
    old.emit_base64("BEGIN_MAIN60_CONTINUE005_OBSERVATION_BASE64",
                   "END_MAIN60_CONTINUE005_OBSERVATION_BASE64",
                   manifest["observation"], path.read_bytes())

def export(emit):
    authority()
    EXPORT.mkdir(exist_ok=True)
    installed = EXPORT/"manifest.json"
    if installed.is_file():
        manifest = read(installed.read_bytes())
        check_pins(manifest["files"])
        assert meta(EXPORT/"candidates.tar.gz") == manifest["archive"]
        for kind, pin in manifest["journals"].items():
            assert meta(EXPORT/("full_"+kind+".jsonl.gz")) == pin["full_compressed"]
            assert meta(EXPORT/("new_"+kind+".jsonl.gz")) == pin["new_compressed"]
        assert meta(EXPORT/"observation.json.gz") == manifest["observation"]["compressed"]
        if emit:
            print_export(manifest)
        return
    files = {}
    def add(path):
        path = Path(path)
        if path.is_file() and not path.is_symlink():
            files[relative(path)] = path
    for path in (Path(__file__), HERE/"seed_manifest.json", HERE/"README.md", HERE/"proposal_manifest.json",
                 HERE/"seed_receipt.json", HERE/"union_preflight.json", HERE/"run_lease.json",
                 HERE/"run_result.json", OLD/"driver.py", OLD/"baseline_inputs.json",
                 OLD/"README.md", OLD/"proposal_manifest.json", OLD/"preflight.json",
                 OLD/"historical_preflight_checked.json", PRIOR/"continuation.py", PRIOR/"union_preflight.json",
                 MEMORY/"verified.json", MEMORY/"worker_smoke_verified.json", MEMORY_DIAGNOSTIC,
                 MAIN/"worker_snapshot_v4.py", MAIN/"snapshot_stream001.py", OUT/"inputs.json",
                 OUT/"positive.jsonl", OUT/"attempts.jsonl", OUT/"latest.json"):
        add(path)
    if (HERE/"logs").is_dir():
        for path in sorted((HERE/"logs").glob("round_*.log")):
            add(path)
    report, snapshot_problem = None, None
    if (OUT/"latest.json").is_file():
        try:
            ref, folder, snapshot, report = latest()
            for name in snapshot["files"]:
                add(folder/name)
            add(folder/"manifest.json")
        except Exception as exc:
            snapshot_problem = type(exc).__name__+": "+str(exc)
    journals = {}
    for kind in ("positive", "attempts"):
        seed_raw, full, partial = journal(kind)
        suffix = full[len(seed_raw):] if full else b""
        full_gz, new_gz = gzip.compress(full, mtime=0), gzip.compress(suffix, mtime=0)
        exact(EXPORT/("full_"+kind+".jsonl.gz"), full_gz)
        exact(EXPORT/("new_"+kind+".jsonl.gz"), new_gz)
        journals[kind] = {
            "format": "MAIN60-CONTINUATION005-JOURNAL-SUFFIX-V1",
            "candidate_only": True, "complete_source": False, "kind": kind, "frame_sha256": FRAME,
            "seed": {**raw_meta(seed_raw), "records": len(seed_raw.splitlines())},
            "full": {**raw_meta(full), "records": len(full.splitlines())},
            "new": {**raw_meta(suffix), "records": len(suffix.splitlines())},
            "full_compressed": raw_meta(full_gz), "new_compressed": raw_meta(new_gz),
            "partial_final_bytes": len(partial),
            "partial_final_base64": base64.b64encode(partial).decode(),
            "scope": "Original candidates only" if kind == "positive" else "Scheduling history only",
        }
    metadata = {}
    for name in ("seed_receipt.json", "union_preflight.json", "run_lease.json", "run_result.json"):
        path = HERE/name
        if path.is_file():
            metadata[name] = read(path.read_bytes())
    recent_log = None
    log_paths = sorted((HERE/"logs").glob("round_*.log")) if (HERE/"logs").is_dir() else []
    if log_paths:
        path = log_paths[-1]
        pin = meta(path)
        with path.open("rb") as stream:
            stream.seek(max(0, pin["bytes"]-65536))
            tail = stream.read(65536)
        recent_log = {"path": relative(path), **pin,
                      "tail_only": pin["bytes"] > len(tail),
                      "tail_utf8": tail.decode("utf-8", errors="replace")}
    observation = {
        "format": "MAIN60-CONTINUATION005-OBSERVATION-V1",
        "candidate_only": True, "complete_source": False, "frame_sha256": FRAME,
        "source_checkpoint": authority()["source_checkpoint"], "metadata": metadata,
        "latest_report": report, "latest_snapshot_validated": report is not None,
        "latest_worker_log": recent_log,
        "snapshot_problem": snapshot_problem,
        "journals": journals, "coverage_of_union_from_fresh_preflight_only": True,
    }
    observation_raw = encoded(observation)
    assert len(observation_raw) <= 1 << 20
    observation_gz = gzip.compress(observation_raw, mtime=0)
    exact(EXPORT/"observation.json", observation_raw)
    exact(EXPORT/"observation.json.gz", observation_gz)
    archive = EXPORT/"candidates.tar.gz"
    pins = {}
    with archive.open("xb") as raw:
        with gzip.GzipFile(filename="", mode="wb", fileobj=raw, mtime=0, compresslevel=6) as zipped:
            with tarfile.open(fileobj=zipped, mode="w|") as tar:
                for name, path in sorted(files.items()):
                    content = path.read_bytes()
                    pins[name] = raw_meta(content)
                    entry = tarfile.TarInfo(name)
                    entry.size, entry.mode, entry.mtime = len(content), 0o644, 0
                    tar.addfile(entry, io.BytesIO(content))
    manifest = {
        "format": "MAIN60-CONTINUATION005-EXPORT-V1",
        "candidate_only": True, "complete_source": False,
        "source_checkpoint": authority()["source_checkpoint"],
        "files": pins, "archive": meta(archive), "journals": journals,
        "observation": {"format": observation["format"], "candidate_only": True,
                        "complete_source": False, "compressed": raw_meta(observation_gz),
                        "uncompressed": raw_meta(observation_raw)},
    }
    exact(installed, encoded(manifest))
    if emit:
        print_export(manifest)

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("mode", choices=("termination-preflight", "prepare", "baseline",
                                        "base-union", "seed", "union", "run", "export"))
    parser.add_argument("--profile", choices=tuple(PROFILES), default="axis1")
    parser.add_argument("--rounds", type=int, default=16)
    parser.add_argument("--budget-seconds", type=int, default=4200)
    parser.add_argument("--emit", action="store_true")
    args = parser.parse_args()
    old = donor()
    if args.mode == "termination-preflight":
        old.termination_preflight()
        return
    handlers = {sig: signal.getsignal(sig) for sig in (signal.SIGTERM, signal.SIGINT)}
    for sig in handlers:
        signal.signal(sig, old.request_stop)
    try:
        if args.mode == "prepare":
            prepare()
        elif args.mode == "baseline":
            baseline()
        elif args.mode == "base-union":
            base_union()
        elif args.mode == "seed":
            seed()
        elif args.mode == "union":
            union()
        elif args.mode == "run":
            run(args.profile, args.rounds, args.budget_seconds)
        else:
            old._CLEANING = True
            if OUT.is_dir():
                with lock(OUT/"writer.lock"):
                    export(args.emit)
            else:
                export(args.emit)
    finally:
        for sig, handler in handlers.items():
            signal.signal(sig, handler)
        old._CLEANING = False
    if old._STOP_REQUEST is not None:
        raise old.Termination("Stopped after cleanup/export")

if __name__ == "__main__":
    main()
