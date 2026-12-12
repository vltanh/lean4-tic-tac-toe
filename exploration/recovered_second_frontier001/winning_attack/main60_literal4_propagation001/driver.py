"""Bounded, read-only measurement of four new literal main60 allocations."""
if not __debug__:
    raise RuntimeError("Assertions required")
from contextlib import contextmanager
from pathlib import Path
import argparse
import base64
import fcntl
import gzip
import hashlib
import importlib.util
import json
import os
import signal
import sys
import time

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CROSS=None

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def read(raw):
    def unique(items):
        out=dict(items);assert len(out)==len(items),"Duplicate key";return out
    def bad(value):raise ValueError(value)
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)

def part(pin):return {k:pin[k] for k in ("bytes","sha256")}

def meta_bytes(raw):return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}

def meta(path):
    path=Path(path);assert path.is_file() and not path.is_symlink()
    h=hashlib.sha256();size=0
    with path.open("rb") as stream:
        for raw in iter(lambda:stream.read(1<<20),b""):h.update(raw);size+=len(raw)
    return {"bytes":size,"sha256":h.hexdigest()}

def safe(name):
    assert isinstance(name,str) and name and not Path(name).is_absolute()
    path=ROOT/name
    assert str(Path(name))==name and ".." not in Path(name).parts
    assert path.resolve()==path and path.is_file() and not path.is_symlink()
    return path

def check_pin(path,pin):
    assert set(pin) in ({"bytes","sha256"},{"bytes","sha256","git_blob"})
    assert type(pin["bytes"]) is int and pin["bytes"]>=0
    assert meta(path)==part(pin)
    if "git_blob" in pin:
        h=hashlib.sha1(b"blob "+str(pin["bytes"]).encode()+b"\0")
        with Path(path).open("rb") as stream:
            for raw in iter(lambda:stream.read(1<<20),b""):h.update(raw)
        assert h.hexdigest()==pin["git_blob"]

def exact(path,raw):
    path=Path(path);assert path.resolve()==path
    path.parent.mkdir(parents=True,exist_ok=True)
    with path.open("xb") as stream:
        assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())

def exact_or_equal(path,raw):
    if path.exists():assert not path.is_symlink() and path.read_bytes()==raw
    else:exact(path,raw)

def copy_exact(source,target):
    pin=meta(source)
    if target.exists():assert meta(target)==pin;return
    target.parent.mkdir(parents=True,exist_ok=True)
    with source.open("rb") as inp,target.open("xb") as out:
        for raw in iter(lambda:inp.read(1<<20),b""):assert out.write(raw)==len(raw)
        out.flush();os.fsync(out.fileno())
    assert meta(target)==pin

def atomic(path,value):
    temporary=path.with_name(path.name+".next")
    assert not path.is_symlink() and not temporary.is_symlink()
    raw=encoded(value)
    with temporary.open("wb") as stream:
        assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
    os.replace(temporary,path)

def load(path,name):
    assert name not in sys.modules
    spec=importlib.util.spec_from_file_location(name,path)
    module=importlib.util.module_from_spec(spec);sys.modules[name]=module
    spec.loader.exec_module(module);return module

@contextmanager
def protected():
    old=signal.pthread_sigmask(signal.SIG_BLOCK,{signal.SIGALRM,signal.SIGTERM,signal.SIGINT})
    try:yield
    finally:signal.pthread_sigmask(signal.SIG_SETMASK,old)

def merge(*maps):
    out={}
    for values in maps:
        for name,pin in values.items():
            pin=part(pin)
            assert name not in out or out[name]==pin,name
            out[name]=pin
    return dict(sorted(out.items()))

def authenticate(expected):
    raw=(HERE/"authority.json").read_bytes()
    assert hashlib.sha256(raw).hexdigest()==expected
    spec=read(raw)
    assert spec["format"]=="MAIN60-LITERAL4-PROPAGATION-AUTHORITY-V1"
    assert spec["candidate_only"] is True and spec["complete_source"] is False
    assert spec["repository"]=="vltanh/lean4-tic-tac-toe"
    assert spec["prefix"]==str(HERE.relative_to(ROOT))
    assert spec["cross"]["accepted_checkpoint"]=="e918598d8c4b35ef1049cf05f257120f97d1ab13"
    assert spec["literal"]["accepted_checkpoint"]=="2179cac58914c946143963805084cd7c0fab5c2b"
    assert spec["cross"]["run"]==49030925396 and spec["literal"]["run"]==49037176327
    assert spec["expected"]["baseline_records"]==45689
    assert spec["expected"]["baseline_covered"]==7153168
    assert spec["expected"]["baseline_retained"]==45494
    assert spec["limits"]=={"rss_kib":245760,"phase_seconds":600,"child_seconds":900,
        "maximum_runtime_seconds":2850,"export_seconds":300,"native_game_queries":0,"max_new_rows":4}
    for name,pin in spec["files"].items():check_pin(safe(name),pin)
    for name in spec["absent_initializers"]:assert not (ROOT/name).exists(),name
    return spec

