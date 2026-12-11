"""Restore the exact recovery checkpoint after checking every file digest."""
from pathlib import Path, PurePosixPath
import hashlib
import io
import json
import tarfile

ROOT = Path(__file__).resolve().parents[2]
HERE = ROOT / "exploration/recovery_checkpoint"
ARCHIVE_SHA256 = "e54c8186d37371892f706bbca44e8132180e17d6e4ed999fa3b73e953b334a06"
MANIFEST_SHA256 = "e801aea3da0781a7db6ae9cc7d6457705872935308e74be5aac6b20c1cbd85eb"

def digest(raw):
    return hashlib.sha256(raw).hexdigest()

def main():
    manifest_raw = (HERE / "manifest.json").read_bytes()
    archive_raw = (HERE / "sources.tar.gz").read_bytes()
    assert digest(manifest_raw) == MANIFEST_SHA256
    assert digest(archive_raw) == ARCHIVE_SHA256
    manifest = json.loads(manifest_raw)
    assert manifest["format"] == "FIVE-CUBE-RECOVERY-CHECKPOINT-V2"
    assert manifest["empty_board_claimed"] is False
    expected = manifest["files"]
    assert len(expected) == 270
    payloads = {}
    with tarfile.open(fileobj=io.BytesIO(archive_raw), mode="r:gz") as archive:
        for member in archive:
            path = PurePosixPath(member.name)
            assert member.isfile(), ("Nonregular archive member", member.name)
            assert not path.is_absolute() and ".." not in path.parts
            assert path.parts[0] in ("exploration", "ordinary-5x5x5")
            assert str(path) == member.name and member.name in expected
            assert member.name not in payloads
            source = archive.extractfile(member)
            assert source is not None
            raw = source.read()
            assert {"bytes": len(raw), "sha256": digest(raw)} == expected[member.name]
            payloads[member.name] = raw
    assert set(payloads) == set(expected)
    for name, raw in payloads.items():
        target = ROOT / name
        assert target.resolve().is_relative_to(ROOT)
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(raw)
    for name, pin in expected.items():
        raw = (ROOT / name).read_bytes()
        assert {"bytes": len(raw), "sha256": digest(raw)} == pin
    print(json.dumps({"restored_files": len(payloads), "archive_sha256": ARCHIVE_SHA256,
                      "all_pins_checked": True, "empty_board_claimed": False}), flush=True)

if __name__ == "__main__":
    main()
