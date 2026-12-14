"""Exact broad41 source: flat pure defense or one actual pure response."""
if not __debug__:
    raise RuntimeError("Assertions required")

from array import array
from bisect import bisect_right
from contextlib import contextmanager
from functools import lru_cache
import hashlib
import json
from math import comb
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
SHARED = HERE.parents[1]
if __package__:
    from ...domains import ROOT, CASE, TOTAL, frame, classify, decode, index_of
else:
    sys.path.insert(0, str(SHARED))
    from domains import ROOT, CASE, TOTAL, frame, classify, decode, index_of
sys.path[:0] = [str(CASE), str(CASE / "strategy_extensions")]
from early81_guard import proof

GHOST = 41
BASE, O7, VARIABLES = frame(GHOST)
BOARD = frozenset(range(125))
REQUIRED = 239738
QUARTETS = comb(114, 4)
RANK = {p: i for i, p in enumerate(VARIABLES)}
CHOOSE = {k: [comb(i, k) for i in range(115)] for k in (2, 3, 4)}

@contextmanager
def bounded_runtime():
    """Exact public recurrences with bounded, restored local-game caches."""
    with proof.response_runtime():
        old = proof.v.local_setup
        original = getattr(old, "__wrapped__", old)
        bounded = lru_cache(maxsize=8192)(original)
        proof.v.local_setup = bounded
        try:
            yield
        finally:
            bounded.cache_clear()
            proof.v.local_setup = old


def meta(path):
    raw = path.read_bytes()
    return {"bytes": len(raw), "sha256": hashlib.sha256(raw).hexdigest()}


def read(path):
    raw = path.read_bytes()
    assert len(raw) <= 32 << 20
    def reject(_):
        raise ValueError("Nonfinite JSON")
    return json.loads(raw, object_pairs_hook=proof.v.unique_object, parse_constant=reject)


def proof_inputs():
    paths = [HERE / name for name in ("__init__.py", "source.py", "verify.py", "core_check.cpp",
        "source.json", "core.coverage", "h8.coverage")]
    paths += [SHARED / name for name in ("__init__.py", "domains.py", "ghost41/__init__.py")]
    paths += [CASE / name for name in proof.SHARED]
    paths += [CASE / "early81_guard/proof.py", CASE / "bulk_verify/check.cpp",
              CASE / "matching_reduction/hall_components.hpp"]
    return {str(p.relative_to(ROOT)): meta(p) for p in sorted(set(paths))}


def quartet_index(x):
    x = frozenset(x)
    assert len(x) == 8 and BASE <= x and not x & O7
    i, j, k, l = sorted(RANK[p] for p in x - BASE)
    return i + comb(j, 2) + comb(k, 3) + comb(l, 4)


def parent_index(x):
    x = frozenset(x)
    assert len(x) == 7 and BASE <= x and not x & O7
    i, j, k = sorted(RANK[p] for p in x-BASE)
    return i+CHOOSE[2][j]+CHOOSE[3][k]


def decode_quartet(index):
    assert type(index) is int and 0 <= index < QUARTETS
    d = bisect_right(CHOOSE[4], index)-1
    rest = index-CHOOSE[4][d]
    c = bisect_right(CHOOSE[3], rest, 0, d)-1
    rest -= CHOOSE[3][c]
    b = bisect_right(CHOOSE[2], rest, 0, c)-1
    a = rest-CHOOSE[2][b]
    assert 0 <= a < b < c < d < 114
    return BASE | {VARIABLES[i] for i in (a, b, c, d)}


def binary(path, length):
    result = array("I")
    result.frombytes(path.read_bytes())
    assert result.itemsize == 4 and len(result) == length
    if sys.byteorder != "little":
        result.byteswap()
    return result


def certificate(axis, masks):
    assert type(axis) is int and axis in range(3)
    assert isinstance(masks, list) and len(masks) == 5
    assert all(type(h) is int and 0 <= h < 1 << 25 for h in masks)


