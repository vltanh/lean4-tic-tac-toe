"""Fresh ordinary fourth124 gate; every completed source remains an explicit premise."""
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
import subprocess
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
    for motion in d.MOTIONS.values():
        assert {frozenset(motion[p] for p in e) for e in lines}==lines
    result = d.geometry()
    assert result==d.EXPECTED_GEOMETRY
    return result

def ordinary_child(state,xp,q,child):
    x,o = d.cells(state["x"]),d.cells(state["o"])
    xx = x|{xp}
    assert type(xp) is int and xp in d.BOARD-x-o and not d.won(xx)
    assert child["x"]==sorted(xx) and child["reply"]==q
    if q is None:
        assert child==s.terminal("DRAW",None,xx,o)
    else:
        assert type(q) is int and q in d.BOARD-xx-o
        assert child["o"]==sorted(o|{q})
        assert (child["kind"]=="OWIN")==d.won(o|{q})
        if child["kind"]!="OWIN":
            hs = d.holes(xx,o)
            assert len(hs)<=1 and (not hs or hs=={q})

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

def input_digest(pins):
    return hashlib.sha256(d.encoded(pins)).hexdigest()

def prefixes(family):
    q4,initial = family.start()
    assert q4==93 and initial==s.waiting("await_fifth",93,d.BASE,d.AFTER)
    pending,multiplicity,counts = {},Counter(),Counter()
    for p in sorted(d.BOARD-d.BASE-d.AFTER):
        x5 = d.BASE|{p}
        q5,state = family.step(initial,p)
        ordinary_child(initial,p,q5,state)
        assert (q5,state)==family.start_fifth(x5,d.AFTER)
        route = d.fifth(x5);counts["fifth_"+route] += 1
        if route!="setup":
            cq,policy = family.old_modules[route].start(d.image(x5,"M12"))
            assert q5==d.M12[cq] and state==family._adopt_old(route,q5,policy,x5,d.AFTER|{q5})
            assert state["kind"]=="old" and state["policy"]==policy
            continue
        assert q5==4 and state["kind"]=="await_sixth"
        for xp in sorted(d.BOARD-x5-d.O5):
            q6,child = family.step(state,xp)
            ordinary_child(state,xp,q6,child)
            assert child["kind"]=="await_seventh"
            assert (q6,child["provider"],child["motion"])==d.sixth(child["x"])
            key = tuple(child["x"])
            assert key not in pending or pending[key]==child
            pending[key] = child;multiplicity[key] += 1
            counts["sixth_"+child["provider"]] += 1
    assert counts=={"fifth_setup":115,"fifth_initial":1,"fifth_alternate":1,
                    "sixth_normal":13110,"sixth_early120":115}
    assert len(pending)==6670 and Counter(multiplicity.values())=={2:6555,1:115}
    return initial,pending,multiplicity,dict(counts)

