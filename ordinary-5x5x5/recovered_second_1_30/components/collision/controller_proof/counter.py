"""Finite-depth two-endpoint counter adapter.

This is a consumer of completed pure LocalBook contracts, not a source proof.
It follows FiveCube.CounterDefense.two_endpoint_nonloss_of_books. In particular,
an unequal preview may retain a finite child book rather than a flat policy.
"""
if not __debug__:
    raise RuntimeError("Assertions required.")

from copy import deepcopy
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE = ROOT/"ordinary-5x5x5"
sys.path[:0] = [str(CASE), str(CASE/"strategy_extensions")]
from early81_guard import proof

BOARD = frozenset(range(125))
LINES = tuple(map(frozenset, proof.v.LINES))


def cells(raw):
    assert isinstance(raw, (list, tuple, set, frozenset))
    return frozenset(proof.v.cells(list(raw)))


def holes(x, o):
    return {next(iter(line-x)) for line in LINES if not line & o and len(line & x) == 4}


def policy_shape(policy):
    assert isinstance(policy, dict) and policy["mode"] != "OWIN"
    x, o = cells(policy["x"]), cells(policy["o"])
    assert not x & o and not proof.v.won(x)
    assert type(policy["remaining"]) is int and 0 <= policy["remaining"] <= 62-len(o)
    if policy["mode"] == "DRAW":
        assert policy["remaining"] == 0 and x | o == BOARD
        assert len(x) == 63 and len(o) == 62
    else:
        assert len(x) == len(o)
        if policy["mode"] == "pure":
            assert policy["remaining"] == 0
        else:
            assert policy["remaining"] > 0
    return x, o


