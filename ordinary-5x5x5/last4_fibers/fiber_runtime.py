"""Bounded retention for the unchanged literal public recurrence."""
if not __debug__:
    raise RuntimeError("Assertions required.")
from contextlib import contextmanager
from functools import lru_cache
import gc
from pathlib import Path
import resource
import sys
if __package__:
    from . import fiber_domains as d
else:
    import fiber_domains as d
sys.path[:0] = [str(d.CASE), str(d.CASE/"strategy_extensions")]
from early81_guard import proof
from four_round import verify as four
import threat_closure_replay as replay


def state():
    v, lift, response = proof.v, proof.lift_response, proof.response
    return (v.defender, v.local_setup, four.defender, replay.defender, replay.local_setup,
            lift.defender, response.defender, lift.setup, response.setup,
            id(v.cache), id(v.verified_nodes), v.nodes, v.terminals, v.max_round,
            resource.getrlimit(resource.RLIMIT_AS))


@contextmanager
def bounded_runtime():
    before = state()
    v, lift, response = proof.v, proof.lift_response, proof.response
    try:
        with proof.response_runtime():
            saved = (v.defender, v.local_setup, four.defender, replay.defender,
                     replay.local_setup, lift.defender, response.defender,
                     lift.setup, response.setup)
            original_local = getattr(v.local_setup, "__wrapped__", v.local_setup)
            original_setup = getattr(lift.setup, "__wrapped__", lift.setup)

            @lru_cache(maxsize=32768)
            def recursive(edges):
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
                    if not any(recursive(tuple(sorted({e for e in short if not e & y})))
                               for y in replies):
                        return False
                return True

            @lru_cache(maxsize=8192)
            def exact(edges):
                return recursive(edges)

            exact.recursive_solver = recursive
            local = lru_cache(maxsize=512)(original_local)
            setup = lru_cache(maxsize=256)(original_setup)
            v.defender = four.defender = replay.defender = exact
            lift.defender = response.defender = exact
            v.local_setup = replay.local_setup = local
            lift.setup = response.setup = setup
            try:
                yield
            finally:
                setup.cache_clear()
                local.cache_clear()
                exact.cache_clear()
                recursive.cache_clear()
                (v.defender, v.local_setup, four.defender, replay.defender,
                 replay.local_setup, lift.defender, response.defender,
                 lift.setup, response.setup) = saved
    finally:
        assert state() == before


def current_rss():
    path = Path("/proc/self/status")
    if path.is_file():
        return next(int(line.split()[1]) for line in path.read_text().splitlines()
                    if line.startswith("VmRSS:"))
    return resource.getrusage(resource.RUSAGE_SELF).ru_maxrss


def collect_and_check():
    # Recursive matching closures can retain unreachable slots/owners until
    # cyclic collection. This does not evict any live proof result or policy.
    collected = gc.collect()
    rss = current_rss()
    assert rss <= 240*1024, ("RSS ceiling exceeded", rss, collected)
    return {"current_rss_kib": rss, "cyclic_objects_collected": collected}

