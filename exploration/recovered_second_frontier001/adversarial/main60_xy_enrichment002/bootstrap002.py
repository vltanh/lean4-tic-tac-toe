"""Authenticate the successful fresh-only pool without modifying its output.

The unchanged historical bootstrap writes only into a new private directory.
It may recreate missing original source/runtime bytes exactly; it never invokes
a search phase or the historical fresh-check computation.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
from pathlib import Path
import sys

FRESH_PREFIX="exploration/recovered_second_frontier001/components/main60_xy_fresh_check001"
FRESH_RUN=FRESH_PREFIX+"/runs/actions-49020563251-1"
SOURCE_PREFIX="exploration/recovered_second_frontier001/adversarial/main60_xy_enrichment001"
SOURCE_RUN=SOURCE_PREFIX+"/runs/actions-49012155102-1"

def merge(*values):
    result={}
    for value in values:
        for name,pin in value.items():
            item={key:pin[key] for key in ("bytes","sha256")}
            assert name not in result or result[name]==item,name
            result[name]=item
    return dict(sorted(result.items()))

def setup(spec,out,api):
    previous=spec["prior_xy"]
    assert previous["fresh_run"]==FRESH_RUN
    assert previous["source_census"]==SOURCE_RUN+"/census.json"
    assert previous["source_positive"]==SOURCE_RUN+"/work/positive.jsonl"
    assert previous["source_events"]==SOURCE_RUN+"/work/events.jsonl"
    roles={"authority":"authority.json","checker":"check.py"}
    assert previous["fresh_authority"]==FRESH_PREFIX+"/"+roles["authority"]
    assert previous["fresh_checker"]==FRESH_PREFIX+"/"+roles["checker"]
    for name in ("bootstrap","lease","verified","manifest","completion","remaining"):
        suffix={"bootstrap":"bootstrap.json","lease":"inputs.json","verified":"verified.json",
            "manifest":"manifest.json","completion":"completion.json","remaining":"check/remaining.json"}[name]
        assert previous[name]==FRESH_RUN+"/"+suffix
    assert not out.exists()
    checker=api.load(api.safe(previous["fresh_checker"]),"main60_xy002_historical_checker")
    old_spec=checker.authenticate(previous["fresh_authority_sha256"])
    old_fixed=checker.inputs(old_spec)
    assert len(old_fixed)==118 and all(api.inputs(spec).get(n)==p for n,p in old_fixed.items())
    # A new directory, never the installed successful fresh output.
    assert out.resolve()!=(api.ROOT/FRESH_RUN).resolve() and not out.is_relative_to((api.ROOT/FRESH_RUN))
    checker.bootstrap(old_spec,out)
    assert api.meta(out/"bootstrap.json")==api.meta(api.safe(previous["bootstrap"]))
    boot=api.read((out/"bootstrap.json").read_bytes())
    assert boot["inputs"]==old_fixed and boot["candidate_only"] is True and boot["complete_source"] is False
    assert boot["failed_output_and_lease_preserved"] is True and boot["worker_or_saved_selector_resumed"] is False
    assert boot["native_queries"]==boot["search_passes"]==0
    old_api=sys.modules["main60_xy_frozen_readonly_api"]
    source_spec=old_api.authenticate(old_spec["source"]["authority_sha256"])
    old_inputs,_=old_api.seed_check(source_spec,(api.ROOT/SOURCE_RUN))
    assert old_inputs==boot["original_source_inputs"] and len(old_inputs)==105
    assert boot["source_records"]==checker.source_records(old_spec)
    prelease=merge(old_fixed,old_inputs,boot["source_records"],boot["restored_generated"],
        {previous["bootstrap"]:api.meta(api.safe(previous["bootstrap"]))})
    assert len(prelease)==150
    lease=api.read(api.safe(previous["lease"]).read_bytes())
    assert lease["format"]=="MAIN60-XY-RECOVERY-FRESH-CHECK-LEASE-V1"
    assert lease["candidate_only"] is True and lease["complete_source"] is False
    assert lease["inputs"]==prelease and lease["original_failed_run"]==boot["original_failure"]
    assert lease["original_lease"]==boot["original_lease"]
    assert lease["journals"]=={n:api.meta(api.safe(SOURCE_RUN+"/work/"+n))
        for n in ("positive.jsonl","events.jsonl")}
    assert lease["limits"]==old_spec["limits"]
    assert lease["no_saved_selector_input"] is True and lease["no_search_phase"] is True
    assert lease["original_lease_authenticated_not_resumed"] is True
    current=merge(prelease,{previous["lease"]:api.meta(api.safe(previous["lease"]))})
    assert len(current)==151
    receipt=api.read(api.safe(previous["verified"]).read_bytes())
    assert receipt["format"]=="MAIN60-XY-RECOVERY-FRESH-CHECK-V1"
    assert receipt["inputs"]==current and receipt["original_source_inputs"]==old_inputs
    assert receipt["complete_fresh_candidate_reconstruction"] is True
    assert receipt["candidate_only"] is True and receipt["complete_source"] is False
    assert receipt["original_failure"]==boot["original_failure"]
    for key in ("original_failed_result_unchanged","original_failed_lease_unchanged",
                "all_new_originals_freshly_rechecked","original_candidate_gain_claim_freshly_reproduced",
                "runtime_restored","loaded_repository_python_inputs_bound","live_RSS_check_after_each_accepted_row",
                "final_full_gc"):
        assert receipt[key] is True,key
    assert receipt["saved_selectors_used"] is False and receipt["source_or_opening_completion_claim"] is False
    assert receipt["native_queries"]==receipt["search_phases_reexecuted"]==0
    assert receipt["input_originals"]==43826 and receipt["retained_originals"]==43631
    assert receipt["covered"]==7151149 and receipt["new_originals"]==8689
    assert receipt["new_candidate_positions"]==39897 and receipt["remaining_required"]==9085
    assert receipt["remaining_by_flag"]=={"0":5915,"1":11,"2":3165,"3":5}
    assert receipt["initial_required_zeros"]==48982 and receipt["intersection_count"]==7087
    assert receipt["possible_exact_gain"]==41895 and receipt["useful_donor_count"]==14305
    assert receipt["resolved_donors"]==10636 and receipt["donor_proposals_started"]==10637
    assert receipt["selected_donors_exhausted"] is False and receipt["symmetry_target_reached"] is False
    assert receipt["gc_cadence"]==64 and receipt["rss_ceiling_kib"]==245760
    assert receipt["setup_deadline_seconds"]==600 and receipt["child_timeout_seconds"]==900
    assert type(receipt["final_rss"]["current_rss_kib"]) is int
    assert receipt["final_rss"]["current_rss_kib"]<=245760
    assert receipt["statistics"]=={"Hall_rows":45773,"committed_originals":43631,
        "fallback_matchings":0,"fresh_native_witnesses":43631,"fresh_public_witnesses":8689,"probes":45773}
    assert receipt["fresh_check_lease"]==api.meta(api.safe(previous["lease"]))
    assert receipt["journals"]==lease["journals"]
    assert receipt["seed"]==api.meta(api.safe(SOURCE_RUN+"/seed.json"))
    assert receipt["original_lease"]==boot["original_lease"]
    assert receipt["census"]==api.meta(api.safe(previous["source_census"]))
    assert receipt["journal_chain_tips"]=={
        "positive":"1a2b52bf564d3c6891601a6b9b6d5cf46bb376cfb34584b09f97327d4e649fd4",
        "events":"6e73faef35e9c7614642257c710545b5f59c11c6708aecab948d0c9131c46f67"}
    assert receipt["baseline"]["input_originals"]==35137
    assert receipt["baseline"]["covered"]==7111252 and receipt["baseline"]["retained_originals"]==34942
    assert receipt["files"]["selector.bin"]==spec["expected_selector"]
    assert receipt["files"]["retained.json"]==spec["expected_retained"]
    assert receipt["files"]["classification.bin"]==spec["expected_classification"]
    assert receipt["files"]["remaining.json"]==api.meta(api.safe(previous["remaining"]))
    assert set(receipt["files"])=={"baseline_selector.bin","baseline_retained.json","selector.bin",
        "classification.bin","retained.json","remaining.json"}
    manifest=api.read(api.safe(previous["manifest"]).read_bytes())
    assert manifest["format"]=="MAIN60-XY-RECOVERY-FRESH-CHECK-MANIFEST-V1"
    assert manifest["candidate_only"] is True and manifest["complete_source"] is False
    assert manifest["files"]=={**{"check/"+n:p for n,p in receipt["files"].items()},
        "verified.json":api.meta(api.safe(previous["verified"]))}
    completion=api.read(api.safe(previous["completion"]).read_bytes())
    assert completion["format"]=="MAIN60-XY-RECOVERY-FRESH-CHECK-COMPLETION-V1"
    assert completion["inputs"]==old_fixed and completion["output"]==FRESH_RUN
    assert completion["candidate_only"] is True and completion["complete_source"] is False
    assert completion["fresh_reconstruction_passed"] is True
    assert completion["successful_check_step_required_by_workflow"] is True
    assert completion["source_or_opening_completion_claim"] is False
    assert completion["native_queries"]==completion["search_phases_reexecuted"]==0
    assert completion["original_source_run"]==49012155102 and completion["original_source_job"]==150753762903
    assert completion["original_source_head"]=="516834451056c011452d2bcf6402ddc59f122d4f"
    assert completion["original_fresh_final_reconstruction_passed"] is False
    assert str(completion["new_source_run"])=="49020563251" and str(completion["new_source_attempt"])=="1"
    assert completion["new_source_head"]=="9d5c826fe8e45a7f7f7035d1b983c7fa408360a9"
    assert completion["verified"]==api.meta(api.safe(previous["verified"]))
    assert completion["manifest"]==api.meta(api.safe(previous["manifest"]))
    assert completion["fresh_candidate"]=={
        "input_originals":43826,"retained_originals":43631,"covered":7151149,
        "remaining_required":9085,"remaining_by_flag":{"0":5915,"1":11,"2":3165,"3":5}}
    remaining=api.read(api.safe(previous["remaining"]).read_bytes())
    assert remaining["candidate_only"] is True and remaining["complete_source"] is False
    indices=remaining["indices"];intersection=remaining["intersection"]
    assert len(indices)==9085 and indices==sorted(set(indices))
    assert len(intersection)==7087 and intersection==sorted(set(intersection)) and set(intersection)<=set(indices)
    assert all(type(n) is int and 0<=n<7160245 for n in indices)
    assert len(remaining["selected_donors_not_resolved"])==3669
    old_census=api.read(api.safe(previous["source_census"]).read_bytes())
    assert intersection==old_census["intersection"]
    api.recheck(current)
    loaded=receipt["loaded_repository_python"]
    assert loaded==sorted(set(loaded))
    assert all(current.get(n)==api.meta(api.safe(n)) for n in loaded)
    return {"history_inputs":current,
        "history_bootstrap":{str((out/"bootstrap.json").relative_to(api.ROOT)):api.meta(out/"bootstrap.json")},
        "summary":{"original_failed_source_preserved":True,"successful_fresh_run":49020563251,
            "successful_fresh_job":150780937624,"successful_fresh_head":"9d5c826fe8e45a7f7f7035d1b983c7fa408360a9",
            "fresh_receipt":api.meta(api.safe(previous["verified"])),"old_inputs":105,"fresh_inputs":151,
            "input_originals":43826,"retained_originals":43631,"covered":7151149,
            "remaining_required":9085,"possible_new_self_XY_gain":1998,
            "old_fresh_output_modified":False,"historical_check_or_search_reexecuted":False,
            "saved_selector_or_retained_arrays_loaded":False,
            "source_or_opening_completion_claim":False}}
