"""Complete actual last4 composition from separately completed pure sources.

This gate does not repeat the source minimax archives. It validates their exact
completed receipts, exhausts every setup/interception entry, and binds every
two-sided root to the pinned general counter theorem. Concrete continuations
exercise the finite-policy and ordinary termination interfaces. It asserts no
fixed early handoff round and makes no claim that external source data are Lean
kernel certificates.
"""
if not __debug__:
    raise RuntimeError("Assertions required.")
from copy import deepcopy
from itertools import combinations
from pathlib import Path
import argparse
import hashlib
import json
import resource
import time
if __package__:
    from . import controller as c
    from . import controller_geometry as binding
else:
    import controller as c
    import controller_geometry as binding

def progress(phase,**values):
    print(json.dumps({"phase":phase,**values,**c.runtime.collect_and_check()},
                     sort_keys=True),flush=True)

def independent_lines():
    coords = [(p//25,p//5%5,p%5) for p in range(125)]
    result = set()
    for a,b in combinations(range(125),2):
        delta = tuple(coords[b][j]-coords[a][j] for j in range(3))
        if all(v in (-4,0,4) for v in delta):
            line = frozenset(sum((coords[a][j]+k*delta[j]//4)*(25,5,1)[j]
                                 for j in range(3)) for k in range(5))
            assert len(line) == 5
            result.add(line)
    assert len(result) == 109 and result == set(c.g.LINES) == set(c.c.LINES)
    assert {c.g.image(line,True) for line in result} == result
    return result

def check_bound(policy):
    x,o = c.c.policy_shape(policy)
    assert policy["origin"] in (
        "primary41","primary83","early10463","early104123",*c.FIBERS,"literals")
    payload = policy["payload"]
    assert (policy["mode"],policy["remaining"],policy["x"],policy["o"]) == (
        payload["mode"],payload["remaining"],payload["x"],payload["o"])
    assert c.c.policy_shape(payload) == (x,o)
    assert payload["mode"] in ("pure","dispatch","book","DRAW")
    return x,o

def fresh_actual_policy(family,state):
    """One independent actual certificate check whenever a flat policy is exposed."""
    if state["kind"] != "mapped":
        return 0
    inner,flip = c.unwrap(state)
    if inner["kind"] == "policy":
        bound = inner["policy"]
        occupied = check_bound(bound)
        payload = bound["payload"]
        if payload["mode"] != "pure":
            return 0
        seen = set()
        while "certificate" not in payload:
            assert id(payload) not in seen
            seen.add(id(payload))
            assert payload["mode"] == "pure" and payload["remaining"] == 0
            assert c.c.policy_shape(payload) == occupied
            payload = payload["payload"]
            assert isinstance(payload,dict)
        assert payload["mode"] == "pure" and payload["remaining"] == 0
        assert c.c.policy_shape(payload) == occupied
        cert = family.endpoint.module.transport_certificate(payload["certificate"],flip)
        c.proof.v.check_cert(set(state["x"]),set(state["o"]),cert)
        return 1
    if inner["kind"] == "endpoint0":
        source = inner["source"]
        if source["kind"] in ("handoff","certificate"):
            assert not flip
            c.proof.v.check_cert(set(state["x"]),set(state["o"]),source["certificate"])
            return 1
    return 0

def source_forced_dispatch_fixtures(family):
    """Bind each primary forced H7 entry through an actual one-owned setup."""
    rows = []
    checks = calls = 0
    for ghost in (41,83):
        provider = family.providers["primary"+str(ghost)]
        assert len(provider.late) == 56
        for index in sorted(provider.late):
            x7 = provider.frame.decode(index)
            extra = sorted(x7-c.F-{ghost})
            assert len(extra) == 3
            state = family.start()
            for xp in (ghost,*extra):
                state = family.advance(state,xp)
                calls += 1
            q = provider.late[index]["reply"]
            assert state["reply"] == q and c.cells(state["x"]) == x7
            assert c.cells(state["o"]) == provider.before|{q}
            if state["kind"] == "mapped":
                inner,flip = c.unwrap(state)
                assert not flip and inner["kind"] == "policy"
                policy = inner["policy"]
                assert policy["origin"] == "primary"+str(ghost)
                assert policy["mode"] == "book" and policy["remaining"] == 1
                assert policy["payload"]["node"] == provider.late[index]["node"]
                xp = min(c.BOARD-c.cells(state["x"])-c.cells(state["o"]))
                child = family.advance(state,xp)
                calls += 1
                assert child["kind"] in ("mapped","OWIN")
                checks += fresh_actual_policy(family,child)
                terminal_mode = child.get("phase",child["kind"])
            else:
                assert state["kind"] == "OWIN"
                terminal_mode = "OWIN"
            rows.append([ghost,index,q,terminal_mode])
        progress("primary_forced_interfaces",ghost=ghost,parents=len(rows))
    assert len(rows) == 112
    return {"parents":112,"actual_calls":calls,"fresh_actual_flat_checks":checks,
            "binding_sha256":hashlib.sha256(c.encoded(rows)).hexdigest()}

def pending_finite_fixture(family):
    """Exercise retention of a real finite child at a safe counter position.

    This is a helper-interface fixture. Its hypothetical first commitment need
    not be the move selected by the equality branch at that same root.
    """
    provider = family.providers["primary41"]
    for index in sorted(provider.late):
        x7 = provider.frame.decode(index)
        extras = sorted(x7-c.F-{41})
        for xp in extras:
            x5 = x7-{41,xp}
            xx = x5|{xp}
            if c.c.holes(xx,c.D):
                continue
            state = family._fifth(x5)
            assert state["kind"] == "dual"
            qa,child = family.counter.step(state["left"],xp)
            if child["mode"] != "book":
                continue
            assert child["remaining"] == 1
            pending = family.counter.pending(xx,c.D,83,41,qa,child)
            assert pending["kind"] == "pending" and pending["child"] == child
            adopted = family.counter.advance(pending,41)
            assert adopted["kind"] in ("policy","OWIN")
            assert c.cells(adopted["x"]) == x7
            assert c.cells(adopted["o"]) == c.D|{83,qa}
            if adopted["kind"] == "policy":
                assert adopted["policy"] == child
                next_x = min(c.BOARD-x7-c.cells(adopted["o"]))
                result = family.counter.advance(adopted,next_x)
                assert result["kind"] in ("policy","OWIN")
                if result["kind"] == "policy":
                    assert result["policy"]["mode"] == "pure"
                    payload = result["policy"]["payload"]
                    c.proof.v.check_cert(set(result["x"]),set(result["o"]),payload["certificate"])
            return {"exercised":True,"provider":"primary41","index":index,
                    "incoming_X6":xp,"committed_O6":83,"forced_X7":41,
                    "saved_O7":qa,"retained_remaining":1,
                    "full_payload_preserved":True,
                    "fixture_is_not_an_exhaustive_runtime_path_census":True}
    return {"exercised":False,"reason":"No quiet actual first-arrival book fixture in this completed table.",
            "generic_finite_counter_argument_still_required":True}

PLAY_PREFIXES = (
 ("normal_dual",(2,5)),
 ("one_primary",(41,2,5)),
 ("both_primary",(41,83,2)),
 ("literal_A",(41,83,93)),
 ("early104",(2,104,63)),
 ("literal_B",(63,104,123)),
 ("corner_secondary",(93,104,43,81)),
 ("literal_C",(93,104,100)),
 ("XY20",(20,104)),
 ("XY104",(104,20)),
 ("old_endpoint",(120,2)),
)

def full_plays(family,lines):
    reports = []
    total_calls = flat_checks = 0
    for style,(name,prefix) in enumerate(PLAY_PREFIXES):
        state = family.start()
        calls = finite_policies = 0
        for xp in prefix:
            assert state["kind"] not in ("OWIN","DRAW")
            state = family.advance(state,xp)
            calls += 1
            flat_checks += fresh_actual_policy(family,state)
        while state["kind"] not in ("OWIN","DRAW"):
            x,o = c.cells(state["x"]),c.cells(state["o"])
            available = sorted(c.BOARD-x-o)
            assert available and len(x) == len(o) and not x&o
            inner,flip = c.unwrap(state)
            if inner["kind"] == "pending":
                pick = inner["forced_x"]
                xp = c.g.xy(pick) if flip else pick
            elif inner["kind"] == "dual":
                pick = inner["endpoints"][style%2]
                xp = c.g.xy(pick) if flip else pick
            else:
                xp = available[-1] if style%3 == 1 else available[0]
            assert xp in available
            state = family.advance(state,xp)
            calls += 1
            assert not any(line <= c.cells(state["x"]) for line in lines)
            flat_checks += fresh_actual_policy(family,state)
            if state["kind"] == "mapped":
                inner,_ = c.unwrap(state)
                if inner["kind"] == "policy":
                    finite_policies += inner["policy"]["remaining"] > 0
            assert calls <= 60
        if state["kind"] == "OWIN":
            assert any(line <= c.cells(state["o"]) for line in lines)
        else:
            assert state["reply"] is None and c.cells(state["x"])|c.cells(state["o"]) == c.BOARD
        total_calls += calls
        reports.append({"name":name,"opponent_prefix":list(prefix),"actual_calls":calls,
                        "result":state["kind"],"X_marks":len(state["x"]),"O_marks":len(state["o"]),
                        "finite_policy_arrivals_after_prefix":finite_policies})
        progress("ordinary_play",name=name,result=state["kind"],calls=calls)
    return reports,total_calls,flat_checks

def run():
    started = time.monotonic()
    before = c.runtime.state()
    pins = c.proof_inputs()
    with c.runtime.bounded_runtime():
        lines = independent_lines()
        family = c._SourceBoundFamily()
        assert family.inputs == pins
        checked_duals = 0
        def check_dual(state):
            nonlocal checked_duals
            x,o = c.cells(state["x"]),c.cells(state["o"])
            a,b = state["endpoints"]
            assert {a,b} <= c.BOARD-x-o and len(x) == len(o)
            assert any({a,b} <= line <= o|{a,b} for line in lines)
            assert check_bound(state["left"]) == (x|{a},o|{b})
            assert check_bound(state["right"]) == (x|{b},o|{a})
            checked_duals += 1
            if checked_duals%512 == 0:
                progress("two_LocalBook_bindings",roots=checked_duals)
        summary,duals = binding.bindings(family,True,progress,check_dual=check_dual)
        dual_count = len(duals)
        assert summary["distinct_initial_dual_states"] == checked_duals == dual_count == 6892
        assert summary["counts"]["canonical_wait_X6_bindings"] == 26910
        assert summary["counts"]["canonical_wait_X7_bindings"] == 452
        # Every exact distinct payload has already received the same complete
        # LocalBook boundary check; the deduplication keys are no longer needed.
        duals.clear()
        # These are deterministic derived books, not source data or checked
        # results. The source's start() rebuilds them from its pinned rows.
        for frame in c.FIBERS:
            family.providers[frame]._books.clear()
        # The generic theorem applies to all these actual roots. Its exact
        # equality/inequality dispatch is implemented by the pinned counter.py.
        # It needs no safeTwo premise or uniform early handoff bound.
        forced = source_forced_dispatch_fixtures(family)
        pending = pending_finite_fixture(family)
        plays,play_calls,flat_checks = full_plays(family,lines)
        family.pin_check()
        calls = dict(sorted(family.calls.items()))
        # All provider checks and play fixtures are complete. The report keeps
        # their exact summaries; retaining the source-bound family would keep
        # its large provider tables and derived entry sets alive unnecessarily.
        del family
        progress("last4_composition_complete",dual_roots=dual_count)
    assert c.runtime.state() == before and c.proof_inputs() == pins
    class Exit(Exception):
        pass
    try:
        with c.runtime.bounded_runtime():
            with c.runtime.bounded_runtime():
                raise Exit()
    except Exit:
        pass
    assert c.runtime.state() == before
    report = {
        "format":c.FORMAT,"complete_third":True,"root_x3":sorted(c.F),
        "before_o2":sorted(c.O2),"actual_O3":3,
        "physical_X4":119,"physical_X4_X5":13923,
        "all_source_contracts_complete":True,"unresolved":[],
        "new_source_data_replayed_in_this_composition_gate":False,
        "completed_source_receipts_and_exact_pins_checked":True,
        "prior_endpoint_source_is_explicit_pinned_premise":True,
        "finite_setup_and_interception_bindings":summary,
        "two_LocalBook_roots":dual_count,
        "generic_counter_theorem":"FiveCube.CounterDefense.two_endpoint_nonloss_of_books",
        "counter_theorem_file":"ordinary-5x5x5/FiveCube/CounterDefenseGeneral.lean",
        "all_remaining_counter_callbacks_executed":False,
        "remaining_counter_moves_proved_by_generic_LocalBook_composition":True,
        "primary_forced_actual_fixtures":forced,"finite_pending_fixture":pending,
        "ordinary_full_plays":plays,"ordinary_play_calls":play_calls,
        "fresh_actual_play_flat_checks":flat_checks,
        "counter_pure_policy_semantics_ignore_virtual_OWIN":True,
        "runtime_restored_after_normal_and_nested_exception":True,
        "early_handoff_round_claimed":False,"lean_checked_concrete_sources":False,
        "whole_second_position_claimed":False,"calls":calls,"proof_inputs":pins,
    }
    performance = {"seconds":time.monotonic()-started,
                   "peak_rss_kib":resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
                   **c.runtime.collect_and_check()}
    return report,performance

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--geometry-only",action="store_true")
    parser.add_argument("--report",type=Path)
    args = parser.parse_args()
    if args.geometry_only:
        report = binding.geometry_only()
        output = args.report
        assert output is None or output.name != "verified.json"
        performance = {}
    else:
        report,performance = run()
        output = args.report or c.HERE/"verified.json"
    if output is not None:
        output = output.resolve()
        if "proof_inputs" in report:
            assert output not in {(c.ROOT/name).resolve() for name in report["proof_inputs"]}
        raw = c.encoded(report)
        if output.exists():
            assert output.read_bytes() == raw
        else:
            output.parent.mkdir(parents=True,exist_ok=True)
            output.write_bytes(raw)
        print(json.dumps({"report":str(output),"sha256":hashlib.sha256(raw).hexdigest(),
                          "complete_third":report["complete_third"],**performance},sort_keys=True),flush=True)
    else:
        print(json.dumps(report,sort_keys=True),flush=True)