def callbacks(family,pending,multiplicity):
    counts,histories,examples = Counter(),Counter(),{}
    seen = {name:bytearray(frame[3]) for name,frame in d.FRAMES.items()}
    finite = {}
    digest = hashlib.sha256()
    for number,(key,state) in enumerate(pending.items(),1):
        x,o = d.cells(state["x"]),d.cells(state["o"])
        name,motion = state["provider"],state["motion"]
        for xp in sorted(d.BOARD-x-o):
            q,child = family.step(state,xp)
            ordinary_child(state,xp,q,child)
            cx = d.image(x|{xp},motion);at = d.index(name,cx)
            if name=="normal":
                cq,policy = family.old_modules["normal"].start(cx,family.old_provider("normal"))
                assert q==d.M12[cq]
                expected = family._adopt_old("normal",q,policy,x|{xp},o|{q})
                route,_ = family.old_modules["normal"].d.classify(cx)
                assert route==("both_inner" if 31 in cx else "normal_seventh")
                counts["normal_"+route] += 1
                if policy["mode"]=="delegated":
                    assert policy["route"]=="normal_seventh"
                    mode = policy["state"]["mode"]
                    assert mode in ("normal","commuted")
                    examples.setdefault("normal_"+mode,child)
                else:
                    assert policy["mode"]=="handoff"
                    examples.setdefault("normal_both_inner",child)
            else:
                cq,policy = family.early.reply(cx)
                assert q==d.MOTIONS[motion][cq]
                expected = family._adopt_early(motion,q,policy,x|{xp},o|{q})
                if policy["mode"]=="book":
                    finite.setdefault((motion,at),child)
            assert child==expected and child["policy"]==policy
            assert child["kind"] not in ("OWIN","DRAW")
            seen[name][at] += multiplicity[key]
            counts[name] += 1;histories[name] += multiplicity[key]
            digest.update(d.encoded([state["x"],state["reply"],name,motion,xp,q,policy["mode"]]))
        if number%512==0:
            print(json.dumps({"phase":"setup_H7","pending":number,
                              "checked":counts["normal"]+counts["early120"],
                              **family.runtime.collect_and_check()},sort_keys=True),flush=True)
    assert counts["normal"]==740715 and counts["early120"]==12995
    assert counts["normal_both_inner"]==19323 and counts["normal_normal_seventh"]==721392
    assert histories=={"normal":1481430,"early120":12995}
    reached = {name:sum(bool(v) for v in values) for name,values in seen.items()}
    hist = {name:{str(k):v for k,v in sorted(Counter(values).items())}
            for name,values in seen.items()}
    assert reached=={"normal":246905,"early120":6441}
    assert hist==d.EXPECTED_GEOMETRY["canonical_H7_history_multiplicities"]
    assert set(examples)=={"normal_normal","normal_commuted","normal_both_inner"}
    return dict(counts),dict(histories),reached,digest.hexdigest(),finite,examples

def finite_continuations(family,finite):
    seen,counts = set(),Counter()
    def visit(state):
        motion,policy = state["motion"],state["policy"]
        if policy["mode"]!="book":
            return
        key = (motion,policy["source_index"],tuple(policy["path"]))
        if key in seen:
            return
        seen.add(key)
        x,o = d.cells(state["x"]),d.cells(state["o"])
        for xp in sorted(d.BOARD-x-o):
            q,child = family.step(state,xp)
            ordinary_child(state,xp,q,child)
            cq,next_policy = family.early.step(policy,d.MOTIONS[motion][xp])
            assert q==(None if cq is None else d.MOTIONS[motion][cq])
            assert next_policy["remaining"]<policy["remaining"]
            assert child==family._adopt_early(motion,q,next_policy,x|{xp},o if q is None else o|{q})
            if child["kind"]=="early120":
                assert child["policy"]==next_policy
                visit(child)
            counts["actual_callbacks"] += 1
    for state in finite.values():
        visit(state)
    counts["finite_nodes"] = len(seen)
    return dict(counts)

def legacy_interfaces(family,name):
    assert name in ("initial","alternate")
    p = 4 if name=="initial" else 120
    q5,start = family.start_fifth(d.BASE|{p},d.AFTER)
    assert start["kind"]=="old" and start["provider"]==name
    digest,counts = hashlib.sha256(),Counter()
    x5,o5 = d.cells(start["x"]),d.cells(start["o"])
    for xp in sorted(d.BOARD-x5-o5):
        q6,state = family.step(start,xp)
        ordinary_child(start,xp,q6,state)
        cq,policy = family._old_step(name,deepcopy(start["policy"]),d.M12[xp])
        assert q6==d.M12[cq] and state==family._adopt_old(name,q6,policy,x5|{xp},o5|{q6})
        assert state["kind"]=="old" and state["policy"]==policy
        counts["sixth_callbacks"] += 1
        x,o = d.cells(state["x"]),d.cells(state["o"])
        for yp in sorted(d.BOARD-x-o):
            q7,child = family.step(state,yp)
            ordinary_child(state,yp,q7,child)
            cq,policy = family._old_step(name,deepcopy(state["policy"]),d.M12[yp])
            assert q7==d.M12[cq] and child==family._adopt_old(name,q7,policy,x|{yp},o|{q7})
            assert child["kind"]=="old" and child["policy"]==policy
            counts["seventh_callbacks"] += 1
            digest.update(d.encoded([xp,q6,yp,q7,child["policy"]]))
        if counts["sixth_callbacks"]%16==0:
            family.runtime.collect_and_check()
    assert counts=={"sixth_callbacks":115,"seventh_callbacks":12995}
    return {"route":name,**counts,"binding_sha256":digest.hexdigest(),
            "opaque_payloads_equal":True}

