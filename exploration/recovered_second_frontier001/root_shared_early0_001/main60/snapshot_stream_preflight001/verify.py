"""Full-domain byte/count/RSS/time regression for the private main60 snapshot fix.

The frozen 003 baseline and 004 original-union checks remain prerequisites.
No finder query or source-completion claim is made by this diagnostic.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
from collections import Counter
from contextlib import contextmanager
from pathlib import Path
import argparse
import gc
import hashlib
import importlib.util
import json
import os
import signal
import struct
import sys
import tempfile
import time

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
MAIN = HERE.parent
OLD = MAIN/"remote_candidate004"
HELPER = MAIN/"snapshot_stream001.py"
WORKER = MAIN/"worker_snapshot_v4.py"
PINS = {
    "continuation004": {"path": OLD/"continuation.py", "bytes": 30569,
        "sha256": "628e263ade8a9cbf15a32bba2874b894e3520e890cf8c7b5bc4689ac2cf5688c"},
    "worker_v3": {"path": MAIN/"worker_v3.py", "bytes": 15652,
        "sha256": "f2174c2433c4ea5fdb65d455f9a9ed97c27bc3093be555cf696ae2461fd47f0f"},
    "worker_v4": {"path": WORKER, "bytes": 15781,
        "sha256": "2a51a47dcf6ad725f6dd7c87f1a49ac22c98091dbcc7b8befde6868671c14448"},
    "stream": {"path": HELPER, "bytes": 2918,
        "sha256": "5115e325b58d4fc9c1138954006182ae9fa445e36c71d8b5d075aa84e2fc2917"},
}


def meta(path):
    path = Path(path)
    assert path.is_file() and not path.is_symlink()
    h = hashlib.sha256()
    with path.open("rb") as stream:
        for raw in iter(lambda: stream.read(1 << 20), b""):
            h.update(raw)
    return {"bytes": path.stat().st_size, "sha256": h.hexdigest()}


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    sys.modules[name] = module
    spec.loader.exec_module(module)
    return module


def exact(path, value):
    raw = (json.dumps(value, sort_keys=True, separators=(",", ":"), allow_nan=False)+"\n").encode()
    with path.open("xb") as stream:
        assert stream.write(raw) == len(raw)
        stream.flush()
        os.fsync(stream.fileno())


@contextmanager
def deadline(seconds):
    previous = signal.getsignal(signal.SIGALRM)
    assert signal.getitimer(signal.ITIMER_REAL) == (0.0, 0.0)
    def stop(*_):
        raise TimeoutError("Bounded streaming regression deadline")
    signal.signal(signal.SIGALRM, stop)
    signal.setitimer(signal.ITIMER_REAL, seconds)
    try:
        yield
    finally:
        signal.setitimer(signal.ITIMER_REAL, 0)
        signal.signal(signal.SIGALRM, previous)


def synthetic_checks(helper):
    class Fake:
        def __init__(self, values, flags, next_token=7):
            self.values, self.flags, self.next_token = values, bytes(flags), next_token
        def get(self, index):
            return self.values[index]
    def rss():
        return {"current_rss_kib": 0, "synthetic_callback": True}
    passed = []
    with tempfile.TemporaryDirectory(prefix="snapshot-stream-regression-") as temp:
        folder = Path(temp)
        values = [0, 1, 6, 0, 2] * 14000  # More than four complete chunks.
        flags = [1, 0, 2, 4, 3] * 14000
        obj = Fake(values, flags)
        count, gaps, info = helper.write_selector(folder/"good", obj, 42000, rss,
                                                  excluded_flags=(1, 4))
        assert count == 42000 and gaps == {1: 14000, 4: 14000}
        expected = b"".join(struct.pack("<I", token) for token in values)
        assert (folder/"good").read_bytes() == expected
        assert info["max_buffer_bytes"] == 65536 and len(info["live_chunk_rss_samples"]) >= 2
        passed.append("exact_multichunk_little_endian_bytes_and_flag4")
        bad = (
            ("token_limit", Fake([7], [0]), 1, (1,)),
            ("win_token", Fake([1], [1]), 1, (1,)),
            ("delegated_token", Fake([1], [4]), 1, (1, 4)),
            ("wrong_count", Fake([1], [0]), 0, (1,)),
        )
        for name, obj, expected_count, excluded in bad:
            try:
                helper.write_selector(folder/name, obj, expected_count, rss, excluded_flags=excluded)
            except AssertionError:
                passed.append(name+"_rejected")
            else:
                raise AssertionError(name)
        class Changed(Fake):
            def get(self, index):
                self.next_token = 8
                return super().get(index)
        try:
            helper.write_selector(folder/"changed", Changed([1], [0]), 1, rss)
        except AssertionError:
            passed.append("concurrent_token_change_rejected")
        else:
            raise AssertionError("Changed source accepted")
        def reject_rss():
            raise AssertionError("Synthetic RSS failure")
        try:
            helper.write_selector(folder/"rss", Fake([1], [0]), 1, reject_rss)
        except AssertionError as exc:
            assert str(exc) == "Synthetic RSS failure"
            passed.append("live_chunk_RSS_failure_propagates")
        else:
            raise AssertionError("RSS failure swallowed")
    return passed


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--report", type=Path, required=True)
    args = parser.parse_args()
    report_path = args.report.resolve()
    assert report_path.is_relative_to(HERE) and not report_path.exists()
    report_path.parent.mkdir(parents=True, exist_ok=True)
    for value in PINS.values():
        assert meta(value["path"]) == {k: value[k] for k in ("bytes", "sha256")}
    helper = load("main60_private_snapshot_stream", HELPER)
    old = load("main60_frozen_continuation004_for_snapshot", OLD/"continuation.py")
    assert old.MAIN == MAIN and old.ROOT == ROOT
    old_report = old.checked_union()
    assert old_report["freshly_rebuilt_candidate_coverage"] == 7039343
    assert old_report["retained_originals"] == 27469
    r, marking = old.fresh_candidate_imports()
    rows = old.validate_positive(old.seed_bytes("positive"), r, expected=27639)
    old.validate_attempts(old.seed_bytes("attempts"), r.d, expected=23890)
    inputs = {**old_report["inputs"], **r.inputs(), **marking.native_inputs()}
    for path in (Path(__file__), HELPER, WORKER, OLD/"union_preflight.json"):
        inputs[old.relative(path)] = meta(path)
    old.check_pins(inputs)
    unit = synthetic_checks(helper)
    saved = r.runtime.state()
    output = HERE/"snapshot_equivalence"
    output.mkdir()
    started = time.monotonic()
    with old.lock(old.OUT/"writer.lock"), marking.Coverage() as cover:
        with r.runtime.bounded_runtime():
            with deadline(600):
                retained = cover.reconstruct(rows, fresh=False)
            assert cover.statistics["probes"] == 27639 and len(retained) == 27469
            assert tuple(cover.flags.count(k) for k in range(4)) == old.FLAGS
            reference, covered = cover.copy()  # Frozen native count and all its checks.
            assert covered == 7039343
            expected_gaps = Counter(int(flag) for token, flag in zip(reference, cover.flags) if not token)
            assert dict(expected_gaps) == {0: 117461, 1: 11, 2: 3415, 3: 15}
            if sys.byteorder != "little":
                reference.byteswap()
            raw = memoryview(reference).cast("B")
            try:
                reference_live = r.runtime.collect_and_check()
                with (output/"reference.coverage").open("xb") as stream:
                    assert stream.write(raw) == raw.nbytes == 4*r.d.TOTAL
                    stream.flush()
                    os.fsync(stream.fileno())
            finally:
                raw.release()
            del reference
            rows.clear()
            retained.clear()
            gc.collect()
            before = dict(cover.statistics)
            scan_started = time.monotonic()
            with deadline(90):
                actual, gaps, streaming = helper.write_selector(
                    output/"streamed.coverage", cover, covered, r.runtime.collect_and_check)
            scan_seconds = time.monotonic()-scan_started
            assert scan_seconds <= 60, ("Scalar streaming too slow", scan_seconds)
            assert actual == covered and gaps == expected_gaps
            assert cover.statistics == before, "Read-only stream altered candidate state"
            assert meta(output/"reference.coverage") == meta(output/"streamed.coverage")
            with (output/"reference.coverage").open("rb") as a, (output/"streamed.coverage").open("rb") as b:
                while True:
                    left, right = a.read(1 << 20), b.read(1 << 20)
                    assert left == right
                    if not left:
                        break
            performance = r.runtime.collect_and_check()
    assert r.runtime.state() == saved
    old.checked_union()
    old.check_pins(inputs)
    result = {
        "format": "MAIN60-SNAPSHOT-STREAM-EQUIVALENCE-V1",
        "candidate_only": True, "complete_source": False,
        "old_baseline_and_union_unchanged": True,
        "consumed_originals": 27639, "retained_originals": 27469,
        "covered": covered, "remaining_by_flag": dict(expected_gaps),
        "reference_copy": meta(output/"reference.coverage"),
        "streamed": meta(output/"streamed.coverage"),
        "all_bytes_compared": True, "native_and_admission_code_unchanged": True,
        "synthetic_checks": unit, "stream_scan_seconds": scan_seconds,
        "stream_scan_limit_seconds": 60, "streaming": streaming,
        "reference_live_buffer": reference_live, "performance": performance,
        "seconds": time.monotonic()-started, "runtime_restored": True,
        "finder_queries": 0, "historical_local_games_replayed": False,
        "inputs": inputs,
    }
    exact(report_path, result)
    print("MAIN60_SNAPSHOT_STREAM_PREFLIGHT "+json.dumps(result, sort_keys=True), flush=True)


if __name__ == "__main__":
    main()
