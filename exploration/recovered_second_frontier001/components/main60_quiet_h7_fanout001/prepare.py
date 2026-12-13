"""Fresh actual batch selection and shared immutable hint preparation; no Finder query."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import time
import boundary as b

g=b.g

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--authority-sha256",required=True)
    p.add_argument("--output",type=b.Path,required=True);p.add_argument("--batch",type=int,required=True)
    a=p.parse_args();spec=g.bind_batch(b.authenticate(a.authority_sha256),a.batch);out=b.output(a.output.resolve(),a.batch)
    assert not out.exists();out.mkdir(parents=True)
    pins=b.inputs(spec)
    r,engine=b.runtime(spec,native=True);saved=r.runtime.state();started=time.monotonic()
    with r.runtime.bounded_runtime(),engine.limits(address_mib=512),b.deadline(600):
        selected=b.target_selection(spec)
        b.restore_hint(spec,out,r)
        pins=b.prepared_inputs(spec,out)
        geometry={**selected,"lines":109,"all_selected_actual_quiet":True,
                  "finite_fallback_added":False,"coverage_reconstructed":False}
        assert set(map(frozenset,r.v.LINES))==set(g.LINES)
        rejected=0
        for bad in ([True,1],[0,0],[125]):
            try:g.cells(bad)
            except AssertionError:rejected+=1
            else:raise AssertionError("Bad cell fixture accepted")
        assert rejected==3
        masks,origin,smoke=b.mask_pool(spec,out,r)
        targets=g.make_tasks(selected,origin["reply_frequencies"])
        r.v.check_cert(set(smoke["x"]),set(smoke["o"]),smoke["cert"])
        assert g.flat(smoke["cert"])
        invalid=[smoke["cert"][0],[(1<<25)-1]*5]
        try:r.v.check_cert(set(smoke["x"]),set(smoke["o"]),invalid)
        except AssertionError:pass
        else:raise AssertionError("Occupied support mutation accepted")
        library=engine.build()
        assert library.is_file()
        mask_data={"format":"MAIN60-QUIET-H7-FANOUT-MASK-HINTS-V1","candidate_only":True,
                   "complete_source":False,"batch":spec["active_batch"],"inputs":pins,"masks":masks,"source":origin,
                   "validity_adopted":False,"coverage_reconstructed":False,"native_queries":0}
        b.exact(out/"mask_hints.json",b.encoded(mask_data))
        target_data={"format":"MAIN60-QUIET-H7-FANOUT-TARGETS-V1","candidate_only":True,
                     "complete_source":False,"batch":spec["active_batch"],"inputs":pins,"selection":selected,"targets":targets,
                     "accepted_remaining":b.meta(b.safe(spec["target_source"]["remaining"])),
                     "accepted_receipt":b.meta(b.safe(spec["target_source"]["receipt"])),
                     "reply_frequencies":origin["reply_frequencies"],"frequency_hints_only":True,
                     "symmetry_used_for_scheduling_only":False,"all_actual_roots_partitioned":True}
        b.exact(out/"targets.json",b.encoded(target_data))
        memory=r.runtime.collect_and_check()
    assert r.runtime.state()==saved
    loaded=b.loaded(pins);b.recheck(pins)
    report={"format":"MAIN60-QUIET-H7-FANOUT-PREFLIGHT-V1","complete_preflight":True,
            "candidate_only":True,"complete_source":False,"batch":spec["active_batch"],"inputs":pins,
            "targets":targets,"geometry":geometry,"mask_hints":b.meta(out/"mask_hints.json"),
            "target_file":b.meta(out/"targets.json"),"hint_source":b.meta(out/"hint_source.json"),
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
