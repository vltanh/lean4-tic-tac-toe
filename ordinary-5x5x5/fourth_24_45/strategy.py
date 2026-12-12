"""Actual ordinary continuation from X4={1,24,45,120}, O3={33,62,91}.

The two ordinary sources include complete H8 books, so the public ordinary
counter adapter is used rather than assuming permanent virtual defenses.
"""
if not __debug__:
    raise RuntimeError("Assertions are required.")

from array import array
from functools import lru_cache
import hashlib
import importlib.util
import json
from math import comb
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path[:0] = [str(CASE), str(CASE / "strategy_extensions")]
from fourth_24_45 import domains as d, data, corner
import global_quiet_double_predecessor as ordinary
import global_quiet_double_counter_pair as pair
import threat_closure_replay as replay
from three_round import verify as v


class Table:
    def __init__(self, ghost, proof):
        assert ghost in d.PAIR
        self.ghost = ghost
        self.base = d.X4 | {ghost}
        self.before = d.D | (d.PAIR - {ghost})
        self.variables = tuple(sorted(d.BOARD - self.base - self.before))
        self.rank = {p: i for i, p in enumerate(self.variables)}
        prefix = "main" + str(ghost) + "/"
        self.rows = proof.records[prefix + "source.json"]["supports"]
        self.tokens = array("I", proof.tokens[ghost])
        self.late = dict(data.LATE[ghost])
        self.books = {i: proof.records[prefix + f"late_{i}.json"] for i in self.late}

    def index(self, x):
        assert len(x) == 7 and self.base <= x and not x & self.before
        extra = sorted(x - self.base)
        assert len(extra) == 2 and all(p in self.rank for p in extra)
        i, j = sorted(self.rank[p] for p in extra)
        return i + comb(j, 2)

    def start(self, x6):
        x = frozenset(x6)
        assert len(x) == 6 and self.base <= x and not x & self.before
        assert not d.won(x) and not d.won(self.before) and not d.holes(x, self.before)
        return {"kind": "source_start", "ghost": self.ghost,
                "x": sorted(x), "o": sorted(self.before)}

    def seventh(self, x7):
        x = frozenset(x7)
        index = self.index(x)
        token = self.tokens[index]
        if token:
            final, axis, masks = self.rows[token - 1]
            o = frozenset(final)
            q, = o - self.before
            assert o == self.before | {q} and q in d.BOARD - x - self.before
            return q, {"kind": "certificate", "x": sorted(x), "o": sorted(o),
                       "certificate": [axis, masks]}
        h = self.late[index]
        assert d.holes(x, self.before) == {h}
        book = self.books[index]
        assert book["x"] == sorted(x) and book["o"] == sorted(self.before | {h})
        return h, {"kind": "source_late", "ghost": self.ghost, "index": index,
                   "x": sorted(x), "o": sorted(self.before | {h})}


class Family:
    def __init__(self, proof=None):
        self.proof = data.Proof() if proof is None else proof
        assert isinstance(self.proof, data.Proof)
        self.tables = {ghost: Table(ghost, self.proof) for ghost in d.PAIR}
        self.inner = self.proof.records["inner.json"]
        self.corner_module = corner
        self.corner = corner.Family(self.proof.records["corner.json"])

    def source_step(self, state, xp):
        x, o = frozenset(state["x"]), frozenset(state["o"])
        assert len(x) == len(o) and not x & o
        assert type(xp) is int and xp in d.BOARD - x - o
        xx = x | {xp}
        assert not d.won(xx)
        if state["kind"] == "source_start":
            table = self.tables[state["ghost"]]
            assert table.start(x) == state
            return table.seventh(xx)
        if state["kind"] == "source_late":
            table = self.tables[state["ghost"]]
            book = table.books[state["index"]]
            assert book["x"] == sorted(x) and book["o"] == sorted(o)
            q, cert = book["book"][str(xp)]
            assert q in d.BOARD - xx - o
            return q, {"kind": "certificate", "x": sorted(xx), "o": sorted(o | {q}),
                       "certificate": cert}
        if state["kind"] == "certificate":
            policy = replay.policy_from_certificate(x, o, state["certificate"])
        else:
            assert state["kind"] == "permanent"
            policy = state
        q, policy = replay.policy_reply(policy, xp)
        assert set(policy["x"]) == set(xx) and set(policy["o"]) == set(o) | {q}
        return q, policy


