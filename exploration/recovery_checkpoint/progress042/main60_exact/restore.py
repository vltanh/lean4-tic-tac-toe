#!/usr/bin/env python3
"""Restore only historically hash-authenticated code; no source receipt is installed."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import hashlib
import json
import os
from pathlib import Path, PurePosixPath

EXPECTED_BUNDLE = "7660d627f4576519837e837c5320899a6b3781d1461d471789b43eb6c25c3f36"
EXPECTED_MANIFEST = "e7a3fcc5606dd4edb31b07028e14ee9a64638e651cb0ec6465e3482a15f9d320"
DONOR = "exploration/recovered_second_frontier001/winning_attack/shared_early33_001/main/source_proof/"
TARGET = "exploration/recovered_second_frontier001/root_shared_early0_001/main60/source_proof/"
NAMES = ("__init__.py", "domains.py", "finalize.py", "source.py", "source_check.cpp", "verify.py")

def meta(raw):
    return {"bytes": len(raw), "sha256": hashlib.sha256(raw).hexdigest()}

def path_in(root, relative):
    p = PurePosixPath(relative)
    assert not p.is_absolute() and ".." not in p.parts and str(p) == relative
    out = root.joinpath(*p.parts)
    for ancestor in [out, *out.parents]:
        if ancestor == root:
            break
        assert not ancestor.is_symlink(), ("Symlink forbidden", str(ancestor))
    assert out.resolve().is_relative_to(root)
    return out

def parse(raw):
    def unique(pairs):
        value = dict(pairs)
        assert len(value) == len(pairs), "Duplicate JSON keys"
        return value
    return json.loads(raw, object_pairs_hook=unique)

def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--root", type=Path, required=True)
    ap.add_argument("--bundle", type=Path, required=True)
    args = ap.parse_args()
    root = args.root.resolve()
    assert root.is_dir() and (root / "ordinary-5x5x5/FiveCube/Board.lean").is_file()
    raw = args.bundle.read_bytes()
    assert meta(raw) == {"bytes":100258, "sha256":EXPECTED_BUNDLE}
    bundle = parse(raw)
    assert bundle["format"] == "MAIN60-PROOF-EXACT-OFFLINE-RECOVERY-V1"
    assert bundle["complete_source"] is False
    assert bundle["source_payloads_included"] is bundle["source_receipts_included"] is False
    files = bundle["files"]
    expected = {DONOR+n for n in NAMES} | {TARGET+n for n in NAMES}
    expected |= {TARGET+"bootstrap_delta.py", TARGET+"bootstrap001.json"}
    assert set(files) == expected and bundle["file_count"] == len(expected) == 14
    decoded = {}
    for name, item in files.items():
        assert item["encoding"] == "utf-8"
        data = item["content"].encode("utf-8")
        assert meta(data) == {key:item[key] for key in ("bytes","sha256")}, name
        decoded[name] = data
    manifest_raw = decoded[TARGET+"bootstrap001.json"]
    assert meta(manifest_raw) == {"bytes":2666, "sha256":EXPECTED_MANIFEST}
    manifest = parse(manifest_raw)
    assert manifest["complete_source"] is False and manifest["code_only"] is True
    assert set(manifest["files"]) == set(NAMES)
    for name, item in manifest["files"].items():
        assert item["donor"] == DONOR+name
        assert meta(decoded[DONOR+name]) == item["donor_pin"]
        assert meta(decoded[TARGET+name]) == item["pin"]
    assert meta(decoded[TARGET+"bootstrap_delta.py"]) == manifest["bootstrap"]
    for name, data in decoded.items():
        destination = path_in(root, name)
        if destination.exists():
            assert destination.is_file() and destination.read_bytes() == data, ("Existing bytes differ", name)
        if name.endswith(".py"):
            compile(data.decode("utf-8"), name, "exec")
    installed = []
    for name, data in sorted(decoded.items()):
        destination = path_in(root, name)
        if not destination.exists():
            destination.parent.mkdir(parents=True, exist_ok=True)
            with destination.open("xb") as stream:
                assert stream.write(data) == len(data)
                stream.flush()
                os.fsync(stream.fileno())
            installed.append(name)
        assert destination.read_bytes() == data
    print(json.dumps({"format":"MAIN60-EXACT-CODE-RESTORE-V1", "restored_or_identical_files":14,
                      "new_files":installed, "historical_manifest_sha256":EXPECTED_MANIFEST,
                      "native_geometry_replayed":False, "complete_source":False,
                      "source_receipts_installed":False}, sort_keys=True), flush=True)

if __name__ == "__main__":
    main()
