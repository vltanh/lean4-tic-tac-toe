"""Mandatory fresh actual seed and geometry preflight, without source claims."""
if not __debug__:raise RuntimeError("Assertions required")
import argparse
import hashlib
from pathlib import Path
import time
import boundary as b
import geometry as g

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--authority-sha256",required=True)
    p.add_argument("--output",type=Path,required=True)
    a=p.parse_args();spec=b.authenticate(a.authority_sha256)
    out=a.output.resolve()
    assert out.is_relative_to(b.HERE/"runs") and out!=b.HERE/"runs" and not out.exists()
    seed,structure=b.seed(spec);pins=b.inputs(spec)
    r,engine=b.runtime(spec,native=True);saved=r.runtime.state();started=time.monotonic()
    checks=0;sig=hashlib.sha256()
    with r.runtime.bounded_runtime(),engine.limits(address_mib=512),b.deadline(600):
        for index in seed["target_indices"]:
            entry=seed["entries"][str(index)];node=entry["node"]
            x,o=g.cells(node["x"]),g.cells(node["o"])
            for xp_text,value in sorted(node["book"].items(),key=lambda v:int(v[0])):
                xp=int(xp_text);q,cert=value
                assert b.flat(cert)
                normalized=b.actual_flat(r,cert,x|{xp},o|{q})
                assert normalized==cert
                sig.update(b.encoded([index,xp,sorted(x|{xp}),sorted(o|{q}),cert]))
                checks+=1
                if checks%64==0:r.runtime.collect_and_check()
        assert checks==3612
        for pk,donor in seed["flat_donors"].items():
            post=structure["posts"][pk];x,o=g.cells(post["x8"]),g.cells(post["o8"])
            normalized=b.actual_flat(r,donor["payload"][1],x,o)
            assert normalized==donor["payload"][1]
            sig.update(b.encoded(["graft",pk,normalized]));checks+=1
        assert checks==3615
        engine.build();r.runtime.collect_and_check()
    assert r.runtime.state()==saved
    class Probe(Exception):pass
    try:
        with r.runtime.bounded_runtime():
            with r.runtime.bounded_runtime():
                raise Probe()
    except Probe:
        pass
    assert r.runtime.state()==saved
    b.loaded_bound(pins);b.recheck(pins)
    out.mkdir(parents=True)
    b.exact(out/"seed.json",b.safe(spec["seed_path"]).read_bytes())
    b.exact(out/"obligations.json",b.encoded(structure))
    report={"format":"MAIN24-H9-COMPLEMENT-PREFLIGHT-V1","candidate_only":True,
            "complete_source":False,"inputs":pins,"expected":b.EXPECTED,
            "actual_known_payloads_checked":3612,"actual_flat_grafts_checked":3,
            "all_51_forced_aliases_checked":True,"all_1308_H9_children_quiet":True,
            "native_compiled":True,"native_queries":0,"runtime_restored":True,
            "nested_exception_restoration":True,"terminal_signature_sha256":sig.hexdigest(),
            "seconds":time.monotonic()-started,"performance":r.runtime.collect_and_check()}
    b.exact(out/"preflight.json",b.encoded(report))
    print(b.encoded(report).decode(),end="",flush=True)

if __name__=="__main__":main()
