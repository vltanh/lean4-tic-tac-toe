"""Constructive ordinary controller for the endpoint-zero main corner frame.

The full fourth-root setup has separate early-100 premises. This module's
entry is exactly post-O6 with O={3,24,33,62,91,100}; its two source reports
are supplied by the complete, hash-bound package data.
"""
if not __debug__:
    raise RuntimeError("Assertions are required.")

from array import array
from math import comb
from pathlib import Path
import sys

from . import proof
from .data import Data

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
CASE = ROOT / "ordinary-5x5x5"
sys.path[:0] = [str(CASE), str(CASE / "strategy_extensions")]
from three_round import verify as v
import threat_closure_replay as replay

BOARD, LINES = v.BOARD, proof.LINES
BASE, BEFORE, PAIR = proof.BASE, proof.BEFORE, proof.PAIR
won, holes = proof.won, proof.holes


def live_bound(x, o):
    return max((len(line & x) for line in LINES if not line & o), default=0)


def certificate(x, o, cert):
    assert isinstance(cert, list) and len(cert) == 2
    return {"kind": "certificate", "x": sorted(x), "o": sorted(o), "certificate": cert}


def actual(reply, state):
    """Convert a virtual pure defense only after all its marks are actual."""
    if reply is None:
        assert state["kind"] == "DRAW" and not set(state["x"]) & set(state["o"])
        assert set(state["x"]) | set(state["o"]) == BOARD and not won(set(state["x"]))
        assert len(state["x"]) == len(state["o"]) + 1
        return {**state, "reply": None}
    assert type(reply) is int and reply in state["o"]
    assert len(state["x"]) == len(state["o"]) and not set(state["x"]) & set(state["o"])
    if won(set(state["o"])):
        return {"kind": "OWIN", "reply": reply, "x": state["x"], "o": state["o"]}
    result = {**state, "reply": reply}
    if result["kind"] == "certificate":
        result["kind"] = "handoff"
    return result


class Table:
    def __init__(self, ghost, data):
        self.ghost = ghost
        self.base, self.before, self.variables = proof.configuration(ghost)
        self.rank = {p: i for i, p in enumerate(self.variables)}
        name = "main" + str(ghost)
        table = data.table(name)
        assert table["base_x"] == sorted(self.base) and table["base_o"] == sorted(self.before)
        assert table["degree"] == 3 and table["variables"] == list(self.variables)
        assert table["total"] == 234136
        self.rows = table["supports"]
        raw = data.coverage(name)
        assert len(raw) == 234136 * 4
        self.tokens = array("I")
        self.tokens.frombytes(raw)
        if sys.byteorder != "little":
            self.tokens.byteswap()
        assert all(t in (0, proof.WIN) or 1 <= t <= len(self.rows) for t in self.tokens)
        assert {i for i, t in enumerate(self.tokens) if t == proof.WIN} == {proof.index_of({30,60,90}, self.rank)}
        self.books = data.books(name)
        assert {i for i, t in enumerate(self.tokens) if not t} == set(self.books)
        self.late = {}
        for i, book in self.books.items():
            x = self.base | proof.decode(i, self.variables)
            h, = holes(x, self.before)
            assert book["x"] == sorted(x) and book["o"] == sorted(self.before | {h})
            assert book["unknown"] == []
            self.late[i] = h

    def index(self, x):
        assert len(x) == 8 and self.base <= x and not x & self.before
        extra = x - self.base
        assert len(extra) == 3 and all(p in self.rank for p in extra)
        return proof.index_of(extra, self.rank)

    def eighth(self, x):
        x = frozenset(x)
        assert not won(x)
        index = self.index(x)
        token = self.tokens[index]
        assert token != proof.WIN
        if token:
            final, axis, masks = self.rows[token - 1]
            o = frozenset(final)
            q, = o - self.before
            assert o == self.before | {q} and q in BOARD - x - self.before
            return q, certificate(x, o, [axis, masks])
        h = self.late[index]
        assert holes(x, self.before) == {h}
        book = self.books[index]
        assert book["x"] == sorted(x) and book["o"] == sorted(self.before | {h})
        return h, {"kind": "book", "ghost": self.ghost, "index": index,
                   "x": sorted(x), "o": sorted(self.before | {h})}