def actual_result(state):
    if state["kind"] != "ordinary_source":
        return state
    child = state["source"]
    assert child["x"] == state["x"] and child["o"] == state["o"]
    if child["kind"] == "certificate":
        v.check_cert(set(child["x"]), set(child["o"]), child["certificate"])
        return {**child, "kind": "handoff", "reply": state["reply"]}
    if child["kind"] == "permanent":
        return pair.actual_result({**child, "reply": state["reply"]})
    return state


def canonical_start():
    return {"kind": "after_four", "reply": 0, "x": sorted(d.X4), "o": sorted(d.O4)}


def corner_result(child):
    if child["kind"] in ("permanent", "OWIN", "DRAW"):
        return child
    return {"kind": "corner", "reply": child["reply"], "x": child["x"], "o": child["o"],
            "child": child}


def canonical_advance(state, xp, family):
    x, o = frozenset(state["x"]), frozenset(state["o"])
    assert len(x) == len(o) and not x & o and not d.won(x) and not d.won(o)
    assert type(xp) is int and xp in d.BOARD - x - o
    xx = x | {xp}
    assert not d.won(xx)
    kind = state["kind"]
    if kind == "handoff":
        policy = replay.policy_from_certificate(x, o, state["certificate"])
        return pair.advance(policy, xp)
    if kind == "permanent":
        return pair.advance(state, xp)
    if kind in ("ordinary_counter", "ordinary_pending", "ordinary_source"):
        return actual_result(ordinary.ordinary_advance(state, xp, family.source_step))
    if kind == "corner":
        assert family.corner is not None and state["child"]["x"] == sorted(x)
        assert state["child"]["o"] == sorted(o)
        return corner_result(family.corner_module.advance(state["child"], xp, family.corner))
    if kind == "both_inner":
        assert x == d.X4 | d.PAIR and o == d.D | {4}
        q, cert = family.inner["book"][str(xp)]
        assert q in d.BOARD - xx - o
        v.check_cert(set(xx), set(o) | {q}, cert)
        return {"kind": "handoff", "reply": q, "x": sorted(xx), "o": sorted(o | {q}),
                "certificate": cert}
    if kind == "one_inner":
        assert len(x) == 5 and o == d.D
        owned = state["owned"]
        assert owned in d.PAIR and x == d.X4 | {owned}
        mate, = d.PAIR - {owned}
        if xp == mate:
            assert xx == d.X4 | d.PAIR and 4 in d.BOARD - xx - o
            return {"kind": "both_inner", "reply": 4, "x": sorted(xx), "o": sorted(o | {4})}
        assert mate in d.BOARD - xx - o
        child = family.tables[owned].start(xx)
        assert child["o"] == sorted(o | {mate})
        return ordinary.ordinary_result(mate, child)
    assert kind == "after_four" and x == d.X4 and o == d.O4
    assert not d.holes(xx, o)
    if xp == 124:
        assert family.corner is not None
        child = family.corner_module.start(family.corner)
        assert child["reply"] == 20 and child["x"] == sorted(xx)
        assert child["o"] == sorted(o | {20})
        return corner_result(child)
    assert 124 in d.BOARD - xx - o
    if xp in d.PAIR:
        return {"kind": "one_inner", "reply": 124, "x": sorted(xx), "o": sorted(d.D), "owned": xp}
    virtual = {str(ghost): family.tables[ghost].start(xx | {ghost}) for ghost in d.PAIR}
    for ghost, child in virtual.items():
        assert child["x"] == sorted(xx | {int(ghost)})
        assert child["o"] == sorted(d.D | (d.PAIR - {int(ghost)}))
        assert max(len(line & frozenset(child["o"])) for line in d.LINES
                   if not line & frozenset(child["x"])) <= 2
    return {"kind": "ordinary_counter", "reply": 124, "x": sorted(xx), "o": sorted(d.D),
            "pair": sorted(d.PAIR), "virtual": virtual, "blocked": []}


def _points(raw, count):
    values = tuple(raw)
    assert len(values) == count and len(set(values)) == count
    assert all(type(p) is int and p in d.BOARD for p in values)
    return frozenset(values)


