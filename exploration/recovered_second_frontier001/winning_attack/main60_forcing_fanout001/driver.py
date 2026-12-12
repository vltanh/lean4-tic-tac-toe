"""Read-only authority checks and lossless stopped-output recovery for the forcing fanout."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import base64
import fcntl
import gzip
import hashlib
import os
from pathlib import Path
import boundary as b
import geometry as g

def raw_meta(raw):
    return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}

def immutable(path,raw):
    if path.exists():
        assert path.is_file() and not path.is_symlink() and path.read_bytes()==raw
        return
    temp=path.with_name(path.name+".pending")
    assert not temp.is_symlink()
    with temp.open("wb") as stream:
        assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
    os.replace(temp,path)

def candidate_status(out):
    """Structural scheduling information, never a certificate-validity premise."""
    path=out/"materialized/candidate.json"
    if not path.exists():
        return {"present":False,"complete_indices":[],"unknown_indices":[],
                "candidate_complete":False,"ready_for_cold":False}
    catalog=b.load(path);report=b.load(out/"materialized/report.json")
    assert catalog["format"]=="MAIN60-FORCING-FANOUT-CANDIDATES-V1"
    assert catalog["candidate_only"] is True and catalog["complete_source"] is False
    assert catalog["base_x"]==sorted(g.BASE) and catalog["before_o6"]==sorted(g.BEFORE)
    targets=b.load(out/"targets.json");tasks=targets["targets"]
    assert 0<len(tasks)<=128 and tasks==sorted(tasks,key=lambda t:t["index"])
    assert all(g.four_map().get(t["index"])==t for t in tasks)
    assert catalog["target_indices"]==[t["index"] for t in tasks]
    assert set(catalog["entries"])=={str(t["index"]) for t in tasks}
    complete=[];unknown=[];depths={}
    for t in tasks:
        entry=catalog["entries"][str(t["index"])]
        assert set(entry)=={"reply","node"} and entry["reply"]==t["reply"]
        ready,depth,_,_=g.shape_partial(entry["node"],g.cells(t["x7"]),g.BEFORE|{t["reply"]})
        (complete if ready else unknown).append(t["index"])
        if ready:depths[str(t["index"])]=depth
    assert report["format"]=="MAIN60-FORCING-FANOUT-MATERIALIZER-REPORT-V1"
    assert report["candidate_only"] is True and report["complete_source"] is False
    assert report["whole_main60_complete"] is False and report["native_game_queries"]==0
    assert report["selected_parents"]==len(tasks) and report["complete_indices"]==complete
    assert report["complete_roots"]==len(complete) and report["remaining_by_complete_root"]==depths
    assert catalog["complete_candidate"]==(not unknown)
    journal=out/"materialized/positive.jsonl"
    current=journal.exists() and report["journal"]==b.meta(journal)
    return {"present":True,"selected_roots":len(tasks),"complete_indices":complete,
            "unknown_indices":unknown,"remaining_by_complete_root":depths,
            "candidate_complete":not unknown,"journal_matches_saved_report":current,
            "ready_for_cold":bool(complete) and current and report["journal_replay_complete"] is True
                and report["runtime_restored"] is True and report["error"] is None}

def checked_receipt(out,status):
    path=out/"materialized/verified.json"
    if not path.exists():
        return None
    assert status["ready_for_cold"]
    receipt=b.load(path)
    assert receipt["format"]=="MAIN60-FORCING-FANOUT-COLD-SUBSET-V1"
    assert receipt["complete_exact_subset"] is True
    assert receipt["whole_main60_complete"] is False and receipt["new_opening_claimed"] is False
    assert receipt["old45_receipt_expanded"] is False
    assert receipt["fresh_every_actual_terminal"] is True and receipt["all_legal_X_children_checked"] is True
    assert receipt["all_required_109_child_H9_nodes_checked"] is True
    assert receipt["partial_nodes_not_promoted"] is True and receipt["no_virtual_OWIN_shortcut"] is True
    assert receipt["runtime_restored_after_normal_and_nested_exception"] is True
    assert receipt["loaded_repository_python_inputs_bound"] is True
    assert receipt["complete_indices"]==status["complete_indices"]
    assert receipt["unknown_indices"]==status["unknown_indices"]
    assert receipt["remaining_by_root"]==status["remaining_by_complete_root"]
    assert receipt["root_count"]==len(status["complete_indices"])>0
    assert receipt["root_child_bindings"]==111*receipt["root_count"]
    assert receipt["max_reply_remaining"]==max(receipt["remaining_by_root"].values())<=2
    assert len(receipt["pure_continuation_fixtures"])>=2
    assert all(v["result"]=="DRAW" and v["continued_checks"]>0 for v in receipt["pure_continuation_fixtures"])
    assert receipt["proof_inputs"][str((out/"materialized/candidate.json").relative_to(b.ROOT))]==b.meta(out/"materialized/candidate.json")
    assert receipt["proof_inputs"][str((out/"materialized/positive.jsonl").relative_to(b.ROOT))]==b.meta(out/"materialized/positive.jsonl")
    b.recheck(receipt["proof_inputs"])
    return receipt

def export(spec,out):
    """Export raw partials even if a stopped phase did not finish its snapshots."""
    pins=b.inputs(spec);b.recheck(pins)
    assert not out.is_symlink() and out.resolve()==out
    files={};total=0;diagnostics={}
    def add(name,path,raw=None):
        nonlocal total
        assert name not in files and not Path(name).is_absolute() and ".." not in Path(name).parts
        if raw is None:
            assert path.resolve()==path and path.is_file() and not path.is_symlink()
            assert path.stat().st_size<=32<<20
            raw=path.read_bytes()
        total+=len(raw);assert total<=96<<20
        files[name]={**raw_meta(raw),"encoding":"base64","content":base64.b64encode(raw).decode()}
    root_names=("bootstrap.json","preflight.json","targets.json","all_zero_fours.json",
                "reconstruction.json","preparation_manifest.json")
    for name in root_names:
        path=out/name
        if path.exists():add(name,path)
    for folder in ("preserved45","materialized"):
        base=out/folder
        if base.exists():
            assert base.is_dir() and not base.is_symlink()
            for path in sorted(base.rglob("*")):
                assert not path.is_symlink()
                if path.is_file():
                    add(str(path.relative_to(out)),path)
    logs=out/"logs"
    if logs.exists():
        assert logs.is_dir() and not logs.is_symlink()
        for path in sorted(logs.glob("*.log")):
            assert path.resolve()==path and path.is_file() and not path.is_symlink()
            pin=b.meta(path)
            with path.open("rb") as stream:
                stream.seek(max(0,pin["bytes"]-65536));tail=stream.read()
            name="diagnostics/"+path.name+".tail"
            add(name,path,tail)
            diagnostics[str(path.relative_to(out))]={"full":pin,"tail":raw_meta(tail),
                "full_in_artifact":True,"truncated":pin["bytes"]>len(tail)}
    for name in ("source.json","verified.json"):
        copied=out/"preserved45"/name
        if copied.exists():
            original=spec["legacy45"]["source" if name=="source.json" else "receipt"]
            assert b.meta(copied)==b.meta(b.safe(original))
    preparation_valid=False;preparation_error=None;reproducible={}
    manifest_path=out/"preparation_manifest.json"
    if manifest_path.exists():
        try:
            manifest=b.load(manifest_path)
            assert manifest["format"]=="MAIN60-FORCING-FANOUT-PREPARATION-V1"
            assert manifest["candidate_only"] is True and manifest["complete_source"] is False
            for name,pin in manifest["files"].items():
                assert "/" not in name and b.meta(out/name)==pin
                if name not in files:reproducible[name]=pin
            preparation_valid=True
        except BaseException as exc:
            preparation_error=type(exc).__name__+": "+str(exc)
    status=None;validation_error=None;receipt=None
    try:
        status=candidate_status(out)
        if (out/"materialized/verified.json").exists():
            assert preparation_valid
            receipt=checked_receipt(out,status)
    except BaseException as exc:
        validation_error=type(exc).__name__+": "+str(exc)
    # An incoherent partial snapshot is retained verbatim but cannot pass this boundary.
    checked=[] if receipt is None else receipt["complete_indices"]
    value={"format":"MAIN60-FORCING-FANOUT-EXPORT-V1","candidate_only":True,"complete_source":False,
           "whole_main60_complete":False,"old45_payloads_unchanged":True,
           "source_head":os.environ.get("GITHUB_SHA"),"source_run":os.environ.get("GITHUB_RUN_ID"),
           "source_attempt":os.environ.get("GITHUB_RUN_ATTEMPT"),
           "authority":b.meta(b.HERE/"authority.json"),"output":str(out.relative_to(b.ROOT)),
           "inputs":pins,"files":files,"preparation_valid":preparation_valid,"batch":spec["_batch"],
           "preparation_error":preparation_error,"candidate_status":status,
           "candidate_validation_error":validation_error,"cold_checked_indices":checked,
           "complete_exact_subset":receipt is not None,"native_game_queries":0,
           "artifact_only_reproducible_preparation_files":reproducible,
           "diagnostics":diagnostics,"new_candidate_files_all_included":True,
           "partial_or_torn_files_retained_without_validity_inference":True}
    raw=b.encoded(value);packed=gzip.compress(raw,compresslevel=9,mtime=0)
    assert len(raw)<=136<<20 and len(packed)<=8<<20,"Use full artifact; oversized log export is rejected"
    header={"format":"MAIN60-FORCING-FANOUT-LOG-V1","gzip":raw_meta(packed),"json":raw_meta(raw),
            "members":len(files),"candidate_only":True,"complete_source":False,"batch":spec["_batch"],
            "complete_exact_subset":receipt is not None,"cold_checked_roots":len(checked),
            "candidate_validation_error":validation_error,"preparation_error":preparation_error}
    folder=out/"exports";folder.mkdir(parents=True,exist_ok=True)
    immutable(folder/"bundle.json.gz",packed);immutable(folder/"manifest.json",b.encoded(header))
    text=base64.b64encode(packed).decode();chunks=(len(text)+4095)//4096
    print("MAIN60_FORCING_FANOUT_BUNDLE_BEGIN "+b.encoded({**header,"chunks":chunks}).decode().strip(),flush=True)
    for i in range(chunks):
        print("MAIN60_FORCING_FANOUT_BUNDLE_CHUNK "+str(i)+" "+text[4096*i:4096*(i+1)],flush=True)
    print("MAIN60_FORCING_FANOUT_BUNDLE_END "+header["gzip"]["sha256"],flush=True)
    immutable(folder/"log_complete.json",b.encoded(header))

def main():
    p=argparse.ArgumentParser()
    p.add_argument("mode",choices=("authenticate","status","export"))
    p.add_argument("--authority-sha256",required=True)
    p.add_argument("--batch",type=int,required=True)
    p.add_argument("--output",type=Path,required=True)
    a=p.parse_args();spec=b.authenticate(a.authority_sha256,a.batch);out=a.output.resolve()
    assert out==a.output.absolute()
    b.output_for(spec,out)
    if a.mode=="authenticate":
        assert not out.exists()
        print("Pinned main60 forcing fanout batch authenticated; no whole-source claim.",flush=True)
        return
    lock=None
    try:
        if (out/"materialized").exists():
            lock=(out/"materialized/writer.lock").open("a")
            fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        if a.mode=="status":
            value=candidate_status(out)
            assert value["present"] and value["ready_for_cold"]==bool(value["complete_indices"])
            count=len(value["complete_indices"])
            with open(os.environ["GITHUB_OUTPUT"],"a") as stream:
                stream.write("count="+str(count)+"\n")
            print(b.encoded(value).decode(),end="",flush=True)
        else:
            export(spec,out)
    finally:
        if lock is not None:
            fcntl.flock(lock,fcntl.LOCK_UN);lock.close()

if __name__=="__main__":
    main()
