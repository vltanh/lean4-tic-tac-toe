"""Finite source-binding gate for the endpoint-zero main ordinary controller.

The default package gate calls this after fresh original-source replay.
No discovery implementation or private source receipt is required.
"""
if not __debug__:
    raise RuntimeError("Assertions are required.")

from collections import Counter
from itertools import combinations
import json
from pathlib import Path
import resource
from time import monotonic

from . import proof
from . import main as s

HERE = Path(__file__).resolve().parent
BASE, BEFORE, PAIR = s.BASE, s.BEFORE, s.PAIR
BOARD, LINES = s.BOARD, s.LINES


def geometric_domain():
    """Independently enumerate all X7 sets and their source-domain contracts."""
    variables = tuple(sorted(BOARD - BASE - BEFORE))
    assert len(variables) == 115
    line_masks = [(line, sum(1 << p for p in line)) for line in LINES if not line & BEFORE]
    base_mask = sum(1 << p for p in BASE)
    counts, forced, wins = Counter(), [], []
    for extra in combinations(variables, 3):
        x = BASE | set(extra)
        bits = base_mask | sum(1 << p for p in extra)
        live4 = [line for line, mask in line_masks if (bits & mask).bit_count() >= 4]
        if any(line <= x for line in live4):
            wins.append(extra)
            continue
        hs = {next(iter(line - x)) for line in live4}
        assert len(hs) <= 1 and not hs & PAIR
        owned = x & PAIR
        label = ("both" if owned == PAIR else "one" if owned else "neither")
        counts[label + ("_four" if hs else "_quiet")] += 1
        if hs:
            h, = hs
            assert s.live_bound(x, BEFORE | {h}) <= 2
            forced.append((x, h))
            if owned:
                assert len(owned) == 1 and len(x & {30, 60, 90}) == 2
                assert x == BASE | owned | (x & {30, 60, 90})
                assert h in {30, 60, 90} - x
        if not owned:
            for ghost in PAIR:
                base, before, source_vars = proof.configuration(ghost)
                xx = x | {ghost}
                assert len(xx) == 8 and base <= xx and not xx & before
                assert not proof.won(xx)
                if hs:
                    assert proof.holes(xx, before) == hs
        elif len(owned) == 1 and not hs:
            ghost, = owned
            base, before, source_vars = proof.configuration(ghost)
            assert base <= x and before == BEFORE | (PAIR - owned)
            assert not proof.holes(x, before)
            # A quiet seven-X position cannot acquire a winning line in its
            # next mark. Every legal extension lies in this exact source.
            assert BOARD - x - before <= set(source_vars)
    assert wins == [(30, 60, 90)]
    assert sum(counts.values()) == 246904 and len(forced) == 376
    assert counts == {"neither_quiet": 233765, "neither_four": 370,
                      "one_quiet": 12650, "one_four": 6, "both_quiet": 113}
    return counts, forced


def check_result(parent, xp, child, *, fresh=False):
    x, o = frozenset(parent["x"]), frozenset(parent["o"])
    xx, oo = frozenset(child["x"]), frozenset(child["o"])
    q = child["reply"]
    assert type(xp) is int and xp in BOARD - x - o
    assert type(q) is int and q in BOARD - x - o - {xp}
    assert xx == x | {xp} and oo == o | {q}
    assert len(xx) == len(oo) and not xx & oo and not proof.won(xx)
    assert len(oo) <= 9
    if child["kind"] == "OWIN":
        assert proof.won(oo)
    elif child["kind"] == "handoff":
        if fresh:
            proof.v.check_cert(set(xx), set(oo), child["certificate"])
    elif child["kind"] == "permanent":
        if fresh:
            s.replay.check_policy(child)
    return 1