def _certificate_image(cert, motion):
    axis, masks = cert
    layer = [p for p in d.BOARD if v.ORIENTED[axis][p] % 5 == 0]
    choices = [a for a in range(3) if len({v.ORIENTED[a][motion[p]] % 5 for p in layer}) == 1]
    assert len(choices) == 1
    target, output = choices[0], [0] * 5
    for p in d.BOARD:
        old = v.ORIENTED[axis][p]
        if masks[old % 5] >> (old // 5) & 1:
            new = v.ORIENTED[target][motion[p]]
            output[new % 5] |= 1 << (new // 5)
    return [target, output]


def _physical(child, motion):
    x = sorted(motion[p] for p in child["x"])
    o = sorted(motion[p] for p in child["o"])
    terminal = child["kind"] in ("handoff", "permanent", "OWIN", "DRAW")
    result = {"mode": "fourth24_45", "kind": child["kind"] if terminal else "transported",
              "stage": child["kind"], "reply": None if child["reply"] is None else motion[child["reply"]],
              "x": x, "o": o, "motion": list(motion), "child": child}
    if child["kind"] == "handoff":
        result["certificate"] = _certificate_image(child["certificate"], motion)
        v.check_cert(set(x), set(o), result["certificate"])
    elif child["kind"] == "permanent":
        result["components"] = [[sorted(motion[p] for p in edge) for edge in group]
                                for group in child["components"]]
        replay.check_policy(result)
    elif child["kind"] == "OWIN":
        assert d.won(frozenset(o))
    elif child["kind"] == "DRAW":
        assert set(x) | set(o) == d.BOARD
    return result


def start(x4=d.X4):
    """Play the actual O4 move at one of the four stated physical roots."""
    x = _points(x4, 4)
    motions = d.root_motions()
    assert tuple(sorted(x)) in motions and not x & d.O3
    motion = motions[tuple(sorted(x))]
    result = _physical(canonical_start(), motion)
    assert result["x"] == sorted(x) and set(result["o"]) == d.O3 | {result["reply"]}
    assert result["reply"] in d.BOARD - x - d.O3
    return result


def advance(state, xp, family):
    """Respond in actual coordinates; permanent handoffs remain executable."""
    assert isinstance(family, Family) and state["mode"] == "fourth24_45"
    motion = tuple(state["motion"])
    assert motion in d.root_motions().values()
    inverse = [0] * 125
    for p, q in enumerate(motion):
        inverse[q] = p
    x, o = set(state["x"]), set(state["o"])
    assert sorted(x) == state["x"] and sorted(o) == state["o"]
    assert x == {motion[p] for p in state["child"]["x"]}
    assert o == {motion[p] for p in state["child"]["o"]}
    assert type(xp) is int and xp in d.BOARD - x - o
    child = canonical_advance(state["child"], inverse[xp], family)
    result = _physical(child, motion)
    assert set(result["x"]) == x | {xp}
    if result["reply"] is not None:
        assert result["reply"] in d.BOARD - x - o - {xp}
        assert set(result["o"]) == o | {result["reply"]}
    return result


def third_start(x3):
    """Play O3=91 at one of four corollaries, using an explicit older premise."""
    x = _points(x3, 3)
    assert tuple(sorted(x)) in d.THIRDS and not x & {33, 62, 91}
    return {"mode": "third24_45", "kind": "await_fourth", "reply": 91,
            "x": sorted(x), "o": sorted(d.O3)}


def third_advance(state, xp, known_family):
    """Return the real O4 move and either our policy or an exact prior entry.

    Prior entries retain opening_known_sources' explicit source-policy
    boundary; this function does not invent callbacks for older theorems.
    """
    import opening_known_sources as known
    assert isinstance(known_family, known.Family)
    x = _points(state["x"], 3)
    assert state == third_start(x) and type(xp) is int and xp in d.BOARD - x - d.O3
    xx = x | {xp}
    if tuple(sorted(xx)) in d.ROOTS:
        return start(xx)
    q, entry = known_family.fourth_entry(xx)
    assert entry["x"] == sorted(xx) and set(entry["o"]) == d.O3 | {q}
    return {"kind": "prior_source", "reply": q, "x": entry["x"], "o": entry["o"], "entry": entry}
