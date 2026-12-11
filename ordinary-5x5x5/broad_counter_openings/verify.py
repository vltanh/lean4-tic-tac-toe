"""Exhaustive new opening bindings into explicitly completed source theorems."""
if not __debug__:
    raise RuntimeError("Assertions are required.")
from collections import Counter
from itertools import product
from pathlib import Path
import argparse
import hashlib
import json
import resource
import time

if __package__:
    from . import strategy as s
else:
    import strategy as s


def encoded(value):
    return (json.dumps(value, sort_keys=True, separators=(",", ":"))+"\n").encode()


def independent_lines():
    result = set()
    for a in product(range(5), repeat=3):
        for delta in product((-1, 0, 1), repeat=3):
            if not any(delta):
                continue
            points = [tuple(a[j]+i*delta[j] for j in range(3)) for i in range(5)]
            if all(0 <= t < 5 for p in points for t in p):
                result.add(frozenset(25*x+5*y+z for x, y, z in points))
    assert len(result) == 109 and result == set(s.LINES)
    assert {s.image(line, True) for line in result} == result
    assert all(s.xy(s.xy(p)) == p for p in s.BOARD)
    assert s.image(s.O3, True) == s.O3 and s.image(s.F, True) == s.F
    assert s.K | {120} in result
    return result


def inventory():
    marker = s.previous
    base, current = marker.base, marker.base.current
    prior = current.parent.previous.Family()
    oldroots, _, _ = current.parent.entries()
    newroots, _, _ = current.entries()
    mask = current.known.mask
    fourths = set(prior.fourths) | {mask(x) for x in current.parent.previous_two.ROOTS}
    fourths |= {mask(x) for x in oldroots} | {mask(x) for x in newroots}
    regular = set(current.frontier.third_closure(fourths))
    thirds = set(prior.thirds) | {mask(x) for x in current.parent.NEW_THIRDS} | regular
    thirds |= {mask(x) for x in base.NEW_THIRDS}
    thirds |= {mask(x) for x in marker.previous.NEW_THIRDS}
    thirds |= {mask(x) for x in marker.NEW_THIRDS}
    old = s.read(s.CASE/"marker114_guard/openings_verified.json")["inventory"]
    assert len(fourths) == 45827 and len(thirds) == 303 and len(regular) == 289
    assert current.known.set_digest(fourths) == old["fourth_sha256"]
    assert current.known.set_digest(thirds) == old["third_sha256"]
    additions = {mask(x) for x in s.THIRDS}-thirds
    thirds |= {mask(x) for x in s.THIRDS}
    assert mask({0, 1, 4}) not in thirds
    prior.pin_check()
    return {"fourths": len(fourths), "prior_thirds": 303, "thirds": len(thirds),
            "new_thirds": len(additions), "fixed_O3_91_thirds": 289,
            "new_third_masks": sorted(additions),
            "fourth_sha256": current.known.set_digest(fourths),
            "third_sha256": current.known.set_digest(thirds),
            "prior_policies_preserved": True, "new_second_move_classes": 0,
            "new_first_move_classes": 0, "complete_default_inventory_player_claimed": False,
            "new_route_has_uniform_early_handoff_bound": False}