def check_pure(family,state):
    if state["kind"]=="old" and state["policy"]["mode"]=="handoff":
        policy = state["policy"]
    elif state["kind"]=="early120" and state["policy"]["mode"]=="pure":
        policy = state["policy"]
    else:
        return 0
    family.v.check_cert(set(policy["x"]),set(policy["o"]),policy["certificate"])
    return 1

def play(family,spec):
    assert set(spec)=={"label","state","prefix","order"}
    state = deepcopy(spec["state"]);initial = deepcopy(state)
    prefix,order = spec["prefix"],spec["order"]
    assert isinstance(prefix,list) and order in (0,1,2)
    trace = hashlib.sha256();calls = checked = 0
    while state["kind"] not in ("OWIN","DRAW"):
        x,o = d.cells(state["x"]),d.cells(state["o"])
        free = sorted(d.BOARD-x-o)
        if calls<len(prefix):
            xp = prefix[calls];assert type(xp) is int and xp in free
        else:
            threats = sorted(d.holes(o,x))
            xp = threats[0] if order!=2 and len(threats)==1 else free[-1 if order==1 else 0]
        q,child = family.step(state,xp)
        ordinary_child(state,xp,q,child)
        checked += check_pure(family,child)
        trace.update(d.encoded([xp,q,child["kind"],child["x"],child["o"]]))
        state = child;calls += 1
        assert calls<=63-len(initial["x"])
    assert state["kind"] in ("DRAW","OWIN")
    if state["kind"]=="DRAW":
        assert set(state["x"])|set(state["o"])==d.BOARD and len(state["x"])==63
    return {"route":spec["label"],"initial_state_sha256":hashlib.sha256(d.encoded(initial)).hexdigest(),
            "prefix":prefix,"order":order,"moves":calls,"continued_pure_certificates":checked,
            "terminal":state["kind"],"final_X":len(state["x"]),"final_O":len(state["o"]),
            "trace_sha256":trace.hexdigest()}

def draw_boundary(family):
    available = sorted(d.BOARD-d.EARLY_BASE-d.EARLY_BEFORE)
    rng = random.Random(124633)
    for _ in range(100000):
        full = d.EARLY_BASE|frozenset(rng.sample(available,63-len(d.EARLY_BASE)))
        oo = d.BOARD-full
        if not d.won(full) and not d.won(oo):
            break
    else:
        raise AssertionError("No deterministic full-board fixture")
    xp = min(full-d.EARLY_BASE);xx = full-{xp};certificate = [0,[0,0,0,0,0]]
    family.v.check_cert(set(xx),set(oo),certificate)
    policy = family.early_module.pure_policy(xx,oo,certificate)
    state = family._adopt_early("identity",min(oo),policy,xx,oo)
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
            raise AssertionError("Invalid ordinary input accepted")
    expect(lambda:family.start({1,33,63,93},d.BEFORE))
    expect(lambda:family.start(d.BASE,{0,31,91}))
    expect(lambda:family.start_fifth(d.BASE,d.AFTER))
    expect(lambda:family.step(initial,93))
    expect(lambda:family.step(initial,True))
    tampered = deepcopy(initial);tampered["reply"]=31
    expect(lambda:family.step(tampered,2))
    with tempfile.TemporaryDirectory(prefix="fourth124-missing-",dir=d.HERE) as tmp:
        expect(lambda:s.Family(tmp))
        try:
            family.early_module.Family(root=tmp)
        except family.early_module.MissingSourceContract:
            rejected += 1
        else:
            raise AssertionError("Missing child receipt accepted")
    assert rejected==8
    return rejected