def inputs(spec):
    return merge(spec["files"],{str((HERE/"authority.json").relative_to(ROOT)):meta(HERE/"authority.json")})

def recheck(pins):
    for name,pin in pins.items():assert meta(safe(name))==part(pin),name

def cross(spec):
    global CROSS
    if CROSS is None:
        CROSS=load(safe(spec["cross"]["driver"]),"main60_literal4_frozen_cross")
        assert CROSS.ROOT==ROOT and CROSS.FRAME==spec["expected"]["frame_sha256"]
    cs=CROSS.authenticate(spec["cross"]["authority_sha256"])
    assert all(inputs(spec).get(n)==p for n,p in CROSS.inputs(cs).items())
    return CROSS,cs

def loaded(pins):
    result=[]
    for module in tuple(sys.modules.values()):
        raw=getattr(module,"__file__",None)
        if raw:
            path=Path(raw).resolve()
            if path.suffix==".py" and path.is_relative_to(ROOT):
                name=str(path.relative_to(ROOT))
                assert pins.get(name)==meta(path),("Unbound Python",name)
                result.append(name)
    return sorted(set(result))

def accepted_cross(spec,c,cs,out):
    roles=spec["cross"];old_out=ROOT/roles["run_root"]
    old_report=read(safe(roles["report"]).read_bytes())
    assert old_report["format"]=="MAIN33-TO-MAIN60-FRESH-RECONSTRUCTION-V1"
    assert old_report["candidate_only"] is True and old_report["complete_source"] is False
    assert old_report["input_originals"]==45689 and old_report["retained_originals"]==45494
    assert old_report["covered"]==7153168 and old_report["new_originals"]==4
    assert old_report["new_candidate_positions"]==21 and old_report["remaining_required"]==7066
    assert old_report["remaining_by_flag"]==spec["expected"]["baseline_remaining_by_flag"]
    assert old_report["files"]==spec["expected"]["baseline_files"]
    assert old_report["runtime_restored"] is True and old_report["native_queries"]==0
    assert old_report["all_new_originals_freshly_rechecked"] is True
    assert old_report["actual_target_and_native_witness_both_checked"] is True
    assert old_report["saved_selectors_used"] is False and old_report["source_or_opening_completion_claim"] is False
    assert old_report["final_rss"]["current_rss_kib"]<=245760
    manifest=read(safe(roles["manifest"]).read_bytes())
    assert manifest=={"candidate_only":True,"complete_source":False,
        "files":{**old_report["files"],"report.json":meta(safe(roles["report"]))}}
    assert old_report["journals"]=={name+".jsonl":meta(safe(roles[name])) for name in ("positive","events")}
    for role in ("lease","seed","census","preflight"):
        assert old_report[role]==meta(safe(roles[role]))
    result=read(safe(roles["result"]).read_bytes())
    assert result["format"]=="MAIN33-TO-MAIN60-RUN-RESULT-V1"
    assert result["fresh_final_reconstruction_passed"] is True and result["error"] is None
    assert result["native_queries"]==0 and result["limits"]==cs["limits"]
    # Recreate only byte-pinned historical metadata/copies, never selectors.
    for name,source in cs["runtime_copies"].items():
        exact_or_equal(old_out/"runtime"/name,safe(source).read_bytes())
    provenance,_=c.copy_metadata(cs,old_out)
    exact_or_equal(old_out/"runtime/copied_inputs.json",encoded(provenance))
    exact_or_equal(old_out/"historical100/bootstrap.json",(out/"prior/historical100/bootstrap.json").read_bytes())
    history=c.prepared(cs,old_out)
    assert history==old_report["inputs"] and len(history)==224
    assert {n:p for n,p in history.items() if n not in spec["files"]}==spec["restored_accepted_inputs"]
    recheck(history)
    copy_exact(out/"prior/seed/positive.jsonl",old_out/"seed/positive.jsonl")
    checked,seed=c.seed_check(cs,old_out)
    assert checked==history and seed["positive_seed"]==meta(out/"prior/seed/positive.jsonl")
    assert seed["original_records"]==45685
    return history

