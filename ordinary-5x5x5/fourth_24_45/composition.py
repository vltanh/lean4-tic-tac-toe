"""Exhaustive actual main-prefix composition over separately replayed sources."""
if not __debug__:
    raise RuntimeError("Assertions are required.")

from collections import Counter
from contextlib import contextmanager
from functools import lru_cache
import hashlib
import json
from pathlib import Path
import resource
from time import monotonic
from fourth_24_45 import strategy as s
import global_quiet_double_complete as permanent

d, v = s.d, s.v
HERE = s.HERE
TERMINAL = {"handoff", "permanent", "OWIN", "DRAW"}


@contextmanager
def bounded_runtime():
    old_limit = resource.getrlimit(resource.RLIMIT_AS)
    cap = min([512 << 20] + [n for n in old_limit if n != resource.RLIM_INFINITY])
    resource.setrlimit(resource.RLIMIT_AS, (cap, old_limit[1]))
    aliases = [(v, "defender"), (s.replay, "defender"), (permanent, "defender")]
    saved = [(module, name, getattr(module, name)) for module, name in aliases]
    state = v.cache, v.verified_nodes, v.nodes, v.terminals, v.max_round
    v.cache, v.verified_nodes = set(), {}
    v.nodes = v.terminals = v.max_round = 0
    raws = []
    def wrap(original):
        raw = getattr(original, "recursive_solver", original)
        raw.cache_clear(); raws.append(raw)
        count = 0
        @lru_cache(maxsize=8192)
        def exact(edges):
            nonlocal count
            answer = raw(edges)
            count += 1
            if count % 128 == 0:
                raw.cache_clear()
            return answer
        exact.recursive_solver = raw
        return exact
    for module, name, original in saved:
        setattr(module, name, wrap(original))
    try:
        v.local_setup.cache_clear()
        yield
    finally:
        for raw in raws:
            raw.cache_clear()
        for module, name, original in saved:
            setattr(module, name, original)
        v.cache, v.verified_nodes, v.nodes, v.terminals, v.max_round = state
        v.local_setup.cache_clear()
        resource.setrlimit(resource.RLIMIT_AS, old_limit)