def run(guard_module):
    started = last = time.monotonic()
    lines = independent_lines()
    guard = s.import_module(guard_module)
    counts, specials, unique_entries, fixtures = Counter(), set(), set(), {}
    digest = hashlib.sha256()
    with guard.bounded_runtime():
        family = s.Family(guard_module=guard_module, require_receipt=False)
        pins = family.inputs
        combined_inventory = inventory()

        def call(parent, xp):
            child = family.advance(parent, xp)
            x, o = s.cells(parent["x"]), s.cells(parent["o"])
            xx, oo, q = s.cells(child["x"]), s.cells(child["o"]), child["reply"]
            assert xx == x | {xp} and not xx & oo
            assert not any(line <= xx for line in lines)
            if q is None:
                assert child["kind"] == "DRAW" and oo == o and xx | oo == s.BOARD
            else:
                assert q in s.BOARD-xx-o and oo == o | {q} and len(oo) == len(xx)
            if child["kind"] == "OWIN":
                assert any(line <= oo for line in lines)
            counts["actual_calls"] += 1
            digest.update(encoded([parent["x"], parent["o"], xp,
                                   child["x"], child["o"], q, child["kind"]]))
            return child

        def boundary(node, *, retimed=False):
            assert node["kind"] in ("delegate", "permanent", "OWIN")
            if node["kind"] != "delegate":
                return
            source, flip, inner = node["source"], node["flip"], node["inner"]
            x, o = s.cells(inner["x"]), s.cells(inner["o"])
            assert s.image(x, flip) == s.cells(node["x"])
            assert s.image(o, flip) == s.cells(node["o"])
            if source == "broad":
                assert inner == (family.guard.after_sixth(x) if retimed else family.guard.start(x))
            elif source == "general43":
                assert s.F | {43} <= x
                if not retimed:
                    assert inner == family.old43.start(sorted(x))
            elif source == "initial":
                assert not flip and {0, 1, 120} <= x and 124 not in x
                assert all(line & s.K or len(line & x) < 4 for line in lines)
                assert s.initial.start(x, None)[1] == inner
            elif source == "corner":
                assert not flip and {0, 1, 120, 124} <= x
                assert s.corner.start(x, None)[1] == inner
            else:
                assert source == "face" and not flip
                assert s.face.initial(inner["hole"])[1] == inner
            key = (source, flip, tuple(node["x"]), tuple(node["o"]))
            unique_entries.add(key)
            fixture_key = (source, flip, retimed, inner.get("hole"))
            fixtures.setdefault(fixture_key, node)

        for n, x3 in enumerate(sorted(s.THIRDS, key=lambda x: tuple(sorted(x))), 1):
            third = family.start(x3)
            assert third["reply"] == 4 and s.cells(third["o"]) == s.O3
            for xp in sorted(s.BOARD-x3-s.O3):
                fourth = call(third, xp)
                counts["fourth_replies"] += 1
                for yp in sorted(s.BOARD-s.cells(fourth["x"])-s.cells(fourth["o"])):
                    fifth = call(fourth, yp)
                    counts["fifth_replies"] += 1
                    if fifth["kind"] == "OWIN":
                        counts["actual_O5_wins"] += 1
                        continue
                    if fifth["kind"] != "special_fifth":
                        counts[fifth["source"]+"_entries"] += 1
                        boundary(fifth)
                        continue
                    counts["special_fifth_histories"] += 1
                    flip = fifth["flip"]
                    cx = s.image(s.cells(fifth["x"]), flip)
                    for p in sorted(s.BOARD-s.cells(fifth["x"])-s.cells(fifth["o"])):
                        child = call(fifth, p)
                        cp = s.xy(p) if flip else p
                        specials.add((tuple(sorted(cx)), cp))
                        counts["special_sixth_bindings"] += 1
                        expected = "general43" if cp == 43 else "broad"
                        assert child["kind"] == "delegate" and child["source"] == expected
                        counts["special_"+expected] += 1
                        boundary(child, retimed=True)
            if time.monotonic()-last >= 15:
                print(json.dumps({"phase": "opening_bindings", "thirds": n,
                                  "fifths": counts["fifth_replies"],
                                  "seconds": time.monotonic()-started}), flush=True)
                last = time.monotonic()

        expected = {"fourth_replies": 14280, "fifth_replies": 1670760,
                    "actual_O5_wins": 1601496, "broad_entries": 27596,
                    "general43_entries": 238, "initial_entries": 40698,
                    "corner_entries": 702, "face_entries": 18,
                    "special_fifth_histories": 12, "special_sixth_bindings": 1380,
                    "special_general43": 12, "special_broad": 1368}
        assert all(counts[k] == value for k, value in expected.items()), dict(counts)
        assert len(specials) == 345
        prefix_digest = digest.hexdigest()
        # Earlier source theorems already cover their full continuations.
        # These calls exercise the actual new wrapper at each interface only.
        for key, node in sorted(fixtures.items(), key=lambda item: repr(item[0])):
            xp = min(s.BOARD-s.cells(node["x"])-s.cells(node["o"]))
            call(node, xp)
            counts["delegated_interface_samples"] += 1
        # Odd full boards have one more X mark; retain that legal draw when
        # a delegated ordinary controller reaches its terminal boundary.
        draw_x = frozenset((0,1,2,4,6,8,13,18,22,24,25,31,33,35,38,39,41,
                           42,44,45,48,50,52,54,56,58,59,60,65,67,68,69,71,
                           73,74,76,78,79,80,82,84,86,87,90,91,92,93,98,
                           103,104,106,107,111,112,114,115,116,117,119,
                           120,121,122,123))
        draw_o = s.BOARD-draw_x
        assert len(draw_x) == 63 and len(draw_o) == 62
        assert not any(line <= draw_x or line <= draw_o for line in lines)
        draw = {"kind": "DRAW", "reply": None, "x": sorted(draw_x), "o": sorted(draw_o)}
        for flip in (False, True):
            adopted = family.adopt("broad", draw, None, flip)
            assert adopted["kind"] == "DRAW" and adopted["reply"] is None
            assert s.cells(adopted["x"]) == s.image(draw_x, flip)
            assert s.cells(adopted["o"]) == s.image(draw_o, flip)
            counts["full_board_draw_adoptions"] += 1
        family.pin_check()
        assert pins == s.proof_inputs(guard_module)
    assert resource.getrusage(resource.RUSAGE_SELF).ru_maxrss <= 240*1024
    return {"format": s.FORMAT, "complete": True, "guard_module": guard_module,
            "complete_target_thirds": 120, "target_thirds": [sorted(x) for x in sorted(s.THIRDS, key=lambda x: tuple(sorted(x)))],
            "outside_route_third": [0, 1, 4], "whole_second_move_class_claimed": False,
            "empty_board_claimed": False, "inventory": combined_inventory,
            "counts": dict(sorted(counts.items())), "unique_source_boundaries": len(unique_entries),
            "unique_special_sixth_bindings": len(specials),
            "prefix_binding_sha256": prefix_digest, "complete_binding_sha256": digest.hexdigest(),
            "all_new_pre_source_moves_executed": True,
            "prior_completed_source_theorems_are_explicit_premises": True,
            "prior_source_archives_replayed": False, "all_future_histories_executed": False,
            "uniform_early_pure_handoff_bound_claimed": False,
            "new_concrete_Lean_theorem_claimed": False, "proof_inputs": pins}, {
            "seconds": time.monotonic()-started,
            "peak_rss_kib": resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--guard-module", default=s.DEFAULT_GUARD)
    parser.add_argument("--report", type=Path, default=s.HERE/"verified.json")
    args = parser.parse_args()
    report, metrics = run(args.guard_module)
    raw = (json.dumps(report, sort_keys=True, indent=2)+"\n").encode()
    if args.report.exists():
        assert args.report.read_bytes() == raw
    else:
        args.report.write_bytes(raw)
    print(json.dumps({"complete": True, "receipt": str(args.report),
                      "sha256": hashlib.sha256(raw).hexdigest(),
                      "inventory": report["inventory"], **metrics}), flush=True)


if __name__ == "__main__":
    main()
