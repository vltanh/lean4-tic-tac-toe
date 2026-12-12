#!/usr/bin/env python3
"""Restore only the authenticated final 64-parent candidate snapshot."""
if not __debug__:
    raise RuntimeError("Assertions required")
import base64
import gzip
import hashlib
import io
import json
import os
from pathlib import Path, PurePosixPath

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p / "ordinary-5x5x5/FiveCube/Board.lean").is_file())
BUNDLE = HERE / "input_bundle.json.gz"
GZIP_PIN = {"bytes": 1073233, "sha256": "f7f16f354858f1b11abfae8e2847690e0227616ad72ca0f557f92a84aa701458"}
JSON_PIN = {"bytes": 7006545, "sha256": "43acc2afdaa05a9b47c39bec06046fb8a67be4fa7a270c7369d6d7dbf3ca2e36"}
OUTPUT = "exploration/recovered_second_frontier001/adversarial/generic_early91_001/recovery_four_books001/runs/shadow17-48962193903-1/candidate"
SNAPSHOT = OUTPUT + "/snapshots/pass006/"
REPORT_PIN = {"bytes": 30560, "sha256": "6c75b3972cf3a2856b2f7a5027c13b05375d1b248ae30e447733364965d8531f"}

def pin(raw):
    return {"bytes": len(raw), "sha256": hashlib.sha256(raw).hexdigest()}

def read(raw):
    def unique(pairs):
        out = dict(pairs)
        assert len(out) == len(pairs), "Duplicate JSON keys"
        return out
    def bad(value):
        raise ValueError(value)
    return json.loads(raw, object_pairs_hook=unique, parse_constant=bad)

def encoded(value):
    return (json.dumps(value, sort_keys=True, separators=(",", ":"), allow_nan=False) + "\n").encode()

def write_new(path, raw):
    assert path.is_relative_to(HERE) and not path.exists()
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("xb") as stream:
        assert stream.write(raw) == len(raw)
        stream.flush()
        os.fsync(stream.fileno())

def main():
    packed = BUNDLE.read_bytes()
    assert pin(packed) == GZIP_PIN
    with gzip.GzipFile(fileobj=io.BytesIO(packed)) as stream:
        raw = stream.read(JSON_PIN["bytes"] + 1)
    assert pin(raw) == JSON_PIN
    bundle = read(raw)
    assert bundle["format"] == "SHARED91-FOUR-BOOK-RECOVERY-EXPORT-V1"
    assert bundle["candidate_only"] is True and bundle["complete_source"] is False
    assert bundle["all_finite_payloads_and_unknowns_preserved"] is True
    assert bundle["output"] == OUTPUT
    files = bundle["files"]
    assert isinstance(files, dict) and len(files) == 419
    decoded = {}
    for name, item in files.items():
        pure = PurePosixPath(name)
        assert isinstance(name, str) and not pure.is_absolute()
        assert str(pure) == name and ".." not in pure.parts and "\\" not in name
        assert name.startswith("exploration/recovered_second_frontier001/")
        assert item["encoding"] == "base64"
        data = base64.b64decode(item["content"], validate=True)
        assert len(data) <= 64 << 20
        assert pin(data) == {k: item[k] for k in ("bytes", "sha256")}
        if name.startswith(SNAPSHOT):
            decoded[name[len(SNAPSHOT):]] = data
    assert len(decoded) == 67
    assert pin(decoded["report.json"]) == REPORT_PIN
    report = read(decoded["report.json"])
    assert report["format"] == "SHARED91-FOUR-BOOK-REPAIR-CANDIDATES-V1"
    assert report["candidate_only"] is True and report["complete_source"] is False
    assert report["selected_indices"] == report["complete_indices"]
    assert len(report["selected_indices"]) == len(set(report["selected_indices"])) == 64
    assert report["unknown"] == {} and report["unknown_children"] == 0
    assert report["distinct_unknown_actual_boards"] == 0 and report["failure"] is None
    names = {"report.json", "catalog.json", "missing.json"}
    names |= {"roots/" + str(i) + ".json" for i in report["selected_indices"]}
    assert set(decoded) == names
    assert pin(decoded["catalog.json"]) == report["catalog"]
    assert pin(decoded["missing.json"]) == report["missing"]
    assert read(decoded["missing.json"]) == []
    for i in report["selected_indices"]:
        assert pin(decoded["roots/" + str(i) + ".json"]) == report["root_files"][str(i)]
    target = HERE / "input"
    assert not target.exists()
    for name, data in sorted(decoded.items()):
        write_new(target / name, data)
    manifest = {
        "format": "SHARED91-EXACT64-COLD-RESTORE-V1",
        "candidate_only": True, "complete_exact_subset": False,
        "whole_main24_complete": False,
        "source_run": 48962193903, "source_job": 150593722824,
        "source_attempt": 1, "source_head": "2b33eb3a1386ec8c8d54a12c21a204c8ab652fd0",
        "bundle_gzip": GZIP_PIN, "bundle_json": JSON_PIN,
        "all_419_member_hashes_checked": True,
        "restored_candidate_json_files": 67,
        "report_sha256": REPORT_PIN["sha256"],
        "source_snapshot": SNAPSHOT.rstrip("/"),
        "restored_inputs": {str((target / name).relative_to(ROOT)): pin(data)
                            for name, data in sorted(decoded.items())},
        "no_candidate_code_restored": True,
        "cold_certificate_replay_required": True}
    write_new(HERE / "results" / "restore.json", encoded(manifest))
    print(json.dumps({"phase": "restored_candidate_input", "files": 67, "parents": 64,
                      "unknown": 0, "complete_exact_subset": False}), flush=True)

if __name__ == "__main__":
    main()
