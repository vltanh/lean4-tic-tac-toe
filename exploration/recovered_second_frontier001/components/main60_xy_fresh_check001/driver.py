"""Authenticate and export a fresh-only XY candidate reconstruction.

No proposal phase or Finder is invoked. A failed or interrupted check is
preserved as partial evidence and cannot create a passed completion record.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import base64
import fcntl
import gzip
import hashlib
import os
from pathlib import Path
import sys
import check as c

def immutable(path,raw):
    if path.exists():
        assert c.meta(path)==c.raw_meta(raw)
        return
    path.parent.mkdir(parents=True,exist_ok=True)
    with path.open("xb") as stream:
        assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())

def current_report(spec,out):
    """Revalidate the fresh result and every current pin; execute no native code."""
    assert not (out/"failure.json").exists(),"Failed check is never promoted"
    boot=c.load_json(out/"bootstrap.json")
    assert boot["format"]=="MAIN60-XY-FRESH-CHECK-BOOTSTRAP-V1"
    assert boot["inputs"]==c.inputs(spec) and boot["source_records"]==c.source_records(spec)
    assert boot["candidate_only"] is True and boot["complete_source"] is False
    assert boot["failed_output_and_lease_preserved"] is True
    assert boot["worker_or_saved_selector_resumed"] is False
    assert boot["native_queries"]==boot["search_passes"]==0
    c.recheck(boot["source_records"]);c.recheck(boot["restored_generated"])
    api,old=c.original_api(spec)
    failure=c.validate_original_failure(spec,api,old)
    assert failure==boot["original_failure"]
    prepared=api.prepared(old,c.safe(c.SOURCE_RUN))
    assert prepared==boot["original_source_inputs"] and len(prepared)==105
    before_lease=c.merge(c.inputs(spec),prepared,c.source_records(spec),boot["restored_generated"],
        {str((out/"bootstrap.json").relative_to(c.ROOT)):c.meta(out/"bootstrap.json")})
    lease=c.load_json(out/"inputs.json")
    assert lease["format"]=="MAIN60-XY-RECOVERY-FRESH-CHECK-LEASE-V1"
    assert lease["candidate_only"] is True and lease["complete_source"] is False
    assert lease["inputs"]==before_lease and lease["original_failed_run"]==failure
    assert lease["original_lease"]==boot["original_lease"]
    assert lease["limits"]==c.LIMITS
    assert lease["no_saved_selector_input"] is True and lease["no_search_phase"] is True
    assert lease["original_lease_authenticated_not_resumed"] is True
    expected_journals={n:c.meta(c.safe(c.SOURCE_RUN+"/work/"+n))
                      for n in ("positive.jsonl","events.jsonl")}
    assert lease["journals"]==expected_journals
    expected_inputs=c.merge(before_lease,
        {str((out/"inputs.json").relative_to(c.ROOT)):c.meta(out/"inputs.json")})
    c.recheck(expected_inputs)
    report=c.load_json(out/"verified.json")
    assert report["format"]=="MAIN60-XY-RECOVERY-FRESH-CHECK-V1"
    assert report["complete_fresh_candidate_reconstruction"] is True
    assert report["candidate_only"] is True and report["complete_source"] is False
    assert report["inputs"]==expected_inputs and report["original_source_inputs"]==prepared
    assert report["original_failure"]==failure
    assert report["original_failed_result_unchanged"] is True
    assert report["original_failed_lease_unchanged"] is True
    assert report["fresh_check_lease"]==c.meta(out/"inputs.json")
    assert report["original_lease"]==boot["original_lease"]
    assert report["seed"]==c.meta(c.safe(c.SOURCE_RUN+"/seed.json"))
    assert report["census"]==c.meta(c.safe(c.SOURCE_RUN+"/census.json"))
    assert report["journals"]==expected_journals
    assert report["journal_chain_tips"]=={
        "positive":spec["expected"]["positive_chain_sha256"],
        "events":spec["expected"]["events_chain_sha256"]}
    assert report["input_originals"]==43826 and report["retained_originals"]==43631
    assert report["new_originals"]==8689 and report["covered"]==7151149
    assert report["new_candidate_positions"]==39897 and report["remaining_required"]==9085
    assert report["initial_required_zeros"]==48982 and report["possible_exact_gain"]==41895
    assert report["intersection_count"]==7087 and report["useful_donor_count"]==14305
    assert report["resolved_donors"]==10636 and report["donor_proposals_started"]==10637
    assert report["proposals_by_phase"]=={"1":2445,"2":4096,"3":4096}
    assert report["selected_donors_exhausted"] is False and report["symmetry_target_reached"] is False
    assert report["all_new_originals_freshly_rechecked"] is True
    assert report["saved_selectors_used"] is False
    assert report["original_candidate_gain_claim_freshly_reproduced"] is True
    assert report["native_queries"]==report["search_phases_reexecuted"]==0
    assert report["runtime_restored"] is True and report["rss_ceiling_kib"]==245760
    assert report["gc_cadence"]==64 and report["live_RSS_check_after_each_accepted_row"] is True
    assert report["final_full_gc"] is True and report["setup_deadline_seconds"]==600
    assert report["child_timeout_seconds"]==900
    assert report["loaded_repository_python_inputs_bound"] is True
    assert report["source_or_opening_completion_claim"] is False
    assert report["statistics"]["fresh_public_witnesses"]==8689
    assert report["statistics"]["fresh_native_witnesses"]==43631
    for key in ("before_clear","after_clear","final_rss"):
        memory=report[key]
        assert isinstance(memory,dict) and set(memory)=={"current_rss_kib","cyclic_objects_collected"}
        assert type(memory["current_rss_kib"]) is int and 0<=memory["current_rss_kib"]<=245760
        assert type(memory["cyclic_objects_collected"]) is int and memory["cyclic_objects_collected"]>=0
    loaded=report["loaded_repository_python"]
    assert loaded==sorted(set(loaded)) and all(n in expected_inputs for n in loaded)
    gaps=report["remaining_by_flag"]
    assert set(gaps)=={"0","1","2","3"} and gaps["1"]==11
    assert all(type(v) is int and v>=0 for v in gaps.values())
    assert sum(gaps.values())==9096 and sum(gaps[str(k)] for k in (0,2,3))==9085
    names=("baseline_selector.bin","baseline_retained.json","selector.bin",
           "classification.bin","retained.json","remaining.json")
    assert set(report["files"])==set(names)
    files={n:c.meta(out/"check"/n) for n in names}
    assert report["files"]==files
    assert files["selector.bin"]["bytes"]==28640980
    assert files["classification.bin"]==old["expected_classification"]
    assert files["baseline_selector.bin"]==old["expected_selector"]
    base=report["baseline"]
    assert base["input_originals"]==35137 and base["covered"]==7111252
    assert base["retained_originals"]==34942
    assert base["selector"]==files["baseline_selector.bin"]
    assert base["classification"]==files["classification.bin"]
    assert base["retained_rows"]==files["baseline_retained.json"]
    assert base["remaining_by_flag"]=={"0":45674,"1":11,"2":3299,"3":9}
    remaining=c.load_json(out/"check/remaining.json")
    assert remaining["candidate_only"] is True and remaining["complete_source"] is False
    zeros=remaining["indices"];intersection=remaining["intersection"]
    assert zeros==sorted(set(zeros)) and len(zeros)==9085
    assert all(type(i) is int and 0<=i<7160245 for i in zeros)
    assert intersection==sorted(set(intersection)) and len(intersection)==7087
    assert set(intersection)<=set(zeros)
    unresolved=remaining["selected_donors_not_resolved"]
    assert unresolved==sorted(set(unresolved)) and len(unresolved)==3669
    assert all(type(i) is int and 1<=i<=34942 for i in unresolved)
    manifest=c.load_json(out/"manifest.json")
    assert manifest=={"format":"MAIN60-XY-RECOVERY-FRESH-CHECK-MANIFEST-V1",
        "candidate_only":True,"complete_source":False,
        "files":{**{"check/"+n:p for n,p in files.items()},
                 "verified.json":c.meta(out/"verified.json")}}
    return report

def status(spec,out):
    report=current_report(spec,out)
    record={"format":"MAIN60-XY-RECOVERY-FRESH-CHECK-COMPLETION-V1",
        "candidate_only":True,"complete_source":False,
        "fresh_reconstruction_passed":True,"source_or_opening_completion_claim":False,
        "successful_check_step_required_by_workflow":True,
        "output":str(out.relative_to(c.ROOT)),"inputs":c.inputs(spec),
        "verified":c.meta(out/"verified.json"),"manifest":c.meta(out/"manifest.json"),
        "new_source_run":os.environ.get("GITHUB_RUN_ID"),
        "new_source_head":os.environ.get("GITHUB_SHA"),
        "new_source_attempt":os.environ.get("GITHUB_RUN_ATTEMPT"),
        "original_source_run":49012155102,"original_source_job":150753762903,
        "original_source_head":c.SOURCE_HEAD,"original_fresh_final_reconstruction_passed":False,
        "fresh_candidate":{"input_originals":report["input_originals"],
            "retained_originals":report["retained_originals"],"covered":report["covered"],
            "remaining_by_flag":report["remaining_by_flag"],"remaining_required":report["remaining_required"]},
        "native_queries":0,"search_phases_reexecuted":0}
    immutable(out/"completion.json",c.encoded(record))
    print(c.encoded(record["fresh_candidate"]).decode(),end="",flush=True)

def export(spec,out):
    fixed=c.inputs(spec);c.recheck(fixed)
    files={};diagnostics={};total=0;artifact_only={}
    def add(name,path,raw=None):
        nonlocal total
        assert name not in files and not Path(name).is_absolute() and ".." not in Path(name).parts
        if raw is None:
            assert path.resolve()==path and path.is_file() and not path.is_symlink()
            assert path.stat().st_size<=4<<20
            raw=path.read_bytes()
        total+=len(raw);assert total<=12<<20
        files[name]={**c.raw_meta(raw),"encoding":"base64","content":base64.b64encode(raw).decode()}
    for name in ("bootstrap.json","inputs.json","verified.json","manifest.json","failure.json","completion.json"):
        path=out/name
        if path.exists():add(name,path)
    path=out/"check/remaining.json"
    if path.exists():add("check/remaining.json",path)
    for name in ("authority.json","gc_delta001.json"):
        add("authority/"+name,c.HERE/name)
    for name in ("baseline_selector.bin","baseline_retained.json","selector.bin",
                 "classification.bin","retained.json"):
        path=out/"check"/name
        if path.exists():artifact_only["check/"+name]=c.meta(path)
    logs=out.with_name(out.name+".logs")
    if logs.exists():
        assert logs.resolve()==logs and logs.is_dir() and not logs.is_symlink()
        for name in ("bootstrap.log","fresh_check.log","status.log"):
            path=logs/name
            if not path.exists():continue
            full=c.meta(path)
            with path.open("rb") as stream:
                stream.seek(max(0,full["bytes"]-65536));tail=stream.read()
            add("diagnostics/"+path.name+".tail",path,tail)
            diagnostics[path.name]={"full":full,"tail":c.raw_meta(tail),
                "full_in_artifact":True,"truncated":len(tail)!=full["bytes"]}
    complete=False;error=None;report=None
    try:
        if (out/"completion.json").exists():
            report=current_report(spec,out)
            marker=c.load_json(out/"completion.json")
            assert marker["format"]=="MAIN60-XY-RECOVERY-FRESH-CHECK-COMPLETION-V1"
            assert marker["candidate_only"] is True and marker["complete_source"] is False
            assert marker["fresh_reconstruction_passed"] is True
            assert marker["source_or_opening_completion_claim"] is False
            assert marker["inputs"]==fixed and marker["verified"]==c.meta(out/"verified.json")
            assert marker["manifest"]==c.meta(out/"manifest.json")
            assert marker["output"]==str(out.relative_to(c.ROOT))
            complete=True
    except BaseException as exc:
        error=type(exc).__name__+": "+str(exc)
    source_status={"all_original_source_records_present_and_unchanged":False}
    try:
        c.recheck(c.source_records(spec))
        source_status={"all_original_source_records_present_and_unchanged":True,
            "original_failed_result":c.meta(c.safe(c.SOURCE_RUN+"/run_result.json")),
            "original_failed_lease":c.meta(c.safe(c.SOURCE_RUN+"/work/inputs.json")),
            "original_failed_status_preserved":True}
    except BaseException as exc:
        source_status["diagnostic"]=type(exc).__name__+": "+str(exc)
    value={"format":"MAIN60-XY-FRESH-CHECK-EXPORT-V1","candidate_only":True,
        "complete_source":False,"fresh_reconstruction_passed":complete,
        "source_or_opening_completion_claim":False,"native_queries":0,"search_phases_reexecuted":0,
        "source_run":os.environ.get("GITHUB_RUN_ID"),"source_head":os.environ.get("GITHUB_SHA"),
        "source_attempt":os.environ.get("GITHUB_RUN_ATTEMPT"),
        "output":str(out.relative_to(c.ROOT)),"inputs":fixed,
        "original_failed_run":49012155102,"original_failed_job":150753762903,
        "original_failed_head":c.SOURCE_HEAD,"original_fresh_final_reconstruction_passed":False,
        "original_archive":spec["bundle"]["archive"],"original_archive_pin":spec["files"][spec["bundle"]["archive"]],
        "original_journals_reused_byte_identically":source_status["all_original_source_records_present_and_unchanged"],
        "new_journal_records_created":0,
        "files":files,"diagnostics":diagnostics,"validation_error":error,
        "original_source_integrity":source_status,
        "artifact_only_reproducible_files":artifact_only,
        "new_reports_and_remaining_zero_list_included":True,
        "fresh_candidate":None if not complete else {
            "input_originals":report["input_originals"],"retained_originals":report["retained_originals"],
            "covered":report["covered"],"remaining_by_flag":report["remaining_by_flag"],
            "remaining_required":report["remaining_required"],"verified":c.meta(out/"verified.json")}}
    raw=c.encoded(value);packed=gzip.compress(raw,compresslevel=9,mtime=0)
    assert len(raw)<=16<<20 and len(packed)<=2<<20,"Use artifact if bounded log export is exceeded"
    header={"format":"MAIN60-XY-FRESH-CHECK-LOG-V1","gzip":c.raw_meta(packed),"json":c.raw_meta(raw),
        "members":len(files),"candidate_only":True,"complete_source":False,
        "fresh_reconstruction_passed":complete,"native_queries":0,"search_phases_reexecuted":0}
    folder=out/"exports"/header["gzip"]["sha256"];folder.mkdir(parents=True,exist_ok=True)
    immutable(folder/"bundle.json.gz",packed);immutable(folder/"manifest.json",c.encoded(header))
    text=base64.b64encode(packed).decode();chunks=(len(text)+4095)//4096
    print("MAIN60_XY_FRESH_CHECK_BEGIN "+c.encoded({**header,"chunks":chunks}).decode().strip(),flush=True)
    for i in range(chunks):
        print("MAIN60_XY_FRESH_CHECK_CHUNK "+str(i)+" "+text[4096*i:4096*(i+1)],flush=True)
    print("MAIN60_XY_FRESH_CHECK_END "+header["gzip"]["sha256"],flush=True)
    immutable(folder/"log_complete.json",c.encoded(header))

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("mode",choices=("authenticate","status","export"))
    parser.add_argument("--authority-sha256",required=True)
    parser.add_argument("--output",type=Path,required=True)
    args=parser.parse_args();spec=c.authenticate(args.authority_sha256);out=args.output.resolve()
    assert out==args.output.absolute() and out.is_relative_to(c.HERE/"runs") and out!=c.HERE/"runs"
    if args.mode=="authenticate":
        assert not out.exists()
        print("Authenticated fresh-only XY recovery; no proposals or source claim.",flush=True)
        return
    if args.mode=="status":assert out.is_dir()
    out.mkdir(parents=True,exist_ok=True)
    lock=(out/"writer.lock").open("a");fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    try:
        if args.mode=="status":status(spec,out)
        else:export(spec,out)
    finally:
        fcntl.flock(lock,fcntl.LOCK_UN);lock.close()

if __name__=="__main__":
    main()