def replay(data):
    began = monotonic()
    counts, forced = geometric_domain()
    checked, late_children, counter_declines = 0, 0, 0
    source_bindings, terminal_bindings = Counter(), Counter()
    old_replay_defender = s.replay.defender
    with proof.bounded_runtime() as exact:
        s.replay.defender = exact
        try:
            family = s.Family(data)
            # Independently replay the literal both-inner source, not merely
            # its discovery or earlier release counters.
            proof.v.cache.clear(); proof.v.verified_nodes.clear(); proof.v.max_round = 0
            proof.v.verify_node(family.inner, (set(BASE | PAIR), set(BEFORE)))
            assert proof.v.max_round == 7
            variables = tuple(sorted(BOARD - BASE - BEFORE))
            for n, extra in enumerate(combinations(variables, 3)):
                x = BASE | set(extra)
                if extra == (30, 60, 90):
                    continue
                state = s.seventh(x, family)
                q = state["reply"]
                assert q in BOARD - x - BEFORE and state["x"] == sorted(x)
                assert state["o"] == sorted(BEFORE | {q})
                checked += 1
                kind = state["kind"]
                terminal_bindings[kind] += 1
                if kind == "handoff":
                    proof.v.check_cert(set(x), set(BEFORE) | {q}, state["certificate"])
                    continue
                if kind == "quiet_counter":
                    child = s.advance_main(state, 43, family)
                    checked += check_result(state, 43, child)
                    source_bindings[43] += 1
                    # Every other reply is covered by the exact no-four
                    # premise plus the actual completed five-O line.
                    assert not proof.holes(x, set(state["o"]))
                    assert proof.won(set(state["o"]) | {43})
                    counter_declines += len(BOARD - x - set(state["o"]) - {43})
                    continue
                if kind == "source_wait":
                    ghost = state["ghost"]
                    for xp in BOARD - x - set(state["o"]):
                        child = s.advance_main(state, xp, family)
                        checked += check_result(state, xp, child)
                        source_bindings[ghost] += 1
                        if child["kind"] == "book":
                            for z in BOARD - set(child["x"]) - set(child["o"]):
                                leaf = s.advance_main(child, z, family)
                                checked += check_result(child, z, leaf, fresh=True)
                                late_children += 1
                    continue
                assert kind in ("owned_block", "double_block")
                for xp in BOARD - x - set(state["o"]):
                    child = s.advance_main(state, xp, family)
                    checked += check_result(state, xp, child, fresh=True)
                    if child["kind"] == "book":
                        for z in BOARD - set(child["x"]) - set(child["o"]):
                            leaf = s.advance_main(child, z, family)
                            checked += check_result(child, z, leaf, fresh=True)
                            late_children += 1
                    elif child["kind"] == "pending_counter":
                        leaf = s.advance_main(child, 43, family)
                        checked += check_result(child, 43, leaf, fresh=True)
                        # Counter declination is proved for every legal move
                        # by quietness; exercise one actual adapter example.
                        other = min(BOARD - set(child["x"]) - set(child["o"]) - {43})
                        win = s.advance_main(child, other, family)
                        checked += check_result(child, other, win)
                        assert win["kind"] == "OWIN"
                        counter_declines += len(BOARD - set(child["x"]) - set(child["o"]) - {43})
                if n % 10000 == 0:
                    print("ACTUAL BINDINGS", n, checked, round(monotonic() - began, 2), flush=True)
            assert terminal_bindings == {"quiet_counter": 233765, "double_block": 370,
                                         "source_wait": 12650, "owned_block": 6, "handoff": 113}
            family._policies.clear()
        finally:
            s.replay.defender = old_replay_defender
    report = {"complete": True, "geometry_only": False, "adapter_checked": True,
              "scope": "Main post-X7 continuation only; no earlier-prefix claim",
              "nonwinning_positions": 246904, "winning_exclusions": [[30, 60, 90]],
              "classes": dict(counts), "maximum_round": 9,
              "actual_adapter_calls": checked, "source_bindings": dict(source_bindings),
              "literal_h9_calls": late_children, "counter_declinations_by_geometry": counter_declines,
              "seconds": round(monotonic() - began, 3),
              "peak_rss_kib": resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    print("VERIFIED MAIN ORDINARY CONTINUATION", json.dumps(report), flush=True)
    return report

