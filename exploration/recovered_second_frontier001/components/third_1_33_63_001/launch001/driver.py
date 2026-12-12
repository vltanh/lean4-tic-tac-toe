"""Bounded fresh fourth/third composition and lossless final receipt export."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import ast
import base64
import fcntl
import gzip
import hashlib
import json
import os
from pathlib import Path
import signal
import subprocess
import sys
import time

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE=ROOT/"ordinary-5x5x5"
BASE="8e9073672524de89a4c22fb476fe735c5d991940"
PREFIX="exploration/recovered_second_frontier001/components/third_1_33_63_001/launch001"
FOURTH="exploration/recovered_second_frontier001/components/remaining_fourth124_001/controller_proof"
THIRD="exploration/recovered_second_frontier001/components/third_1_33_63_001"
assert str(HERE.relative_to(ROOT))==PREFIX
MANIFEST=HERE/"launch_manifest.json"
CANCELLED=False
ACTIVE=None
DEADLINE=None

def encoded(v):
    return (json.dumps(v,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def read(path):
    path=Path(path);assert path.is_file() and not path.is_symlink() and path.stat().st_size<=8<<20
    def unique(pairs):
        out=dict(pairs);assert len(out)==len(pairs),"Duplicate JSON key"
        return out
    def bad(value):
        raise ValueError(value)
    return json.loads(path.read_bytes(),object_pairs_hook=unique,parse_constant=bad)

def atomic(path,value):
    path=Path(path);path.parent.mkdir(parents=True,exist_ok=True)
    tmp=path.with_name(path.name+".next");raw=encoded(value)
    assert not path.is_symlink() and not tmp.is_symlink()
    with tmp.open("wb") as stream:
        assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
    tmp.replace(path)

def meta(path):
    h,size=hashlib.sha256(),0
    with Path(path).open("rb") as stream:
        for block in iter(lambda:stream.read(1<<20),b""):
            h.update(block);size+=len(block)
    return {"bytes":size,"sha256":h.hexdigest()}

def safe(name):
    assert isinstance(name,str) and name and "\\" not in name
    p=Path(name);assert not p.is_absolute() and ".." not in p.parts
    path=ROOT/p
    assert path.resolve()==path and path.is_file() and not path.is_symlink()
    return path

def part(pin):
    return {k:pin[k] for k in ("bytes","sha256")}

def merge(*maps):
    out={}
    for values in maps:
        for name,pin in values.items():
            assert set(pin)=={"bytes","sha256"}
            assert name not in out or out[name]==pin,name
            out[name]=dict(pin)
    return dict(sorted(out.items()))

def recheck(pins):
    for name,pin in pins.items():
        assert meta(safe(name))==pin,("Changed input",name)

def git(*args):
    return subprocess.run(["git",*args],cwd=ROOT,check=True,stdout=subprocess.PIPE,
                          stderr=subprocess.PIPE,timeout=120).stdout

def git_sha(raw):
    return hashlib.sha1(("blob "+str(len(raw))+"\0").encode()+raw).hexdigest()

def initial_inputs(manifest):
    receipts=manifest["premise_receipts"]
    assert set(receipts)=={"early120","midpoint117"}
    early=read(safe(receipts["early120"]["path"]))
    mid=read(safe(receipts["midpoint117"]["path"]))
    assert early["format"]=="REMAINING-FOURTH124-VERIFIED-V1"
    assert early["complete_source"] is True and early["positions"]==early["runtime_replies"]==6441
    assert early["direct_positions"]==6441 and early["finite_positions"]==0
    assert early["excluded_positions"]==[] and early["initial_forced_replies_checked"]==3
    assert mid["format"]=="MIDPOINT117-ORDINARY-FOURTH-COMPLETE-V1"
    assert mid["complete_ordinary_fourth"] is True and mid["fifth_roots"]==117
    assert mid["sixth_histories"]==13455 and mid["seventh_histories"]==1520415
    legacy=read(safe(FOURTH+"/legacy_premises.json"))
    assert legacy["format"]=="OWNED124-LIFT-LEGACY-PREMISES-V1"
    assert legacy["complete_old_source_theorems_are_explicit_premises"] is True
    assert legacy["source_archives_replayed_here"] is False and len(legacy["proof_inputs"])==921
    oldpins={"ordinary-5x5x5/"+name:pin for name,pin in legacy["proof_inputs"].items()}
    own_receipts={entry["path"]:part(entry) for entry in receipts.values()}
    return merge(oldpins,early["proof_inputs"],mid["proof_inputs"],own_receipts)

def expected_inputs(manifest,stage):
    early_path=manifest["premise_receipts"]["early120"]["path"]
    early=read(safe(early_path))
    legacy=read(safe(FOURTH+"/legacy_premises.json"))
    oldpins={"ordinary-5x5x5/"+name:pin for name,pin in legacy["proof_inputs"].items()}
    own={name:part(manifest["files"][name]) for name in manifest["core_files"][stage]}
    if stage=="fourth":
        result=merge(own,oldpins,early["proof_inputs"],{early_path:meta(safe(early_path))})
        assert len(result)==936
        return result
    assert stage=="third"
    fourth_path=FOURTH+"/verified.json";fourth=read(safe(fourth_path))
    assert fourth["proof_inputs"]==expected_inputs(manifest,"fourth")
    mid_path=manifest["premise_receipts"]["midpoint117"]["path"];mid=read(safe(mid_path))
    result=merge(own,fourth["proof_inputs"],{fourth_path:meta(safe(fourth_path))},
                 mid["proof_inputs"],{mid_path:meta(safe(mid_path))})
    assert len(result)==988
    return result

def authenticate(expected):
    assert meta(MANIFEST)["sha256"]==expected
    manifest=read(MANIFEST)
    assert manifest["format"]=="ORDINARY633-COMPOSITION-LAUNCH-V1"
    assert manifest["source_base_commit"]==BASE and manifest["package"]==PREFIX
    assert manifest["ordinary_fourth_complete"] is False and manifest["ordinary_third_complete"] is False
    assert manifest["complete_second_claimed"] is False
    git("merge-base","--is-ancestor",BASE,"HEAD")
    assert set(manifest["core_files"])=={"fourth","third"}
    assert len(manifest["core_files"]["fourth"])==6 and len(manifest["core_files"]["third"])==5
    assert set(manifest["files"])==set(manifest["core_files"]["fourth"]+manifest["core_files"]["third"]+
                                     [PREFIX+"/driver.py",PREFIX+"/default_check.py"])
    for name,pin in manifest["files"].items():
        path=safe(name);raw=path.read_bytes()
        assert meta(path)==part(pin) and git_sha(raw)==pin["blob"],name
        if path.suffix==".py":
            ast.parse(raw,filename=name)
    for entry in manifest["premise_receipts"].values():
        path=safe(entry["path"]);raw=path.read_bytes()
        assert meta(path)==part(entry) and git_sha(raw)==entry["blob"]
        assert git("show",BASE+":"+entry["path"])==raw
    legacy=safe(FOURTH+"/legacy_premises.json")
    assert git("show",BASE+":exploration/recovered_next_global/owned124_lifts/legacy_premises.json")==legacy.read_bytes()
    inputs=initial_inputs(manifest);assert len(inputs)==976
    recheck(inputs)
    admitted=merge(inputs,{n:part(p) for n,p in manifest["files"].items()})
    initializers=set()
    for name in admitted:
        for parent in (ROOT/name).parents:
            if parent==ROOT:
                break
            initializers.add(parent/"__init__.py")
    states={}
    for path in sorted(initializers):
        name=str(path.relative_to(ROOT))
        if path.exists():
            assert name in admitted and meta(safe(name))==admitted[name],("New initializer",name)
            states[name]=admitted[name]
        else:
            states[name]=None
    return manifest,{"format":"ORDINARY633-COMPOSITION-AUTHORITY-V1",
        "source_base_commit":BASE,"head":git("rev-parse","HEAD").decode().strip(),
        "manifest":meta(MANIFEST),"files":manifest["files"],"premise_receipts":manifest["premise_receipts"],
        "initial_inputs":inputs,"ancestor_initializers":states,
        "old_source_archives_replayed":False,"fresh_ordinary_receipts_required":2}

def stopped(sig,frame):
    global CANCELLED
    CANCELLED=True

def stop_process(proc):
    if proc is None:
        return
    try:os.killpg(proc.pid,signal.SIGTERM)
    except ProcessLookupError:pass
    limit=time.monotonic()+3
    while proc.poll() is None and time.monotonic()<limit:
        time.sleep(.05)
    try:os.killpg(proc.pid,signal.SIGKILL)
    except ProcessLookupError:pass
    try:proc.wait(timeout=10)
    except subprocess.TimeoutExpired:
        raise RuntimeError("Unable to reap stopped child")

def command(run,name,args,seconds):
    global ACTIVE
    assert name.replace("_","").isalnum()
    if CANCELLED:
        raise InterruptedError("Cancellation requested")
    available=DEADLINE-time.monotonic()
    assert available>0,"Overall bounded deadline exceeded"
    limit=time.monotonic()+min(seconds,available)
    print(json.dumps({"phase":name,"started":True},sort_keys=True),flush=True)
    with (run/(name+".log")).open("xb") as stream:
        proc=subprocess.Popen([sys.executable,"-B","-u",*map(str,args)],cwd=ROOT,
                              stdout=stream,stderr=subprocess.STDOUT,start_new_session=True,
                              env={**os.environ,"PYTHONDONTWRITEBYTECODE":"1"})
        ACTIVE=proc
        try:
            while proc.poll() is None:
                if CANCELLED:
                    raise InterruptedError("Cancellation requested")
                if time.monotonic()>=limit:
                    raise TimeoutError("Bounded phase timed out: "+name)
                time.sleep(.1)
            assert proc.returncode==0,("Phase failed",name,proc.returncode)
        finally:
            stop_process(proc);ACTIVE=None
    print(json.dumps({"phase":name,"passed":True},sort_keys=True),flush=True)

def validate_stage(manifest,run,stage):
    prefix=FOURTH if stage=="fourth" else THIRD
    path=safe(prefix+"/verified.json");report=read(path)
    fmt="REMAINING-FOURTH124-ORDINARY-COMPLETE-V1" if stage=="fourth" else "THIRD-1-33-63-ORDINARY-COMPLETE-V1"
    field="complete_ordinary_fourth" if stage=="fourth" else "complete_ordinary_third"
    assert report["format"]==fmt and report[field] is True
    if stage=="fourth":
        assert report["fifth_roots"]==117 and report["sixth_histories"]==13455
        assert report["seventh_histories"]==1520415 and report["actual_setup_H7_callbacks"]==753710
        assert report["actual_legacy_H7_callbacks"]==25990
    else:
        assert report["fourth_roots"]==119 and report["fifth_histories"]==13923
        assert report["actual_O5_wins"]==13572 and report["midpoint_fifth_bindings"]==234
        assert report["remaining_fifth_bindings"]==117
    assert report["proof_inputs"]==expected_inputs(manifest,stage)
    recheck(report["proof_inputs"])
    assert set(report["loaded_repository_python_modules"])<=set(report["proof_inputs"])
    assert report["runtime_restored"] is True and report["source_archives_replayed_here"] is False
    assert report["complete_second_claimed"] is False and report["first_class_claimed"] is False
    assert report["empty_board_claimed"] is False and report["concrete_Lean_instance_claimed"] is False
    checked=read(run/(stage+"_default.json"))
    assert checked["format"]=="ORDINARY633-DEFAULT-CHECK-V1" and checked["stage"]==stage
    assert checked["complete_default_contract"] is True and checked["runtime_restored"] is True
    assert checked["receipt"]==meta(path)
    want=merge(report["proof_inputs"],{prefix+"/verified.json":meta(path)})
    assert checked["proof_inputs"]==want and len(want)==(937 if stage=="fourth" else 989)
    assert checked["first_callbacks"]==(117 if stage=="fourth" else 119)
    validation=merge(want,{PREFIX+"/default_check.py":meta(HERE/"default_check.py")})
    assert checked["validation_inputs"]==validation
    assert set(checked["loaded_repository_python_modules"])<=set(validation)
    recheck(validation)
    return {"receipt":meta(path),"default":meta(run/(stage+"_default.json")),
            "proof_input_count":len(report["proof_inputs"]),"default_input_count":len(want)}

def run_all(run,expected):
    global DEADLINE
    assert not run.exists()
    assert not (ROOT/FOURTH/"verified.json").exists() and not (ROOT/THIRD/"verified.json").exists()
    run.mkdir(parents=True)
    status={"format":"ORDINARY633-COMPOSITION-RUN-V1","ordinary_fourth_complete":False,
            "ordinary_third_complete":False,"complete_second_claimed":False,"phases":[],"failed":False}
    old={sig:signal.getsignal(sig) for sig in (signal.SIGINT,signal.SIGTERM)}
    for sig in old:
        signal.signal(sig,stopped)
    DEADLINE=time.monotonic()+8400
    lock=(run/"writer.lock").open("a");fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    try:
        manifest,authority=authenticate(expected);atomic(run/"authority.json",authority)
        for stage,prefix,limit in (("fourth",FOURTH,4500),("third",THIRD,2700)):
            command(run,stage+"_full",[ROOT/prefix/"verify.py"],limit)
            status["phases"].append(stage+"_full");atomic(run/"status.json",status)
            command(run,stage+"_default",[HERE/"default_check.py","--stage",stage,
                    "--report",run/(stage+"_default.json")],300)
            status[stage]=validate_stage(manifest,run,stage)
            status["ordinary_"+stage+"_complete"]=True
            status["phases"].append(stage+"_default");atomic(run/"status.json",status)
        assert status["ordinary_fourth_complete"] and status["ordinary_third_complete"]
    except BaseException as error:
        status["failed"]=True
        status["failure_type"]=type(error).__name__
        status["failure"]=str(error)[:4096]
        raise
    finally:
        stop_process(ACTIVE)
        atomic(run/"status.json",status)
        fcntl.flock(lock,fcntl.LOCK_UN);lock.close()
        for sig,handler in old.items():
            signal.signal(sig,handler)
        try:
            export(run,expected)
        except BaseException as error:
            print(json.dumps({"export_failed":type(error).__name__,"detail":str(error)[:2048]},sort_keys=True),flush=True)

def member(path):
    raw=path.read_bytes()
    assert len(raw)<=4<<20
    return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest(),
            "git_blob":git_sha(raw),"content":raw.decode("utf-8")}

def export(run,expected):
    manifest,authority=authenticate(expected)
    assert run.is_dir()
    with (run/"writer.lock").open("a") as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        status=read(run/"status.json")
        assert status["format"]=="ORDINARY633-COMPOSITION-RUN-V1"
        completed={}
        for stage in ("fourth","third"):
            if status["ordinary_"+stage+"_complete"]:
                completed[stage]=validate_stage(manifest,run,stage)
                assert completed[stage]==status[stage]
        if "third" in completed:
            assert "fourth" in completed
        files={}
        for name in ("authority.json","status.json","fourth_default.json","third_default.json"):
            path=run/name
            if path.is_file():
                files[str(path.relative_to(ROOT))]=member(path)
        for prefix in (FOURTH,THIRD):
            for name in ("verified.json","metrics.json"):
                path=ROOT/prefix/name
                if path.is_file():
                    files[str(path.relative_to(ROOT))]=member(path)
        diagnostics={}
        for path in sorted(run.glob("*.log")):
            with path.open("rb") as stream:
                stream.seek(max(0,path.stat().st_size-(64<<10)))
                raw=stream.read()
            diagnostics[path.name]={"full_log":meta(path),"tail_bytes":len(raw),
                "tail_sha256":hashlib.sha256(raw).hexdigest(),"tail_base64":base64.b64encode(raw).decode()}
        raw=encoded({"format":"ORDINARY633-COMPOSITION-RECOVERY-V1","source_base_commit":BASE,
            "head":authority["head"],"manifest":meta(MANIFEST),"complete":completed,
            "status":status,"files":files,"diagnostics":diagnostics,
            "source_archives_replayed":False,"complete_second_claimed":False,
            "first_class_claimed":False,"empty_board_claimed":False,"concrete_Lean_instance_claimed":False})
        assert len(raw)<=8<<20
        packed=gzip.compress(raw,mtime=0)
        out=run/"export";out.mkdir(exist_ok=True)
        temp=out/"final.json.gz.next";temp.write_bytes(packed);temp.replace(out/"final.json.gz")
        chunks=[base64.b64encode(packed[i:i+49152]).decode() for i in range(0,len(packed),49152)]
        envelope={"format":"ORDINARY633-COMPOSITION-ENVELOPE-V1","gzip_bytes":len(packed),
                  "gzip_sha256":hashlib.sha256(packed).hexdigest(),"raw_bytes":len(raw),
                  "raw_sha256":hashlib.sha256(raw).hexdigest(),"chunks":len(chunks),
                  "ordinary_fourth_complete":"fourth" in completed,"ordinary_third_complete":"third" in completed}
        atomic(out/"manifest.json",envelope)
        print("ORDINARY633_RECOVERY_BEGIN "+json.dumps(envelope,sort_keys=True),flush=True)
        for i,chunk in enumerate(chunks):
            print("ORDINARY633_RECOVERY_CHUNK "+json.dumps({"index":i,"base64":chunk},sort_keys=True),flush=True)
        print("ORDINARY633_RECOVERY_END "+json.dumps(envelope,sort_keys=True),flush=True)
        print("ORDINARY633_RECOVERY_EXPORTED "+envelope["gzip_sha256"],flush=True)
        atomic(out/"stdout_complete.json",{"gzip_sha256":envelope["gzip_sha256"]})
        fcntl.flock(lock,fcntl.LOCK_UN)

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--manifest-sha256",required=True)
    p.add_argument("--output",type=Path,required=True)
    p.add_argument("--export",action="store_true")
    a=p.parse_args();run=a.output.resolve()
    assert run==a.output.absolute() and run.is_relative_to(HERE/"runs") and run!=HERE/"runs"
    if a.export:
        export(run,a.manifest_sha256)
    else:
        run_all(run,a.manifest_sha256)

if __name__=="__main__":
    main()
