"""Actual endpoint-zero fourth-root dispatcher.

Construction is fail-closed until the main, early100, and literal collision
providers all have complete independently checked source receipts.
"""
if not __debug__:
    raise RuntimeError("Assertions are required.")

from pathlib import Path

from . import proof, main, guard, collision
from .data import Data

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
BOARD, LINES = main.BOARD, main.LINES
BASE = main.BASE
O3 = frozenset({33, 62, 91})
O4 = O3 | {3}
O5 = O4 | {24}
EARLY_BASE = BASE | {100}
EARLY_O = O5 | {104}
won, holes = proof.won, proof.holes


def xy(p):
    return 25 * (p // 5 % 5) + 5 * (p // 25) + p % 5


def transport_certificate(cert, swap):
    if not swap:
        return [cert[0], list(cert[1])]
    axis, masks = cert
    axes = [a for a in range(3) if all(len({proof.v.ORIENTED[a][xy(p)] % 5
             for p in BOARD if proof.v.ORIENTED[axis][p] % 5 == layer}) == 1 for layer in range(5))]
    new_axis, = axes
    out = [0] * 5
    for p in BOARD:
        z = proof.v.ORIENTED[axis][p]
        if masks[z % 5] >> (z // 5) & 1:
            target = proof.v.ORIENTED[new_axis][xy(p)]
            out[target % 5] |= 1 << (target // 5)
    return [new_axis, out]


def physical(child, swap):
    motion = xy if swap else lambda p: p
    x = sorted(motion(p) for p in child["x"])
    o = sorted(motion(p) for p in child["o"])
    q = None if child["reply"] is None else motion(child["reply"])
    kind = child["kind"]
    if kind == "DRAW":
        assert q is None and len(x) == len(o) + 1 and set(x) | set(o) == BOARD
        assert not won(set(x))
        return {"kind": kind, "reply": q, "x": x, "o": o}
    if kind == "OWIN":
        assert won(set(o))
        return {"kind": kind, "reply": q, "x": x, "o": o}
    if kind in ("certificate", "handoff"):
        cert = transport_certificate(child["certificate"], swap)
        return {"kind": "handoff", "reply": q, "x": x, "o": o, "certificate": cert}
    if kind == "permanent":
        groups = [[sorted(motion(p) for p in edge) for edge in group]
                  for group in child["components"]]
        return {"kind": kind, "reply": q, "x": x, "o": o, "components": groups}
    return {"kind": "canonical", "reply": q, "x": x, "o": o,
            "swap": swap, "child": child}


class Family:
    def __init__(self, data=None):
        self.data = Data() if data is None else data
        self.main = main.Family(self.data)
        self.guard_module = guard
        self.early = guard.Family(self.data)
        self.collision_module = collision
        self.collision = collision.Family(self.data)


def provider_result(child, provider):
    if child["kind"] in ("handoff", "certificate", "permanent", "OWIN", "DRAW"):
        return child
    assert provider in ("collision", "early_guard")
    return {"kind": provider, "reply": child["reply"],
            "x": child["x"], "o": child["o"], "child": child}


def start():
    assert not won(BASE) and not won(O4) and main.live_bound(BASE, O4) == 2
    return {"kind": "after_four", "reply": 3, "x": sorted(BASE), "o": sorted(O4)}


def canonical_advance(state, xp, family):
    x, o = frozenset(state["x"]), frozenset(state["o"])
    assert len(x) == len(o) and not x & o and not won(x) and not won(o)
    assert type(xp) is int and xp in BOARD - x - o
    xx = x | {xp}
    assert not won(xx)
    kind = state["kind"]
    if kind == "after_five":
        assert len(x) == 5 and BASE <= x and o == O5
        assert not x & {24, 100} and not holes(x, o)
        hs = holes(xx, o)
        assert len(hs) <= 1
        if hs:
            h, = hs
            assert h in (30, 60, 90) and 100 not in xx and main.live_bound(xx, o | {h}) <= 2
            return {"kind": "first_block", "reply": h, "hole": h,
                    "x": sorted(xx), "o": sorted(o | {h})}
        if xp == 100:
            if 104 in xx:
                assert xx == BASE | {100, 104}
                child = family.collision_module.start(family.collision)
                assert child["x"] == sorted(xx) and child["o"] == sorted(o | {124})
                assert child["reply"] == 124
                return provider_result(child, "collision")
            assert not xx & EARLY_O and EARLY_BASE <= xx
            child = family.guard_module.start(xx)
            assert child["reply"] == 104 and child["x"] == sorted(xx) and child["o"] == sorted(EARLY_O)
            return provider_result(child, "early_guard")
        assert not xx & main.BEFORE and not holes(xx, main.BEFORE)
        return main.start_main(xx)
    if kind == "first_block":
        h = state["hole"]
        assert len(x) == 6 and o == O5 | {h} and main.live_bound(x, o) <= 2
        if xp == 100:
            child = family.guard_module.retimed_seventh(xx, o, family.early)
            assert child["reply"] == 104 and child["x"] == sorted(xx) and child["o"] == sorted(o | {104})
            return provider_result(child, "early_guard")
        child = main.seventh(xx, family.main)
        assert child["reply"] == h and child["o"] == sorted(o | {100})
        return {**child, "reply": 100}
    if kind == "early_guard":
        assert state["child"]["x"] == sorted(x) and state["child"]["o"] == sorted(o)
        child = family.guard_module.advance(state["child"], xp, family.early)
        return provider_result(child, "early_guard")
    if kind == "collision":
        assert state["child"]["x"] == sorted(x) and state["child"]["o"] == sorted(o)
        child = family.collision_module.advance(state["child"], xp, family.collision)
        return provider_result(child, "collision")
    return main.advance_main(state, xp, family.main)


def advance(state, xp, family):
    x, o = frozenset(state["x"]), frozenset(state["o"])
    assert len(x) == len(o) and not x & o and not won(x) and not won(o)
    assert type(xp) is int and xp in BOARD - x - o
    xx = x | {xp}
    assert not won(xx)
    if state["kind"] in ("handoff", "permanent"):
        q, child = family.main.pure_reply(state, xp)
        return main.actual(q, child)
    if state["kind"] == "after_four":
        assert state == start() and not holes(xx, o)
        swap = xp in (24, 100)
        motion = xy if swap else lambda p: p
        canonical_x = frozenset(motion(p) for p in xx)
        assert not canonical_x & {24, 100}
        return physical({"kind": "after_five", "reply": 24,
                         "x": sorted(canonical_x), "o": sorted(O5)}, swap)
    assert state["kind"] == "canonical" and type(state["swap"]) is bool
    swap, child = state["swap"], state["child"]
    motion = xy if swap else lambda p: p
    assert {motion(p) for p in child["x"]} == x and {motion(p) for p in child["o"]} == o
    result = canonical_advance(child, motion(xp), family)
    answer = physical(result, swap)
    assert answer["x"] == sorted(xx) and set(answer["o"]) == o | {answer["reply"]}
    return answer
