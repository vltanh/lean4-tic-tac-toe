"""Verify the complete {59,93,107,120} conditional O8 family."""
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
        "base_x": [59, 93, 107, 120], "base_o": [0, 4, 31, 33, 62, 91, 124],
        "degree": 4, "total": 6672876, "nonwinning": 6672862,
        "winning_exclusions": 14, "supports": 44681, "archive": "table.json.gz",
        "bytes": 533370,
        "sha256": "a72f035ee291b35af2814eb2d690ae194722e1e504fd75dc4c2812fbb23eb796",
    }
    manifest = json.loads((ROOT / "manifest.json").read_text(), object_pairs_hook=unique_object)
    assert manifest == expected
    source = ROOT / manifest["archive"]
    raw = source.read_bytes()
    assert len(raw) == manifest["bytes"]
    assert hashlib.sha256(raw).hexdigest() == manifest["sha256"]
    verify(source, expected={key: manifest[key] for key in
           ("base_x", "base_o", "supports", "nonwinning", "winning_exclusions")})
    print("VERIFIED permanent O8 defense in every nonwinning diverse-family position.", flush=True)


if __name__ == "__main__":
    main()
