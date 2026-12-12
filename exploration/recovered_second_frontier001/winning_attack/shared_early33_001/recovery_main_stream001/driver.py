#!/usr/bin/env python3
"""Checked private streaming snapshots for bounded quiet33 main discovery.

Original candidates are reconstructed from immutable rows. This driver never
issues a source receipt and never adopts a saved selector or an old lease.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import base64
from contextlib import contextmanager
import fcntl
import gc
import gzip
import hashlib
import importlib.util
import io
import json
import os
from pathlib import Path, PurePosixPath
import shutil
import signal
import subprocess
import sys
import tarfile
import time
import traceback

HERE=Path(__file__).resolve().parent
PREFIX="exploration/recovered_second_frontier001/winning_attack/shared_early33_001/recovery_main_stream001"
OLD_PREFIX="exploration/recovered_second_frontier001/winning_attack/shared_early33_001/recovery_candidate001"
BASE="5279888b1570ea6da9961609257b2dcfebdc423f"
AUTHORITY_PIN={"git_blob":"76c10b95efa7c5d71d747eeb3ba48f2c8220f367","bytes":5417,"sha256":"59c0e63e95f43496e6fcbbaa3dab1a24d1d0136f6daf1db0d1e98c65152d749e"}
RESUME_FILES=("inputs.json","positive.jsonl","attempts.jsonl","restart.json")
OLD_MODULE=None

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def read(raw):
    def unique(items):
        result=dict(items);assert len(result)==len(items),"Duplicate JSON keys"
        return result
    def bad(value):
        raise ValueError(value)
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)

def meta(raw):
    return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}

def git_blob(raw):
    return hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()

def file_meta(path):
    path=Path(path)
    assert path.is_file() and not path.is_symlink(),str(path)
    value=hashlib.sha256()
    with path.open("rb") as stream:
        for raw in iter(lambda:stream.read(1<<20),b""):
            value.update(raw)
    return {"bytes":path.stat().st_size,"sha256":value.hexdigest()}

def checked(raw,pin):
    result=meta(raw)
    for key in ("bytes","sha256"):
        if key in pin:assert result[key]==pin[key],(key,result,pin)
    if "git_blob" in pin:assert git_blob(raw)==pin["git_blob"]
    return raw

def safe(root,name):
    rel=PurePosixPath(name)
    assert str(rel)==name and not rel.is_absolute() and ".." not in rel.parts
    path=root.joinpath(*rel.parts)
    assert path.resolve().is_relative_to(root.resolve())
    for item in (path,*path.parents):
        if item==root:break
        assert not item.is_symlink(),str(item)
    return path

def exact(path,raw):
    path=Path(path);path.parent.mkdir(parents=True,exist_ok=True)
    assert not path.is_symlink()
    if path.exists():
        assert path.is_file() and path.read_bytes()==raw,str(path)
        return
    with path.open("xb") as stream:
        assert stream.write(raw)==len(raw)
        stream.flush();os.fsync(stream.fileno())

def emit(tag,value):
    print(tag+" "+encoded(value).decode().rstrip("\n"),flush=True)

def cat(repository,pin):
    raw=subprocess.check_output(["git","-C",str(repository),"cat-file","blob",pin["git_blob"]],timeout=60)
    return checked(raw,pin)

def config(args):
    authority=read(checked((HERE/"authority.json").read_bytes(),AUTHORITY_PIN))
    assert authority["format"]=="QUIET33-MAIN-STREAM-AUTHORITY-V1"
    assert authority["candidate_only"] is True and authority["complete_source"] is False
    assert authority["base_checkpoint"]==BASE
    assert authority["private_prefix"]==PREFIX and authority["original_prefix"]==OLD_PREFIX
    proposal_raw=(HERE/"proposal_manifest.json").read_bytes()
    assert git_blob(proposal_raw)==args.proposal_blob
    proposal=read(proposal_raw)
    assert proposal["format"]=="QUIET33-MAIN-STREAM-PROPOSAL-V1"
    assert proposal["candidate_only"] is True and proposal["complete_source"] is False
    assert proposal["authority"]==AUTHORITY_PIN
    assert set(proposal["files"])=={
        "authority.json","worker_stream.py","snapshot_stream001.py","stream_preflight.py",
        "driver.py","README.md"}
    for name,pin in proposal["files"].items():
        checked(safe(HERE,name).read_bytes(),pin)
    assert authority["worker"]=={"name":"worker_stream.py",**proposal["files"]["worker_stream.py"]}
    assert authority["stream_helper"]=={"name":"snapshot_stream001.py",**proposal["files"]["snapshot_stream001.py"]}
    assert authority["regression"]=={"name":"stream_preflight.py",**proposal["files"]["stream_preflight.py"]}
    assert authority["frame"]["classification_counts"]==[7154975,11,5223,36]
    assert authority["frame"]["excluded_flags"]==[1]
    assert authority["original_records"]==23586 and authority["attempt_records"]==12684
    return authority,proposal

def stage_old(args,authority):
    global OLD_MODULE
    assert OLD_MODULE is None
    stage=args.work/"frozen_driver"
    stage.mkdir(parents=True,exist_ok=False)
    held_raw=cat(args.repository,authority["held_proposal"])
    held=read(held_raw)
    assert held["format"]=="QUIET33-CANDIDATE-PROPOSAL-V1"
    assert held["checkpoint"]==BASE and held["candidate_only"] is True and held["complete_source"] is False
    assert held["files"]==authority["frozen_files"]
    assert held["proof_code_basis"]==authority["proof_basis"]
    for name,pin in held["files"].items():
        exact(safe(stage,name),cat(args.repository,pin))
    exact(stage/"proposal_manifest.json",held_raw)
    jobs=read((stage/"jobs.json").read_bytes())
    assert jobs["format"]=="QUIET33-CANDIDATE-JOBS-V1" and jobs["candidate_only"] is True
    assert jobs["complete_source"] is False and set(jobs["jobs"])=={"main_0","main_1"}
    job=jobs["jobs"][args.job]
    assert job["frame"]=="main" and job["rounds"]==8 and job["kinds"]==["quiet"]*8
    assert job["queries"]==1024 and job["per_query"]==0.75 and job["growth"]==0
    assert job["options"]==256 and job["local_calls"]==500000 and job["nodes"]==1000000
    assert job["resume"]=={k:authority["source_union"][k] for k in ("path","bytes","sha256")}
    spec=importlib.util.spec_from_file_location("quiet33_frozen_driver_for_stream",stage/"driver.py")
    module=importlib.util.module_from_spec(spec)
    sys.modules[spec.name]=module;spec.loader.exec_module(module)
    assert module.BASE==BASE and module.PREFIX.rstrip("/")==OLD_PREFIX
    OLD_MODULE=module
    return module,held,job

def check_pins(root,pins):
    for name,pin in pins.items():
        assert file_meta(safe(root,name))==pin,name

def fresh_private(root,authority,proposal,old,job,args):
    """Copy only immutable code and original journals into a new lease namespace."""
    target=root/PREFIX
    assert not target.exists()
    target.mkdir(parents=True)
    for name,pin in proposal["files"].items():
        raw=checked(safe(HERE,name).read_bytes(),pin)
        exact(safe(target,name),raw)
    exact(target/"proposal_manifest.json",(HERE/"proposal_manifest.json").read_bytes())
    donor=old.package/"candidate/main";private=target/"candidate/main"
    private.mkdir(parents=True)
    for name in ("common.py","domains.py","marking.py","coverage.cpp",
                 "engine/engine.py","engine/native_finder.cpp","worker.py",
                 "catalog001.json","copied_inputs.json"):
        raw=safe(donor,name).read_bytes()
        if name in authority["private_files"]:
            checked(raw,authority["private_files"][name])
        exact(safe(private,name),raw)
    for name in ("worker_stream.py","snapshot_stream001.py"):
        exact(private/name,checked((target/name).read_bytes(),proposal["files"][name]))
    seed=target/"seed";seed.mkdir()
    source=checked(safe(args.repository,authority["source_union"]["path"]).read_bytes(),
                   authority["source_union"])
    exact(seed/"source_bundle.json",source)
    del source;gc.collect()
    for name in RESUME_FILES:
        exact(seed/name,(old.output/name).read_bytes())
    output=target/"discovery/main";output.mkdir(parents=True)
    # A private lease must start at cursor zero. Prior restart/inputs/selectors
    # are retained only as immutable diagnostic copies under seed/ and OLD.
    for name in ("positive.jsonl","attempts.jsonl"):
        exact(output/name,(seed/name).read_bytes())
    assert set(p.name for p in output.iterdir())=={"positive.jsonl","attempts.jsonl"}
    original_preflight=read((old.package/"preflight/main.json").read_bytes())
    old_identity=read((seed/"inputs.json").read_bytes())
    pins={**old_identity["inputs"],**original_preflight["inputs"]}
    for name in proposal["files"]:
        path=target/name;pins[str(path.relative_to(root))]=file_meta(path)
    pins[str((target/"proposal_manifest.json").relative_to(root))]=file_meta(target/"proposal_manifest.json")
    for path in sorted(private.rglob("*")):
        if path.is_file():
            assert not path.is_symlink()
            pins[str(path.relative_to(root))]=file_meta(path)
    for path in sorted(seed.iterdir()):
        pins[str(path.relative_to(root))]=file_meta(path)
    pins[str((old.package/"preflight/main.json").relative_to(root))]=file_meta(old.package/"preflight/main.json")
    # Existing namespaces remain namespaces; all newly introduced Python is
    # executed as a file with explicit private import roots.
    ancestors={}
    for path in (target/"driver.py",target/"stream_preflight.py",private/"worker_stream.py"):
        for parent in path.parents:
            if parent==root:break
            initializer=parent/"__init__.py"
            rel=str(initializer.relative_to(root))
            if initializer.exists():
                assert rel in pins,"Unbound initializer "+rel
                ancestors[rel]=file_meta(initializer)
            else:ancestors[rel]=None
    check_pins(root,pins)
    prepared={"format":"QUIET33-MAIN-STREAM-PREPARED-V1",
              "candidate_only":True,"complete_source":False,"original_records":23586,
              "attempt_records":12684,"old_lease_copied_into_private_output":False,
              "old_cursor_adopted":False,"saved_selectors_copied":False,
              "private_lease_required":True,"profile":job,
              "ancestor_initializers":ancestors,"inputs":dict(sorted(pins.items()))}
    exact(target/"prepared_stream.json",encoded(prepared))
    return target,private,output

def expected_private_lease(root,authority,target):
    old_identity=read((target/"seed/inputs.json").read_bytes())
    old_candidate=OLD_PREFIX+"/candidate/main/"
    private_candidate=PREFIX+"/candidate/main/"
    pins={}
    for name,pin in old_identity["inputs"].items():
        if name==old_candidate+"worker.py":
            name=private_candidate+"worker_stream.py"
            pin={k:authority["worker"][k] for k in ("bytes","sha256")}
        elif name.startswith(old_candidate):
            name=private_candidate+name[len(old_candidate):]
        pins[name]=pin
    pins[private_candidate+"snapshot_stream001.py"]={k:authority["stream_helper"][k] for k in ("bytes","sha256")}
    value=dict(old_identity);value["inputs"]=pins
    check_pins(root,pins)
    return value

def snapshot(root,target,authority,require=False):
    output=target/"discovery/main"
    latest=output/"latest.json"
    if not latest.is_file():
        assert not require,"Private reconstruction has no stopped snapshot"
        return None,None,None
    reference=read(latest.read_bytes())
    folder=safe(root,reference["snapshot"])
    assert folder.parent==output/"snapshots"
    assert file_meta(folder/"manifest.json")==reference["manifest"]
    manifest=read((folder/"manifest.json").read_bytes())
    assert manifest["candidate_only"] is True and manifest["complete_source"] is False
    assert set(manifest["files"])=={"table.json","table.coverage","classification.bin","report.json"}
    for name,pin in manifest["files"].items():
        assert file_meta(folder/name)==pin
    assert manifest["files"]["table.coverage"]["bytes"]==28640980
    assert manifest["files"]["classification.bin"]["bytes"]==7160245
    table=read((folder/"table.json").read_bytes())
    report=read((folder/"report.json").read_bytes())
    identity=read((output/"inputs.json").read_bytes())
    assert identity==expected_private_lease(root,authority,target)
    assert table["candidate_only"] is report["candidate_only"] is True
    assert table["complete_source"] is report["complete_source"] is False
    assert table["frame"]==identity["frame"] and table["inputs"]==identity["inputs"]
    assert table["import_pool_sha256"]==identity["import_pool_sha256"]
    assert table["saved_selectors_used"] is False
    assert table["covered"]==report["covered"] and 6982618<=table["covered"]<=7160234
    assert len(table["supports"])==report["retained_originals"]
    assert report["remaining_by_flag"].get("1")==11
    assert sum(report["remaining_by_flag"].values())+table["covered"]==7160245
    assert report["import_cursor"]==table["import_cursor"]
    assert 0<=table["import_cursor"]<=report["import_rows"]
    return folder,table,report

def worker_argv(target,output,job,number,queries):
    return [sys.executable,"-B","-u",target/"candidate/main/worker_stream.py",
            "--output",output,"--seconds","170" if queries else "1",
            "--reconstruct-seconds","600","--queries",str(queries),
            "--seed",str(job["seed"]+number),"--kind","quiet",
            "--per-query",str(job["per_query"]),"--options",str(job["options"]),
            "--growth",str(job["growth"]),"--local-calls",str(job["local_calls"]),
            "--nodes",str(job["nodes"]),"--axes",*map(str,job["axes"]),
            "--preferred",*map(str,job["preferred"])]

def compare_bytes(a,b):
    assert file_meta(a)==file_meta(b)
    with a.open("rb") as first,b.open("rb") as second:
        while True:
            left,right=first.read(1<<20),second.read(1<<20)
            assert left==right
            if not left:break

class Run:
    def __init__(self,args,authority,proposal,module,old):
        self.args=args;self.authority=authority;self.proposal=proposal
        self.module=module;self.old=old;self.root=old.root
        self.target=self.root/PREFIX;self.output=self.target/"discovery/main"
        self.rounds=0;self.zero_checked=False;self.stream_checked=False;self.budget_stopped=False
    def execute(self):
        self.old.prepare()
        target,private,output=fresh_private(self.root,self.authority,self.proposal,self.old,
                                           self.old.job,self.args)
        self.old.command("private_zero_query",
            worker_argv(target,output,self.old.job,0,0),900)
        folder,table,zero=snapshot(self.root,target,self.authority,require=True)
        assert zero["queries"]==zero["positive_queries"]==0
        assert zero["covered"]>=zero["before"]>=6982618
        assert zero["parameters"]["search_budget_seconds"]==1
        for name in ("positive.jsonl","attempts.jsonl"):
            raw=(output/name).read_bytes();seed=(target/"seed"/name).read_bytes()
            assert raw.startswith(seed)
            if name=="attempts.jsonl":assert raw==seed
        assert zero["statistics"]["fresh_public_witnesses"]>=zero["new_originals"]
        self.zero_checked=True
        exact(target/"zero_query_checked.json",encoded({
            "candidate_only":True,"complete_source":False,
            "fresh_private_lease":file_meta(output/"inputs.json"),
            "before":zero["before"],"covered":zero["covered"],
            "fresh_catalog_import_originals":zero["new_originals"],
            "no_native_search_queries":True,"old_cursor_adopted":False,
            "snapshot_manifest":file_meta(folder/"manifest.json")}))
        del table;gc.collect()
        gate=target/"stream_preflight.json"
        self.old.command("main_stream_preflight",
            [sys.executable,"-B","-u",target/"stream_preflight.py","--report",gate],900)
        report=read(gate.read_bytes())
        assert report["format"]=="QUIET33-MAIN-SNAPSHOT-STREAM-EQUIVALENCE-V1"
        assert report["candidate_only"] is True and report["complete_source"] is False
        assert report["all_bytes_compared"] and report["runtime_restored"]
        assert report["consumed_originals"]==23586 and report["attempt_records"]==12684
        assert report["fresh_catalog_originals"]==report["fresh_catalog_originals_rechecked"]==zero["new_originals"]
        assert report["total_originals_reconstructed"]==23586+zero["new_originals"]
        assert report["excluded_flags"]==[1] and report["finder_queries"]==0
        assert report["all_original_local_games_replayed"] is False
        assert report["reference_copy"]==report["streamed"]==report["private_worker_snapshot"]
        assert report["private_worker_snapshot"]==file_meta(folder/"table.coverage")
        assert report["private_zero_query_report"]==zero
        assert report["covered"]==zero["covered"]
        assert report["reference_copy"]["bytes"]==28640980
        assert report["stream_scan_seconds"]<=report["stream_scan_limit_seconds"]==60
        assert len(report["streaming"]["live_chunk_rss_samples"])==8
        assert all(x["current_rss_kib"]<=240*1024 for x in report["streaming"]["live_chunk_rss_samples"])
        check_pins(self.root,report["inputs"])
        self.stream_checked=True
        del report,zero;gc.collect()
        for number in range(self.old.job["rounds"]):
            if self.old.remaining()<220:
                self.budget_stopped=True;break
            self.old.command("private_round_"+str(number+1),
                worker_argv(target,output,self.old.job,number,self.old.job["queries"]),900)
            self.rounds+=1
            self.old.check_helpers()
            check_pins(self.root,read((target/"prepared_stream.json").read_bytes())["inputs"])
            _,table,observed=snapshot(self.root,target,self.authority,require=True)
            emit("QUIET33_MAIN_STREAM_ROUND",{
                "job":self.args.job,"round":self.rounds,"covered":table["covered"],
                "remaining_by_flag":observed["remaining_by_flag"],
                "candidate_only":True,"complete_source":False})
            del table;gc.collect()

@contextmanager
def writer_stopped(output):
    if not output.exists():
        yield
        return
    with (output/"writer.lock").open("a") as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        try:yield
        finally:fcntl.flock(lock,fcntl.LOCK_UN)

def field(raw,encoding="utf-8"):
    return {**meta(raw),"encoding":encoding,
            "content":raw.decode() if encoding=="utf-8" else base64.b64encode(raw).decode()}

def final_export(args,authority,status,error=None,raw_only=False):
    root=args.work/"checkpoint";target=root/PREFIX;output=target/"discovery/main"
    args.artifact.mkdir(parents=True,exist_ok=True)
    marker=args.artifact/"log_complete.json"
    if marker.exists():
        record=read(marker.read_bytes())
        assert record["candidate_only"] is True and record["complete_source"] is False
        assert file_meta(args.artifact/"final/recovery.json.gz")==record["gzip"]
        emit("QUIET33_MAIN_STREAM_EXPORT_ALREADY_COMPLETE",record)
        return
    with writer_stopped(output):
        destination=args.artifact/"final";destination.mkdir(exist_ok=True)
        if (destination/"recovery.json.gz").is_file() and (destination/"summary.json").is_file():
            packed=(destination/"recovery.json.gz").read_bytes()
            summary=read((destination/"summary.json").read_bytes())
            assert meta(packed)==summary["bundle"]["gzip"]
            with gzip.GzipFile(fileobj=io.BytesIO(packed),mode="rb") as stream:
                raw=stream.read((64<<20)+1)
            assert len(raw)<=64<<20 and meta(raw)==summary["bundle"]["raw"]
            existing=read(raw)
            assert existing["format"]=="QUIET33-MAIN-STREAM-RECOVERY-V1"
            assert existing["job"]==args.job and existing["candidate_only"] is True
            assert existing["complete_source"] is False
            emit_bundle(args,packed,meta(raw),marker)
            return
        files={};journal_meta={};raw_artifacts={};identity=None
        for name in RESUME_FILES:
            path=output/name
            if path.is_file() and not path.is_symlink():
                raw=path.read_bytes()
                exact(destination/(name+".raw"),raw)
                raw_artifacts[name]=file_meta(destination/(name+".raw"))
                if name=="inputs.json":
                    files[name]=field(raw)
                    if not raw_only:identity=read(raw)
        for name in ("positive.jsonl","attempts.jsonl"):
            path=output/name
            raw=path.read_bytes() if path.is_file() else b""
            end=raw.rfind(b"\n")+1;complete=raw[:end]
            seedpath=target/"seed"/name
            seed=seedpath.read_bytes() if seedpath.is_file() else b""
            if not path.is_file():
                assert not raw
                journal_meta[name]={"journal_absent":True,"expected_seed":meta(seed)}
                files[name.replace(".jsonl",".new.jsonl")]=field(b"")
                continue
            assert raw.startswith(seed),"Original journal prefix changed"
            fresh=complete[len(seed):]
            assert len(complete)>=len(seed)
            if not raw_only:
                records=0
                for line in complete.splitlines():
                    value=read(line)
                    if name=="positive.jsonl":
                        assert value["candidate_only"] is True and value["public_checked"] is True
                    else:assert value["result"] in ("POSITIVE","UNKNOWN")
                    records+=1
            else:records=None
            filename=name.replace(".jsonl",".new.jsonl")
            files[filename]=field(fresh)
            journal_meta[name]={"seed":meta(seed),"all_raw":meta(raw),"complete":meta(complete),
                                "new_suffix":meta(fresh),"complete_records":records,
                                "partial_tail_bytes":len(raw)-end}
            exact(destination/(name+".complete.gz"),gzip.compress(complete,compresslevel=6,mtime=0))
        observation={"snapshot_available":False,"candidate_only":True,"complete_source":False}
        folder=None
        if not raw_only and (output/"latest.json").is_file():
            try:
                folder,table,report=snapshot(root,target,authority,require=True)
                observation={"snapshot_available":True,"candidate_only":True,"complete_source":False,
                             "covered":table["covered"],"report":report,
                             "latest":read((output/"latest.json").read_bytes()),
                             "manifest":read((folder/"manifest.json").read_bytes())}
                del table;gc.collect()
            except Exception as exc:
                observation["error"]=repr(exc)
        for name in ("prepared_stream.json","stream_preflight.json","zero_query_checked.json"):
            path=target/name
            if path.is_file():
                files[name]=field(path.read_bytes())
        if identity is not None:
            assert identity==expected_private_lease(root,authority,target)
        if (output/"restart.json").is_file():
            files["restart.raw.json"]=field((output/"restart.json").read_bytes())
        if folder is not None:
            exact(destination/"latest.json",(output/"latest.json").read_bytes())
            latest_target=destination/"latest_snapshot";latest_target.mkdir(exist_ok=True)
            for name in ("manifest.json","table.json","table.coverage","classification.bin","report.json"):
                path=folder/name;shutil.copyfile(path,latest_target/name)
                assert file_meta(latest_target/name)==file_meta(path)
        logs={}
        logdir=args.work/"logs"
        if logdir.exists():
            copied=args.artifact/"logs";copied.mkdir(exist_ok=True)
            for path in sorted(logdir.glob("*.log")):
                targetlog=copied/path.name
                shutil.copyfile(path,targetlog)
                with path.open("rb") as stream:
                    stream.seek(max(0,path.stat().st_size-65536));tail=stream.read()
                logs[path.name]={"raw":file_meta(path),"last_65536_bytes":field(tail,"base64")}
        value={"format":"QUIET33-MAIN-STREAM-RECOVERY-V1","candidate_only":True,"complete_source":False,
               "base_checkpoint":BASE,"frame":"main","job":args.job,"status":status,"error":error,
               "source_union":authority["source_union"],"seed_lease_adopted":False,
               "saved_selectors_adopted":False,"historical_local_games_replayed":False,
               "journals":journal_meta,"raw_journal_artifacts":raw_artifacts,
               "observation":observation,"logs":logs,"files":files,
               "records_structurally_validated":not raw_only,
               "UNKNOWN_is_not_loss":True,"source_gate_required":True}
        raw=encoded(value);packed=gzip.compress(raw,compresslevel=6,mtime=0)
        exact(destination/"recovery.json.gz",packed)
        summary={k:v for k,v in value.items() if k not in ("files","logs")}
        summary["files"]={name:{k:item[k] for k in ("bytes","sha256","encoding")} for name,item in files.items()}
        summary["logs"]={name:item["raw"] for name,item in logs.items()}
        summary["bundle"]={"raw":meta(raw),"gzip":meta(packed)}
        exact(destination/"summary.json",encoded(summary))
        emit_bundle(args,packed,meta(raw),marker)

def emit_bundle(args,packed,raw_pin,marker):
    text=base64.b64encode(packed).decode()
    chunks=[text[i:i+16384] for i in range(0,len(text),16384)]
    begin={"job":args.job,"candidate_only":True,"complete_source":False,
           "raw":raw_pin,"gzip":meta(packed),"chunks":len(chunks)}
    emit("QUIET33_MAIN_STREAM_BUNDLE_BEGIN",begin)
    for index,chunk in enumerate(chunks):
        emit("QUIET33_MAIN_STREAM_BUNDLE_CHUNK",{
            "job":args.job,"index":index,"total":len(chunks),
            "gzip_sha256":begin["gzip"]["sha256"],"base64":chunk})
    emit("QUIET33_MAIN_STREAM_BUNDLE_END",begin)
    # This marker is installed only after the complete END line is flushed.
    exact(marker,encoded({"candidate_only":True,"complete_source":False,
                          "job":args.job,"gzip":meta(packed),"raw":raw_pin}))

def emergency_backup(args,authority,status,error):
    """Lossless stopped raw backup, independently of structured export parsing."""
    target=args.work/"checkpoint"/PREFIX
    output=target/"discovery/main"
    destination=args.artifact/"emergency";destination.mkdir(parents=True,exist_ok=True)
    with writer_stopped(output):
        rawfiles={};logfiles={}
        for name in (*RESUME_FILES,"latest.json"):
            path=output/name
            if path.is_file() and not path.is_symlink():
                raw=path.read_bytes()
                exact(destination/name,raw)
                seedpath=target/"seed"/name
                seed=seedpath.read_bytes() if name in ("positive.jsonl","attempts.jsonl") and seedpath.is_file() else b""
                prefix_ok=raw.startswith(seed)
                payload=raw[len(seed):] if prefix_ok else raw
                rawfiles[name]={"all_raw":meta(raw),"immutable_seed":meta(seed),
                                "seed_prefix_intact":prefix_ok,
                                "exported_payload":field(payload,"base64")}
        for name in ("prepared_stream.json","stream_preflight.json","zero_query_checked.json"):
            path=target/name
            if path.is_file() and not path.is_symlink():
                raw=path.read_bytes();exact(destination/name,raw)
                rawfiles[name]={"all_raw":meta(raw),"exported_payload":field(raw,"base64")}
        logdir=args.work/"logs"
        if logdir.exists():
            for path in sorted(logdir.glob("*.log")):
                if path.is_symlink():continue
                with path.open("rb") as stream:
                    stream.seek(max(0,path.stat().st_size-65536));raw=stream.read()
                exact(destination/(path.name+".tail"),raw)
                logfiles[path.name]={"all_raw":file_meta(path),"tail":field(raw,"base64")}
        value={"format":"QUIET33-MAIN-STREAM-RAW-BACKUP-V1",
               "candidate_only":True,"complete_source":False,
               "records_validated":False,"job":args.job,"source_union":authority["source_union"],
               "status":status,"error":error,"files":rawfiles,"logs":logfiles}
        raw=encoded(value);packed=gzip.compress(raw,compresslevel=6,mtime=0)
        backup=destination/"raw_backup.json.gz"
        if not backup.exists():exact(backup,packed)
        else:
            # The first stopped raw backup remains immutable even if this
            # fallback is re-entered after an interrupted log emission.
            packed=backup.read_bytes()
            with gzip.GzipFile(fileobj=io.BytesIO(packed),mode="rb") as stream:
                raw=stream.read((64<<20)+1)
            assert len(raw)<=64<<20
        text=base64.b64encode(packed).decode()
        chunks=[text[i:i+16384] for i in range(0,len(text),16384)]
        begin={"job":args.job,"candidate_only":True,"complete_source":False,
               "records_validated":False,"raw":meta(raw),"gzip":meta(packed),"chunks":len(chunks)}
        emit("QUIET33_MAIN_STREAM_RAW_BEGIN",begin)
        for index,chunk in enumerate(chunks):
            emit("QUIET33_MAIN_STREAM_RAW_CHUNK",{
                "job":args.job,"index":index,"total":len(chunks),
                "gzip_sha256":begin["gzip"]["sha256"],"base64":chunk})
        emit("QUIET33_MAIN_STREAM_RAW_END",begin)

def parse_args():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action",choices=("run","export"))
    parser.add_argument("--repository",type=Path,required=True)
    parser.add_argument("--proposal-blob",required=True)
    parser.add_argument("--work",type=Path,required=True)
    parser.add_argument("--artifact",type=Path,required=True)
    parser.add_argument("--job",choices=("main_0","main_1"),required=True)
    parser.add_argument("--budget-seconds",type=int,default=5400)
    args=parser.parse_args()
    args.repository=args.repository.resolve();args.work=args.work.resolve();args.artifact=args.artifact.resolve()
    assert sys.version_info[:2]==(3,11) and shutil.which("g++")
    assert args.repository.is_dir() and 600<=args.budget_seconds<=5400
    assert not args.work.is_relative_to(args.repository) and not args.artifact.is_relative_to(args.repository)
    assert not args.work.is_relative_to(args.artifact) and not args.artifact.is_relative_to(args.work)
    return args

def main():
    args=parse_args()
    authority,proposal=config(args)
    if args.action=="export":
        status_path=args.work/"run_status.json"
        status=read(status_path.read_bytes()) if status_path.is_file() else {"candidate_only":True,"complete_source":False,"interrupted":True}
        # This CLI starts only after the managed runner exits. The writer lock
        # independently forbids packaging a still-running native/search worker.
        try:final_export(args,authority,status,status.get("error"))
        except BaseException:
            traceback.print_exc()
            emergency_backup(args,authority,status,traceback.format_exc())
        return
    assert not args.work.exists() and not args.artifact.exists()
    args.work.mkdir(parents=True);args.artifact.mkdir(parents=True)
    started=time.monotonic()
    module,held,job=stage_old(args,authority)
    old=module.Runner(args,held,job)
    old.started=started;old.deadline=started+args.budget_seconds
    runner=Run(args,authority,proposal,module,old)
    handlers={sig:signal.getsignal(sig) for sig in (signal.SIGTERM,signal.SIGINT)}
    for sig in handlers:signal.signal(sig,module.request_stop)
    error=None
    try:runner.execute()
    except BaseException as exc:
        error=repr(exc);traceback.print_exc()
    finally:
        # The same frozen driver module owns preparation, child registration,
        # signal state and cleanup; no second module instance can orphan a writer.
        module._CLEANING=True
        status={"candidate_only":True,"complete_source":False,"job":args.job,
                "stream_equivalence_passed":runner.stream_checked,
                "private_zero_query_passed":runner.zero_checked,
                "passed_search_rounds":runner.rounds,"bounded_round_limit":8,
                "budget_stopped":runner.budget_stopped,"error":error,
                "seconds":time.monotonic()-started}
        try:
            exact(args.work/"run_status.json",encoded(status))
            try:final_export(args,authority,status,error)
            except BaseException:
                traceback.print_exc();error=error or "Validated final export failed"
                try:emergency_backup(args,authority,status,error)
                except BaseException:traceback.print_exc()
        finally:
            for sig,handler in handlers.items():signal.signal(sig,handler)
            module._CLEANING=False
    if module._STOP_REQUEST is not None:error=error or "Termination requested"
    raise SystemExit(1 if error else 0)

if __name__=="__main__":
    main()
