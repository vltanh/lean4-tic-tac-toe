"""Exhaustive last4 setup/entry bindings with explicitly declared source premises.

--geometry-only never constructs a completed Family and never writes verified.json.
The same finite route enumeration can be called with real completed providers
by the complete composition gate.
"""
if not __debug__:
    raise RuntimeError("Assertions required.")
from collections import Counter
from itertools import combinations
from pathlib import Path
import argparse
import hashlib
import json
import zlib
if __package__:
    from . import controller as c
else:
    import controller as c

LITERALS = {
 "both_primary_early93":(c.BOTH|{93},c.D,91),
 "early104_both_secondary":(c.EARLY|{63,123},c.O4|{93},124),
 "early93_early100":(c.CORNER|{100},c.O4|{24},91),
 "both_primary_both_secondary":(c.BOTH|{63,123},c.D|{93},91),
 "early93_both_secondary":(c.CORNER|{43,81},c.O4|{24,100},91),
}
SPEC = {
 "primary41":(c.F|{41},c.D|{83},6),
 "primary83":(c.F|{83},c.D|{41},6),
 "early10463":(c.EARLY|{63},c.O4|{93,123},6),
 "early104123":(c.EARLY|{123},c.O4|{93,63},6),
 "both_primary_63":(c.BOTH|{63},c.D|{93,123},7),
 "both_primary_123":(c.BOTH|{123},c.D|{93,63},7),
 "early93_43":(c.CORNER|{43},c.O4|{24,100,81},7),
 "early93_81":(c.CORNER|{81},c.O4|{24,100,43},7),
}

class _SourceHypothesis:
    def __init__(self,origin):
        self.origin = origin
    def start(self,raw):
        base,before,size = SPEC[self.origin]
        x = c.cells(raw)
        assert len(x) == size and base <= x and not x&before
        status = c.g.status(x,before)
        assert not status["win"] and not status["holes"] and not status["fork"]
        return {"mode":"dispatch","remaining":2,"x":sorted(x),"o":sorted(before),
                "unproved_geometry_hypothesis":self.origin}
    def step(self,*_):
        raise RuntimeError("A geometry hypothesis supplies no executable defense.")

class _LiteralHypothesis:
    def start(self,name):
        x,before,q = LITERALS[name]
        assert q in c.BOARD-x-before
        return {"mode":"dispatch","remaining":1,"reply":q,
                "x":sorted(x),"o":sorted(before|{q}),"unproved_geometry_hypothesis":name}
    def step(self,*_):
        raise RuntimeError("A geometry hypothesis supplies no executable defense.")

class _EndpointHypothesis:
    def start(self):
        return {"kind":"after_four","reply":3,"x":sorted(c.F|{120}),
                "o":[3,33,62,91]}
    def advance(self,*_):
        raise RuntimeError("The prior endpoint source is only a declared premise here.")

def conditional_router():
    providers = {name:_SourceHypothesis(name) for name in SPEC}
    providers["literals"] = _LiteralHypothesis()
    return c._Router(providers,_EndpointHypothesis())

def roots(base,before,size):
    for extra in combinations(sorted(c.BOARD-base-before),size-len(base)):
        yield base|set(extra)

def exact_entries(router):
    counts,digests = {},{}
    for name,(base,before,size) in SPEC.items():
        expected = {tuple(sorted(x)) for x in roots(base,before,size)}
        assert router.entries[name] == expected, (name,len(router.entries[name]),len(expected))
        counts[name] = len(expected)
        digests[name] = hashlib.sha256(c.encoded(sorted(expected))).hexdigest()
    assert router.entries["literals"] == set(LITERALS)
    counts["literals"] = len(LITERALS)
    return counts,digests

