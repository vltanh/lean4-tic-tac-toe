"""Verify the complete fixed-{7,65} and fixed-{7,117} conditional families."""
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
        "base_o": [0, 4, 31, 33, 62, 91, 124], "degree": 4,
        "total": 6672876, "nonwinning": 6672862, "winning_exclusions": 14,
        "families": [
            {"base_x": [7, 65, 93, 120], "archive": "pair_7_65.json.gz",
             "supports": 44288, "bytes": 503020,
             "sha256": "d7c97dbfd105b2f4eaa4dbf91034c3c3009eac014bd31c35bd2f6fecc316d298"},
            {"base_x": [7, 93, 117, 120], "archive": "pair_7_117.json.gz",
             "supports": 39923, "bytes": 450429,
             "sha256": "bdc9e1998641fa77056f968260b07046085664196fd97b16776b747133766e8c"},
        ],
    }
    manifest = json.loads((ROOT / "manifest.json").read_text(), object_pairs_hook=unique_object)
    assert manifest == expected
    for family in manifest["families"]:
        source = ROOT / family["archive"]
        raw = source.read_bytes()
        assert len(raw) == family["bytes"]
        assert hashlib.sha256(raw).hexdigest() == family["sha256"]
        scope = {key: manifest[key] for key in ("base_o", "nonwinning", "winning_exclusions")}
        scope.update({key: family[key] for key in ("base_x", "supports")})
        verify(source, expected=scope)
    print("VERIFIED both complete fixed-seven O8 families; earlier opening remains unproved.", flush=True)


if __name__ == "__main__":
    main()