class Counter:
    """The stepper must be the exact API of already verified LocalBooks.

    No constructor flag converts an incomplete source into a completed one.
    The enclosing opening Family is responsible for checking every receipt.
    """

    def __init__(self, stepper):
        assert callable(stepper)
        self.stepper = stepper

    def step(self, policy, xp):
        parent = deepcopy(policy)
        x, o = policy_shape(parent)
        assert parent["mode"] != "DRAW" and type(xp) is int and xp in BOARD-x-o
        xx = x | {xp}
        assert not proof.v.won(xx)
        q, child = self.stepper(parent, xp)
        cx, co = policy_shape(child)
        assert cx == xx
        if q is None:
            assert child["mode"] == "DRAW" and co == o and xx | o == BOARD
        else:
            assert type(q) is int and q in BOARD-xx-o and co == o | {q}
            assert child["mode"] != "DRAW"
            if parent["remaining"]:
                assert child["remaining"] < parent["remaining"]
            else:
                assert child["mode"] == "pure" and child["remaining"] == 0
        return q, deepcopy(child)

    def adopt(self, q, policy):
        x, o = policy_shape(policy)
        assert policy["mode"] != "DRAW"
        if proof.v.won(o):
            return {"kind": "OWIN", "reply": q, "x": sorted(x), "o": sorted(o)}
        return {"kind": "policy", "reply": q, "x": sorted(x), "o": sorted(o),
                "policy": deepcopy(policy)}

    def dual(self, x, o, a, b, left, right, reply):
        x, o = cells(x), cells(o)
        assert len(x) == len(o) and not x & o and not proof.v.won(x)
        assert type(a) is type(b) is int and a != b and {a, b} <= BOARD-x-o
        assert any({a, b} <= line <= o | {a, b} for line in LINES)
        assert policy_shape(left) == (x | {a}, o | {b})
        assert policy_shape(right) == (x | {b}, o | {a})
        if proof.v.won(o):
            return {"kind": "OWIN", "reply": reply, "x": sorted(x), "o": sorted(o)}
        return {"kind": "dual", "reply": reply, "x": sorted(x), "o": sorted(o),
                "endpoints": [a, b], "left": deepcopy(left), "right": deepcopy(right)}

    def pending(self, x, o, committed, forced, q, child):
        """x has just received X; o is before the actual committed O move."""
        x, o = cells(x), cells(o)
        assert len(x) == len(o)+1 and committed != forced
        assert {committed, forced} <= BOARD-x-o
        oo = o | {committed}
        assert any(forced in line and line <= oo | {forced} for line in LINES)
        # Unequal safe source previews imply this; check it at the actual board.
        assert not proof.v.won(x) and not holes(x, oo)
        cx, co = policy_shape(child)
        assert cx == x | {forced}
        if q is None:
            assert child["mode"] == "DRAW" and co == oo and cx | co == BOARD
        else:
            assert type(q) is int and q in BOARD-cx-oo and co == oo | {q}
            assert child["mode"] != "DRAW"
        if proof.v.won(oo):
            return {"kind": "OWIN", "reply": committed, "x": sorted(x), "o": sorted(oo)}
        return {"kind": "pending", "reply": committed, "x": sorted(x), "o": sorted(oo),
                "forced_x": forced, "saved_reply": q, "child": deepcopy(child)}

    def _advance(self, state, xp):
        x, o = cells(state["x"]), cells(state["o"])
        xx, kind = x | {xp}, state["kind"]
        if kind == "policy":
            assert policy_shape(state["policy"]) == (x, o)
            q, child = self.step(state["policy"], xp)
            if q is None:
                return {"kind": "DRAW", "reply": None, "x": sorted(xx), "o": sorted(o)}
            return self.adopt(q, child)
        if kind == "pending":
            forced, q, child = state["forced_x"], state["saved_reply"], state["child"]
            assert forced in BOARD-x-o
            if xp != forced:
                assert forced in BOARD-xx-o and proof.v.won(o | {forced})
                return {"kind": "OWIN", "reply": forced, "x": sorted(xx), "o": sorted(o | {forced})}
            cx, co = policy_shape(child)
            assert cx == xx
            if q is None:
                assert child["mode"] == "DRAW" and co == o and xx | o == BOARD
                return {"kind": "DRAW", "reply": None, "x": sorted(xx), "o": sorted(o)}
            assert q in BOARD-xx-o and co == o | {q}
            # Keep a book1/dispatch child exactly as returned by the source.
            return self.adopt(q, child)
        assert kind == "dual"
        a, b = state["endpoints"]
        left, right = state["left"], state["right"]
        assert policy_shape(left) == (x | {a}, o | {b})
        assert policy_shape(right) == (x | {b}, o | {a})
        if xp == a:
            return self.adopt(b, left)
        if xp == b:
            return self.adopt(a, right)
        qa, ca = self.step(left, xp)
        qb, cb = self.step(right, xp)
        if qa is None or qb is None:
            assert qa is qb is None and ca["mode"] == cb["mode"] == "DRAW"
            return self.pending(xx, o, b, a, None, ca)
        if qa == qb:
            assert qa in BOARD-xx-o-{a, b}
            result = self.dual(xx, o | {qa}, a, b, ca, cb, qa)
            assert len(BOARD-cells(result["x"])-cells(result["o"])) == len(BOARD-x-o)-2
            return result
        return self.pending(xx, o, b, a, qa, ca)

    def advance(self, state, xp):
        state = deepcopy(state)
        x, o = cells(state["x"]), cells(state["o"])
        assert state["kind"] in ("dual", "pending", "policy")
        assert len(x) == len(o) and not x & o and not proof.v.won(x) and not proof.v.won(o)
        assert type(xp) is int and xp in BOARD-x-o
        xx = x | {xp}
        assert not proof.v.won(xx), "X wins before the next O reply."
        result = self._advance(state, xp)
        assert cells(result["x"]) == xx
        q = result["reply"]
        if q is None:
            assert result["kind"] == "DRAW" and cells(result["o"]) == o
            assert xx | o == BOARD and len(xx) == 63 and len(o) == 62
        else:
            assert type(q) is int and q in BOARD-xx-o and cells(result["o"]) == o | {q}
            assert (result["kind"] == "OWIN") == proof.v.won(o | {q})
        return result
