"""Diagnostic-only peak/current RSS trace of the failed EightH5 aggregate."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import gc
import hashlib
import importlib
import json
import os
from pathlib import Path
import resource
import sys
import time

ROOT=Path.cwd().resolve()
TAG="H5_EIGHT20_MEMORY_DIAGNOSTIC"
MAX_EVENTS=2400
MAX_PRINTED=2*1024*1024
started=time.monotonic()
events=[]
printed=0
dropped=0
last_load_peak=0
stage="preflight"
tracking=False
SOURCE=None

def encoded(value):
    return json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)

def emit(kind,value):
    global printed
    raw=TAG+"_"+kind+" "+encoded(value)
    size=len(raw.encode())+1
    assert printed+size<=MAX_PRINTED,"Diagnostic output bound"
    print(raw,flush=True)
    printed+=size

def memory():
    peak=int(resource.getrusage(resource.RUSAGE_SELF).ru_maxrss)
    fields=Path("/proc/self/statm").read_text().split()
    resident=int(fields[1])*int(os.sysconf("SC_PAGE_SIZE"))//1024
    return peak,resident

def checkpoint(label,extra=None):
    global dropped
    if len(events)>=MAX_EVENTS:
        dropped+=1
        return
    peak,resident=memory()
    row={"number":len(events),"stage":stage,"label":label,
         "elapsed_ms":int((time.monotonic()-started)*1000),
         "peak_rss_kib":peak,"current_rss_kib":resident}
    if extra:
        row.update(extra)
    if printed+len((TAG+"_CHECKPOINT "+encoded(row)).encode())+1>MAX_PRINTED-32768:
        dropped+=1
        return
    events.append(row)
    emit("CHECKPOINT",row)

def safe(path):
    value=ROOT/path
    assert not value.is_symlink() and value.resolve()==value
    assert value.is_relative_to(ROOT)
    return value

def authenticate(pins):
    total=0
    for pin in pins:
        path=safe(pin["path"])
        assert path.is_file() and path.stat().st_size==pin["bytes"],pin["path"]
        h=hashlib.sha256()
        with path.open("rb") as stream:
            while True:
                block=stream.read(1<<20)
                if not block:
                    break
                h.update(block)
        assert h.hexdigest()==pin["sha256"],pin["path"]
        total+=pin["bytes"]
    return total

def profile(frame,event,arg):
    global last_load_peak
    if event not in ("call","return"):
        return
    name=frame.f_code.co_name
    if name not in ("_open","_bound_provider","_bound_child","release_closed_family",
                    "aggregate","dependency","load"):
        return
    filename=frame.f_code.co_filename
    if not filename.startswith(str(ROOT)+os.sep):
        return
    detail={"event":event,"function":name,"file":filename[len(str(ROOT))+1:]}
    if name in ("dependency","load") and event!="return":
        return
    if name=="load":
        path=frame.f_locals.get("path")
        if not isinstance(path,Path):
            return
        try:
            size=path.stat().st_size
        except OSError:
            return
        peak=resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
        if size<1048576 and peak-last_load_peak<8192:
            return
        last_load_peak=peak
        detail.update(path=str(path.relative_to(ROOT)),file_bytes=size)
        if isinstance(arg,(dict,list)):
            detail["result_top_level_items"]=len(arg)
    role=frame.f_locals.get("role")
    if isinstance(role,str) and len(role)<80:
        detail["role"]=role
    owner=frame.f_locals.get("self",frame.f_locals.get("parent"))
    if owner is not None:
        state=getattr(owner,"__dict__",None)
        if isinstance(state,dict):
            detail["owner_class"]=type(owner).__name__
            detail["owner_maps"]={k:len(state[k]) for k in (
                "_children","_entries","_index","_dependencies","_child_receipts",
                "_boundaries","_pins","_apis","_public_apis")
                if isinstance(state.get(k),(dict,list,tuple))}
            detail["closed"]=bool(state.get("_closed",False))
    checkpoint("python_"+event,detail)

def main():
    global stage,SOURCE
    parser=argparse.ArgumentParser()
    parser.add_argument("--manifest",required=True)
    parser.add_argument("--manifest-sha256",required=True)
    args=parser.parse_args()
    manifest_path=safe(args.manifest)
    raw=manifest_path.read_bytes()
    assert hashlib.sha256(raw).hexdigest()==args.manifest_sha256
    data=json.loads(raw)
    assert data["format"]=="H5-EIGHT20-MEMORY-DIAGNOSTIC-INPUTS-V1"
    assert data["diagnostic_only"] is True and data["source_admission"] is False
    assert data["source_status_unchanged"]=="FAILED_DIAGNOSTICS_ONLY"
    assert len(data["archived_output_files"])==54
    assert len(data["source_production_files"])==20
    source=safe(data["source_prefix"])
    out=safe(data["source_output"])
    assert out.parent==source/"runs" and out.is_dir()
    generated=[out/"verified.json",out/"performance.json",
               out/"default_contract.json",source/"complete.json"]
    assert all(not path.exists() for path in generated),"No completion file may preexist"
    before=authenticate(data["source_production_files"]+data["archived_output_files"])
    original=json.loads((out/"driver_report.json").read_bytes())
    assert original["failed"] is True and original["complete_source"] is False
    assert original["phases"][-1]["name"]=="aggregate"
    assert original["phases"][-1]["returncode"]==1
    emit("PREFLIGHT",{"diagnostic_only":True,"source_admission":False,
         "authenticated_files":74,"authenticated_bytes":before,
         "archive":data["archive"],"original_status":"FAILED",
         "source_assertions_unchanged":True,"source_cap_kib":245760})
    checkpoint("before_import")
    sys.path.insert(0,str(source))
    target=importlib.import_module("verify")
    assert Path(target.__file__).resolve()==source/"verify.py"
    SOURCE=target.source
    assert Path(SOURCE.__file__).resolve()==source/"source.py"
    checkpoint("after_import")
    saved_profile=sys.getprofile()
    sys.argv=[str(source/"verify.py"),"--authority-sha256",
              data["source_authority_sha256"],"--output",str(out),
              "--phase","aggregate"]
    outcome="not_started"
    exception=None
    stage="unchanged_aggregate"
    try:
        sys.setprofile(profile)
        checkpoint("before_source_main")
        target.main()
        outcome="aggregate_returned_without_exception"
    except BaseException as error:
        outcome="aggregate_exception"
        exception={"type":type(error).__name__,"message":str(error)[:768]}
        checkpoint("caught_source_exception",exception)
    finally:
        sys.setprofile(saved_profile)
        stage="cleanup"
        checkpoint("after_source_main")
        generated_pins=[]
        for path in generated:
            if path.exists():
                raw=path.read_bytes()
                generated_pins.append({"name":str(path.relative_to(ROOT)),
                    "bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()})
                path.unlink()
        assert all(not path.exists() for path in generated)
        after=authenticate(data["source_production_files"]+data["archived_output_files"])
        assert before==after
        gc.collect()
        checkpoint("after_gc_and_temporary_output_removal")
        peak,resident=memory()
        summary={"format":"H5-EIGHT20-MEMORY-DIAGNOSTIC-RESULT-V1",
            "diagnostic_only":True,"source_admission":False,
            "source_status_unchanged":"FAILED_DIAGNOSTICS_ONLY",
            "outcome":outcome,"exception":exception,"events":len(events),
            "events_dropped":dropped,"peak_rss_kib":peak,
            "current_rss_kib":resident,"source_cap_kib":245760,
            "source_cap_unchanged":True,"policy_methods_unchanged":True,
            "all74_input_files_unchanged":True,
            "temporary_completion_files_removed":generated_pins,
            "completed_outputs_exported":False,"original_endpoint_reads":0,
            "event_stream_sha256":hashlib.sha256(
                ("".join(encoded(e)+"\n" for e in events)).encode()).hexdigest()}
        emit("RESULT",summary)

if __name__=="__main__":
    main()