def prepare(spec,out):
    assert not (out/"preparation.json").exists() and not (out/"prior").exists()
    c,cs=cross(spec)
    c.prepare(cs,out/"prior")
    history=accepted_cross(spec,c,cs,out)
    prior=c.prepared(cs,out/"prior")
    fixed=inputs(spec)
    preparation={"format":"MAIN60-LITERAL4-PREPARATION-V1","candidate_only":True,
        "complete_source":False,"inputs":fixed,"cross_prepared_inputs":prior,
        "accepted_cross_inputs":history,"frozen_prepare_reused":True,
        "historical_selector_or_retained_arrays_loaded":False,
        "source_or_opening_completion_claim":False}
    exact(out/"preparation.json",encoded(preparation))
    base_pins=merge(fixed,prior,history,
        {str((out/"preparation.json").relative_to(ROOT)):meta(out/"preparation.json")})
    r=sys.modules["common"]
    assert Path(r.__file__).resolve()==out/"prior/runtime/common.py"
    pieces=[out/"prior/seed/positive.jsonl",safe(spec["cross"]["positive"])]
    target=out/"seed/positive.jsonl";target.parent.mkdir()
    count=0;total=0;h=hashlib.sha256();seen=set();records=[];tip="0"*64
    with target.open("xb") as output:
        for number,path in enumerate(pieces):
            before=count
            with path.open("rb") as source:
                for line in source:
                    row=c.bridge(cs).original(line,r);key=r.encoded(row)
                    assert key not in seen;seen.add(key)
                    if number:
                        z=read(line)
                        assert z["format"]=="MAIN33-TO-MAIN60-POSITIVE-V1"
                        assert z["sequence"]==count-before and z["previous_sha256"]==tip
                        assert z["lease_sha256"]==meta(safe(spec["cross"]["lease"]))["sha256"]
                        tip=hashlib.sha256(line).hexdigest()
                    assert output.write(line)==len(line)
                    h.update(line);count+=1;total+=len(line)
            records.append({"path":str(path.relative_to(ROOT)),"pin":meta(path),"records":count-before})
        output.flush();os.fsync(output.fileno())
    assert [p["records"] for p in records]==[45685,4]
    assert count==45689 and total==18245859
    assert meta(target)=={"bytes":total,"sha256":h.hexdigest()}
    seen.clear()
    exact(out/"seed.json",encoded({"format":"MAIN60-LITERAL4-SEED-V1","candidate_only":True,
        "complete_source":False,"inputs":base_pins,"original_records":count,
        "duplicate_originals":0,"positive_seed":meta(target),"pieces":records,
        "ordered_original_concatenation":True,"saved_selector_used":False,
        "old_worker_lease_reused":False,"native_game_queries":0}))
    pins=prepared(spec,out)
    recheck(pins);loaded(pins)
    print(encoded({"phase":"prepare","original_records":count,"bytes":total,
        "inputs":len(pins),"native_game_queries":0}).decode(),end="",flush=True)

def prepared(spec,out):
    c,cs=cross(spec)
    preparation=read((out/"preparation.json").read_bytes())
    assert preparation["format"]=="MAIN60-LITERAL4-PREPARATION-V1"
    assert preparation["inputs"]==inputs(spec)
    assert preparation["cross_prepared_inputs"]==c.prepared(cs,out/"prior")
    old=read(safe(spec["cross"]["report"]).read_bytes())
    assert preparation["accepted_cross_inputs"]==old["inputs"]
    assert preparation["frozen_prepare_reused"] is True
    assert preparation["historical_selector_or_retained_arrays_loaded"] is False
    pins=merge(preparation["inputs"],preparation["cross_prepared_inputs"],
        preparation["accepted_cross_inputs"],
        {str((out/"preparation.json").relative_to(ROOT)):meta(out/"preparation.json")})
    seed=read((out/"seed.json").read_bytes())
    assert seed["format"]=="MAIN60-LITERAL4-SEED-V1" and seed["inputs"]==pins
    assert seed["original_records"]==45689 and seed["duplicate_originals"]==0
    assert seed["positive_seed"]==meta(out/"seed/positive.jsonl")
    assert seed["positive_seed"]["bytes"]==18245859
    assert seed["ordered_original_concatenation"] is True and seed["saved_selector_used"] is False
    assert seed["old_worker_lease_reused"] is False and seed["native_game_queries"]==0
    assert len(seed["pieces"])==2 and [z["records"] for z in seed["pieces"]]==[45685,4]
    assert [z["path"] for z in seed["pieces"]]==[
        str((out/"prior/seed/positive.jsonl").relative_to(ROOT)),spec["cross"]["positive"]]
    assert all(z["pin"]==meta(safe(z["path"])) for z in seed["pieces"])
    pins=merge(pins,{str((out/"seed.json").relative_to(ROOT)):meta(out/"seed.json"),
        str((out/"seed/positive.jsonl").relative_to(ROOT)):meta(out/"seed/positive.jsonl")})
    recheck(pins);return pins

