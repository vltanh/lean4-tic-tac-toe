"""Exact early104 composition bindings over completed source premises.

The default gate executes every initial and next-arrival interface, while the
providers' completed proofs cover their future finite books. Geometry-only
mode cannot construct a completed Family or issue a completed receipt.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
from collections import Counter
from itertools import combinations
from math import comb
from pathlib import Path
import argparse
import hashlib
import json
import resource
import time
if __package__:
    from . import source as s
else:
    import source as s
d,runtime = s.d,s.runtime


def independent_lines():
    coordinates = [(p//25,p//5%5,p%5) for p in range(125)]
    result = set()
    for a,b in combinations(range(125),2):
        delta = tuple(coordinates[b][j]-coordinates[a][j] for j in range(3))
        if all(t in (-4,0,4) for t in delta):
            line = frozenset(sum((coordinates[a][j]+k*delta[j]//4)*(25,5,1)[j]
                                 for j in range(3)) for k in range(5))
            assert len(line) == 5 and line <= d.BOARD
            result.add(line)
    assert len(result) == 109
    assert result == set(d.LINES) == set(map(frozenset,runtime.proof.v.LINES))
    return tuple(sorted(result,key=lambda e:tuple(sorted(e))))


def progress(phase,**values):
    print(json.dumps({"phase":phase,**values,**runtime.collect_and_check()},sort_keys=True),flush=True)


def bitset(x):
    return sum(1<<p for p in x)


def holes(x,o,lines):
    return {next(iter(line-x)) for line in lines if not line&o and len(line&x) == 4}


def index_of(x,base,positions,degree):
    assert base <= x and len(x-base) == degree
    indices = sorted(positions[p] for p in x-base)
    return sum(comb(p,j+1) for j,p in enumerate(indices))


def route(x,before,lines):
    current = holes(x,before,lines)
    assert len(current) <= 1
    if current:
        h, = current
        assert h in d.FORCED_HOLES and not x&{91,100}
        return "forced",h
    if 100 in x:
        return ("owned91",31) if 91 in x else ("own100",91)
    return "main",100


def bound_payload(node):
    x,o = s.shape(node)
    assert node["phase"] == "provider" and node["provider"] in ("main","guard")
    payload = node["payload"]
    assert (node["mode"],node["remaining"],node["x"],node["o"]) == (
        payload["mode"],payload["remaining"],payload["x"],payload["o"])
    assert s.shape(payload) == (x,o)
    return x,o


def bindings(ghost,family=None):
    lines = independent_lines()
    line_bits = tuple(bitset(line) for line in lines)
    base = frozenset({0,1,4,104,ghost})
    before = frozenset({3,20,33,62,93,186-ghost})
    variables = tuple(sorted(d.BOARD-base-before))
    assert len(variables) == 114 and (base,before,variables) == (
        d.frame(ghost).base,d.frame(ghost).before,d.frame(ghost).variables)
    positions = {p:i for i,p in enumerate(variables)}
    main_before,own_before = before|{100},before|{91}
    main_vars = tuple(sorted(d.BOARD-base-main_before))
    own_base = base|{100}
    own_vars = tuple(sorted(d.BOARD-own_base-own_before))
    main_positions = {p:i for i,p in enumerate(main_vars)}
    own_positions = {p:i for i,p in enumerate(own_vars)}
    assert len(main_vars) == 113 and len(own_vars) == 112
    h7_usage = bytearray(d.H7_TOTAL)
    h7_nodes = [None]*d.H7_TOTAL if family is not None else None
    main_usage,main_swaps = bytearray(d.MAIN_TOTAL),bytearray(d.MAIN_TOTAL)
    own_usage,own_swaps = bytearray(d.OWN100_TOTAL),bytearray(d.OWN100_TOTAL)
    owned91_usage = bytearray(125)
    forced = {}
    digest,swap_digest = hashlib.sha256(),hashlib.sha256()
    counts,observed_depths = Counter(),Counter()
    fixtures,deep_fixtures = {},{}
    for p in variables:
        x6 = base|{p}
        assert len(x6) == 6 and not any(line <= x6 for line in lines)
        assert not holes(x6,before,lines)
        if family is not None:
            parent = family.start(x6)
            assert s.shape(parent) == (x6,before)
            assert parent["phase"] == "H6" and parent["remaining"] == family.depths["H6"]
        counts["H6_roots"] += 1
        for xp in variables:
            if xp == p:
                continue
            x7 = x6|{xp}
            index = index_of(x7,base,positions,2)
            kind,q = route(x7,before,lines)
            assert q in d.BOARD-x7-before
            if family is not None:
                actual_q,node = family.step(parent,xp)
                assert actual_q == q and s.shape(node) == (x7,before|{q})
                assert node["remaining"] < parent["remaining"]
                if h7_nodes[index] is None:
                    h7_nodes[index] = node
                else:
                    assert h7_nodes[index] == node
            h7_usage[index] += 1
            counts["ordered_H6_H7_bindings"] += 1
    assert counts["H6_roots"] == 114 and counts["ordered_H6_H7_bindings"] == 12882
    assert h7_usage.count(2) == 6441
    for j in range(1,114):
        for i in range(j):
            index = i+comb(j,2)
            x7 = base|{variables[i],variables[j]}
            xb = bitset(x7)
            assert not any(e & xb == e for e in line_bits)
            kind,q7 = route(x7,before,lines)
            o7 = before|{q7}
            assert not holes(x7,o7,lines)
            counts["H7_"+kind] += 1
            fixtures.setdefault(kind,x7)
            if kind == "forced":
                forced[index] = q7
            if family is not None:
                node = h7_nodes[index]
                assert s.shape(node) == (x7,o7)
                observed_depths[node["remaining"]] += 1
                if kind in ("own100","owned91"):
                    guard_q,payload = family.guard.reply(x7)
                    assert guard_q == q7 and node["payload"] == payload
                    bound_payload(node)
            arrivals = tuple(sorted(d.BOARD-x7-o7))
            assert len(arrivals) == 111
            for xp in arrivals:
                x8 = x7|{xp}
                x8b = xb|(1<<xp)
                assert not any(e & x8b == e for e in line_bits)
                source_index = None
                if kind == "main":
                    source_index = index_of(x8,base,main_positions,3)
                    assert source_index not in d.MAIN_WINS
                    main_usage[source_index] += 1
                    expected_provider = "main"
                elif kind == "own100":
                    source_index = index_of(x8,own_base,own_positions,2)
                    own_usage[source_index] += 1
                    expected_provider = "guard"
                elif kind == "owned91":
                    owned91_usage[xp] += 1
                    expected_provider = "guard"
                elif xp != 100:
                    assert 100 not in x8
                    source_index = index_of(x8,base,main_positions,3)
                    assert source_index not in d.MAIN_WINS
                    assert holes(x8,main_before,lines) == {q7}
                    main_swaps[source_index] += 1
                    expected_provider = "main"
                    counts["forced_swap_main"] += 1
                else:
                    assert 91 not in x8
                    source_index = index_of(x8,own_base,own_positions,2)
                    assert holes(x8,own_before,lines) == {q7}
                    own_swaps[source_index] += 1
                    expected_provider = "guard"
                    counts["forced_swap_own100"] += 1
                if family is not None:
                    q8,child = family.step(node,xp)
                    assert type(q8) is int and q8 in d.BOARD-x8-o7
                    assert bound_payload(child) == (x8,o7|{q8})
                    assert child["provider"] == expected_provider
                    assert child["remaining"] < node["remaining"] or node["remaining"] == child["remaining"] == 0
                    if kind == "forced":
                        if xp != 100:
                            source_q,payload = family.main.reply(x8)
                            assert source_q == q7 and q8 == 100
                        else:
                            source_q,payload = family.guard.reply_own100_h8(x8)
                            assert source_q == q7 and q8 == 91
                        assert child["payload"] == payload
                        swap_digest.update(d.encoded([index,xp,source_q,q8,child]))
                    if child["remaining"] and expected_provider not in deep_fixtures:
                        deep_fixtures[expected_provider] = child
                    digest.update(d.encoded([index,xp,source_index,q8,child["mode"],
                                             child["remaining"],expected_provider]))
                else:
                    digest.update(d.encoded([index,xp,kind,source_index,expected_provider]))
                counts["ordered_H7_H8_bindings"] += 1
            if (index+1)%512 == 0:
                progress("early104_bindings",ghost=ghost,H7=index+1,
                         H8_bindings=counts["ordered_H7_H8_bindings"],source_dependent=family is not None)
    assert counts["H7_main"] == 6322 and counts["H7_own100"] == 112
    assert counts["H7_owned91"] == 1 and counts["H7_forced"] == 6
    assert set(forced.values()) == d.FORCED_HOLES and len(forced) == 6
    assert counts["ordered_H7_H8_bindings"] == 714951
    assert main_usage.count(0) == 2 and all(main_usage[i] == 0 for i in d.MAIN_WINS)
    assert main_usage.count(2) == 660 and main_usage.count(3) == 233474
    assert sum(main_usage) == 701742
    assert main_swaps.count(1) == 660 and main_swaps.count(0) == d.MAIN_TOTAL-660
    assert all((a == 2) == (b == 1) for a,b in zip(main_usage,main_swaps))
    assert own_usage.count(2) == 6216 and sum(own_usage) == 12432
    assert own_swaps.count(1) == 6 and own_swaps.count(0) == 6210
    assert owned91_usage.count(1) == 111 and owned91_usage.count(0) == 14
    assert counts["forced_swap_main"] == 660 and counts["forced_swap_own100"] == 6
    if family is not None:
        assert max(observed_depths) == family.depths["H6"]-1
    summary = {
        "counts":dict(sorted(counts.items())),"forced_H7_replies":{str(i):q for i,q in sorted(forced.items())},
        "main_raw_states":234136,"main_required_states":234134,
        "main_unreachable_X_win_indices":sorted(d.MAIN_WINS),
        "main_normal_multiplicity":{"2":660,"3":233474},
        "main_normal_bindings":701742,"main_retimed_bindings":660,
        "all_main_required_states_have_three_total_lookup_bindings":True,
        "own100_states":6216,"own100_normal_multiplicity":2,
        "own100_normal_bindings":12432,"own100_retimed_bindings":6,
        "owned91_bindings":111,"forced_H7_H8_bindings":666,
        "each_H7_has_111_arrivals":True,"each_H7_has_two_H6_predecessors":True,
        "source_dependent_calls_executed":family is not None,
        "observed_H7_remaining_counts":dict(sorted(observed_depths.items())),
        "binding_sha256":digest.hexdigest(),"exact_swap_payload_sha256":swap_digest.hexdigest(),
    }
    return summary,fixtures,deep_fixtures


def full_play(family,policy,name,first=()):
    x,o = s.shape(policy)
    initial = len(x)
    calls,pure_steps,virtual_wins = 0,0,0
    supplied = list(first)
    while policy["mode"] != "DRAW":
        x,o = s.shape(policy)
        available = sorted(d.BOARD-x-o)
        assert available
        xp = supplied.pop(0) if supplied else (available[-1] if calls%2 else available[0])
        assert xp in available
        pure_steps += policy["mode"] == "pure"
        q,child = family.step(policy,xp)
        xx,oo = s.shape(child)
        assert xx == x|{xp} and not d.won(xx)
        if q is None:
            assert child["mode"] == "DRAW" and oo == o and xx|o == d.BOARD
        else:
            assert type(q) is int and q in d.BOARD-xx-o and oo == o|{q}
            assert child["remaining"] < policy["remaining"] or policy["remaining"] == child["remaining"] == 0
            virtual_wins += d.won(oo)
        policy = child
        calls += 1
        assert calls <= 63-initial
    assert not supplied and calls == 63-initial and pure_steps > 0
    return {"name":name,"source_calls":calls,"pure_steps":pure_steps,
            "positions_with_virtual_O_win":virtual_wins,
            "full_board_X":63,"full_board_O":62,"no_X_win":True}


def continuation_fixtures(family,fixtures,deep):
    reports = []
    for name in ("main","own100","owned91","forced_main","forced_own100"):
        x7 = fixtures["forced" if name.startswith("forced") else name]
        extra = sorted(x7-family.base)
        assert len(extra) == 2
        x6 = family.base|{extra[0]}
        policy = family.start(x6)
        first = [extra[1]]
        if name.startswith("forced"):
            h, = holes(x7,family.before,independent_lines())
            incoming = 100 if name == "forced_own100" else min(d.BOARD-x7-family.before-{h,100})
            first.append(incoming)
        reports.append(full_play(family,policy,name,first))
    for provider,policy in sorted(deep.items()):
        reports.append(full_play(family,policy,"retained_finite_"+provider))
    return reports


def run(ghost,geometry_only=False):
    started = time.monotonic()
    state = runtime.state()
    if geometry_only:
        pins = s.code_inputs()
        with runtime.bounded_runtime():
            summary,_,_ = bindings(ghost)
        assert runtime.state() == state and s.code_inputs() == pins
        report = {"format":"LAST4-EARLY104-CONDITIONAL-COMPOSITION-GEOMETRY-V1",
                  "ghost":ghost,"complete_source":False,"complete_third":False,
                  "provider_contracts_are_unproved_hypotheses":True,
                  "no_source_family_constructed":True,"source_archives_replayed":False,
                  "bindings":summary,"proof_inputs":pins}
    else:
        root = s.folder(ghost)
        with runtime.bounded_runtime():
            family = s._SourceBoundFamily(ghost)
            pins = family.proof_inputs()
            summary,fixtures,deep = bindings(ghost,family)
            plays = continuation_fixtures(family,fixtures,deep)
            family.pin_check()
            assert family.proof_inputs() == pins
            progress("early104_composition_complete",ghost=ghost,
                     H7_H8_bindings=summary["counts"]["ordered_H7_H8_bindings"])
        assert runtime.state() == state and s.proof_inputs(root) == pins
        class DeliberateExit(Exception):
            pass
        try:
            with runtime.bounded_runtime():
                with runtime.bounded_runtime():
                    raise DeliberateExit()
        except DeliberateExit:
            pass
        assert runtime.state() == state
        report = {"format":s.FORMAT,"ghost":ghost,"complete_source":True,"complete_third":False,
                  "base_x5":sorted(family.base),"before_o6":sorted(family.before),
                  "H6_roots":114,"H7_states":6441,"ordered_H6_H7_bindings":12882,
                  "ordered_H7_H8_bindings":714951,"provider_contracts_complete":True,
                  "source_archives_replayed":False,"completed_provider_receipts_are_explicit_premises":True,
                  "all_provider_payloads_preserved":True,"virtual_OWIN_never_accepted":True,
                  "all_future_provider_books_replayed":False,"bindings":summary,
                  "depths":family.depths,"max_start_remaining":family.depths["H6"],
                  "max_reply_remaining":family.depths["H6"]-1,
                  "pure_full_board_fixtures":plays,"runtime_restored_after_normal_and_nested_exception":True,
                  "unresolved":[],"proof_inputs":pins}
    performance = {"seconds":time.monotonic()-started,
                   "peak_rss_kib":resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
                   **runtime.collect_and_check()}
    return report,performance


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--ghost",type=int,choices=(63,123),required=True)
    parser.add_argument("--geometry-only",action="store_true")
    parser.add_argument("--report",type=Path)
    args = parser.parse_args()
    if args.geometry_only:
        assert args.report is None or args.report.name != "verified.json"
    report,performance = run(args.ghost,args.geometry_only)
    output = args.report if args.geometry_only else (args.report or s.folder(args.ghost)/"verified.json")
    if output is not None:
        output = output.resolve()
        assert output not in {(d.ROOT/name).resolve() for name in report["proof_inputs"]}
        raw = d.encoded(report)
        if output.exists():
            assert output.read_bytes() == raw
        else:
            output.parent.mkdir(parents=True,exist_ok=True)
            output.write_bytes(raw)
        print(json.dumps({"report":str(output),"sha256":hashlib.sha256(raw).hexdigest(),
                          "complete_source":report["complete_source"],**performance},sort_keys=True),flush=True)
    else:
        print(json.dumps({"result":report,**performance},sort_keys=True),flush=True)