def load():
    data = read(HERE / "source.json")
    assert set(data) == {"format", "base_x", "fixed_o", "variables", "degree", "total", "required",
        "excluded", "classification_sha256", "pure_supports", "extension_indices",
        "hard_quartet_indices", "h8_supports"}
    assert data["format"] == "BROAD41-PURE-OR-ONE-RESPONSE-V1"
    assert data["base_x"] == sorted(BASE) and data["fixed_o"] == sorted(O7)
    assert data["degree"] == 3 and data["variables"] == list(VARIABLES)
    assert data["total"] == TOTAL and data["required"] == REQUIRED
    flags, geometry = classify(GHOST)
    assert data["excluded"] == geometry["excluded"]
    assert data["classification_sha256"] == geometry["classification_sha256"]
    core = binary(HERE / "core.coverage", TOTAL)
    rows = data["pure_supports"]
    assert isinstance(rows, list) and rows
    for row in rows:
        assert isinstance(row, list) and len(row) == 2
        certificate(*row)
    assert all(not flag or not token for flag, token in zip(flags, core))
    assert set(core)-{0} == set(range(1, len(rows)+1))
    zeros = [i for i, token in enumerate(core) if not flags[i] and not token]
    assert data["extension_indices"] == zeros
    hard = data["hard_quartet_indices"]
    assert hard == sorted(set(hard)) and all(type(i) is int and 0 <= i < QUARTETS for i in hard)
    later = binary(HERE / "h8.coverage", len(hard))
    h8 = data["h8_supports"]
    assert isinstance(h8, list)
    for row in h8:
        assert isinstance(row, list) and len(row) == 3
        q, axis, masks = row
        assert type(q) is int and q in BOARD-BASE-O7
        certificate(axis, masks)
    if hard:
        assert set(later) == set(range(1, len(h8)+1))
    else:
        assert not later and not h8
    return data, core, later, flags, geometry


class Family:
    def __init__(self):
        report = read(HERE / "verified.json")
        assert report["format"] == "BROAD41-MIXED-VERIFIED-V1" and report["complete"] is True
        assert report["source_positions"] == REQUIRED and report["maximum_source_round"] == 8
        assert report["all_core_originals_freshly_replayed"] is True
        assert report["all_unique_quartet_callbacks_freshly_replayed"] is True
        assert report["no_projected_source_used_as_seed"] is True
        assert report["proof_inputs"] == proof_inputs()
        self._install(*load())

    def _install(self, data, core, later, flags, geometry):
        self.data, self.core, self.later = data, core, later
        self.flags, self.geometry = flags, geometry
        self.hard = {index: pos for pos, index in enumerate(data["hard_quartet_indices"])}

    def policy(self, x7, o7=O7):
        x, o = frozenset(x7), frozenset(o7)
        assert o == O7
        index = parent_index(x)
        if self.flags[index]:
            raise ValueError("This exact unsafe state is outside the source theorem")
        token = self.core[index]
        policy = {"mode": "pure" if token else "projection", "x": sorted(x), "o": sorted(o)}
        if token:
            axis, masks = self.data["pure_supports"][token-1]
            policy["certificate"] = [axis, list(masks)]
        return policy

    def lookup(self, x7, o7=O7):
        policy = self.policy(x7, o7)
        if policy["mode"] != "pure":
            raise ValueError("Use policy/step for the one-response extension")
        return policy["certificate"]

    def selection(self, x8):
        x = frozenset(x8)
        quartet = quartet_index(x)
        choices = []
        for removed in x-BASE:
            seed = parent_index(x-{removed})
            token = self.core[seed]
            if token:
                choices.append((token, seed, removed))
        if choices:
            token, seed, removed = min(choices)
            return "core", seed, removed, token
        assert quartet in self.hard, "Unbound one-response child"
        pos = self.hard[quartet]
        return "h8", quartet, None, self.later[pos]

    def step(self, policy, xp):
        x, o = frozenset(policy["x"]), frozenset(policy["o"])
        assert len(x) == len(o) and not x & o
        assert type(xp) is int and xp in BOARD-x-o
        xx = x | {xp}
        assert not proof.v.won(xx)
        if policy["mode"] == "pure":
            reply, cert = proof.response.defensive_response(xx, o, xp, policy["certificate"])
        else:
            assert policy["mode"] == "projection" and o == O7 and len(x) == 7
            root = parent_index(x)
            assert not self.flags[root] and not self.core[root]
            kind, _, removed, token = self.selection(xx)
            if kind == "core":
                assert removed in x and removed != xp
                axis, masks = self.data["pure_supports"][token-1]
                reply, cert = proof.response.defensive_response(xx, o, removed, [axis, list(masks)])
            else:
                reply, axis, masks = self.data["h8_supports"][token-1]
                assert reply in BOARD-xx-o
                cert = [axis, list(masks)]
                proof.v.check_cert(xx, o | {reply}, cert)
        if reply is None:
            assert cert == "DRAW" and xx | o == BOARD
            return None, {"mode": "draw", "x": sorted(xx), "o": sorted(o)}
        assert type(reply) is int and reply in BOARD-xx-o
        # A virtual O line is deliberately irrelevant: callers receive a pure
        # policy, and may classify an O win only on their actual occupied sets.
        return reply, {"mode": "pure", "x": sorted(xx), "o": sorted(o | {reply}),
                       "certificate": cert}
