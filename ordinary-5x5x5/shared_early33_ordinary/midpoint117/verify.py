"""Full ordinary midpoint117 composition gate; completed sources are premises."""
if not __debug__:
    raise RuntimeError("Assertions required")
from collections import Counter
from copy import deepcopy
from itertools import product
from pathlib import Path
import argparse
import gc
import hashlib
import json
import random
import resource
import sys
import tempfile
import time

if __package__:
    from . import source as s
else:
    import source as s
d = s.d


def independent_geometry():
    lines = set()
    for a in product(range(5),repeat=3):
        for b in product(range(5),repeat=3):
            if a>=b:
                continue
            delta = tuple(b[j]-a[j] for j in range(3))
            if all(value in (-4,0,4) for value in delta):
                lines.add(frozenset(sum((a[j]+t*delta[j]//4)*(25,5,1)[j]
                                        for j in range(3)) for t in range(5)))
    assert len(lines)==109 and lines==set(d.LINES)
    assert {frozenset(d.XY[p] for p in e) for e in lines}==lines
    report = d.geometry()
    assert report==s.read(d.HERE/"geometry_reference.json")
    return report


def ordinary_child(state,xp,q,child):
    x,o = d.cells(state["x"]),d.cells(state["o"])
    xx = x|{xp}
    assert xp in d.BOARD-x-o and not d.won(xx)
    assert child["x"]==sorted(xx) and child["reply"]==q
    if q is None:
        assert child==s.terminal("DRAW",None,xx,o)
    else:
        assert type(q) is int and q in d.BOARD-xx-o
        assert child["o"]==sorted(o|{q})
        assert (child["kind"]=="OWIN")==d.won(o|{q})
        if child["kind"]!="OWIN":
            forced = d.holes(xx,o)
            assert len(forced)<=1 and (not forced or forced=={q})


def prefixes(family):
    q4,initial = family.start(d.BASE,d.BEFORE)
    assert q4==124 and initial==s.waiting("await_fifth",124,d.BASE,d.AFTER)
    starts,pending,literal = {},{},{}
    multiplicity = Counter()
    route_counts = Counter()
    for p in sorted(d.BOARD-d.BASE-d.AFTER):
        x5 = d.BASE|{p}
        q5,state = family.step(initial,p)
        expected_q = 123 if p==3 else 3
        assert q5==expected_q and (q5,state)==family.start_fifth(x5,d.AFTER)
        ordinary_child(initial,p,q5,state)
        assert state["kind"]==("literal" if p==3 else "await_sixth")
        starts[p] = state
        for xp in sorted(d.BOARD-x5-frozenset(state["o"])):
            q6,child = family.step(state,xp)
            ordinary_child(state,xp,q6,child)
            key = tuple(child["x"])
            if p==3:
                sq,policy = family.providers["literal"].step(state["policy"],xp)
                assert sq==q6 and child==family._adopt_literal(q6,policy,set(child["x"]),set(child["o"]))
                assert child["kind"]=="literal"
                literal[xp] = child
            else:
                assert child["kind"]=="await_seventh"
                expected_q,name,k = d.sixth(child["x"])
                assert (q6,child["frame"],child["motion"])==(expected_q,name,k)
                assert key not in pending or pending[key]==child
                pending[key] = child
                multiplicity[key] += 1
                route_counts[name+("_xy" if k else "_identity")] += 1
    assert len(starts)==117 and len(pending)==6670 and len(literal)==115
    assert set(multiplicity.values())=={2} and sum(multiplicity.values())==13340
    assert route_counts=={"midpoint_identity":13110,"midpoint_xy":228,"collision_identity":2}
    return initial,starts,pending,literal


def callbacks(family,pending,literal):
    counts = Counter()
    digest = hashlib.sha256()
    seen = {name:bytearray(spec[2]) for name,spec in d.FRAMES.items()}
    finite = {}
    for number,state in enumerate(pending.values(),1):
        x,o = d.cells(state["x"]),d.cells(state["o"])
        name,k = state["frame"],state["motion"]
        motion = d.XY if k else d.IDENTITY
        for xp in sorted(d.BOARD-x-o):
            q,child = family.step(state,xp)
            ordinary_child(state,xp,q,child)
            canonical = d.image(x|{xp},motion)
            cq,policy = family.providers[name].reply(canonical)
            assert q==motion[cq]
            expected = family._adopt_source(name,k,q,policy,x|{xp},o|{q})
            assert child==expected
            index = d.source_index(name,canonical)
            seen[name][index] = 1
            if child["kind"]=="source":
                assert child["policy"]==policy
                if policy["mode"]=="book":
                    finite.setdefault((name,k,index),child)
            else:
                assert child["kind"]=="OWIN"
            counts["nonliteral_actual_H7_callbacks"] += 1
            counts["source_mode_"+policy["mode"]] += 1
            digest.update(bytes((*sorted(x),state["reply"],k,xp,q)))
        if number%512==0:
            print(json.dumps({"phase":"actual_H7_callbacks","pending":number,
                              "checked":counts["nonliteral_actual_H7_callbacks"],
                              **family.runtime.collect_and_check()},sort_keys=True),flush=True)
    assert counts["nonliteral_actual_H7_callbacks"]==753710
    reached = {name:sum(values) for name,values in seen.items()}
    assert reached=={"midpoint":246905,"collision":113}
    for state in literal.values():
        x,o = d.cells(state["x"]),d.cells(state["o"])
        for xp in sorted(d.BOARD-x-o):
            q,child = family.step(state,xp)
            ordinary_child(state,xp,q,child)
            sq,policy = family.providers["literal"].step(state["policy"],xp)
            assert sq==q and child==family._adopt_literal(q,policy,x|{xp},o|{q})
            if child["kind"]=="literal":
                assert child["policy"]==policy
            counts["literal_seventh_callbacks"] += 1
            digest.update(bytes((*sorted(x),state["reply"],2,xp,q)))
    assert counts["literal_seventh_callbacks"]==12995
    return counts,reached,digest.hexdigest(),finite


def finite_continuations(family,finite):
    counts = Counter()
    seen = set()
    def visit(state):
        name,k,policy = state["frame"],state["motion"],state["policy"]
        if policy["mode"]!="book":
            return
        key = (name,k,policy["source_index"],tuple(policy["path"]))
        if key in seen:
            return
        seen.add(key)
        x,o = d.cells(state["x"]),d.cells(state["o"])
        motion = d.XY if k else d.IDENTITY
        for xp in sorted(d.BOARD-x-o):
            q,child = family.step(state,xp)
            ordinary_child(state,xp,q,child)
            cq,next_policy = family.providers[name].step(policy,motion[xp])
            assert q==(None if cq is None else motion[cq])
            assert next_policy["remaining"]<policy["remaining"]
            expected = family._adopt_source(name,k,q,next_policy,x|{xp},o if q is None else o|{q})
            assert child==expected
            if child["kind"]=="source":
                assert child["policy"]==next_policy
                visit(child)
            counts["finite_actual_callbacks"] += 1
    for state in finite.values():
        visit(state)
    counts["finite_nodes_checked"] = len(seen)
    assert counts["finite_nodes_checked"]>=len(finite)
    return dict(counts)


def check_current_pure(family,state):
    if state["kind"]=="source" and state["policy"]["mode"]=="pure":
        policy = state["policy"]
        family.v.check_cert(set(policy["x"]),set(policy["o"]),policy["certificate"])
        return 1
    if state["kind"]=="literal":
        inner = state["policy"]
        if inner["kind"]=="source" and inner["policy"]["mode"]=="pure":
            policy = inner["policy"]
            family.v.check_cert(set(policy["x"]),set(policy["o"]),policy["certificate"])
            return 1
    return 0


def fullplays(family,initial,finite):
    rows = []
    schedules = [
        ("midpoint_identity",[2,5],0),
        ("midpoint_xy",[24,2],1),
        ("collision_identity",[24,104],0),
        ("literal_intercept4",[3,4],0),
        ("initial_forced_3",[123,2],1),
        ("literal_ordinary",[3,122],2),
    ]
    for label,prefix,order in schedules:
        rows.append(play(family,initial,label,prefix,order))
    if finite:
        state = next(iter(finite.values()))
        rows.append(play(family,state,"finite_source",[],0))
    assert len(rows)>=6
    return rows


def play(family,initial,label,prefix,order):
    state = deepcopy(initial)
    trace = hashlib.sha256()
    calls,checked = 0,0
    while state["kind"] not in ("OWIN","DRAW"):
        x,o = d.cells(state["x"]),d.cells(state["o"])
        free = sorted(d.BOARD-x-o)
        if calls<len(prefix):
            xp = prefix[calls]
            assert xp in free
        else:
            threats = sorted(d.holes(o,x))
            if order!=2 and len(threats)==1:
                xp = threats[0]
            else:
                xp = free[-1 if order==1 else 0]
        q,child = family.step(state,xp)
        ordinary_child(state,xp,q,child)
        checked += check_current_pure(family,child)
        trace.update(d.encoded([xp,q,child["kind"],child["x"],child["o"]]))
        state = child;calls += 1
        assert calls<=63-len(initial["x"])
    assert state["kind"] in ("OWIN","DRAW")
    if state["kind"]=="DRAW":
        assert set(state["x"])|set(state["o"])==d.BOARD
    result = {"route":label,"prefix":prefix,"order":order,"moves":calls,
              "continued_pure_certificates":checked,"terminal":state["kind"],
              "final_X":len(state["x"]),"final_O":len(state["o"]),
              "trace_sha256":trace.hexdigest()}
    print(json.dumps({"phase":"full_ordinary_fixture",**result},sort_keys=True),flush=True)
    return result


def draw_boundary(family):
    base,before,_ = d.FRAMES["midpoint"]
    available = sorted(d.BOARD-base-before)
    rng = random.Random(117633)
    for _ in range(100000):
        full = base|frozenset(rng.sample(available,63-len(base)))
        oo = d.BOARD-full
        if not d.won(full) and not d.won(oo):
            break
    else:
        raise AssertionError("No deterministic full-board boundary fixture")
    xp = min(full-base);xx = full-{xp}
    certificate = [0,[0,0,0,0,0]]
    family.v.check_cert(set(xx),set(oo),certificate)
    policy = family.modules["midpoint"].pure_policy(xx,oo,certificate)
    state = family._adopt_source("midpoint",0,min(oo),policy,xx,oo)
    q,child = family.step(state,xp)
    assert q is None and child==s.terminal("DRAW",None,full,oo)
    return {"full_X":63,"full_O":62,"actual_full_board":True}


def negative_boundaries(family,initial):
    rejected = 0
    def expect(call):
        nonlocal rejected
        try:
            call()
        except (AssertionError,s.MissingComposition):
            rejected += 1
        else:
            raise AssertionError("Invalid ordinary input was accepted")
    expect(lambda:family.start({1,33,63,124},d.BEFORE))
    expect(lambda:family.start(d.BASE,{0,31,91}))
    expect(lambda:family.start_fifth(d.BASE,d.AFTER))
    expect(lambda:family.step(initial,124))
    expect(lambda:family.step(initial,True))
    with tempfile.TemporaryDirectory(prefix="midpoint117-missing-",dir=d.HERE) as tmp:
        expect(lambda:s.Family(tmp))
        module = family.modules["midpoint"]
        try:
            module.Family(tmp)
        except module.MissingSourceContract:
            rejected += 1
        else:
            raise AssertionError("A missing midpoint child receipt was accepted")
    assert rejected==7
    return rejected


def loaded_inputs(pins):
    loaded = set()
    for module in tuple(sys.modules.values()):
        raw = getattr(module,"__file__",None)
        if raw:
            path = Path(raw).resolve()
            if path.is_file() and path.is_relative_to(d.ROOT):
                loaded.add(str(path.relative_to(d.ROOT)))
    assert loaded<=set(pins),sorted(loaded-set(pins))
    return sorted(loaded)


def run(args):
    started = time.monotonic()
    geometry = independent_geometry()
    if args.geometry_only:
        report = {"format":"MIDPOINT117-CONDITIONAL-GEOMETRY-V1",
                  "geometry_only":True,"complete_ordinary_fourth":False,
                  "geometry":geometry,"proof_inputs":s.code_inputs()}
        s.atomic(args.report or d.HERE/"geometry.json",report)
        print(json.dumps({"geometry_only":True,"seconds":time.monotonic()-started},sort_keys=True),flush=True)
        return
    config = s.configuration(args.midpoint_provider,args.midpoint_root)
    family = s._SourceBoundFamily(config)
    pins = family.proof_inputs()
    old = family.runtime.state()
    try:
        with family.runtime.bounded_runtime():
            initial,starts,pending,literal = prefixes(family)
            counts,reached,binding_hash,finite = callbacks(family,pending,literal)
            finite_counts = finite_continuations(family,finite)
            fixtures = fullplays(family,initial,finite)
            boundary = draw_boundary(family)
            rejected = negative_boundaries(family,initial)
            family.runtime.collect_and_check()
        assert family.runtime.state()==old
        class ExpectedExit(Exception):
            pass
        try:
            with family.runtime.bounded_runtime():
                with family.runtime.bounded_runtime():
                    raise ExpectedExit()
        except ExpectedExit:
            pass
        assert family.runtime.state()==old
        family.pin_check()
        assert pins==s.source_inputs(config)
        loaded = loaded_inputs(pins)
        report = {
            "format":s.FORMAT,"complete_ordinary_fourth":True,
            "X4":sorted(d.BASE),"before_O3":sorted(d.BEFORE),"actual_O4":124,
            "fifth_roots":117,"sixth_histories":13455,"seventh_histories":1520415,
            "nonliteral_pending_states":6670,"nonliteral_actual_H7_callbacks":753710,
            "nonliteral_history_multiplicity":2,"canonical_source_roots":reached,
            "literal_sixth_callbacks":115,"literal_seventh_callbacks":12995,
            "midpoint":config,"source_max_reply_remaining":family.depths,
            "all_source_contracts_complete":True,"all_ordered_interfaces_bound":True,
            "canonical_callback_dedup_uses_exact_source_frame_and_X7":True,
            "actual_pending_dedup_uses_identical_complete_state":True,
            "opaque_child_payloads_preserved":True,"actual_only_OWIN":True,
            "full_board_DRAW_only":True,"ordinary_fullplays":fixtures,
            "actual_full_board_DRAW_boundary_checked":True,"draw_boundary":boundary,
            "finite_continuations":finite_counts,"runtime_binding_sha256":binding_hash,
            "runtime_counts":dict(sorted(counts.items())),"negative_cases_rejected":rejected,
            "default_requires_own_and_child_receipts":True,
            "source_archives_replayed_here":False,"runtime_restored":True,
            "loaded_repository_inputs_bound":True,"loaded_repository_python_modules":loaded,
            "complete_third_claimed":False,"complete_second_claimed":False,
            "first_class_claimed":False,"empty_board_claimed":False,
            "concrete_Lean_instance_claimed":False,
            "partial_third_inventory":geometry["third_candidate"],
            "geometry":geometry,"proof_inputs":pins}
    finally:
        assert family.runtime.state()==old
        family.close()
        gc.collect()
    target = args.report or d.HERE/"verified.json"
    s.atomic(target,report)
    metrics = {"seconds":time.monotonic()-started,
               "peak_rss_kib":resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
               "receipt":s.meta(target)}
    s.atomic(target.with_name("metrics.json"),metrics)
    print(json.dumps({"complete_ordinary_fourth":True,**metrics},sort_keys=True),flush=True)


if __name__=="__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--geometry-only",action="store_true")
    parser.add_argument("--midpoint-provider",choices=("canonical","research"),default="canonical")
    parser.add_argument("--midpoint-root",type=Path)
    parser.add_argument("--report",type=Path)
    run(parser.parse_args())
