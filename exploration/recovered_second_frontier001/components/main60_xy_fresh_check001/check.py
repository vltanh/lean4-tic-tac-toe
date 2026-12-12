"""Bounded check-only reconstruction of the exact failed XY output.

The old result and lease remain immutable. This job never calls a proposal
phase, Finder, or a completed strategy/source constructor.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import base64
import fcntl
import gc
import gzip
import hashlib
import importlib.util
import io
import json
import os
from pathlib import Path
import signal
import sys
import time

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
SOURCE_PREFIX="exploration/recovered_second_frontier001/adversarial/main60_xy_enrichment001"
SOURCE_RUN=SOURCE_PREFIX+"/runs/actions-49012155102-1"
SOURCE_HEAD="516834451056c011452d2bcf6402ddc59f122d4f"
LIMITS={"bootstrap_seconds":300,"setup_seconds":600,"child_timeout_seconds":900,
        "export_seconds":300,"rss_kib":245760,"native_queries":0,"search_passes":0}

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def read(raw):
    def unique(pairs):
        value=dict(pairs);assert len(value)==len(pairs),"Duplicate JSON key"
        return value
    def bad(value):raise ValueError(value)
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)

def safe(name):
    path=Path(name)
    assert isinstance(name,str) and name and not path.is_absolute() and ".." not in path.parts
    path=ROOT/path;assert path.resolve()==path
    return path

def meta(path):
    assert path.is_file() and not path.is_symlink()
    h=hashlib.sha256();n=0
    with path.open("rb") as stream:
        for raw in iter(lambda:stream.read(1<<20),b""):
            h.update(raw);n+=len(raw)
    return {"bytes":n,"sha256":h.hexdigest()}

def part(pin):
    return {k:pin[k] for k in ("bytes","sha256")}

def raw_meta(raw):
    return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}

def checked(raw,pin):
    assert raw_meta(raw)==part(pin)
    if "git_blob" in pin:
        assert hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()==pin["git_blob"]
    return raw

def load_json(path,limit=64<<20):
    assert path.is_file() and not path.is_symlink() and path.stat().st_size<=limit
    return read(path.read_bytes())

def recheck(pins):
    for name,pin in pins.items():assert meta(safe(name))==part(pin),name

def exact(path,raw):
    assert path.resolve()==path and path.is_relative_to(ROOT)
    if path.exists():
        assert meta(path)==raw_meta(raw),"Changed immutable file: "+str(path)
        return
    path.parent.mkdir(parents=True,exist_ok=True)
    with path.open("xb") as stream:
        assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())

def module(path,name):
    assert name not in sys.modules
    spec=importlib.util.spec_from_file_location(name,path)
    value=importlib.util.module_from_spec(spec);sys.modules[name]=value
    spec.loader.exec_module(value)
    return value

def authenticate(expected):
    raw=(HERE/"authority.json").read_bytes()
    assert hashlib.sha256(raw).hexdigest()==expected
    spec=read(raw)
    assert spec["format"]=="MAIN60-XY-FRESH-CHECK-AUTHORITY-V1" and spec["bound"] is True
    assert spec["candidate_only"] is True and spec["complete_source"] is False
    assert spec["prefix"]==str(HERE.relative_to(ROOT)) and spec["limits"]==LIMITS
    source=spec["source"]
    assert source["run"]==49012155102 and source["job"]==150753762903 and source["attempt"]==1
    assert source["head"]==SOURCE_HEAD and source["run_prefix"]==SOURCE_RUN
    assert source["authority"]==SOURCE_PREFIX+"/authority.json"
    assert source["driver"]==SOURCE_PREFIX+"/driver.py" and source["geometry"]==SOURCE_PREFIX+"/geometry.py"
    assert source["authority_sha256"]=="ec4d9ef10978c7ab2322a4e11390043003ee3337ea6ad72fa92a042a9fe92e40"
    assert spec["expected"]["new_positive_records"]==8689 and spec["expected"]["event_records"]==21273
    assert spec["expected"]["input_originals"]==43826 and spec["expected"]["retained_originals"]==43631
    assert spec["expected"]["positive"]=={"bytes":5760370,"sha256":"2a4e08fdc90ebae6366c8a3f9f74e4e61a0afefc484ffff37211d50ed6dcd3e0"}
    assert spec["expected"]["events"]=={"bytes":8623279,"sha256":"b884c0680e3e5090ae7e7c74ec2a19a775b0ccaf373d8364db9f08eb1581a2d7"}
    assert spec["expected"]["accepted_by_phase"]=={"1":2418,"2":3620,"3":2651}
    assert spec["expected"]["positive_chain_sha256"]=="1a2b52bf564d3c6891601a6b9b6d5cf46bb376cfb34584b09f97327d4e649fd4"
    assert spec["expected"]["events_chain_sha256"]=="6e73faef35e9c7614642257c710545b5f59c11c6708aecab948d0c9131c46f67"
    assert len(spec["bundle"]["members"])==18 and len(spec["bundle"]["pieces"])==16
    for name,pin in spec["files"].items():
        path=safe(name);assert meta(path)==part(pin),name
        if "git_blob" in pin:checked(path.read_bytes(),pin)
    for name in spec["absent_initializers"]:assert not safe(name).exists()
    return spec

def inputs(spec):
    return {**{n:part(p) for n,p in spec["files"].items()},
            str((HERE/"authority.json").relative_to(ROOT)):meta(HERE/"authority.json")}

def merge(*maps):
    result={}
    for values in maps:
        for name,pin in values.items():
            pin=part(pin)
            assert name not in result or result[name]==pin,name
            result[name]=pin
    return dict(sorted(result.items()))

def original_api(spec):
    api=module(safe(spec["source"]["driver"]),"main60_xy_frozen_readonly_api")
    old=api.authenticate(spec["source"]["authority_sha256"])
    assert api.ROOT==ROOT and len(api.inputs(old))==92
    assert all(inputs(spec).get(n)==pin for n,pin in api.inputs(old).items())
    return api,old

def restore_bundle(spec):
    bundle=spec["bundle"];chunks=[];cursor=0
    archive=load_json(safe(bundle["archive"]))
    assert archive["format"]=="MAIN60-XY-LOSSLESS-ARTIFACT-ARCHIVE-V1"
    assert archive["source"]=={"run":49012155102,"job":150753762903,"head":SOURCE_HEAD,
                                "attempt":1,"conclusion":"failure"}
    assert archive["fresh_final_reconstruction_passed"] is False
    assert archive["members"]==bundle["members"]
    assert [v["path"] for v in archive["ranges"]]==bundle["pieces"]
    assert archive["selection"]["selected_export"]["gzip"]==bundle["gzip"]
    assert archive["selection"]["selected_export"]["json"]==bundle["json"]
    for number,name in enumerate(bundle["pieces"]):
        raw=safe(name).read_bytes();checked(raw,spec["files"][name])
        item=read(raw);assert item["format"]=="MAIN60-XY-LOSSLESS-ARTIFACT-RANGE-V1"
        assert item["artifact_provenance"] is True and item["original_stdout_reconstruction"] is False
        assert item["encoding"]=="base64" and item["relay_run"]==archive["relay"]["run"]
        assert item["relay_head"]==archive["relay"]["head"]
        assert item["relay_job"]==archive["relay"]["part_jobs"][str(number)]
        desc=item["range"]
        assert desc["format"]=="MAIN60-XY-EXACT-GZIP-PART-V1"
        assert desc["index"]==number and desc["parts"]==16 and desc["begin"]==cursor
        assert desc["source_run"]==49012155102 and desc["source_job"]==150753762903
        assert desc["source_head"]==SOURCE_HEAD and desc["source_attempt"]==1
        assert desc["selection_sha256"]==archive["selection_pin"]["sha256"]
        assert desc["artifact"]==archive["artifact"] and desc["full_gzip"]==bundle["gzip"]
        assert desc["full_json"]==bundle["json"] and desc["exact_artifact_bytes"] is True
        assert desc["candidate_only"] is True and desc["complete_source"] is False
        payload=base64.b64decode(item["content"],validate=True);checked(payload,desc["payload"])
        assert 0<len(payload)<=393216 and desc["end"]==cursor+len(payload)
        cursor=desc["end"];chunks.append(payload)
    packed=b"".join(chunks);chunks.clear();assert cursor==len(packed)
    checked(packed,bundle["gzip"])
    with gzip.GzipFile(fileobj=io.BytesIO(packed),mode="rb") as stream:
        raw=stream.read((64<<20)+1)
        assert len(raw)<=64<<20 and not stream.read(1)
    checked(raw,bundle["json"]);value=read(raw)
    assert value["format"]=="MAIN60-XY-EXPORT-V1"
    assert value["candidate_only"] is True and value["complete_source"] is False
    assert value["output"]==SOURCE_RUN and value["source_head"]==SOURCE_HEAD
    assert str(value["source_run"])=="49012155102" and str(value["source_attempt"])=="1"
    assert value["native_queries"]==0 and value["source_or_opening_completion_claim"] is False
    assert value["all_partial_new_journals_included"] is True
    assert set(value["files"])==set(bundle["members"])
    restored={}
    for name,item in value["files"].items():
        assert not Path(name).is_absolute() and ".." not in Path(name).parts
        assert not name.endswith((".py",".so",".cpp",".sh"))
        assert item["encoding"]=="base64"
        payload=base64.b64decode(item["content"],validate=True)
        checked(payload,item);checked(payload,bundle["members"][name])
        path=safe(SOURCE_RUN+"/"+name);exact(path,payload)
        restored[str(path.relative_to(ROOT))]=raw_meta(payload)
    return restored,value["inputs"]

def source_records(spec):
    return {SOURCE_RUN+"/"+n:part(p) for n,p in spec["bundle"]["members"].items()}

def validate_original_failure(spec,api,old):
    source=safe(SOURCE_RUN);records=source_records(spec);recheck(records)
    required=("preparation.json","seed.json","census.json","geometry.json","work/inputs.json",
              "work/positive.jsonl","work/events.jsonl","run_result.json",
              "phase001/report.json","phase002/report.json","phase003/report.json")
    assert all(SOURCE_RUN+"/"+n in records for n in required)
    failed=load_json(source/"run_result.json")
    assert failed["format"]=="MAIN60-XY-RUN-RESULT-V1"
    assert failed["candidate_only"] is True and failed["complete_source"] is False
    assert failed["fresh_final_reconstruction_passed"] is False and failed["error"] is not None
    assert failed["passes_finished"]==failed["passes_requested"]==3 and failed["native_queries"]==0
    assert failed["limits"]==old["limits"] and failed["budget_stopped"] is False
    assert len(failed["passes"])==3
    expected_new=(2418,3620,2651)
    for number,entry in enumerate(failed["passes"],1):
        name=source/("phase%03d/report.json"%number);report=load_json(name)
        assert entry["phase"]==number and entry["report"]==str(name.relative_to(ROOT))
        assert entry["pin"]==meta(name) and entry["setup_complete"] is True
        assert entry["new_originals"]==expected_new[number-1]
        assert report["format"]=="MAIN60-XY-PASS-V1" and report["phase"]==number
        assert report["candidate_only"] is True and report["complete_source"] is False
        assert report["error"] is None and report["setup_complete"] is True
        assert report["journal_native_commit_synchronized_at_exit"] is True
        assert report["runtime_restored"] is True and report["native_queries"]==0
        assert report["new_originals_this_pass"]==expected_new[number-1]
    trace=source/"logs/fresh_check.log.tail"
    assert str(trace.relative_to(ROOT)) in records
    text=trace.read_text();assert "gc.collect()" in text and text.rstrip().endswith("common.BudgetStop")
    assert "RSS ceiling exceeded" not in text
    for name,key,count in (("positive.jsonl","positive",8689),("events.jsonl","events",21273)):
        path=source/"work"/name;assert meta(path)==spec["expected"][key]
        raw=path.read_bytes()
        assert raw.endswith(b"\n") and raw.count(b"\n")==count
        start=raw.rfind(b"\n",0,len(raw)-1)+1
        assert hashlib.sha256(raw[start:]).hexdigest()==spec["expected"][key+"_chain_sha256"]
    return {"original_source_run":49012155102,"original_source_job":150753762903,
            "original_source_head":SOURCE_HEAD,"original_attempt":1,"original_run_failed":True,
            "original_fresh_final_reconstruction_passed":False,"original_result":meta(source/"run_result.json"),
            "exact_traceback":meta(trace),"observed_timeout_seconds":600,
            "last_successful_replayed_rows":6038,"new_rows_requiring_fresh_replay":8689,
            "search_phases_reexecuted":0}

def bootstrap(spec,out):
    assert not out.exists();out.mkdir(parents=True)
    restored,old_input_pins=restore_bundle(spec)
    api,old=original_api(spec);assert old_input_pins==api.inputs(old)
    delta=load_json(HERE/"gc_delta001.json")
    assert delta["format"]=="MAIN60-XY-FRESH-REPLAY-GC-DELTA-V1" and len(delta["replacements"])==1
    donor=safe(SOURCE_PREFIX+"/enrich.py").read_bytes();checked(donor,delta["original"])
    changed=donor.decode()
    for replacement in delta["replacements"]:
        assert replacement["occurrences"]==changed.count(replacement["before"])==1
        changed=changed.replace(replacement["before"],replacement["after"])
    private=(HERE/"enrich_replay_gc001.py").read_bytes();checked(private,delta["private"])
    assert changed.encode()==private
    prior=api.prior008(old);source=safe(SOURCE_RUN)
    failed=validate_original_failure(spec,api,old)
    prep=load_json(source/"preparation.json")
    assert prep["inputs"]==api.inputs(old) and prep["prior008"]==prior
    assert prep["operational_premise"]==api.bridge(old).operational_premise(old)
    provenance,copies=api.copy_metadata(old,source)
    assert prep["copies"]==copies
    for name,original in old["runtime_copies"].items():
        path=source/"runtime"/name;assert path.resolve()==path
        exact(path,api.safe(original).read_bytes())
    exact(source/"runtime/copied_inputs.json",api.encoded(provenance))
    target=source/"seed/positive.jsonl"
    if not target.exists():
        target.parent.mkdir(parents=True,exist_ok=True)
        with target.open("xb") as output:
            for name in old["positive_pieces"]:
                with api.safe(name).open("rb") as stream:
                    for raw in iter(lambda:stream.read(1<<20),b""):
                        assert output.write(raw)==len(raw)
            output.flush();os.fsync(output.fileno())
    assert meta(target)==old["expected_positive"]
    prepared,_=api.seed_check(old,source);assert len(prepared)==105
    generated={**copies,str(target.relative_to(ROOT)):meta(target)}
    pins=merge(inputs(spec),restored,generated,prepared)
    recheck(pins)
    report={"format":"MAIN60-XY-FRESH-CHECK-BOOTSTRAP-V1","candidate_only":True,
            "complete_source":False,"inputs":inputs(spec),"source_records":restored,
            "restored_generated":generated,"original_source_inputs":prepared,
            "original_failure":failed,"original_lease":meta(source/"work/inputs.json"),
            "failed_output_and_lease_preserved":True,"worker_or_saved_selector_resumed":False,
            "native_queries":0,"search_passes":0}
    exact(out/"bootstrap.json",encoded(report))
    print(encoded({"bootstrap_complete":True,"source_records":len(restored),
        "original_prepared_inputs":105,"new_positive_records":8689,
        "candidate_only":True,"complete_source":False}).decode(),end="",flush=True)

def loaded_bound(pins):
    found=[]
    for value in tuple(sys.modules.values()):
        raw=getattr(value,"__file__",None)
        if not raw:continue
        path=Path(raw).resolve()
        if path.is_relative_to(ROOT) and path.suffix==".py":
            name=str(path.relative_to(ROOT));assert pins.get(name)==meta(path),("Unbound loaded code",name)
            found.append(name)
    return sorted(set(found))

def check(spec,out):
    """Replay only; the original source namespace is read-only after bootstrap."""
    assert not (out/"verified.json").exists()
    boot=load_json(out/"bootstrap.json")
    assert boot["format"]=="MAIN60-XY-FRESH-CHECK-BOOTSTRAP-V1"
    assert boot["candidate_only"] is True and boot["complete_source"] is False
    assert boot["inputs"]==inputs(spec) and boot["source_records"]==source_records(spec)
    recheck(boot["source_records"]);recheck(boot["restored_generated"])
    api,old=original_api(spec);source=safe(SOURCE_RUN)
    failure=validate_original_failure(spec,api,old)
    assert failure==boot["original_failure"]
    assert meta(source/"work/inputs.json")==boot["original_lease"]
    api.prior008(old)
    pins,r,m,stream=api.runtime(old,source)
    assert pins==boot["original_source_inputs"] and len(pins)==105
    api.seed_check(old,source)
    all_pins=merge(inputs(spec),pins,source_records(spec),boot["restored_generated"],
                   {str((out/"bootstrap.json").relative_to(ROOT)):meta(out/"bootstrap.json")})
    core=module(HERE/"enrich_replay_gc001.py","main60_xy_private_gc_replay")
    geometry=module(safe(spec["source"]["geometry"]),"main60_xy_frozen_geometry")
    assert core.FRAME==api.FRAME
    loaded_bound(all_pins);recheck(all_pins)
    lease={"format":"MAIN60-XY-RECOVERY-FRESH-CHECK-LEASE-V1","candidate_only":True,
           "complete_source":False,"inputs":all_pins,"original_failed_run":failure,
           "original_lease":meta(source/"work/inputs.json"),
           "journals":{n:meta(source/"work"/n) for n in ("positive.jsonl","events.jsonl")},
           "limits":LIMITS,"no_saved_selector_input":True,"no_search_phase":True,
           "original_lease_authenticated_not_resumed":True}
    exact(out/"inputs.json",encoded(lease))
    all_pins=merge(all_pins,{str((out/"inputs.json").relative_to(ROOT)):meta(out/"inputs.json")})
    folder=out/"check";assert not folder.exists();folder.mkdir()
    old_state=r.runtime.state();started=time.monotonic();success=False
    try:
        with r.runtime.bounded_runtime():
            with m.Coverage() as cover:
                before_clear=r.runtime.collect_and_check()
                core.release_duplicate_classification(cover,r.d)
                after_clear=r.runtime.collect_and_check()
                with core.setup_deadline(600,r):
                    retained,data,old_lease,base=core.baseline(old,source,folder,cover,
                        r.d,geometry,r,m,stream,api,pins)
                    assert old_lease==boot["original_lease"]["sha256"]
                    history=core.replay(source,cover,retained,data,old_lease,r.d,geometry,r,api)
                    assert history["replayed"]==len(history["positives"])==8689
                    assert len(history["events"])==21273 and len(history["starts"])==10637
                    assert {str(k):v for k,v in history["phase_counts"].items()}=={"1":2445,"2":4096,"3":4096}
                    accepted_by_phase={str(k):0 for k in (1,2,3)}
                    for row in history["positives"]:
                        accepted_by_phase[str(history["starts"][row["origin"]["start"]]["phase"])]+=1
                    assert accepted_by_phase==spec["expected"]["accepted_by_phase"]
                    assert history["new_gain"]==sum(row["candidate_gain"] for row in history["positives"])==39897
                    assert history["positive_hash"]==spec["expected"]["positive_chain_sha256"]
                    assert history["event_hash"]==spec["expected"]["events_chain_sha256"]
                    remaining=[i for i,j,token in data["zeros"] if not cover.get(i)]
                    intersect=set(data["intersection"]);present=set(remaining)
                    assert intersect<=present and len(remaining)<=len(data["zeros"])
                    exhausted=history["resolved"]==history["selected"]
                    assert len(history["resolved"])==10636 and len(history["selected"])==14305
                    if exhausted:assert remaining==data["intersection"]
                    count=7111252+history["new_gain"]
                    assert count==7160234-len(remaining)==7151149 and len(remaining)==9085
                    got,gaps,buffer=stream.write_selector(folder/"selector.bin",cover,count,
                        r.runtime.collect_and_check,excluded_flags=(1,))
                    assert got==count and gaps[1]==11 and cover.next_token==len(retained)+1
                    assert len(retained)==34942+len(history["positives"])==43631
                    assert cover.statistics["fresh_public_witnesses"]==8689
                    assert cover.statistics["fresh_native_witnesses"]==43631
                    exact(folder/"classification.bin",cover.flags)
                    exact(folder/"retained.json",r.encoded(retained))
                    exact(folder/"remaining.json",r.encoded({
                        "candidate_only":True,"complete_source":False,
                        "indices":remaining,"intersection":data["intersection"],
                        "selected_donors_not_resolved":sorted(history["selected"]-history["resolved"])}))
                    statistics=dict(cover.statistics);final_rss=r.runtime.collect_and_check()
                    assert r.d.flags.cache_info().currsize==0
        assert r.runtime.state()==old_state
        loaded=loaded_bound(all_pins)
        recheck(all_pins)
        files={n:meta(folder/n) for n in ("baseline_selector.bin","baseline_retained.json",
            "selector.bin","classification.bin","retained.json","remaining.json")}
        report={"format":"MAIN60-XY-RECOVERY-FRESH-CHECK-V1","complete_fresh_candidate_reconstruction":True,
            "candidate_only":True,"complete_source":False,"original_failure":failure,
            "original_failed_result_unchanged":True,"original_failed_lease_unchanged":True,
            "original_source_inputs":pins,"inputs":all_pins,"fresh_check_lease":meta(out/"inputs.json"),
            "seed":meta(source/"seed.json"),"original_lease":meta(source/"work/inputs.json"),
            "census":meta(source/"census.json"),
            "journals":{n:meta(source/"work"/n) for n in ("positive.jsonl","events.jsonl")},
            "journal_chain_tips":{"positive":history["positive_hash"],"events":history["event_hash"]},
            "baseline":base,"input_originals":43826,"retained_originals":len(retained),"new_originals":8689,
            "covered":count,"new_candidate_positions":history["new_gain"],
            "remaining_by_flag":dict(gaps),"remaining_required":len(remaining),
            "initial_required_zeros":len(data["zeros"]),"possible_exact_gain":data["possible_exact_gain"],
            "intersection_count":len(data["intersection"]),"useful_donor_count":len(history["selected"]),
            "resolved_donors":len(history["resolved"]),"donor_proposals_started":len(history["starts"]),
            "proposals_by_phase":dict(history["phase_counts"]),"selected_donors_exhausted":exhausted,
            "symmetry_target_reached":remaining==data["intersection"],
            "all_new_originals_freshly_rechecked":True,"saved_selectors_used":False,
            "original_candidate_gain_claim_freshly_reproduced":True,
            "native_queries":0,"search_phases_reexecuted":0,
            "statistics":statistics,"stream":buffer,"before_clear":before_clear,"after_clear":after_clear,
            "final_rss":final_rss,"runtime_restored":True,"rss_ceiling_kib":245760,
            "gc_cadence":64,"live_RSS_check_after_each_accepted_row":True,"final_full_gc":True,
            "setup_deadline_seconds":600,"child_timeout_seconds":900,
            "loaded_repository_python":loaded,"loaded_repository_python_inputs_bound":True,
            "seconds":time.monotonic()-started,"files":files,
            "source_or_opening_completion_claim":False}
        exact(out/"verified.json",encoded(report))
        exact(out/"manifest.json",encoded({"format":"MAIN60-XY-RECOVERY-FRESH-CHECK-MANIFEST-V1",
            "candidate_only":True,"complete_source":False,
            "files":{**{"check/"+n:p for n,p in files.items()},"verified.json":meta(out/"verified.json")}}))
        success=True
        print(encoded({k:report[k] for k in ("format","complete_fresh_candidate_reconstruction",
            "input_originals","retained_originals","covered","remaining_by_flag",
            "seconds","native_queries","search_phases_reexecuted")}).decode(),end="",flush=True)
    except BaseException as exc:
        exact(out/"failure.json",encoded({"format":"MAIN60-XY-RECOVERY-FRESH-CHECK-FAILURE-V1",
            "candidate_only":True,"complete_source":False,"fresh_reconstruction_passed":False,
            "error":type(exc).__name__+": "+str(exc),"seconds":time.monotonic()-started,
            "original_failed_result":meta(source/"run_result.json"),"native_queries":0,
            "search_phases_reexecuted":0,"limits":LIMITS}))
        raise
    finally:
        assert r.runtime.state()==old_state
        recheck(all_pins)
        assert meta(source/"work/inputs.json")==boot["original_lease"]
        if success:
            assert (out/"verified.json").is_file()

class RequestedStop(Exception):
    pass

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("mode",choices=("bootstrap","check"))
    parser.add_argument("--authority-sha256",required=True)
    parser.add_argument("--output",type=Path,required=True)
    args=parser.parse_args();spec=authenticate(args.authority_sha256);out=args.output.resolve()
    assert out==args.output.absolute() and out.is_relative_to(HERE/"runs") and out!=HERE/"runs"
    sys.dont_write_bytecode=True
    if args.mode=="bootstrap":
        bootstrap(spec,out);return
    assert out.is_dir()
    lock=(out/"writer.lock").open("a");fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    handlers={s:signal.getsignal(s) for s in (signal.SIGTERM,signal.SIGINT)}
    def stop(*_):raise RequestedStop()
    for s in handlers:signal.signal(s,stop)
    try:check(spec,out)
    finally:
        for s,value in handlers.items():signal.signal(s,value)
        fcntl.flock(lock,fcntl.LOCK_UN);lock.close()

if __name__=="__main__":
    main()
