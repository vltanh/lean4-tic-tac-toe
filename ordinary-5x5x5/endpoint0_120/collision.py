"""Literal ordinary continuation for the early 100/104 collision."""
if not __debug__:
    raise RuntimeError("Assertions are required.")

from . import proof, domains as d
from .data import Data

X = d.BASE | {100, 104}
O = d.O5 | {124}


class Family:
    def __init__(self, data=None):
        self.data = Data() if data is None else data
        self.book = self.data.literal("collision")
        assert set(self.book) == {"x", "o", "book", "unknown"}
        assert self.book["x"] == sorted(X) and self.book["o"] == sorted(O)
        assert self.book["unknown"] == []
        assert set(map(int, self.book["book"])) == d.BOARD - X - O

    def node(self, path):
        node = self.book
        for xp in path:
            node = node["book"][str(xp)][1]
            assert isinstance(node, dict)
        return node


def start(family):
    assert isinstance(family, Family)
    return {"kind": "literal", "reply": 124, "path": [], "x": sorted(X), "o": sorted(O)}


def advance(state, xp, family):
    assert isinstance(family, Family) and state["kind"] == "literal"
    x, o = frozenset(state["x"]), frozenset(state["o"])
    assert len(x) == len(o) and not x & o and not d.won(x) and not d.won(o)
    assert type(xp) is int and xp in d.BOARD - x - o
    xx = x | {xp}
    assert not d.won(xx)
    book = family.node(state["path"])
    assert book["x"] == sorted(x) and book["o"] == sorted(o)
    q, answer = book["book"][str(xp)]
    assert type(q) is int and q in d.BOARD - xx - o
    oo = o | {q}
    if answer == "OWIN":
        assert d.won(oo)
        return {"kind": "OWIN", "reply": q, "x": sorted(xx), "o": sorted(oo)}
    if isinstance(answer, list):
        assert len(answer) == 2
        return {"kind": "handoff", "reply": q, "x": sorted(xx), "o": sorted(oo), "certificate": answer}
    assert isinstance(answer, dict) and answer["unknown"] == []
    assert answer["x"] == sorted(xx) and answer["o"] == sorted(oo)
    assert len(oo) < 9
    return {"kind": "literal", "reply": q, "path": state["path"] + [xp],
            "x": sorted(xx), "o": sorted(oo)}
