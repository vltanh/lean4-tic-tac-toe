"""Actual h20/XY guard after X6; proof is supplied by verify.py."""
if not __debug__:
    raise RuntimeError("Assertions required")

import hashlib
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
CASE = ROOT / "ordinary-5x5x5"
sys.path[:0] = [str(CASE), str(CASE / "strategy_extensions")]
from three_round import verify as v
import threat_closure_replay as replay

BOARD = frozenset(range(125))
BASE = frozenset({1, 45, 70, 95, 120, 124})
BEFORE = frozenset({0, 20, 33, 62, 91})
AFTER = BEFORE | {4}


def xy(p):
    return 25 * (p // 5 % 5) + 5 * (p // 25) + p % 5


def transform_certificate(cert, swap):
    axis, masks = cert
    if not swap:
        return [axis, list(masks)]
    target_axis, = [a for a in range(3) if all(len({v.ORIENTED[a][xy(p)] % 5
                    for p in BOARD if v.ORIENTED[axis][p] % 5 == z}) == 1 for z in range(5))]
    out = [0] * 5
    for p in BOARD:
        z = v.ORIENTED[axis][p]
        if masks[z % 5] >> (z // 5) & 1:
            q = v.ORIENTED[target_axis][xy(p)]
            out[q % 5] |= 1 << (q // 5)
    return [target_axis, out]


def read_json(path):
    raw = path.read_bytes()
    assert len(raw) <= 1 << 20
    return json.loads(raw, object_pairs_hook=v.unique_object,
                      parse_constant=lambda token: (_ for _ in ()).throw(ValueError(token)))


class Family:
    def __init__(self):
        manifest = read_json(HERE / "manifest.json")
        assert manifest["format"] == "NORMAL-FIRST-FIFTH-H20-V1"
        assert manifest["x6"] == sorted(BASE) and manifest["before_o5"] == sorted(BEFORE)
        assert manifest["reply6"] == 4 and manifest["maximum_round"] == 7
        raw = (HERE / "guard4.json").read_bytes()
        assert len(raw) == manifest["book"]["bytes"]
        assert hashlib.sha256(raw).hexdigest() == manifest["book"]["sha256"]
        self.book = read_json(HERE / "guard4.json")
        assert set(self.book) == {"x", "o", "book", "unknown"}
        assert self.book["x"] == sorted(BASE) and self.book["o"] == sorted(AFTER)
        assert self.book["unknown"] == []
        assert set(map(int, self.book["book"])) == BOARD - BASE - AFTER


def start(x6):
    x = frozenset(x6)
    if x == BASE:
        swap = False
    else:
        assert x == {xy(p) for p in BASE}
        swap = True
    motion = xy if swap else lambda p: p
    before = {motion(p) for p in BEFORE}
    assert len(x) == 6 and len(before) == 5 and not x & before
    assert 4 in BOARD - x - before and not v.won(x)
    return {"kind": "seventh", "reply": 4, "x": sorted(x),
            "o": sorted(before | {4}), "swap": swap}


def advance(state, xp, family):
    x, o = frozenset(state["x"]), frozenset(state["o"])
    assert len(x) == len(o) and not x & o and not v.won(x) and not v.won(o)
    assert type(xp) is int and xp in BOARD - x - o
    xx = x | {xp}
    assert not v.won(xx)
    if state["kind"] == "permanent":
        q, child = replay.policy_reply(state, xp)
        assert child["x"] == sorted(xx)
        if q is None:
            assert child["kind"] == "DRAW" and xx | o == BOARD and child["o"] == sorted(o)
            return {**child, "reply": None}
        assert q in BOARD - xx - o and child["o"] == sorted(o | {q})
        if v.won(o | {q}):
            return {"kind": "OWIN", "reply": q, "x": sorted(xx), "o": sorted(o | {q})}
        return {**child, "reply": q}
    assert state == start(x)
    motion = xy if state["swap"] else lambda p: p
    q0, cert0 = family.book["book"][str(motion(xp))]
    assert isinstance(cert0, list) and len(cert0) == 2
    q = motion(q0)
    assert q in BOARD - xx - o
    final = o | {q}
    if v.won(final):
        return {"kind": "OWIN", "reply": q, "x": sorted(xx), "o": sorted(final)}
    cert = transform_certificate(cert0, state["swap"])
    v.check_cert(set(xx), set(final), cert)
    child = replay.policy_from_certificate(xx, final, cert)
    assert child["kind"] == "permanent" and child["x"] == sorted(xx)
    assert child["o"] == sorted(final)
    return {**child, "reply": q}
