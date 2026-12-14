"""Exact physical binding gate for the endpoint-zero fourth-root controller.

The default package gate first replays every original source, then checks
the actual setup and all X7 arrivals here. No private receipt is a premise.
"""
if not __debug__:
    raise RuntimeError("Assertions are required.")

from collections import Counter
import json
from pathlib import Path
import resource
from time import monotonic

from . import proof, main
from . import strategy as s

HERE = Path(__file__).resolve().parent
BOARD, LINES, BASE = s.BOARD, s.LINES, s.BASE


def moves():
    assert {s.xy(p) for p in BOARD} == set(BOARD)
    assert all(s.xy(s.xy(p)) == p for p in BOARD)
    assert {frozenset(s.xy(p) for p in line) for line in LINES} == set(LINES)
    assert {s.xy(p) for p in BASE} == BASE and {s.xy(p) for p in s.O4} == s.O4
    assert s.xy(24) == 104 and s.xy(100) == 20
    # Test each support-cell basis vector, so every five-mask allocation
    # follows by union with its exact layer and slicing-axis map.
    checked = 0
    for swap in (False, True):
        motion = s.xy if swap else lambda p: p
        for axis in range(3):
            for p in BOARD:
                z = proof.v.ORIENTED[axis][p]
                masks = [0] * 5
                masks[z % 5] = 1 << (z // 5)
                new_axis, transported = s.transport_certificate([axis, masks], swap)
                support = {q for q in BOARD if transported[proof.v.ORIENTED[new_axis][q] % 5]
                           >> (proof.v.ORIENTED[new_axis][q] // 5) & 1}
                assert support == {motion(p)}
                checked += 1
    assert checked == 750
    return checked


def check_transition(parent, xp, child):
    x, o = set(parent["x"]), set(parent["o"])
    xx, oo = set(child["x"]), set(child["o"])
    q = child["reply"]
    assert type(xp) is int and xp in BOARD - x - o
    assert type(q) is int and q in BOARD - x - o - {xp}
    assert child["x"] == sorted(xx) and child["o"] == sorted(oo)
    assert xx == x | {xp} and oo == o | {q} and len(xx) == len(oo)
    assert not xx & oo and not proof.won(xx) and len(oo) <= 9
    if child["kind"] == "OWIN":
        assert proof.won(oo)


def geometry():
    counts = Counter()
    first = s.start()
    assert first["x"] == sorted(BASE) and first["o"] == sorted(s.O4) and first["reply"] == 3
    for p in BOARD - BASE - s.O4:
        swap = p in (24, 100)
        motion = s.xy if swap else lambda a: a
        x5 = {motion(a) for a in BASE | {p}}
        assert not proof.won(x5) and not proof.holes(x5, s.O5)
        assert not x5 & {24, 100}
        for q in BOARD - x5 - s.O5:
            x6 = x5 | {q}
            assert not proof.won(x6)
            hs = proof.holes(x6, s.O5)
            assert len(hs) <= 1
            if hs:
                h, = hs
                assert h in (30, 60, 90) and main.live_bound(x6, s.O5 | {h}) <= 2
                counts["first_block"] += 1
            elif q == 100:
                counts["collision" if 104 in x6 else "early100"] += 1
            else:
                assert not x6 & main.BEFORE and not proof.holes(x6, main.BEFORE)
                counts["main"] += 1
    assert counts == {"main": 13332, "early100": 115, "collision": 2, "first_block": 6}
    return counts


def replay(data, normal_report, *, sources_replayed=False):
    begun = monotonic()
    basis = moves()
    counts = geometry()
    assert normal_report["complete"] is True and normal_report["maximum_round"] == 9
    assert normal_report["nonwinning_positions"] == 246904
    histories, calls = 0, 0
    checked_certificates = set()
    actual_continuations = {}
    kinds, sixths = Counter(), Counter()
    previous_replay = main.replay.defender
    with proof.bounded_runtime() as exact:
        main.replay.defender = exact
        try:
            family = s.Family(data)
            first = s.start()
            for p5 in sorted(BOARD - set(first["x"]) - set(first["o"])):
                fifth = s.advance(first, p5, family)
                check_transition(first, p5, fifth); calls += 1
                assert fifth["kind"] == "canonical" and fifth["child"]["kind"] == "after_five"
                for p6 in sorted(BOARD - set(fifth["x"]) - set(fifth["o"])):
                    sixth = s.advance(fifth, p6, family)
                    check_transition(fifth, p6, sixth); calls += 1
                    assert sixth["kind"] == "canonical"
                    c6 = sixth["child"]
                    sixths[c6["kind"]] += 1
                    for p7 in BOARD - set(sixth["x"]) - set(sixth["o"]):
                        seventh = s.advance(sixth, p7, family)
                        check_transition(sixth, p7, seventh)
                        histories += 1; calls += 1
                        kinds[seventh["kind"]] += 1
                        if seventh["kind"] == "handoff":
                            key = (tuple(seventh["x"]), tuple(seventh["o"]),
                                   seventh["certificate"][0], tuple(seventh["certificate"][1]))
                            if key not in checked_certificates:
                                proof.v.check_cert(set(seventh["x"]), set(seventh["o"]), seventh["certificate"])
                                checked_certificates.add(key)
                        elif seventh["kind"] == "canonical":
                            child = seventh["child"]
                            # Normal continuations are already exhaustively
                            # checked by the frozen main gate. Exceptional
                            # source books and first-block retimings receive
                            # literal physical follow-up checks below.
                            if child["kind"] in ("early_guard", "collision") or c6["kind"] == "first_block":
                                key = (seventh["swap"], tuple(seventh["x"]), tuple(seventh["o"]), child["kind"])
                                actual_continuations[key] = seventh
                        else:
                            assert seventh["kind"] in ("OWIN", "permanent")
                print("BOUND FIFTH ROOT", p5, histories, round(monotonic() - begun, 2), flush=True)
            assert histories == 117 * 115 * 113 == 1520415
            assert sixths == {"after_six": 13332, "early_guard": 115, "collision": 2, "first_block": 6}
            later_calls = 0
            for state in actual_continuations.values():
                for xp in BOARD - set(state["x"]) - set(state["o"]):
                    child = s.advance(state, xp, family)
                    check_transition(state, xp, child)
                    calls += 1; later_calls += 1
                    if child["kind"] == "handoff":
                        proof.v.check_cert(set(child["x"]), set(child["o"]), child["certificate"])
                    elif child["kind"] == "permanent":
                        main.replay.check_policy(child)
                    elif child["kind"] == "canonical":
                        # A late H9 book or a pending counter has one turn
                        # left. Enumerate every legal physical ninth move.
                        assert len(child["o"]) == 8
                        for z in BOARD - set(child["x"]) - set(child["o"]):
                            leaf = s.advance(child, z, family)
                            check_transition(child, z, leaf)
                            calls += 1; later_calls += 1
                            assert leaf["kind"] in ("handoff", "permanent", "OWIN")
                            if leaf["kind"] == "handoff":
                                proof.v.check_cert(set(leaf["x"]), set(leaf["o"]), leaf["certificate"])
                            elif leaf["kind"] == "permanent":
                                main.replay.check_policy(leaf)
                    else:
                        assert child["kind"] == "OWIN"
            family.main._policies.clear()
        finally:
            main.replay.defender = previous_replay
    report = {"complete": sources_replayed, "geometry_only": False,
              "binding_only": not sources_replayed, "source_binding_checked": True,
              "original_sources_replayed_by_default_gate": sources_replayed, "empty_board_complete": False,
              "scope": "Exact fourth root X={0,1,4,120}, O={33,62,91}",
              "x4": sorted(BASE), "o3": sorted(s.O3), "first_reply": 3,
              "x5_roots": 117, "x5_x6_histories": 13455, "x5_x6_x7_histories": histories,
              "classes": dict(counts), "maximum_round": 9,
              "source_basis_checks": basis, "fresh_physical_certificates": len(checked_certificates),
              "later_actual_calls": later_calls, "actual_adapter_calls": calls,
              "seconds": round(monotonic() - begun, 3),
              "peak_rss_kib": resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    label = ("VERIFIED ENDPOINT-ZERO ORDINARY CONTROLLER" if sources_replayed else
             "VERIFIED PHYSICAL BINDINGS ONLY; ORIGINAL SOURCES NOT REPLAYED")
    print(label, json.dumps(report), flush=True)
    return report

