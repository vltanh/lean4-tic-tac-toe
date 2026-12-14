"""Verify the complete {1,32,93,120} conditional O8 family."""
import hashlib
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT.parent))
from support_union.verify import verify


def unique_object(pairs):
    result = dict(pairs)
    assert len(result) == len(pairs), "Duplicate manifest key"
    return result


def main():
    if not __debug__:
        raise RuntimeError("Run Python with assertions enabled")
    expected = {
        "base_x": [1, 32, 93, 120], "base_o": [0, 4, 31, 33, 62, 91, 124],
        "degree": 4, "total": 6672876, "nonwinning": 6672864,
        "winning_exclusions": 12, "supports": 48201, "archive": "table.json.gz",
        "bytes": 518215,
        "sha256": "906858957ae91a2b9b8018b445905e2155e25e739dfada97ea0859d1d1fbc1ff",
    }
    manifest = json.loads((ROOT / "manifest.json").read_text(), object_pairs_hook=unique_object)
    assert manifest == expected
    source = ROOT / manifest["archive"]
    raw = source.read_bytes()
    assert len(raw) == manifest["bytes"]
    assert hashlib.sha256(raw).hexdigest() == manifest["sha256"]
    verify(source, expected={key: manifest[key] for key in
           ("base_x", "base_o", "supports", "nonwinning", "winning_exclusions")})
    print("VERIFIED permanent O8 defense in every nonwinning fixed-32 position.", flush=True)


if __name__ == "__main__":
    main()
