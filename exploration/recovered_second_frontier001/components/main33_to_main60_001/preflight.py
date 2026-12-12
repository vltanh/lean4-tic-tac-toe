"""Finite transport diagnostics and one fresh actual-admission smoke check."""
if not __debug__:
    raise RuntimeError("Assertions required")
from pathlib import Path
import copy
import time

def run(spec,out,api,g,a,e):
    started=time.monotonic()
    pins,r,m,stream=api.runtime(spec,out);d=r.d;api.seed_check(spec,out)
    assert d.BASE==g.BASE and d.BEFORE==g.BEFORE
    assert set(map(frozenset,g.LINES))==set(d.LINES)==set(map(frozenset,r.v.LINES))
    assert len(g.LINES)==109 and len(g.MAPS)==4
    for axis in range(3):
        for plane in range(5):
            for bit,p in enumerate(g.DOMAINS[axis][plane]):
                assert r.v.ORIENTED[axis][p]%5==plane
                assert r.v.ORIENTED[axis][p]//5==bit
    catalog,ranking=e.proposals(spec,api,g)
    geometry=g.preflight(catalog)
    assert geometry["full_row_round_trips"]==104080
    assert len(ranking)//4==46297
    with (out/"seed/positive.jsonl").open("rb") as stream_file:
        first=next(stream_file)
    row=api.bridge(spec).original(first,r)
    old=r.runtime.state();negative=[]
    def must_fail(name,call):
        try:call()
        except AssertionError:negative.append(name)
        else:raise AssertionError(("Negative diagnostic was accepted",name))
    try:
        with r.runtime.bounded_runtime():
            with m.Coverage() as cover:
                before_clear=r.runtime.collect_and_check()
                e.release_duplicate_classification(cover,d)
                after_clear=r.runtime.collect_and_check()
                ticket=cover.probe(row)
                assert ticket["gain"]>0
                target=ticket["witness"];x=d.decode(target)
                cover.discard(ticket)
                bad=copy.deepcopy(row)
                p=min(x);oriented=r.v.ORIENTED[row[1]][p]
                bad[2][oriented%5]|=1<<(oriented//5)
                prior=dict(cover.statistics)
                assert a.checked_target(bad,target,cover,r,proposal=True) is None
                assert cover.statistics==prior and cover.next_token==1 and cover.get(target)==0
                negative.append("invalid_actual_certificate_remains_unknown_without_native_probe")
                must_fail("accepted_replay_never_swallows_invalid_certificate",
                    lambda:a.checked_target(bad,target,cover,r,proposal=False))
                assert cover.statistics==prior
                class NativeZero:
                    def __getattr__(self,name):return getattr(cover,name)
                    def probe(self,value):
                        t=cover.probe(value);assert t["gain"]>0
                        return {**t,"gain":0}
                must_fail("public_valid_target_native_zero_is_hard_disagreement",
                    lambda:a.checked_target(row,target,NativeZero(),r,proposal=True))
                assert cover.next_token==1 and cover.get(target)==0
                class HighMemory:
                    def __getattr__(self,name):return getattr(r.runtime,name)
                    def current_rss(self):return 245761
                class HighMemoryAPI:
                    runtime=HighMemory()
                    def __getattr__(self,name):return getattr(r,name)
                must_fail("memory_limit_cannot_be_converted_to_unknown",
                    lambda:a.checked_target(row,target,cover,HighMemoryAPI(),proposal=True))
                stats=dict(cover.statistics)
                ticket=a.checked_target(row,target,cover,r,proposal=True)
                assert ticket is not None and ticket["gain"]>0 and ticket["public_checked"] is True
                assert cover.statistics["fresh_public_witnesses"]==stats["fresh_public_witnesses"]+1
                # Disposable diagnostic output. It is never an original-row
                # input to the materialization stages.
                with r.commit_section():
                    api.exact(out/"preflight_positive.json",r.encoded({
                        "candidate_only":True,"diagnostic_only":True,"row":row,
                        "target":target,"target_x":sorted(x),"native_witness":ticket["witness"],
                        "gain":ticket["gain"],"public_checked":True}))
                    assigned=cover.commit(ticket);retained=[row]
                    a.committed_target(ticket,target,assigned,cover,retained,r)
                assert assigned==1 and cover.get(target)==1
                must_fail("already_covered_target_is_not_admitted_again",
                    lambda:a.checked_target(row,target,cover,r,proposal=True))
                final_rss=r.runtime.collect_and_check()
                statistics=dict(cover.statistics)
        assert r.runtime.state()==old;api.recheck(pins)
        report={"format":"MAIN33-TO-MAIN60-PREFLIGHT-V1","candidate_only":True,
            "complete_source":False,"inputs":pins,"seed":api.meta(out/"seed.json"),
            "positive_seed":api.meta(out/"seed/positive.jsonl"),
            "donor_catalog":api.meta(api.safe(spec["donor_catalog"])),
            "proposal_screen":api.meta(api.safe(spec["proposal_screen"])),
            "geometry":geometry,"public_axis_cell_bindings":375,
            "ranked_donor_proposals":46297,"negative_diagnostics":negative,
            "fresh_actual_target_checks":2,"fresh_native_witness_checks":1,
            "successful_actual_target_admissions":1,
            "successful_nonce_commit":True,"committed_actual_target_token":1,
            "diagnostic_row_is_not_seeded":True,
            "diagnostic_positive":api.meta(out/"preflight_positive.json"),
            "before_clear":before_clear,"after_clear":after_clear,"final_rss":final_rss,
            "statistics":statistics,"runtime_restored":True,"native_queries":0,
            "source_or_opening_completion_claim":False,"seconds":time.monotonic()-started}
        assert len(negative)==5
        api.exact(out/"preflight.json",api.encoded(report))
        print(api.encoded({"format":report["format"],"lines":109,"round_trips":104080,
            "negative_diagnostics":5,"actual_smoke":True,"native_queries":0,
            "source_or_opening_completion_claim":False}).decode(),end="",flush=True)
        return report
    finally:
        assert r.runtime.state()==old