def restored(runtime,old):
    assert runtime.state()==old
    class ExpectedExit(Exception):
        pass
    try:
        with runtime.bounded_runtime():
            with runtime.bounded_runtime():
                raise ExpectedExit()
    except ExpectedExit:
        pass
    assert runtime.state()==old

def subgate(args):
    family = s._SourceBoundFamily();pins = family.proof_inputs();old = family.runtime.state()
    try:
        with family.runtime.bounded_runtime():
            if args.legacy_route:
                result = legacy_interfaces(family,args.legacy_route)
                mode = "legacy_interfaces"
            else:
                result = play(family,s.read(args.fixture_input))
                mode = "ordinary_fullplay"
            family.runtime.collect_and_check()
        restored(family.runtime,old)
        family.pin_check();assert pins==s.source_inputs()
        report = {"format":"FOURTH124-FRESH-SUBGATE-V1","complete_ordinary_fourth":False,
                  "mode":mode,"result":result,"inputs_sha256":input_digest(pins),
                  "loaded_repository_python_modules":loaded_inputs(pins),
                  "runtime_restored":True}
    finally:
        assert family.runtime.state()==old
        family.close()
    assert args.report is not None
    s.atomic(args.report,report)

def child_run(pins,args,stem,spec=None):
    with tempfile.TemporaryDirectory(prefix="fourth124-subgate-",dir=d.HERE) as tmp:
        tmp = Path(tmp);output = tmp/"report.json";log = tmp/"run.log"
        command = [sys.executable,"-B","-u",str(Path(__file__).resolve()),*args,"--report",str(output)]
        if spec is not None:
            source = tmp/"fixture.json";s.atomic(source,spec)
            command += ["--fixture-input",str(source)]
        with log.open("wb") as stream:
            try:
                subprocess.run(command,stdout=stream,stderr=subprocess.STDOUT,check=True,timeout=900)
            except BaseException:
                with log.open("rb") as incoming:
                    incoming.seek(max(0,log.stat().st_size-(64<<10)))
                    tail = incoming.read().decode("utf-8",errors="replace")
                print(json.dumps({"phase":"failed_subgate","log_tail":tail},sort_keys=True),flush=True)
                raise
        report = s.read(output)
        assert report["format"]=="FOURTH124-FRESH-SUBGATE-V1"
        assert report["complete_ordinary_fourth"] is False and report["runtime_restored"] is True
        assert report["inputs_sha256"]==input_digest(pins)
        assert set(report["loaded_repository_python_modules"])<=set(pins)
        print(json.dumps({"phase":stem,"result":report["result"]},sort_keys=True),flush=True)
        return report

def fullplays(pins,initial,examples,finite):
    schedule = [
        ("legacy_initial4",[4],0),("legacy_alternate120",[120],0),
        ("normal_prefix",[2,3,5],0),("normal_both_inner",[2,3,91],1),
        ("early120_identity",[2,120,3],0),("early120_XY",[20,120,2],1),
        ("early120_forced123",[121,120,122],0),
        ("early120_forced122",[121,120,123],0),
        ("early120_forced121",[122,120,123],1),
    ]
    specs = [{"label":label,"state":initial,"prefix":prefix,"order":order}
             for label,prefix,order in schedule]
    commuted = examples["normal_commuted"]
    free = d.BOARD-d.cells(commuted["x"])-d.cells(commuted["o"])
    assert 91 in free
    specs.extend([
        {"label":"normal_forced_interception","state":commuted,"prefix":[91],"order":0},
        {"label":"normal_forced_exchange","state":commuted,"prefix":[min(free-{91})],"order":1},
    ])
    if finite:
        specs.append({"label":"finite_early120","state":next(iter(finite.values())),"prefix":[],"order":0})
    reports = [child_run(pins,[],"full_ordinary_fixture",spec) for spec in specs]
    rows = [report["result"] for report in reports]
    assert len(rows)>=8 and any(row["terminal"]=="DRAW" for row in rows)
    return rows,set().union(*(set(report["loaded_repository_python_modules"]) for report in reports))

