"""Fresh full source replay, actual fourth-root composition, and four corollaries."""
if not __debug__:
    raise RuntimeError("Assertions are required.")

from argparse import ArgumentParser
from collections import Counter
import hashlib
import json
from pathlib import Path
import resource
import sys
from time import monotonic

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path[:0] = [str(CASE), str(CASE / "strategy_extensions")]
from fourth_24_45 import data, domains as d, strategy as s, source_verify, corner_verify, composition


def symmetry_gate(family):
    counts = Counter()
    motion_rows = []
    canonical = s.canonical_start()
    for x4, motion in sorted(d.root_motions().items()):
        assert set(motion) == d.BOARD
        assert {frozenset(motion[p] for p in line) for line in d.LINES} == set(d.LINES)
        assert {motion[p] for p in d.O3} == d.O3 and {motion[p] for p in d.X4} == set(x4)
        root = s.start(x4)
        assert root["x"] == list(x4) and set(root["o"]) == d.O3 | {root["reply"]}
        assert root["reply"] in d.BOARD - set(x4) - d.O3
        for a in sorted(d.BOARD - d.X4 - d.O4):
            n5 = s.advance(root, motion[a], family)
            expected = s.canonical_advance(canonical, a, family)
            assert n5 == s._physical(expected, motion)
            counts["actual_X5_setup_calls"] += 1
        # Exercise both delayed books and literal future replies in every
        # orientation. All other branches are covered by the cellwise
        # automorphism check and the complete canonical histories.
        for ghost in sorted(d.PAIR):
            table = family.tables[ghost]
            for index, h in table.late.items():
                book = table.books[index]
                source = {"kind": "source_late", "ghost": ghost, "index": index,
                          "x": book["x"], "o": book["o"]}
                node = {"kind": "ordinary_source", "reply": h, "x": book["x"], "o": book["o"],
                        "source": source}
                actual = s._physical(node, motion)
                for xp in sorted(d.BOARD - set(node["x"]) - set(node["o"])):
                    child = s.advance(actual, motion[xp], family)
                    assert child["kind"] == "handoff"
                    assert set(child["x"]) == set(actual["x"]) | {motion[xp]}
                    assert child["reply"] in d.BOARD - set(child["x"]) - set(actual["o"])
                    counts["actual_H8_transported_handoffs"] += 1
                # A returned certificate also has an executable actual reply.
                p = min(d.BOARD - set(child["x"]) - set(child["o"]))
                continued = s.advance(child, p, family)
                assert set(continued["x"]) == set(child["x"]) | {p}
                assert continued["kind"] in ("permanent", "OWIN")
                counts["post_handoff_actual_calls"] += 1
        motion_rows.append({"x4": list(x4), "reply4": root["reply"], "source_to_actual": list(motion)})
    assert counts == {"actual_X5_setup_calls": 468,
                      "actual_H8_transported_handoffs": 2664,
                      "post_handoff_actual_calls": 24}
    return {"fourth_roots": 4, "maximum_round": 9, "bindings": dict(counts), "motions": motion_rows}