def runtime(spec,out):
    pins=prepared(spec,out);c,cs=cross(spec)
    current,r,m,stream=c.runtime(cs,out/"prior")
    assert all(pins.get(n)==p for n,p in current.items())
    return pins,r,m,stream,c,cs

def completed(spec,out):
    pins=prepared(spec,out);receipt=read((out/"verified.json").read_bytes())
    assert receipt["format"]=="MAIN60-LITERAL4-PROPAGATION-CHECK-V1"
    assert receipt["candidate_only"] is True and receipt["complete_source"] is False
    assert receipt["measurement_validated"] is True and receipt["proof_inputs"]==pins
    assert receipt["full_domain_selector_and_retained_equality"] is True
    assert receipt["baseline_covered"]==7153168 and receipt["new_actual_originals"]==4
    assert receipt["input_originals"]==45693 and receipt["native_game_queries"]==0
    assert receipt["source_or_opening_completion_claim"] is False
    for phase,label in (("measure","measurement"),("check","verification")):
        folder=out/phase;report=read((folder/"report.json").read_bytes())
        assert receipt[label]==meta(folder/"report.json")
        assert report["inputs"]==pins and report["measurement_complete"] is True
        assert report["runtime_restored"] is True and report["error"] is None
        status=read((folder/"status.json").read_bytes())
        assert status["measurement_complete"] is True and status["error"] is None
        assert status["runtime_restored"] is True and status["native_game_queries"]==0
        manifest=read((folder/"manifest.json").read_bytes())
        assert manifest["files"]=={**report["result"]["files"],"report.json":meta(folder/"report.json")}
        for name,pin in manifest["files"].items():assert meta(folder/name)==pin,name
    assert receipt["original_journal"]==meta(out/"work/originals.jsonl")
    return receipt