class Family:
    def __init__(self, data=None):
        self.data = Data() if data is None else data
        self.tables = {ghost: Table(ghost, self.data) for ghost in PAIR}
        self._policies = {}
        self.inner = self.data.literal("both_inner")
        assert self.inner["x"] == sorted(BASE | PAIR) and self.inner["o"] == sorted(BEFORE)
        assert self.inner["unknown"] == []
        assert set(map(int, self.inner["book"])) == BOARD - BASE - PAIR - BEFORE
        collision = self.data.literal("owned_collisions")
        assert collision["complete"] is True and collision["maximum_round"] == 8
        self.collisions = {tuple(row["x"]): row for row in collision["positions"]}
        expected = {tuple(sorted(BASE | PAIR | pair)) for pair in ({30,60}, {30,90}, {60,90})}
        assert set(self.collisions) == expected
        for row in self.collisions.values():
            x, before, o = map(frozenset, (row["x"], row["before"], row["o"]))
            assert before - BEFORE in ({30}, {60}, {90}) and BEFORE <= before
            assert o == before | {row["reply"]} and row["reply"] in BOARD - x - before
            v.check_cert(set(x), set(o), row["certificate"])

    def pure_reply(self, state, xp):
        """Advance either a permanent certificate or its one-level MB book."""
        x, o = frozenset(state["x"]), frozenset(state["o"])
        assert type(xp) is int and xp in BOARD - x - o
        xx = x | {xp}
        assert not won(xx)
        if state["kind"] == "book":
            book = self.tables[state["ghost"]].books[state["index"]]
            assert book["x"] == sorted(x) and book["o"] == sorted(o)
            q, cert = book["book"][str(xp)]
            assert type(q) is int and q in BOARD - xx - o
            return q, certificate(xx, o | {q}, cert)
        if state["kind"] in ("certificate", "handoff"):
            axis, masks = state["certificate"]
            key = (tuple(sorted(x)), tuple(sorted(o)), axis, tuple(masks))
            if key not in self._policies:
                if len(self._policies) >= 8:
                    self._policies.clear()
                self._policies[key] = replay.policy_from_certificate(x, o, [axis, masks])
            state = self._policies[key]
        else:
            assert state["kind"] == "permanent"
        q, child = replay.policy_reply(state, xp)
        assert child["x"] == sorted(xx)
        if q is None:
            assert child["kind"] == "DRAW" and child["o"] == sorted(o) and xx | o == BOARD
        else:
            assert q in BOARD - xx - o and child["o"] == sorted(o | {q})
        return q, child


def start_main(x6):
    x = frozenset(x6)
    assert BASE <= x and len(x) == 6 and not x & BEFORE
    assert not won(x) and not holes(x, BEFORE)
    return {"kind": "after_six", "reply": 100, "x": sorted(x), "o": sorted(BEFORE)}


def seventh(x7, family):
    """Answer every nonwinning X7 in the complete main auxiliary domain."""
    x = frozenset(x7)
    assert BASE <= x and len(x) == 7 and not x & BEFORE and not won(x)
    owned = x & PAIR
    hs = holes(x, BEFORE)
    assert len(hs) <= 1 and not hs & PAIR
    if owned == PAIR:
        xp, = x - BASE - PAIR
        q, cert = family.inner["book"][str(xp)]
        assert q in BOARD - x - BEFORE
        return actual(q, certificate(x, BEFORE | {q}, cert))
    if len(owned) == 1:
        endpoint, = owned
        mate, = PAIR - owned
        if not hs:
            return {"kind": "source_wait", "reply": mate, "ghost": endpoint,
                    "x": sorted(x), "o": sorted(BEFORE | {mate})}
        h, = hs
        assert live_bound(x, BEFORE | {h}) <= 2
        return {"kind": "owned_block", "reply": h, "ghost": endpoint, "hole": h,
                "x": sorted(x), "o": sorted(BEFORE | {h})}
    if not hs:
        # O owns {24,62,100}; adding81 threatens the other endpoint43.
        assert 81 in BOARD - x - BEFORE
        assert won(BEFORE | PAIR)
        return {"kind": "quiet_counter", "reply": 81, "ghost": 43,
                "x": sorted(x), "o": sorted(BEFORE | {81})}
    h, = hs
    assert live_bound(x, BEFORE | {h}) <= 2
    virtual = {}
    for endpoint in PAIR:
        table = family.tables[endpoint]
        xx = x | {endpoint}
        assert not won(xx) and holes(xx, table.before) == {h}
        q, child = table.eighth(xx)
        assert q == h and child["x"] == sorted(xx)
        assert child["o"] == sorted(BEFORE | {h} | (PAIR - {endpoint}))
        virtual[str(endpoint)] = child
    return {"kind": "double_block", "reply": h, "hole": h,
            "x": sorted(x), "o": sorted(BEFORE | {h}), "virtual": virtual}