def corollaries():
    import opening_known_sources as known
    family = known.Family()
    old = set(family.entries)
    new = {known.mask(x) for x in d.ROOTS}
    assert len(old) == 45688 and len(new) == 4 and not old & new
    full = old | new
    children = Counter()
    for x in full:
        assert x.bit_count() == 4 and x & (1 << 1) and not x & known.mask(d.O3)
        for p in known.cells(x & ~(1 << 1)):
            children[x ^ (1 << p)] += 1
    complete = {x for x, count in children.items() if count == 119}
    additions = {known.mask(x) for x in d.THIRDS}
    assert complete == set(family.thirds) | additions
    assert not set(family.thirds) & additions and len(complete) == 273
    counts, rows = Counter(), []
    for x3 in sorted(d.THIRDS):
        node = s.third_start(x3)
        assert node["reply"] == 91 and node["o"] == sorted(d.O3)
        per_root = Counter()
        for xp in sorted(d.BOARD - set(x3) - d.O3):
            child = s.third_advance(node, xp, family)
            assert set(child["x"]) == set(x3) | {xp}
            assert child["reply"] in d.BOARD - set(child["x"]) - d.O3
            assert set(child["o"]) == d.O3 | {child["reply"]}
            route = "prior" if child["kind"] == "prior_source" else "new"
            if route == "prior":
                assert known.mask(child["x"]) in old
            else:
                assert known.mask(child["x"]) in new
            per_root[route] += 1
            counts[route] += 1
        assert per_root == {"prior": 118, "new": 1}
        rows.append({"x3": list(x3), "reply3": 91, "prior_children": 118, "new_children": 1})
    assert counts == {"prior": 472, "new": 4}
    known.validate_pins(family.data)
    return {"third_roots": rows, "actual_X4_bindings": 476, "maximum_round": 10,
            "prior_fourth_roots": 45688, "union_fourth_roots": len(full),
            "union_fourth_sha256": known.set_digest(full),
            "prior_third_roots": 269, "union_third_roots": len(complete),
            "union_third_sha256": known.set_digest(complete),
            "premise": "opening_known_sources", "old_source_archives_replayed": False,
            "prior_source_policy_boundary_preserved": True}


def verify():
    begun = monotonic()
    previous_limit = resource.getrlimit(resource.RLIMIT_AS)
    previous = (s.v.defender, s.replay.defender, composition.permanent.defender,
                s.v.cache, s.v.verified_nodes, s.v.nodes, s.v.terminals, s.v.max_round)
    with composition.bounded_runtime():
        proof = data.Proof()
        before = proof.snapshot()
        geometry = d.verify_geometry()
        family = s.Family(proof)
        main_sources = source_verify.verify(proof)
        print("MAIN SOURCES PASSED", main_sources, flush=True)
        corner_sources = corner_verify.sources(family.corner)
        corner_actual, corner_bound = corner_verify.actual_gate(family.corner)
        assert corner_bound == 9
        print("FULL CORNER PASSED", corner_sources, corner_actual, flush=True)
        main = composition.verify(family)
        symmetry = symmetry_gate(family)
        third = corollaries()
        assert proof.snapshot() == before, "Frozen source bytes changed during replay."
    assert resource.getrlimit(resource.RLIMIT_AS) == previous_limit
    now = (s.v.defender, s.replay.defender, composition.permanent.defender,
           s.v.cache, s.v.verified_nodes, s.v.nodes, s.v.terminals, s.v.max_round)
    assert all(a is b for a, b in zip(previous[:5], now[:5])) and previous[5:] == now[5:]
    return {"format": data.FORMAT, "complete": True,
            "canonical_x4": sorted(d.X4), "before_o3": sorted(d.O3), "canonical_reply4": 0,
            "fourth_roots": [list(x) for x in sorted(d.ROOTS)], "fourth_root_count": 4,
            "maximum_round": 9, "fresh_owned_source_replay": True,
            "old_source_archives_replayed": False, "main_sources": main_sources,
            "corner_sources": corner_sources, "corner_actual": corner_actual,
            "main_actual": main["actual_histories"], "symmetry": symmetry, "third_corollaries": third,
            "geometry_main_X6_histories": geometry["normal_x6_histories"],
            "files": before, "seconds": round(monotonic() - begun, 3),
            "peak_rss_kib": resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
            "empty_board_claim": False, "lean_source_certificate_claim": False}


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--report", type=Path)
    args = parser.parse_args()
    result = verify()
    text = json.dumps(result, indent=2) + "\n"
    if args.report:
        args.report.write_text(text)
    print("VERIFIED COMPLETE FOUR-ROOT DEFENSE", text, flush=True)


if __name__ == "__main__":
    main()
