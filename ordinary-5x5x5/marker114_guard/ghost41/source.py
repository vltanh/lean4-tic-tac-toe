"""Exact pure source reader; default construction requires a fresh full receipt."""
if not __debug__:
    raise RuntimeError("Assertions required")

from array import array
import hashlib
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
CASE = ROOT / "ordinary-5x5x5"
sys.path[:0] = [str(CASE), str(CASE / "strategy_extensions")]
from early81_guard import proof

BASE = frozenset((0, 1, 41, 91, 114))
O7 = frozenset((4, 20, 33, 43, 62, 83, 104))
BOARD = frozenset(range(125))
VARIABLES = tuple(sorted(BOARD-BASE-O7))
PAIRS = tuple((VARIABLES[i], VARIABLES[j]) for j in range(1, 113) for i in range(j))
EXCLUDED = (1458, 1666, 5369, 5414, 5913, 5940)


def meta(path):
    raw = path.read_bytes()
    return {"bytes": len(raw), "sha256": hashlib.sha256(raw).hexdigest()}


def read(path):
    def reject(_):
        raise ValueError("Nonfinite JSON")
    raw = path.read_bytes()
    assert len(raw) <= 16 << 20
    return json.loads(raw, object_pairs_hook=proof.v.unique_object, parse_constant=reject)


def proof_inputs():
    paths = [HERE / name for name in ("source.py", "verify.py", "source.json", "source.coverage")]
    paths += [CASE / "early81_guard/proof.py"]
    paths += [CASE / name for name in proof.SHARED]
    return {str(path.relative_to(ROOT)): meta(path) for path in sorted(set(paths))}


def load():
    table = read(HERE / "source.json")
    assert set(table) == {"format", "base_x", "fixed_o", "degree", "variables", "total", "required", "excluded", "supports"}
    assert table["format"] == "RECOVERED-GHOST41-FIBER114-PURE-V1"
    assert table["base_x"] == sorted(BASE) and table["fixed_o"] == sorted(O7)
    assert table["degree"] == 2 and table["variables"] == list(VARIABLES)
    assert table["total"] == 6328 and table["required"] == 6322
    assert table["excluded"] == list(EXCLUDED)
    rows = table["supports"]
    assert isinstance(rows, list) and rows
    for row in rows:
        assert isinstance(row, list) and len(row) == 2
        axis, masks = row
        assert type(axis) is int and axis in range(3)
        assert isinstance(masks, list) and len(masks) == 5
        assert all(type(m) is int and 0 <= m < 1 << 25 for m in masks)
    coverage = array("I")
    coverage.frombytes((HERE / "source.coverage").read_bytes())
    assert coverage.itemsize == 4 and len(coverage) == 6328
    if sys.byteorder != "little":
        coverage.byteswap()
    assert {i for i, token in enumerate(coverage) if not token} == set(EXCLUDED)
    assert set(coverage)-{0} == set(range(1, len(rows)+1))
    return table, coverage


class Family:
    """A fixed-O7 pure certificate, with no ordinary O-win shortcut."""
    def __init__(self):
        report = read(HERE / "verified.json")
        assert report["format"] == "RECOVERED-GHOST41-FIBER114-VERIFIED-V1"
        assert report["complete"] is True and report["source_positions"] == 6322
        assert report["fresh_actual_matchings"] == 6322
        assert report["proof_inputs"] == proof_inputs()
        self.table, self.coverage = load()
        self.rank = {p: i for i, p in enumerate(VARIABLES)}

    def lookup(self, x, o=O7):
        x, o = frozenset(x), frozenset(o)
        assert len(x) == 7 and BASE <= x and o == O7 and not x & o
        pair = sorted(self.rank[p] for p in x-BASE)
        assert len(pair) == 2
        i, j = pair
        token = self.coverage[i + j*(j-1)//2]
        if not token:
            raise ValueError("A current-four state is outside this pure source")
        axis, masks = self.table["supports"][token-1]
        return [axis, list(masks)]
