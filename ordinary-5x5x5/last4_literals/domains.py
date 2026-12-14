"""Exact domains of the five last4 literal source obligations."""
if not __debug__:
    raise RuntimeError("Assertions are required.")
from pathlib import Path
import hashlib
import json

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE = ROOT/"ordinary-5x5x5"
BOARD = frozenset(range(125))
ENTRIES = {
    "both_primary_early93": {
        "x": [
            0,
            1,
            4,
            41,
            83,
            93
        ],
        "before": [
            3,
            20,
            33,
            62,
            104
        ],
        "reply": 91,
        "kind": "book",
        "file": "book_A.json"
    },
    "early104_both_secondary": {
        "x": [
            0,
            1,
            4,
            63,
            104,
            123
        ],
        "before": [
            3,
            20,
            33,
            62,
            93
        ],
        "reply": 124,
        "kind": "book",
        "file": "book_B.json"
    },
    "early93_early100": {
        "x": [
            0,
            1,
            4,
            93,
            100,
            104
        ],
        "before": [
            3,
            20,
            24,
            33,
            62
        ],
        "reply": 91,
        "kind": "book",
        "file": "book_C.json"
    },
    "both_primary_both_secondary": {
        "x": [
            0,
            1,
            4,
            41,
            63,
            83,
            123
        ],
        "before": [
            3,
            20,
            33,
            62,
            93,
            104
        ],
        "reply": 91,
        "kind": "pure",
        "file": "literal_pairs.json"
    },
    "early93_both_secondary": {
        "x": [
            0,
            1,
            4,
            43,
            81,
            93,
            104
        ],
        "before": [
            3,
            20,
            24,
            33,
            62,
            100
        ],
        "reply": 91,
        "kind": "pure",
        "file": "literal_pairs.json"
    }
}
NAMES = tuple(sorted(ENTRIES))
BOOK_NAMES = tuple(name for name in NAMES if ENTRIES[name]["kind"] == "book")
PURE_NAMES = tuple(name for name in NAMES if ENTRIES[name]["kind"] == "pure")
assert len(BOOK_NAMES) == 3 and len(PURE_NAMES) == 2

def cells(raw):
    assert isinstance(raw, (list, tuple, set, frozenset))
    assert all(type(p) is int and p in BOARD for p in raw)
    out = frozenset(raw)
    assert len(out) == len(raw)
    return out

def unique(pairs):
    result = {}
    for key, value in pairs:
        if key in result:
            raise ValueError("Duplicate JSON key")
        result[key] = value
    return result

def reject(value):
    raise ValueError("Nonfinite JSON is not a proof input.")

def read(path):
    path = Path(path)
    assert path.stat().st_size <= 8 << 20
    return json.loads(path.read_text(), object_pairs_hook=unique, parse_constant=reject)

def meta(path):
    path = Path(path)
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1 << 20), b""):
            digest.update(block)
    return {"bytes": path.stat().st_size, "sha256": digest.hexdigest()}

for name, item in ENTRIES.items():
    x, before = cells(item["x"]), cells(item["before"])
    q = item["reply"]
    assert len(x) == len(before)+1 and not x & before
    assert q in BOARD-x-before
    assert len(x) == (6 if item["kind"] == "book" else 7)