def bindings(router,actual_old_endpoint=False,progress=None,check_dual=None):
    digest = hashlib.sha256()
    counts = Counter()
    fifths = {}
    seen_fifths = set()
    sixth_waits = {}
    first_duals = {}
    def exact_key(state):
        raw = c.encoded(state)
        if check_dual is None:
            return raw
        # Lossless compression keeps exact payload equality, without a hash
        # collision assumption or a retained copy of each large finite book.
        packed = zlib.compress(raw,1)
        assert zlib.decompress(packed) == raw
        return packed
    def remember_dual(state):
        key = exact_key(state)
        if key not in first_duals:
            if check_dual is not None:
                check_dual(state)
            first_duals[key] = state if check_dual is None else None
    def record(phase,arrivals,state):
        digest.update(c.encoded([phase,arrivals,state["reply"],state["x"],state["o"],
                                 state.get("phase",state["kind"])]))
    root = router.start()
    assert root["reply"] == 3 and c.cells(root["x"]) == c.F and c.cells(root["o"]) == c.O3
    for n,p in enumerate(sorted(c.BOARD-c.F-c.O3),1):
        fourth = router.advance(root,p)
        assert len(fourth["x"]) == len(fourth["o"]) == 4
        counts["physical_X4"] += 1
        record("X4",[p],fourth)
        if p == 120:
            assert fourth["reply"] == 91 and fourth["inner"]["source"]["reply"] == 3
            assert fourth["inner"]["source"] == router.endpoint.start()
            for xp in sorted(c.BOARD-c.cells(fourth["x"])-c.cells(fourth["o"])):
                counts["prior_endpoint_X5_bindings"] += 1
                if actual_old_endpoint:
                    fifth = router.advance(fourth,xp)
                    assert fifth["kind"] == "mapped" and fifth["phase"] == "endpoint0"
                    record("old_X5",[p,xp],fifth)
            continue
        for xp in sorted(c.BOARD-c.cells(fourth["x"])-c.cells(fourth["o"])):
            fifth = router.advance(fourth,xp)
            assert fifth["kind"] == "mapped"
            inner,flip = c.unwrap(fifth)
            assert len(inner["x"]) == len(inner["o"]) == 5
            key = exact_key(inner)
            if key not in seen_fifths:
                seen_fifths.add(key)
                counts["canonical_X5_phase_"+inner["kind"]] += 1
                if inner["kind"] == "dual":
                    remember_dual(inner)
                else:
                    fifths[c.encoded(inner)] = inner
            counts["physical_new_X4_X5"] += 1
            counts["physical_X5_phase_"+inner["kind"]] += 1
            record("new_X5",[p,xp],fifth)
        if progress and n%16 == 0:
            progress("initial_fifths",fourths=n,canonical_fifths=len(seen_fifths))
    assert counts["physical_X4"] == 119
    assert counts["physical_new_X4_X5"] == 13806 and counts["prior_endpoint_X5_bindings"] == 117
    assert len(seen_fifths) == 6902
    assert len(fifths)+counts["canonical_X5_phase_dual"] == 6902
    for n,(_,inner) in enumerate(sorted(fifths.items()),1):
        kind = inner["kind"]
        assert kind in c.WAIT and kind != "one_fiber6"
        x,o = c.cells(inner["x"]),c.cells(inner["o"])
        for xp in sorted(c.BOARD-x-o):
            sixth = router._advance_inner(inner,xp)
            assert c.cells(sixth["x"]) == x|{xp}
            assert sixth["reply"] in c.BOARD-x-o-{xp}
            assert c.cells(sixth["o"]) == o|{sixth["reply"]}
            counts["canonical_wait_X6_bindings"] += 1
            counts["after_wait_X6_phase_"+sixth["kind"]] += 1
            record("wait_X6",[sorted(x),xp],sixth)
            if sixth["kind"] == "one_fiber6":
                sixth_waits.setdefault(c.encoded(sixth),sixth)
            elif sixth["kind"] == "dual":
                remember_dual(sixth)
            else:
                assert sixth["kind"] in ("policy","OWIN")
        if progress and n%64 == 0:
            progress("waiting_fifths",canonical_waiting_fifths=n,
                     X6_bindings=counts["canonical_wait_X6_bindings"])
    assert len(sixth_waits) == 4
    for _,inner in sorted(sixth_waits.items()):
        x,o = c.cells(inner["x"]),c.cells(inner["o"])
        assert len(x) == len(o) == 6
        for xp in sorted(c.BOARD-x-o):
            seventh = router._advance_inner(inner,xp)
            assert c.cells(seventh["x"]) == x|{xp}
            assert seventh["reply"] in c.BOARD-x-o-{xp}
            assert c.cells(seventh["o"]) == o|{seventh["reply"]}
            assert seventh["kind"] in ("policy","OWIN")
            counts["canonical_wait_X7_bindings"] += 1
            record("wait_X7",[sorted(x),xp],seventh)
    assert counts["canonical_wait_X7_bindings"] == 452
    entry_counts,entry_digests = exact_entries(router)
    summary = {
        "physical_X4":counts["physical_X4"],
        "physical_X4_X5":counts["physical_new_X4_X5"]+counts["prior_endpoint_X5_bindings"],
        "canonical_fifths":len(seen_fifths),"distinct_waiting_X6_states":len(sixth_waits),
        "distinct_initial_dual_states":len(first_duals),
        "counts":dict(sorted(counts.items())),
        "exact_source_entry_counts":entry_counts,"source_entry_digests":entry_digests,
        "actual_old_endpoint_X5_calls":actual_old_endpoint,
        "binding_sha256":digest.hexdigest(),
    }
    return summary,first_duals

def geometry_only():
    router = conditional_router()
    summary,_ = bindings(router,False)
    return {"format":"LAST4-FULL-ROUTER-CONDITIONAL-GEOMETRY-V1",
            "complete_third":False,"complete_sources":False,
            "root_x3":sorted(c.F),"before_o2":sorted(c.O2),"actual_O3":3,
            "all_new_source_entries_are_explicit_hypotheses":True,
            "prior_endpoint_source_is_an_explicit_premise":True,
            "no_pure_certificate_or_minimax_was_replayed":True,
            "early_handoff_round_claimed":False,**summary}

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--report",type=Path)
    args = parser.parse_args()
    report = geometry_only()
    if args.report:
        assert args.report.name != "verified.json"
        assert not args.report.exists()
        args.report.parent.mkdir(parents=True,exist_ok=True)
        args.report.write_bytes(c.encoded(report))
    print(json.dumps(report,sort_keys=True),flush=True)

