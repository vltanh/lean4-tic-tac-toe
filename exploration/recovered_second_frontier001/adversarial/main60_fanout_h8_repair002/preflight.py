"""Fresh exact-board and alias checks before the bounded main60 H8 repair."""
if not __debug__:raise RuntimeError("Assertions required")
import argparse
import copy
from pathlib import Path
import boundary as b
import schedule as s

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--authority-sha256",required=True)
    p.add_argument("--output",type=Path,required=True)
    a=p.parse_args();spec=b.authenticate(a.authority_sha256);out=a.output.resolve()
    assert out.is_relative_to(b.HERE/"runs") and out!=b.HERE/"runs"
    assert out.is_dir() and (out/"bootstrap.json").is_file() and not (out/"preflight.json").exists()
    pins=b.inputs(spec,out);seed,groups,known=b.seed(spec,out)
    assert (out/"seed.json").read_bytes()==b.encoded(seed)
    assert (out/"targets.json").read_bytes()==b.encoded(b.targets(spec,seed,groups))
    r,engine=b.runtime(spec);saved=r.state()
    stats={"actual_terminal_checks":0,"finite_callbacks":0}
    samples=[next(z for z in known if z[0]==i) for i in b.REPAIR_PARENTS]
    assert all(b.flat(z[3]) for z in known)
    flat=samples[0]
    with r.bounded_runtime(),engine.limits(address_mib=512):
        for i,xp,q,child in samples:
            node=seed["entries"][str(i)]["node"]
            b.actual_child(r.proof.v,child,b.g.cells(node["x"])|{xp},
                           b.g.cells(node["o"])|{q},stats)
        for hint in b.hint_rows(spec,groups):
            group=groups[hint["key"]]
            b.actual_child(r.proof.v,hint["certificate"],b.g.cells(group["x8"]),
                b.g.cells(group["before_o7"])|{hint["reply"]},stats,budget=0)
        assert stats=={"actual_terminal_checks":100,"finite_callbacks":0}
        engine.build()
        with engine.Finder(flat[3][1],seed=600001,local_calls=1000,options=1) as finder:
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
    paired=next(v for v in groups.values() if len(v["bindings"])>=2)
    for kind in range(8):
        bad=copy.deepcopy(seed);i,xp,_,_=flat
        if kind==0:bad["entries"][str(i)]["reply"]=-1
        elif kind==1:bad["entries"][str(i)]["node"]["book"][str(xp)][1][1][0]^=1
        elif kind==2:bad["entries"][str(i)]["node"]["book"].pop(str(xp))
        elif kind==3:
            i,xp=paired["bindings"][0];node=bad["entries"][str(i)]["node"]
            q=min(b.g.safe_replies(paired["x8"],paired["before_o7"]))
            node["book"][str(xp)]=[q,{"x":[],"o":[],"book":{},"unknown":[]}]
            node["unknown"].remove(xp)
        elif kind in (4,5):
            q=min(b.g.safe_replies(paired["x8"],paired["before_o7"]))
            chosen=paired["bindings"][:1] if kind==4 else paired["bindings"]
            for number,(i,xp) in enumerate(chosen):
                node=bad["entries"][str(i)]["node"];cert=copy.deepcopy(flat[3])
                if number:cert[1][0]^=1
                node["book"][str(xp)]=[q,cert];node["unknown"].remove(xp)
        elif kind==6:
            i,xp=paired["bindings"][0]
            bad["entries"][str(i)]["node"]["unknown"].remove(xp)
        else:bad["before_o6"]=[0,1,2,3,4,5]
        try:b.retained(seed,bad)
        except AssertionError:rejected+=1
    assert rejected==8
    loaded=b.loaded_bound(pins);b.recheck(pins)
    report={"format":"MAIN60-ALL-RESIDUAL-H8-PREFLIGHT-V1","inputs":pins,
            "source_batches":20,"parents":96,"repair_parents":96,"unknown_bindings":130,
            "unknown_boards":74,"quiet":74,"forced":0,
            "all_old_payloads_retained":True,"actual_selected_flat_samples_checked":True,
            "fresh_actual_terminal_checks":100,"four_hint_certificates_fresh_checked":True,"native_compiled":True,"native_queries":0,
            "partial_alias_install_and_unequal_alias_payload_rejected":True,
            "reply_rotation_checked":True,"retention_mutations_rejected":rejected,
            "runtime_restored":True,"loaded_repository_python":loaded,"performance":performance,
            "candidate_only":True,"complete_source":False}
    b.exact(out/"preflight.json",b.encoded(report))
    print(b.encoded({k:report[k] for k in ("format","parents","unknown_boards","fresh_actual_terminal_checks",
                        "native_queries","runtime_restored")}).decode(),end="",flush=True)

if __name__=="__main__":main()