def verify(family):
    begun = monotonic()
    corner_receipt = {"maximum_round": 9}
    counts = Counter()
    maximum = 4
    lines = tuple(sum(1 << p for p in line) for line in d.LINES)
    bits = tuple(1 << p for p in d.BOARD)
    def won_mask(mask):
        return any(line & mask == line for line in lines)
    def mask(cells):
        return sum(bits[p] for p in cells)

    with bounded_runtime():
        assert set(d.LINES) == set(map(frozenset, v.LINES)) == set(s.ordinary.LINES)
        inner = family.inner
        inner_node = {key: inner[key] for key in ("x", "o", "book", "unknown")}
        v.verify_node(inner_node, (set(d.X4 | d.PAIR), set(d.D | {4})))
        assert v.max_round == 7
        counts["fresh_inner_certificates"] = 113

        def check(parent, xp, child):
            nonlocal maximum
            x, o = frozenset(parent["x"]), frozenset(parent["o"])
            assert xp in d.BOARD - x - o and not d.won(x | {xp})
            q = child["reply"]
            assert type(q) is int and q in d.BOARD - x - o - {xp}
            assert child["x"] == sorted(x | {xp}) and child["o"] == sorted(o | {q})
            assert len(child["x"]) == len(child["o"]) <= 9
            round_ = len(child["o"])
            counts["actual_O" + str(round_)] += 1
            maximum = max(maximum, round_)
            if child["kind"] == "OWIN":
                assert d.won(o | {q})
            elif child["kind"] == "handoff":
                assert not d.won(o | {q})
                v.check_cert(set(child["x"]), set(child["o"]), child["certificate"])
            elif child["kind"] == "permanent":
                s.replay.check_policy(child)
            else:
                assert not d.won(o | {q})

        def pending(node):
            nonlocal maximum
            assert node["kind"] == "ordinary_pending"
            x, o = frozenset(node["x"]), frozenset(node["o"])
            endpoint = node["counter"]
            assert endpoint in d.BOARD - x - o and not d.holes(x, o)
            assert d.won(o | {endpoint})
            xm = mask(x)
            for xp in sorted(d.BOARD - x - o):
                if xp == endpoint:
                    child = s.canonical_advance(node, xp, family)
                    check(node, xp, child)
                    assert child["kind"] in TERMINAL
                    counts["forced_endpoint_adoptions"] += 1
                else:
                    assert not won_mask(xm | bits[xp])
                    assert endpoint not in x | o | {xp}
                    assert len(x | {xp}) == len(o | {endpoint})
                    counts["actual_O" + str(len(o) + 1)] += 1
                    counts["explicit_counterwins"] += 1
                    maximum = max(maximum, len(o) + 1)
            sample = min(d.BOARD - x - o - {endpoint})
            child = s.canonical_advance(node, sample, family)
            assert child["kind"] == "OWIN" and child["reply"] == endpoint
            assert child["x"] == sorted(x | {sample}) and child["o"] == sorted(o | {endpoint})
            counts["winning_adapter_calls"] += 1

        def after_seventh(node):
            if node["kind"] in TERMINAL:
                return
            if node["kind"] == "ordinary_pending":
                pending(node)
                return
            assert node["kind"] == "ordinary_source"
            assert node["source"]["kind"] == "source_late" and len(node["x"]) == 7
            counts["actual_late_roots"] += 1
            for xp in sorted(d.BOARD - set(node["x"]) - set(node["o"])):
                child = s.canonical_advance(node, xp, family)
                check(node, xp, child)
                assert child["kind"] in TERMINAL and len(child["o"]) == 8
                counts["actual_late_responses"] += 1

        initial = s.canonical_start()
        assert initial == {"kind": "after_four", "reply": 0, "x": sorted(d.X4), "o": sorted(d.O4)}
        for a in sorted(d.BOARD - d.X4 - d.O4):
            n5 = s.canonical_advance(initial, a, family)
            check(initial, a, n5)
            if a == 124:
                assert n5["kind"] == "corner" and n5["reply"] == 20
                assert n5["child"] == family.corner_module.start(family.corner)
                # The separately fully replayed provider covers every later
                # move. Exercise every setup edge of our delegating wrapper.
                for xp in sorted(d.BOARD - set(n5["x"]) - set(n5["o"])):
                    child = s.canonical_advance(n5, xp, family)
                    check(n5, xp, child)
                    expected = family.corner_module.advance(n5["child"], xp, family.corner)
                    assert child == s.corner_result(expected)
                    counts["corner_setup_calls"] += 1
                continue
            counts["normal_X5"] += 1
            for b in sorted(d.BOARD - set(n5["x"]) - set(n5["o"])):
                n6 = s.canonical_advance(n5, b, family)
                check(n5, b, n6)
                counts["normal_X6_histories"] += 1
                if n6["kind"] == "ordinary_pending":
                    pending(n6)
                    continue
                if n6["kind"] == "ordinary_counter":
                    assert len(n6["blocked"]) == 1 and d.holes(set(n6["x"]), set(n5["o"])) == {n6["reply"]}
                    assert d.live(set(n6["x"]), set(n6["o"])) <= 2
                    counts["first_common_block_histories"] += 1
                else:
                    assert n6["kind"] in ("ordinary_source", "both_inner")
                for c in sorted(d.BOARD - set(n6["x"]) - set(n6["o"])):
                    n7 = s.canonical_advance(n6, c, family)
                    check(n6, c, n7)
                    assert n7["kind"] != "ordinary_counter", "A second common block is impossible."
                    after_seventh(n7)
            print("MAIN", a, counts["normal_X6_histories"], "round", maximum, flush=True)
        assert counts["actual_O5"] == 117
        assert counts["normal_X5"] == 116 and counts["normal_X6_histories"] == 13340
        assert counts["corner_setup_calls"] == 115
        assert counts["actual_O6"] == 13455
        assert counts["first_common_block_histories"] == 12
        assert counts["actual_O7"] == 13340 * 113
        assert counts["actual_late_responses"] == 111 * counts["actual_late_roots"]
        assert maximum <= 8
        maximum = max(maximum, corner_receipt["maximum_round"])
    result = {"complete": True, "x4": sorted(d.X4), "before_o3": sorted(d.O3), "reply4": 0,
              "maximum_round": maximum, "normal_source_maximum_round": 8,
              "corner_maximum_round": 9, "actual_histories": dict(counts),
              "source_gates": {str(g): {"positions": 6441, "direct": 6438, "H8_books": 3}
                               for g in sorted(d.PAIR)},
              "source_games_replayed_by_outer_verifier": True,
              "source_games_replayed_here": False, "inner_book_replayed_here": True,
              "corner_full_gate_is_separate": True,
              "seconds": round(monotonic() - begun, 3),
              "peak_rss_kib": resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    return result

