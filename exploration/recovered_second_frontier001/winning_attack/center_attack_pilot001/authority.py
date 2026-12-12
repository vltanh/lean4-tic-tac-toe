"""Exact code/data authority for the isolated positive-only pilot."""
if not __debug__:
    raise RuntimeError("Assertions required")
import hashlib
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents
            if (p / "TicTacToe").is_dir() and (p / "ordinary-5x5x5").is_dir())
LOCAL = {"authority.py", "verify.py", "search.py", "driver.py", "preflight.py", "geometry.json"}


def metadata(raw):
    return {"bytes": len(raw), "sha256": hashlib.sha256(raw).hexdigest()}


def authority(expected):
    assert isinstance(expected, str) and len(expected) == 64
    manifest_path = HERE / "proposal_manifest.json"
    raw = manifest_path.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == expected, "Wrong authenticated proposal"
    manifest = json.loads(raw)
    assert manifest["format"] == "CENTER-X-POSITIVE-PILOT-PROPOSAL-V1"
    assert set(manifest["files"]) == LOCAL
    pins = {str(manifest_path.relative_to(ROOT)): metadata(raw)}
    for name, pin in manifest["files"].items():
        path = HERE / name
        assert not path.is_symlink()
        data = path.read_bytes()
        assert metadata(data) == {k: pin[k] for k in ("bytes", "sha256")}, name
        pins[str(path.relative_to(ROOT))] = metadata(data)
    assert manifest["source_basis_ref"] == "5279888b1570ea6da9961609257b2dcfebdc423f"
    assert manifest["basis_inputs"]
    for name, pin in manifest["basis_inputs"].items():
        assert name.startswith(("TicTacToe/", "ordinary-5x5x5/"))
        path = (ROOT / name).resolve()
        assert path.is_relative_to(ROOT) and not (ROOT / name).is_symlink()
        data = path.read_bytes()
        assert metadata(data) == {k: pin[k] for k in ("bytes", "sha256")}, name
        pins[name] = metadata(data)
    return manifest, dict(sorted(pins.items()))
