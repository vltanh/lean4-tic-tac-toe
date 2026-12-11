"""Restore only exact pinned members from the two immutable search archives."""
if not __debug__:
    raise RuntimeError("Assertions required")
from pathlib import Path
import hashlib
import json
import tarfile

ROOT = Path(__file__).resolve().parents[2]
SPECS = [
    ("exploration/recovery_checkpoint/candidates/learned_packing_release001.tar.gz",
     "exploration/recovery_checkpoint/candidates/learned_packing_release001.manifest.json",
     "1df8eb392cd91c9b6beeb864a4664e2711f64b3187e20f97da6e177c5390fb98"),
    ("exploration/recovered_last4_quiet/checkpoints/partial001/sources.tar.gz",
     "exploration/recovered_last4_quiet/checkpoints/partial001/manifest.json",
     "e5bfdae4bf60a7c7cfa846ea8abbac85c35c1871e98c3bd404f7982d74d6d1e0"),
]
def run():
    for archive, manifest_path, expected in SPECS:
        path = ROOT/archive
        assert hashlib.sha256(path.read_bytes()).hexdigest() == expected
        manifest = json.loads((ROOT/manifest_path).read_text())
        with tarfile.open(path, "r:gz") as source:
            for name, pin in manifest["files"].items():
                destination = (ROOT/name).resolve()
                destination.relative_to(ROOT)
                assert name.startswith("exploration/") and not Path(name).is_absolute()
                member = source.getmember(name)
                assert member.isfile()
                data = source.extractfile(member).read()
                assert len(data) == pin["bytes"]
                assert hashlib.sha256(data).hexdigest() == pin["sha256"]
                destination.parent.mkdir(parents=True, exist_ok=True)
                if destination.exists():
                    assert destination.read_bytes() == data, ("Conflicting restored file", name)
                else:
                    destination.write_bytes(data)
        print(json.dumps({"restored": archive, "members": len(manifest["files"])}), flush=True)
if __name__ == "__main__":
    run()