def run(args):
    if args.legacy_route or args.fixture_input:
        assert not args.geometry_only and not (args.legacy_route and args.fixture_input)
        return subgate(args)
    started = time.monotonic();geometry = independent_geometry()
    if args.geometry_only:
        report = {"format":"FOURTH124-CONDITIONAL-GEOMETRY-V1","geometry_only":True,
                  "complete_ordinary_fourth":False,"geometry":geometry,"proof_inputs":s.code_inputs()}
        s.atomic(args.report or d.HERE/"geometry.json",report)
        print(json.dumps({"geometry_only":True,"seconds":time.monotonic()-started},sort_keys=True),flush=True)
        return
    family = s._SourceBoundFamily();pins = family.proof_inputs();old = family.runtime.state()
    try:
        with family.runtime.bounded_runtime():
            initial,pending,multiplicity,prefix_counts = prefixes(family)
            counts,histories,reached,binding,finite,examples = callbacks(family,pending,multiplicity)
            finite_counts = finite_continuations(family,finite)
            draw = draw_boundary(family);negative = negative_boundaries(family,initial)
            family.runtime.collect_and_check()
        restored(family.runtime,old)
        family._drop_old();gc.collect()
        legacy = [child_run(pins,["--legacy-route",name],"legacy_interfaces")
                  for name in ("initial","alternate")]
        assert sum(row["result"]["sixth_callbacks"] for row in legacy)==230
        assert sum(row["result"]["seventh_callbacks"] for row in legacy)==25990
        fixtures,loaded = fullplays(pins,initial,examples,finite)
        loaded.update(loaded_inputs(pins))
        for row in legacy:
            loaded.update(row["loaded_repository_python_modules"])
        assert loaded<=set(pins)
        family.pin_check();assert pins==s.source_inputs()
        report = {"format":s.FORMAT,"complete_ordinary_fourth":True,
                  "X4":sorted(d.BASE),"before_O3":sorted(d.BEFORE),"actual_O4":93,
                  "fifth_roots":117,"sixth_histories":13455,"seventh_histories":1520415,
                  "physical_setup_X6":6670,"actual_setup_H7_callbacks":753710,
                  "actual_legacy_H7_callbacks":25990,"canonical_H7_roots":reached,
                  "prefix_counts":prefix_counts,"runtime_counts":counts,
                  "setup_H7_history_counts":histories,"runtime_binding_sha256":binding,
                  "legacy_interfaces":[row["result"] for row in legacy],
                  "ordinary_fullplays":fixtures,"finite_continuations":finite_counts,
                  "actual_full_board_DRAW_boundary_checked":True,"draw_boundary":draw,
                  "negative_cases_rejected":negative,"geometry":geometry,
                  "all_ordered_interfaces_bound":True,"all_source_contracts_complete":True,
                  "legacy_complete_source_theorems_are_explicit_premises":True,
                  "source_archives_replayed_here":False,
                  "opaque_child_payloads_preserved":True,"actual_only_OWIN":True,
                  "full_board_DRAW_only":True,"default_requires_own_and_child_receipts":True,
                  "runtime_restored":True,"loaded_repository_inputs_bound":True,
                  "loaded_repository_python_modules":sorted(loaded),
                  "complete_third_claimed":False,"complete_second_claimed":False,
                  "first_class_claimed":False,"empty_board_claimed":False,
                  "concrete_Lean_instance_claimed":False,"proof_inputs":pins}
    finally:
        assert family.runtime.state()==old
        family.close();gc.collect()
    target = args.report or d.HERE/"verified.json";s.atomic(target,report)
    metrics = {"seconds":time.monotonic()-started,
               "parent_peak_rss_kib":resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
               "child_peak_rss_kib":resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss,
               "receipt":s.meta(target)}
    s.atomic(target.with_name("metrics.json"),metrics)
    print(json.dumps({"complete_ordinary_fourth":True,**metrics},sort_keys=True),flush=True)

if __name__=="__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--geometry-only",action="store_true")
    parser.add_argument("--legacy-route",choices=("initial","alternate"))
    parser.add_argument("--fixture-input",type=Path)
    parser.add_argument("--report",type=Path)
    run(parser.parse_args())