def advance_main(state, xp, family):
    x, o = frozenset(state["x"]), frozenset(state["o"])
    assert len(x) == len(o) and not x & o and not won(x) and not won(o)
    assert type(xp) is int and xp in BOARD - x - o
    xx = x | {xp}
    assert not won(xx)
    kind = state["kind"]
    if kind == "after_six":
        assert state == start_main(x)
        return seventh(xx, family)
    if kind in ("handoff", "certificate", "book", "permanent"):
        q, child = family.pure_reply(state, xp)
        return actual(q, child)
    if kind == "source_wait":
        table = family.tables[state["ghost"]]
        assert o == table.before and not holes(x, o)
        q, child = table.eighth(xx)
        return actual(q, child)
    if kind == "quiet_counter":
        ghost = state["ghost"]
        assert ghost == 43 and o == BEFORE | {81} and not holes(x, o)
        if xp != ghost:
            assert ghost in BOARD - xx - o and won(o | {ghost})
            return {"kind": "OWIN", "reply": ghost, "x": sorted(xx), "o": sorted(o | {ghost})}
        q, child = family.tables[ghost].eighth(xx)
        return actual(q, child)
    if kind == "owned_block":
        h, endpoint = state["hole"], state["ghost"]
        mate, = PAIR - {endpoint}
        assert o == BEFORE | {h} and live_bound(x, o) <= 2
        assert x & PAIR == {endpoint}
        if xp == mate:
            row = family.collisions[tuple(sorted(xx))]
            assert row["before"] == sorted(o)
            return actual(row["reply"], certificate(xx, row["o"], row["certificate"]))
        table = family.tables[endpoint]
        assert not xx & table.before and holes(xx, table.before) == {h}
        q, child = table.eighth(xx)
        assert q == h and child["x"] == sorted(xx) and child["o"] == sorted(o | {mate})
        return actual(mate, child)
    if kind == "double_block":
        h = state["hole"]
        assert o == BEFORE | {h} and not x & PAIR and live_bound(x, o) <= 2
        assert not holes(xx, o)
        for endpoint in PAIR:
            child = state["virtual"][str(endpoint)]
            assert child["x"] == sorted(x | {endpoint})
            assert child["o"] == sorted(o | (PAIR - {endpoint}))
        if xp in PAIR:
            mate, = PAIR - {xp}
            return actual(mate, state["virtual"][str(xp)])
        ghost, mate = 43, 81
        q, child = family.pure_reply(state["virtual"][str(ghost)], xp)
        assert q in BOARD - xx - o - PAIR
        assert child["x"] == sorted(xx | {ghost}) and child["o"] == sorted(o | {mate, q})
        return {"kind": "pending_counter", "reply": mate, "ghost": ghost,
                "x": sorted(xx), "o": sorted(o | {mate}),
                "pending_reply": q, "pending": child}
    assert kind == "pending_counter"
    ghost = state["ghost"]
    assert len(x) == 8 and ghost == 43 and ghost in BOARD - x - o
    assert not holes(x, o) and won(o | {ghost})
    if xp != ghost:
        return {"kind": "OWIN", "reply": ghost, "x": sorted(xx), "o": sorted(o | {ghost})}
    q, child = state["pending_reply"], state["pending"]
    assert child["x"] == sorted(xx) and child["o"] == sorted(o | {q})
    return actual(q, child)
