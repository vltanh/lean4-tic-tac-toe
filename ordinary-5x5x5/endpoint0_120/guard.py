"""Exact early-100 interception adapter; the 100/104 collision is separate."""
if not __debug__:
    raise RuntimeError("Assertions are required.")

from array import array
import hashlib
import json
from math import comb
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
CASE = ROOT / "ordinary-5x5x5"
sys.path[:0] = [str(CASE), str(CASE / "strategy_extensions")]
from three_round import verify as v
from bulk_verify import verify as bulk
import threat_closure_replay as replay
from .data import Data

BOARD = frozenset(range(125))
LINES = tuple(map(frozenset, v.LINES))
BASE = frozenset({0, 1, 4, 100, 120})
O5 = frozenset({3, 24, 33, 62, 91})
BEFORE = O5 | {104}
VARIABLES = tuple(sorted(BOARD - BASE - BEFORE))
RANK = {p: i for i, p in enumerate(VARIABLES)}
PAIRS = tuple((VARIABLES[i], VARIABLES[j]) for j in range(1, 114) for i in range(j))
assert len(PAIRS) == 6441


def won(x):
    return any(line <= x for line in LINES)


def holes(x, o):
    return {next(iter(line - x)) for line in LINES if not line & o and len(line & x) == 4}


def index(x):
    assert len(x) == 7 and BASE <= x and not x & BEFORE
    extra = sorted(x - BASE)
    assert len(extra) == 2 and all(p in RANK for p in extra)
    result = RANK[extra[0]] + comb(RANK[extra[1]], 2)
    assert BASE | set(PAIRS[result]) == x
    return result


class Table:
    """Strict proof-input reader; its contents still require the full gate."""
    def __init__(self, bundle):
        self.data = data = bundle.table("early100")
        assert set(data) == {"base_x", "base_o", "degree", "variables", "supports", "total"}
        assert data["base_x"] == sorted(BASE) and data["base_o"] == sorted(BEFORE)
        assert type(data["degree"]) is int and data["degree"] == 2
        assert data["variables"] == list(VARIABLES) and data["total"] == 6441
        raw = bundle.coverage("early100")
        assert len(raw) == 4 * len(PAIRS)
        self.tokens = array("I")
        self.tokens.frombytes(raw)
        if sys.byteorder != "little":
            self.tokens.byteswap()
        assert all(0 <= token <= len(data["supports"]) for token in self.tokens)
        self.forced = {i: next(iter(h)) for i, pair in enumerate(PAIRS)
                       if (h := holes(BASE | set(pair), BEFORE))}
        assert len(self.forced) == 12
        missing = {i for i, token in enumerate(self.tokens) if not token}
        self.books = bundle.books("early100")
        assert missing <= set(self.books) == set(self.forced)
        for i, book in self.books.items():
            assert set(book) == {"x", "o", "book", "unknown"} and book["unknown"] == []
            x, o = frozenset(book["x"]), frozenset(book["o"])
            assert book["x"] == sorted(x) and x == BASE | set(PAIRS[i])
            assert book["o"] == sorted(o) and o == BEFORE | {self.forced[i]}
            assert set(map(int, book["book"])) == BOARD - x - o


class Family(Table):
    """Load the frozen, fully replayed source premise and its byte pins."""
    def __init__(self, data=None):
        super().__init__(Data() if data is None else data)


def handoff(q, x, o, cert):
    assert type(q) is int and q in o and len(x) == len(o) and not x & o
    if won(o):
        return {"kind": "OWIN", "reply": q, "x": sorted(x), "o": sorted(o)}
    return {"kind": "handoff", "reply": q, "x": sorted(x), "o": sorted(o), "certificate": cert}


def start(x6):
    x = frozenset(x6)
    assert len(x) == 6 and BASE <= x and not x & BEFORE
    assert not won(x) and not holes(x, O5)
    return {"kind": "after_six", "reply": 104, "x": sorted(x), "o": sorted(BEFORE)}


def seventh(x7, family):
    assert isinstance(family, Table)
    x = frozenset(x7)
    i = index(x)
    assert not won(x)
    token = family.tokens[i]
    if token:
        final, axis, masks = family.data["supports"][token - 1]
        o = frozenset(final)
        q, = o - BEFORE
        assert o == BEFORE | {q} and q in BOARD - x - BEFORE
        return handoff(q, x, o, [axis, masks])
    book = family.books[i]
    o = frozenset(book["o"])
    q, = o - BEFORE
    return {"kind": "book", "reply": q, "index": i, "x": sorted(x), "o": sorted(o)}


def retimed_seventh(x7, before, family):
    """The earlier compulsory block and O7=104 reach the same source state."""
    x, before = frozenset(x7), frozenset(before)
    h, = holes(x, BEFORE)
    assert x - BASE in ({30, 60}, {30, 90}, {60, 90})
    assert before == O5 | {h} and 104 in BOARD - x - before
    node = seventh(x, family)
    assert node["reply"] == h and node["o"] == sorted(before | {104})
    return {**node, "reply": 104}


def advance(node, xp, family):
    assert isinstance(family, Table)
    x, o = frozenset(node["x"]), frozenset(node["o"])
    assert len(x) == len(o) and not x & o and not won(x) and not won(o)
    assert type(xp) is int and xp in BOARD - x - o
    xx = x | {xp}
    assert not won(xx)
    if node["kind"] == "after_six":
        assert o == BEFORE and len(x) == 6
        return seventh(xx, family)
    if node["kind"] == "book":
        book = family.books[node["index"]]
        assert book["x"] == sorted(x) and book["o"] == sorted(o)
        q, cert = book["book"][str(xp)]
        assert type(q) is int and q in BOARD - xx - o
        return handoff(q, xx, o | {q}, cert)
    if node["kind"] == "handoff":
        node = replay.policy_from_certificate(x, o, node["certificate"])
    assert node["kind"] == "permanent"
    q, result = replay.policy_reply(node, xp)
    assert q is None or type(q) is int and q in BOARD - xx - o
    assert result["x"] == sorted(xx) and result["o"] == sorted(o if q is None else o | {q})
    return {**result, "reply": q}
