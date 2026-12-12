"""Fresh fixed-scope checks before the bounded per-batch repair."""
if not __debug__:raise RuntimeError("Assertions required")
import argparse
import copy
from pathlib import Path
import boundary as b
import schedule as s

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--authority-sha256",required=True)
    p.add_argument("--batch",type=int,choices=b.BATCHES,required=True)
    p.add_argument("--output",type=Path,required=True)
    a=p.parse_args();spec=b.authenticate(a.authority_sha256,a.batch);out=a.output.resolve()
    expected=spec["expected"]
    assert out.is_relative_to(b.HERE/"runs") and out!=b.HERE/"runs"
    assert not out.exists();out.mkdir(parents=True)
    pins=b.inputs(spec);seed,groups,known=b.seed(spec)
    b.exact(out/"seed.json",b.safe(spec["seed_files"]["candidate"]).read_bytes())
    b.exact(out/"targets.json",b.encoded({"format":"MAIN24-H8-FANOUT-TARGETS-V1",
       "candidate_only":True,"complete_source":False,"source_batch":a.batch,
       "seed":b.meta(out/"seed.json"),"targets":list(groups.values())}))
    r,engine=b.runtime(spec);saved=r.state()
    stats={"actual_terminal_checks":0,"finite_callbacks":0}
    flat=next(z for z in known if b.flat(z[3]))
    finite=next((z for z in known if not b.flat(z[3])),None)
    fixtures=[flat]+([finite] if finite is not None else [])
    measured={"terminals":0,"callbacks":0}
    with r.bounded_runtime(),engine.limits(address_mib=512):
        for i,xp,q,child in fixtures:
            node=seed["entries"][str(i)]["node"]
            b.shape(child,b.g.cells(node["x"])|{xp},b.g.cells(node["o"])|{q},stats=measured)
            b.actual_child(r.proof.v,child,b.g.cells(node["x"])|{xp},
                           b.g.cells(node["o"])|{q},stats)
        assert stats=={"actual_terminal_checks":measured["terminals"],"finite_callbacks":measured["callbacks"]}
        engine.build()
        with engine.Finder(flat[3][1],seed=a.batch,local_calls=1000,options=1) as finder:
            assert finder.inputs["native_source"]==b.meta(b.HERE/"engine/native_finder.cpp")
        for key,group in groups.items():
            choices=s.replies(group,0,set(),{})
            assert set(choices)==b.g.safe_replies(group["x8"],group["before_o7"])
            assert choices and len(choices)==len(set(choices))
            if b.g.holes(group["x8"],group["before_o7"]):
                assert s.replies(group,0,{(key,0,choices[0])},{})==[]
                assert s.replies(group,1,{(key,0,choices[0])},{})==choices
            else:
                assert choices[0] not in s.replies(group,1,{(key,0,choices[0])},{})
        inside=r.state()
        class Probe(Exception):pass
        try:
            with r.bounded_runtime():raise Probe()
        except Probe:pass
        assert r.state()==inside
        performance=r.collect_and_check()
    assert r.state()==saved
    b.retained(seed,copy.deepcopy(seed));rejected=0
    for kind in range(4):
        bad=copy.deepcopy(seed);i,xp,_,_=flat
        if kind==0:bad["entries"][str(i)]["reply"]=-1
        elif kind==1:bad["entries"][str(i)]["node"]["book"][str(xp)][1][1][0]^=1
        elif kind==2:bad["entries"][str(i)]["node"]["book"].pop(str(xp))
        elif finite is not None:
            i,xp,_,_=finite
            bad["entries"][str(i)]["node"]["book"][str(xp)][1]["unknown"]=[0]
        else:bad["entries"][str(i)]["node"]["unknown"].append(int(xp))
        try:b.retained(seed,bad)
        except AssertionError:rejected+=1
    assert rejected==4
    loaded=b.loaded_bound(pins);b.recheck(pins)
    report={"format":"MAIN24-H8-FANOUT-PREFLIGHT-V1","inputs":pins,
            "source_batch":a.batch,"expected":expected,"parents":expected["parents"],
            "unknown_boards":expected["unknown_boards"],"quiet":expected["quiet_unknown"],
            "forced":expected["forced_unknown"],"retained_finite_fixture_present":finite is not None,
            "all_old_payloads_retained":True,"actual_flat_and_retained_finite_checked":True,
            "fresh_actual_terminal_checks":stats["actual_terminal_checks"],"native_compiled":True,"native_queries":0,
            "reply_rotation_checked":True,"retention_mutations_rejected":rejected,
            "runtime_restored":True,"loaded_repository_python":loaded,"performance":performance,
            "candidate_only":True,"complete_source":False}
    b.exact(out/"preflight.json",b.encoded(report))
    print(b.encoded({k:report[k] for k in ("format","parents","unknown_boards","fresh_actual_terminal_checks",
                        "native_queries","runtime_restored")}).decode(),end="",flush=True)

if __name__=="__main__":main()
