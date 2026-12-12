"""Fresh ordinary third composition gate; no child source archive is replayed."""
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
            if all(v in (-4,0,4) for v in delta):
                lines.add(frozenset(sum((a[j]+t*delta[j]//4)*(25,5,1)[j]
                                        for j in range(3)) for t in range(5)))
    assert len(lines)==109 and lines==set(d.LINES)
    geometry = d.geometry();assert geometry==d.EXPECTED
    return geometry

def ordinary_child(state,xp,q,child):
    x,o = d.cells(state["x"]),d.cells(state["o"]);xx = x|{xp}
    assert type(xp) is int and xp in d.BOARD-x-o and not d.won(xx)
    assert child["reply"]==q and child["x"]==sorted(xx)
    if q is None:
        assert child==s.terminal("DRAW",None,xx,o)
    else:
        assert type(q) is int and q in d.BOARD-xx-o
        assert child["o"]==sorted(o|{q}) and (child["kind"]=="OWIN")==d.won(o|{q})
        if child["kind"]!="OWIN":
            hs = d.holes(xx,o);assert len(hs)<=1 and (not hs or hs=={q})

def loaded_inputs(pins):
    result = set()
    for module in tuple(sys.modules.values()):
        raw = getattr(module,"__file__",None)
        if raw:
            path = Path(raw).resolve()
            if path.is_file() and path.is_relative_to(d.ROOT):
                result.add(str(path.relative_to(d.ROOT)))
    assert result<=set(pins),sorted(result-set(pins))
    return result

def pin_digest(pins):
    return hashlib.sha256(d.encoded(pins)).hexdigest()

def interfaces(family):
    q3,initial = family.start(d.BASE,d.BEFORE)
    assert q3==0 and initial==s.waiting("await_fourth",0,d.BASE,d.AFTER)
    counts,targets = Counter(),Counter();digest = hashlib.sha256()
    for p in sorted(d.BOARD-d.BASE-d.AFTER):
        x4 = d.BASE|{p}
        q4,state = family.step(initial,p)
        ordinary_child(initial,p,q4,state)
        assert (q4,state)==family.start_fourth(x4,d.AFTER)
        assert q4==(93 if p==124 else 124)
        counts["fourth_roots"] += 1
        if p==124:
            cq,policy = family.providers["remaining"].start(x4,d.AFTER)
            assert q4==cq and state==family._adopt("remaining",q4,policy,x4,d.OTHER_BEFORE)
            assert state["policy"]==policy
        else:
            assert state["kind"]=="await_fifth"
        o4 = d.cells(state["o"])
        for xp in sorted(d.BOARD-x4-o4):
            x5 = x4|{xp}
            q5,child = family.step(state,xp)
            ordinary_child(state,xp,q5,child)
            counts["fifth_histories"] += 1
            if p==124:
                cq,policy = family.providers["remaining"].step(state["policy"],xp)
                assert cq==q5 and child==family._adopt("remaining",q5,policy,x5,o4|{q5})
                assert child["kind"]=="child" and child["policy"]==policy
                counts["remaining_fifth_bindings"] += 1
            elif 93 not in x5:
                assert q5==93 and child==s.terminal("OWIN",93,x5,o4|{93})
                counts["actual_O5_wins"] += 1
            else:
                cq,policy = family.providers["midpoint"].start_fifth(x5,o4)
                assert cq==q5 and child==family._adopt("midpoint",q5,policy,x5,o4|{q5})
                assert child["kind"]=="child" and child["policy"]==policy
                targets[x5] += 1;counts["midpoint_fifth_bindings"] += 1
            digest.update(d.encoded([p,q4,xp,q5,child]))
    assert counts=={"fourth_roots":119,"fifth_histories":13923,
                    "actual_O5_wins":13572,"midpoint_fifth_bindings":234,
                    "remaining_fifth_bindings":117}
    assert len(targets)==117 and set(targets.values())=={2}
    return initial,dict(counts),digest.hexdigest()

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
    expect(lambda:family.start({1,33,93},d.BEFORE))
    expect(lambda:family.start(d.BASE,{31,91}))
    expect(lambda:family.step(initial,0))
    expect(lambda:family.step(initial,True))
    expect(lambda:family.start_fourth(d.BASE,d.AFTER))
    expect(lambda:s.terminal("DRAW",None,d.BASE,d.BEFORE))
    with tempfile.TemporaryDirectory(prefix="third633-missing-",dir=d.HERE) as tmp:
        expect(lambda:s.Family(tmp))
        for name in ("remaining","midpoint"):
            module = family.modules[name]
            try:
                module.Family(tmp)
            except module.MissingComposition:
                rejected += 1
            else:
                raise AssertionError("Missing child receipt accepted")
    assert rejected==9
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

def play(family,spec):
    assert set(spec)=={"label","prefix","order"}
    state = family.start()[1]
    prefix,order = spec["prefix"],spec["order"]
    assert isinstance(prefix,list) and order in (0,1,2)
    trace = hashlib.sha256();calls = 0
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
        trace.update(d.encoded([xp,q,child["kind"],child["x"],child["o"]]))
        state = child;calls += 1
        assert calls<=60
    if state["kind"]=="DRAW":
        assert len(state["x"])==63 and len(state["o"])==62
        assert set(state["x"])|set(state["o"])==d.BOARD
    return {"route":spec["label"],"prefix":prefix,"order":order,"moves":calls,
            "terminal":state["kind"],"final_X":len(state["x"]),"final_O":len(state["o"]),
            "trace_sha256":trace.hexdigest()}

def fixture_gate(args):
    family = s._SourceBoundFamily();pins = family.proof_inputs();old = family.runtime.state()
    try:
        with family.runtime.bounded_runtime():
            result = play(family,s.read(args.fixture_input))
            family.runtime.collect_and_check()
        restored(family.runtime,old);family.pin_check()
        assert pins==s.source_inputs()
        report = {"format":"THIRD633-FRESH-FULLPLAY-V1","complete_ordinary_third":False,
                  "result":result,"inputs_sha256":pin_digest(pins),
                  "loaded_repository_python_modules":sorted(loaded_inputs(pins)),
                  "runtime_restored":True}
    finally:
        assert family.runtime.state()==old
        family.close()
    assert args.report is not None
    s.atomic(args.report,report)

def fullplays(pins):
    schedules = [
        ("actual_O5_win",[2,3],2),
        ("midpoint_first_arrival",[93,2,5,6],0),
        ("midpoint_second_arrival_XY",[2,93,24,5],1),
        ("midpoint_literal123",[93,3,4],0),
        ("midpoint_corner_collision",[93,24,104,2],0),
        ("remaining_normal",[124,2,3,5],0),
        ("remaining_initial4",[124,4],0),
        ("remaining_alternate120",[124,120],0),
        ("remaining_early120_XY",[124,20,120,121],1),
    ]
    reports,loaded = [],set()
    for label,prefix,order in schedules:
        with tempfile.TemporaryDirectory(prefix="third633-fixture-",dir=d.HERE) as tmp:
            tmp = Path(tmp);source = tmp/"fixture.json";output = tmp/"report.json";log = tmp/"run.log"
            spec = {"label":label,"prefix":prefix,"order":order};s.atomic(source,spec)
            command = [sys.executable,"-B","-u",str(Path(__file__).resolve()),
                       "--fixture-input",str(source),"--report",str(output)]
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
            assert report["format"]=="THIRD633-FRESH-FULLPLAY-V1"
            assert report["complete_ordinary_third"] is False and report["runtime_restored"] is True
            assert report["inputs_sha256"]==pin_digest(pins)
            assert set(report["loaded_repository_python_modules"])<=set(pins)
            row = report["result"]
            assert row["route"]==label and row["prefix"]==prefix and row["order"]==order
            reports.append(row);loaded.update(report["loaded_repository_python_modules"])
            print(json.dumps({"phase":"full_ordinary_fixture",**row},sort_keys=True),flush=True)
    assert len(reports)==9
    assert any(row["terminal"]=="DRAW" for row in reports)
    assert any(row["terminal"]=="OWIN" for row in reports)
    return reports,loaded

def run(args):
    if args.fixture_input:
        assert not args.geometry_only
        return fixture_gate(args)
    started = time.monotonic();geometry = independent_geometry()
    if args.geometry_only:
        report = {"format":"THIRD633-CONDITIONAL-GEOMETRY-V1","geometry_only":True,
                  "complete_ordinary_third":False,"geometry":geometry,"proof_inputs":s.code_inputs()}
        s.atomic(args.report or d.HERE/"geometry.json",report)
        print(json.dumps({"geometry_only":True,"seconds":time.monotonic()-started},sort_keys=True),flush=True)
        return
    family = s._SourceBoundFamily();pins = family.proof_inputs();old = family.runtime.state()
    try:
        with family.runtime.bounded_runtime():
            initial,counts,binding = interfaces(family)
            rejected = negative_boundaries(family,initial)
            family.runtime.collect_and_check()
        restored(family.runtime,old)
        fixtures,loaded = fullplays(pins)
        loaded.update(loaded_inputs(pins));assert loaded<=set(pins)
        family.pin_check();assert pins==s.source_inputs()
        report = {"format":s.FORMAT,"complete_ordinary_third":True,
                  "X3":sorted(d.BASE),"before_O2":sorted(d.BEFORE),"actual_O3":0,
                  **counts,"midpoint_fifth_targets":117,"midpoint_fifth_multiplicity":2,
                  "geometry":geometry,"runtime_binding_sha256":binding,
                  "negative_cases_rejected":rejected,"ordinary_fullplays":fixtures,
                  "all_child_ordinary_contracts_complete":True,"all_ordered_interfaces_bound":True,
                  "opaque_child_payloads_preserved":True,"actual_only_OWIN":True,
                  "full_board_DRAW_only":True,"default_requires_own_and_child_receipts":True,
                  "source_archives_replayed_here":False,"runtime_restored":True,
                  "loaded_repository_inputs_bound":True,"loaded_repository_python_modules":sorted(loaded),
                  "complete_second_claimed":False,"first_class_claimed":False,
                  "empty_board_claimed":False,"concrete_Lean_instance_claimed":False,"proof_inputs":pins}
    finally:
        assert family.runtime.state()==old
        family.close();gc.collect()
    target = args.report or d.HERE/"verified.json";s.atomic(target,report)
    metrics = {"seconds":time.monotonic()-started,
               "parent_peak_rss_kib":resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
               "child_peak_rss_kib":resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss,
               "receipt":s.meta(target)}
    s.atomic(target.with_name("metrics.json"),metrics)
    print(json.dumps({"complete_ordinary_third":True,**metrics},sort_keys=True),flush=True)

if __name__=="__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--geometry-only",action="store_true")
    parser.add_argument("--fixture-input",type=Path)
    parser.add_argument("--report",type=Path)
    run(parser.parse_args())
