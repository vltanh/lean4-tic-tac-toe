"""Independent finite composition gate; source archives remain explicit premises.

--geometry-only uses start-only declared hypotheses and cannot emit verified.json.
The default gate requires both completed third providers before any source call.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
from collections import Counter
from itertools import combinations
from pathlib import Path
import argparse
import gc
import hashlib
import json
import resource
import time
if __package__:
    from . import strategy as s
else:
    import strategy as s
d = s.d

COMPOSITION_RSS_KIB = 384*1024

def composition_memory(runtime):
    # This process imports and exercises both complete third providers. Their
    # own source gates retain their existing budgets. The shared exact runtime
    # still applies and restores its unchanged 512 MiB address-space limit.
    collected = gc.collect()
    current = runtime.current_rss()
    peak = resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
    assert max(current,peak) <= COMPOSITION_RSS_KIB, (current,peak)
    return {"current_rss_kib":current,"peak_rss_kib":peak,
            "composition_rss_budget_kib":COMPOSITION_RSS_KIB,
            "cyclic_objects_collected":collected}

def independent_lines():
    answer = set()
    xyz = [(p//25,p//5%5,p%5) for p in range(125)]
    for a,b in combinations(range(125),2):
        delta = [xyz[b][j]-xyz[a][j] for j in range(3)]
        if all(z in (-4,0,4) for z in delta):
            line = frozenset(sum((xyz[a][j]+k*delta[j]//4)*(25,5,1)[j]
                                 for j in range(3)) for k in range(5))
            assert len(line) == 5
            answer.add(line)
    assert len(answer) == 109 and answer == d.lines()
    return answer

class _DeclaredThirdContract:
    """Only a finite entry hypothesis, never an executable source defense."""
    def __init__(self,name):
        self.name = name
    def start(self,raw=None):
        if self.name == "last4":
            assert raw is None
            x,q = d.LAST4,3
        else:
            x,q = d.cells(raw),4
            assert x in d.BROAD_THIRDS
        return {"kind":"declared_third","reply":q,"x":sorted(x),"o":sorted(d.O2|{q}),
                "unproved_geometry_hypothesis":self.name}
    def advance(self,*_):
        raise RuntimeError("A declared geometry hypothesis has no continuation.")

def entry_bindings(family,check_fourth=False):
    lines = independent_lines()
    counts = Counter()
    digest = hashlib.sha256()
    third_states = set()
    for orientation,raw in enumerate(((0,1),(1,4))):
        root = family.start(raw)
        x,o = d.cells(root["x"]),d.cells(root["o"])
        assert x == frozenset(raw) and len(o) == 2 and 62 in o
        assert root["reply"] == (33,93)[orientation] and o == {62,root["reply"]}
        assert not x&o and not any(line <= x or line <= o for line in lines)
        # Keep the special provider contiguous for bounded memory retention.
        choices = sorted(d.BOARD-x-o,key=lambda p:(d.INVERSES[orientation][p] != 4,p))
        assert len(choices) == 121
        for xp in choices:
            third = family.advance(root,xp)
            assert third["kind"] == "delegate" and third["orientation"] == orientation
            xx,oo = d.cells(third["x"]),d.cells(third["o"])
            assert xx == x|{xp} and oo == o|{third["reply"]}
            canonical = frozenset(d.INVERSES[orientation][p] for p in xx)
            source = "last4" if canonical == {0,1,4} else "broad"
            q = 3 if source == "last4" else 4
            assert third["source"] == source
            assert third["reply"] == d.MAPPINGS[orientation][q]
            assert third["inner"]["x"] == sorted(canonical)
            assert third["inner"]["o"] == sorted({33,62,q})
            assert not any(line <= xx or line <= oo for line in lines)
            third_states.add((tuple(sorted(xx)),tuple(sorted(oo))))
            digest.update(d.encoded([orientation,xp,source,third["reply"],sorted(xx),sorted(oo)]))
            counts["third_entry_bindings"] += 1
            counts[source+"_entries"] += 1
            if check_fourth:
                children = sorted(d.BOARD-xx-oo)
                assert len(children) == 119
                for x4 in children:
                    fourth = family.advance(third,x4)
                    xxxx,oooo = d.cells(fourth["x"]),d.cells(fourth["o"])
                    assert xxxx == xx|{x4} and oooo == oo|{fourth["reply"]}
                    assert fourth["reply"] in d.BOARD-xxxx-oo
                    assert fourth["kind"] == "delegate" and fourth["source"] == source
                    assert fourth["orientation"] == orientation
                    assert not any(line <= xxxx or line <= oooo for line in lines)
                    assert s.wrap(source,fourth["inner"],orientation) == fourth
                    digest.update(d.encoded([orientation,xp,x4,fourth["reply"],sorted(xxxx),sorted(oooo)]))
                    counts["fourth_interface_bindings"] += 1
    assert counts["third_entry_bindings"] == 242 and len(third_states) == 242
    assert counts["broad_entries"] == 240 and counts["last4_entries"] == 2
    assert counts["fourth_interface_bindings"] == (28798 if check_fourth else 0)
    return {**dict(sorted(counts.items())),"distinct_actual_after_O3_states":len(third_states),
            "binding_sha256":digest.hexdigest()}

DRAW_TEMPLATE = frozenset((0,1,2,4,6,8,13,18,22,24,25,31,33,35,38,39,41,
                           42,44,45,48,50,52,54,56,58,59,60,65,67,68,69,71,
                           73,74,76,78,79,80,82,84,86,87,90,91,92,93,98,
                           103,104,106,107,111,112,114,115,116,117,119,
                           120,121,122,123))

def draw_interfaces():
    """Valid terminal shapes only; these fixtures assert no reachable history."""
    lines = independent_lines()
    answer = []
    for name in ("broad","last4"):
        required_o = d.O2|{4 if name == "broad" else 3}
        required_x = d.X2 if name == "broad" else d.LAST4
        base = DRAW_TEMPLATE-required_o
        assert required_x <= base
        deficit = 63-len(base)
        candidates = sorted(d.BOARD-base-required_o)
        good = None
        for additions in combinations(candidates,deficit):
            x = base|set(additions)
            o = d.BOARD-x
            if not any(line <= x or line <= o for line in lines):
                good = (x,o)
                break
        assert good is not None
        x,o = good
        assert len(x) == 63 and len(o) == 62 and not x&o and x|o == d.BOARD
        raw = {"kind":"DRAW","reply":None,"x":sorted(x),"o":sorted(o)}
        for orientation in (0,1):
            result = s.wrap(name,raw,orientation)
            assert result == {"kind":"DRAW","reply":None,"x":sorted(d.image(x,orientation)),
                              "o":sorted(d.image(o,orientation))}
            answer.append([name,orientation,sorted(x)])
    return {"terminal_interfaces":4,"fixtures_are_not_reachability_claims":True,
            "binding_sha256":hashlib.sha256(d.encoded(answer)).hexdigest()}

def conditional_geometry():
    own = s.code_inputs()
    census = d.symmetry_census()
    family = s._Router(_DeclaredThirdContract)
    entries = entry_bindings(family,False)
    draws = draw_interfaces()
    assert own == s.code_inputs()
    return {
        "format":"SECOND0-CONDITIONAL-GEOMETRY-V1","complete_second_positions":False,
        "all_source_continuations_are_explicit_premises":True,
        "no_completed_source_Family_constructed":True,"source_archives_replayed":False,
        "required_providers":s.SOURCES,"source_completion_is_not_inferred_from_geometry":True,
        "scope":"After first X=1 and O=62, two physical second-position replies, conditional on the completed broad120 and last4 third contracts.",
        "symmetry":census,"entry_bindings":entries,"draw_interfaces":draws,
        "complete_first_position_claimed":False,"empty_board_claimed":False,
        "proof_inputs":own
    }

PLAY_PREFIXES = (
    ("broad_early_win",(2,5,6)),
    ("broad_guard",(91,2,3)),
    ("last4_primary",(4,41,2,5)),
    ("last4_early104",(4,2,104,63)),
    ("last4_old_endpoint",(4,120,2)),
)

def full_plays(family):
    lines = independent_lines()
    answer = []
    for orientation in (0,1):
        for number,(name,prefix) in enumerate(PLAY_PREFIXES):
            state = family.start(d.ROOTS[orientation])
            calls = 0
            for cp in prefix:
                assert state["kind"] not in ("OWIN","DRAW")
                xp = d.MAPPINGS[orientation][cp]
                state = family.advance(state,xp)
                calls += 1
            while state["kind"] not in ("OWIN","DRAW"):
                x,o = d.cells(state["x"]),d.cells(state["o"])
                assert len(x) == len(o) and x|o != d.BOARD
                free = sorted(d.BOARD-x-o,key=lambda p:d.INVERSES[orientation][p])
                xp = free[-1] if number%2 else free[0]
                state = family.advance(state,xp)
                calls += 1
                assert not any(line <= d.cells(state["x"]) for line in lines)
                assert calls <= 61
            x,o = d.cells(state["x"]),d.cells(state["o"])
            if state["kind"] == "OWIN":
                assert any(line <= o for line in lines) and len(x) == len(o)
            else:
                assert x|o == d.BOARD and len(x) == 63 and len(o) == 62 and state["reply"] is None
            answer.append({"orientation":orientation,"name":name,"canonical_prefix":list(prefix),
                           "calls":calls,"result":state["kind"],"x_marks":len(x),"o_marks":len(o)})
    return answer

def run():
    started = time.monotonic()
    # These receipts are checked before the gate can construct any provider.
    pins = s.proof_inputs()
    from last4_controller import fiber_runtime as runtime
    before = runtime.state()
    with runtime.bounded_runtime():
        census = d.symmetry_census()
        family = s._SourceBoundFamily()
        assert family.inputs == pins
        bindings = entry_bindings(family,True)
        composition_memory(runtime)
        plays = full_plays(family)
        draws = draw_interfaces()
        family.pin_check()
    assert runtime.state() == before and pins == s.proof_inputs()
    class InterruptedFixture(Exception):
        pass
    try:
        with runtime.bounded_runtime():
            raise InterruptedFixture()
    except InterruptedFixture:
        pass
    assert runtime.state() == before
    report = {
        "format":s.FORMAT,"complete_second_positions":True,"first_X":1,"before_O1":[62],
        "physical_second_positions":[[0,1],[1,4]],"actual_O2_replies":[33,93],
        "third_entry_bindings":242,"fourth_interface_bindings":28798,
        "all_third_sources_complete":True,"unresolved":[],"symmetry":census,
        "bindings":bindings,"complete_play_fixtures":plays,"draw_interfaces":draws,
        "opaque_source_states_preserved":True,"all_future_histories_replayed":False,
        "remaining_play_is_the_completed_third_provider_premise":True,
        "source_archives_replayed":False,"completed_transitive_receipts_checked":True,
        "runtime_restored_on_normal_and_exceptional_exit":True,
        "uniform_early_handoff_round_claimed":False,"complete_first_position_claimed":False,
        "empty_board_claimed":False,"concrete_Lean_second_theorem_claimed":False,
        "proof_inputs":pins
    }
    performance = {"seconds":time.monotonic()-started,
                   "peak_rss_kib":resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
                   **composition_memory(runtime)}
    return report,performance

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--geometry-only",action="store_true")
    parser.add_argument("--report",type=Path)
    args = parser.parse_args()
    if args.geometry_only:
        report,performance = conditional_geometry(),{}
        output = args.report
        assert output is None or output.name != "verified.json"
    else:
        report,performance = run()
        output = args.report or s.HERE/"verified.json"
    if output is not None:
        output = output.resolve()
        assert output not in {(d.ROOT/n).resolve() for n in report["proof_inputs"]}
        raw = d.encoded(report)
        if output.exists():
            assert output.read_bytes() == raw
        else:
            output.parent.mkdir(parents=True,exist_ok=True)
            output.write_bytes(raw)
        print(json.dumps({"report":str(output),"sha256":hashlib.sha256(raw).hexdigest(),
                          "complete_second_positions":report["complete_second_positions"],**performance},sort_keys=True))
    else:
        print(json.dumps(report,sort_keys=True))
