"""Shared exact verifier primitives with bounded recursive memoization."""
if not __debug__:
    raise RuntimeError("Assertions are required.")

from contextlib import contextmanager
from functools import lru_cache
import gzip
import hashlib
import json
from pathlib import Path
import resource
import sys

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
ROOT = CASE.parent
sys.path[:0] = [str(CASE), str(CASE / "strategy_extensions")]
from three_round import verify as v
from four_round import verify as four
from bulk_verify import verify as bulk
import threat_closure_replay as replay
from .domains import BASE, BEFORE, PAIR, WIN, DEFERRED, LINES, configuration, index_of, decode, won, holes

assert set(LINES) == set(map(frozenset, v.LINES))


def load(path):
    with (gzip.open(path, "rb") if path.suffix == ".gz" else path.open("rb")) as source:
        raw = source.read((32 << 20) + 1)
    assert len(raw) <= 32 << 20
    return json.loads(raw, object_pairs_hook=bulk.unique_object, parse_constant=bulk.reject_constant)


def meta(path):
    raw = path.read_bytes()
    return {"bytes": len(raw), "sha256": hashlib.sha256(raw).hexdigest()}


@contextmanager
def bounded_runtime():
    """The public minimax recurrence, with only its memo retention bounded.

    Every answer is computed from the actual edge tuple. No supplied game
    result, truth cache, saved matching, or discovery program is consumed.
    """
    old_limit = resource.getrlimit(resource.RLIMIT_AS)
    cap = min([512 << 20] + [n for n in old_limit if n != resource.RLIM_INFINITY])
    resource.setrlimit(resource.RLIMIT_AS, (cap, old_limit[1]))
    saved = (v.defender, four.defender, replay.defender, v.cache, v.verified_nodes,
             v.nodes, v.terminals, v.max_round)

    @lru_cache(maxsize=150000)
    def exact(edges):
        if not edges:
            return True
        if any(e.bit_count() < 2 for e in edges):
            return False
        active = 0
        for e in edges:
            active |= e
        for x in four.points(active):
            short = [e & ~x for e in edges]
            threats = {e for e in short if e.bit_count() == 1}
            if len(threats) > 1:
                return False
            replies = threats if threats else four.points(active & ~x)
            if not any(exact(tuple(sorted({e for e in short if not e & y}))) for y in replies):
                return False
        return True

    exact.recursive_solver = exact
    v.defender = four.defender = replay.defender = exact
    v.cache, v.verified_nodes = set(), {}
    v.nodes = v.terminals = v.max_round = 0
    try:
        v.local_setup.cache_clear()
        yield exact
    finally:
        exact.cache_clear()
        v.local_setup.cache_clear()
        (v.defender, four.defender, replay.defender, v.cache, v.verified_nodes,
         v.nodes, v.terminals, v.max_round) = saved
        resource.setrlimit(resource.RLIMIT_AS, old_limit)
