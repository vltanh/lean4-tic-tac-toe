"""Fresh literal geometry and bounded proposal-mask preparation; no Finder query."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import time
import boundary as b

g=b.g

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--authority-sha256",required=True)
    p.add_argument("--output",type=b.Path,required=True)
    a=p.parse_args();spec=b.authenticate(a.authority_sha256);out=b.output(a.output.resolve())
    assert not out.exists();out.mkdir(parents=True)
    pins=b.inputs(spec);reference=b.load(b.safe(spec["geometry_reference"]))
    r,engine=b.runtime(spec,native=True);saved=r.runtime.state();started=time.monotonic()
    with r.runtime.bounded_runtime(),engine.limits(address_mib=512),b.deadline(600):
        geometry=g.validate_reference(reference)
        assert set(map(frozenset,r.v.LINES))==set(g.LINES)
        rejected=0
        for bad in ([True,1],[0,0],[125]):
            try:g.cells(bad)
            except AssertionError:rejected+=1
            else:raise AssertionError("Bad cell fixture accepted")
        assert rejected==3
        masks,origin,smoke=b.mask_pool(spec,r)
        r.v.check_cert(set(smoke["x"]),set(smoke["o"]),smoke["cert"])
        assert g.flat(smoke["cert"])
        invalid=[smoke["cert"][0],[(1<<25)-1]*5]
        try:r.v.check_cert(set(smoke["x"]),set(smoke["o"]),invalid)
        except AssertionError:pass
        else:raise AssertionError("Occupied support mutation accepted")
        library=engine.build()
        assert library.is_file()
        mask_data={"format":"MAIN60-FOUR-QUIET-MASK-HINTS-V1","candidate_only":True,
                   "complete_source":False,"inputs":pins,"masks":masks,"source":origin,
                   "validity_adopted":False,"coverage_reconstructed":False,"native_queries":0}
        b.exact(out/"mask_hints.json",b.encoded(mask_data))
        memory=r.runtime.collect_and_check()
    assert r.runtime.state()==saved
    loaded=b.loaded(pins);b.recheck(pins)
    report={"format":"MAIN60-FOUR-QUIET-PREFLIGHT-V1","complete_preflight":True,
            "candidate_only":True,"complete_source":False,"inputs":pins,
            "targets":g.tasks(),"geometry":geometry,"mask_hints":b.meta(out/"mask_hints.json"),
            "source_records":origin["records"],"source_mask_count":origin["source_masks"],
            "proposal_mask_count":len(masks),"transpose_hints_added":origin["transpose_hints_added"],
            "fresh_public_positive_smoke":True,"occupied_support_negative_rejected":True,
            "strict_cell_negatives_rejected":rejected,"native_library_compiled":True,
            "native_queries":0,"saved_selector_used":False,"coverage_reconstructed":False,
            "loaded_repository_python":loaded,"runtime_restored":True,"memory":memory,
            "seconds":time.monotonic()-started}
    b.exact(out/"preflight.json",b.encoded(report))
    print(b.encoded(report).decode(),end="",flush=True)

if __name__=="__main__":main()