def export(spec,out):
    recheck(inputs(spec));files={};diagnostics={};current=None
    def add(name,raw):
        rel=Path(name);assert str(rel)==name and not rel.is_absolute() and ".." not in rel.parts
        assert len(raw)<=4<<20
        files[name]={"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest(),
            "encoding":"base64","content":base64.b64encode(raw).decode()}
    names=["preparation.json","seed.json","run_result.json","work/inputs.json",
        "work/originals.jsonl","verified.json","prior/preparation.json",
        "prior/seed.json","prior/historical100/bootstrap.json","prior/catalog_authentication.json"]
    names += [phase+"/"+name for phase in ("measure","check")
              for name in ("report.json","status.json","manifest.json","remaining.json")]
    for name in names:
        path=out/name
        if path.is_file():add(name,path.read_bytes())
    if (out/"verified.json").exists():
        try:
            result=read((out/"run_result.json").read_bytes())
            assert result["fresh_verification_passed"] is True and result["error"] is None
            receipt=completed(spec,out)
            current={k:receipt[k] for k in ("baseline_covered","covered","new_candidate_positions",
                "input_originals","retained_originals","remaining_required","remaining_by_flag")}
        except (AssertionError,KeyError,ValueError,OSError) as exc:
            diagnostics["completion_error"]=type(exc).__name__+": "+str(exc)
    for path in sorted(out.glob("*.log")):
        with path.open("rb") as stream:
            stream.seek(max(0,path.stat().st_size-65536));tail=stream.read()
        add("logs/"+path.name+".tail",tail)
        diagnostics[path.name]={"full":meta(path),"tail_bytes":len(tail)}
    path=out/"work/originals.jsonl"
    if path.exists():
        raw=path.read_bytes();end=raw.rfind(b"\n")+1
        diagnostics["originals.jsonl"]={"full":meta(path),"complete_lines":raw[:end].count(b"\n"),
            "torn_final_bytes":len(raw)-end}
    body={"format":"MAIN60-LITERAL4-EXPORT-V1","candidate_only":True,"complete_source":False,
        "source_run":os.environ.get("GITHUB_RUN_ID"),"source_attempt":os.environ.get("GITHUB_RUN_ATTEMPT"),
        "source_head":os.environ.get("GITHUB_SHA"),"output":str(out.relative_to(ROOT)),
        "inputs":inputs(spec),"files":files,"diagnostics":diagnostics,
        "fresh_propagation":current,"native_game_queries":0,
        "all_partial_new_original_bytes_included":True,"large_binary_outputs_in_artifact":True,
        "source_or_opening_completion_claim":False}
    raw=encoded(body);assert len(raw)<=16<<20
    packed=gzip.compress(raw,compresslevel=9,mtime=0);assert len(packed)<=4<<20
    text=base64.b64encode(packed).decode()
    header={"format":"MAIN60-LITERAL4-LOG-V1","candidate_only":True,"complete_source":False,
        "json":meta_bytes(raw),"gzip":meta_bytes(packed),"members":len(files),
        "chunks":(len(text)+4095)//4096}
    folder=out/"exports"/header["gzip"]["sha256"];folder.mkdir(parents=True,exist_ok=True)
    for name,data in (("bundle.json.gz",packed),("header.json",encoded(header))):
        exact_or_equal(folder/name,data)
    print("MAIN60_LITERAL4_BEGIN "+encoded(header).decode().strip(),flush=True)
    for i in range(0,len(text),4096):print("MAIN60_LITERAL4_CHUNK "+str(i//4096)+" "+text[i:i+4096],flush=True)
    print("MAIN60_LITERAL4_END "+header["gzip"]["sha256"],flush=True)
    exact_or_equal(folder/"log_complete.json",encoded(header))

def run(spec,out,expected):
    c,cs=cross(spec);old=c.bridge(cs);helper=old.lifecycle(cs)
    started=time.monotonic();error=None;passed=False;phases=[]
    try:
        for mode in ("prepare","measure","verify"):
            assert time.monotonic()-started<spec["limits"]["maximum_runtime_seconds"]-900
            old.bounded(cs,out,mode,[sys.executable,"-B","-u",__file__,mode,
                "--authority-sha256",expected,"--output",out],900)
            recheck(inputs(spec));phases.append(mode)
        completed(spec,out);passed=True
    except BaseException as exc:
        error=type(exc).__name__+": "+str(exc)
        raise
    finally:
        cleaning=helper._CLEANING;helper._CLEANING=True
        try:
            atomic(out/"run_result.json",{"format":"MAIN60-LITERAL4-RUN-V1","candidate_only":True,
                "complete_source":False,"phases_passed":phases,"fresh_verification_passed":passed,
                "error":error,"seconds":time.monotonic()-started,"native_game_queries":0,
                "source_or_opening_completion_claim":False})
            with old.writer_lock(out):export(spec,out)
        finally:helper._CLEANING=cleaning

def main():
    p=argparse.ArgumentParser()
    p.add_argument("mode",choices=("run","prepare","measure","verify","export","termination-preflight"))
    p.add_argument("--authority-sha256",required=True)
    p.add_argument("--output",type=Path,required=True)
    a=p.parse_args();sys.dont_write_bytecode=True
    spec=authenticate(a.authority_sha256);out=a.output.resolve()
    assert out.is_relative_to(HERE/"runs") and out!=HERE/"runs"
    out.parent.mkdir(parents=True,exist_ok=True)
    c,cs=cross(spec);old=c.bridge(cs);helper=old.lifecycle(cs)
    if a.mode=="termination-preflight":helper.termination_preflight();return
    if a.mode=="run":
        assert not out.exists();out.mkdir();(out/"work").mkdir()
    else:assert out.is_dir()
    handlers={s:signal.getsignal(s) for s in (signal.SIGTERM,signal.SIGINT)}
    for s in handlers:signal.signal(s,helper.request_stop)
    lock=Path(str(out)+(".child.lock" if a.mode in ("prepare","measure","verify") else ".driver.lock")).open("a")
    fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    try:
        if a.mode=="run":run(spec,out,a.authority_sha256)
        elif a.mode=="export":
            helper._CLEANING=True
            with old.writer_lock(out):export(spec,out)
        else:
            with old.writer_lock(out):
                if a.mode=="prepare":prepare(spec,out)
                else:
                    core=load(HERE/"replay.py","main60_literal4_replay")
                    core.run(spec,out,sys.modules[__name__],verify=a.mode=="verify")
    finally:
        fcntl.flock(lock,fcntl.LOCK_UN);lock.close()
        for s,h in handlers.items():signal.signal(s,h)
        helper._CLEANING=False
    if helper._STOP_REQUEST is not None:raise helper.Termination("Stopped after cleanup/export")

if __name__=="__main__":main()
