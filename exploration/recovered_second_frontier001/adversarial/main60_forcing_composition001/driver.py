"""Bounded24-process exhaustive replay of the fixed2963 forcing family."""
if not __debug__:raise RuntimeError("Assertions required")
from contextlib import contextmanager
import argparse
import base64
import fcntl
import gzip
import hashlib
import os
from pathlib import Path
import signal
import subprocess
import sys
import time
import traceback
import common as b

HERE=b.HERE
ROOT=b.ROOT
encoded=b.encoded
_STOP_REQUEST = None
_LAUNCHING = False
_CLEANING = False

class Termination(BaseException):
    pass

def request_stop(signum, frame):
    global _STOP_REQUEST
    _STOP_REQUEST = signum
    # Popen must finish returning its handle before cleanup can reap the child.
    # Final exports run only after all managed children have been stopped.
    if not _LAUNCHING and not _CLEANING:
        raise Termination("Termination signal " + str(signum))


def emit(tag,value):
    print(tag+" "+encoded(value).decode().rstrip("\n"),flush=True)

def raw_meta(raw):
    return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}

def read_json(raw):
    def pairs(items):
        out=dict(items)
        assert len(out)==len(items),"Duplicate JSON keys"
        return out
    def bad(value):raise ValueError(value)
    return b.read(raw)

def stop(proc):
    # The group can outlive its leader; stop descendants before exporting.
    try:os.killpg(proc.pid,signal.SIGKILL)
    except ProcessLookupError:pass
    try:proc.wait(timeout=20)
    except subprocess.TimeoutExpired:pass
@contextmanager
def managed_process(argv, **kwargs):
    global _LAUNCHING, _CLEANING
    assert not _LAUNCHING
    proc = None
    try:
        _LAUNCHING = True
        try:
            kwargs["start_new_session"] = True
            proc = subprocess.Popen(argv, **kwargs)
        finally:
            _LAUNCHING = False
        if _STOP_REQUEST is not None:
            raise Termination("Deferred termination signal " + str(_STOP_REQUEST))
        yield proc
    finally:
        previous_cleanup = _CLEANING
        _CLEANING = True
        try:
            if proc is not None:
                stop(proc)
        finally:
            _CLEANING = previous_cleanup
        if _STOP_REQUEST is not None and not previous_cleanup:
            raise Termination("Termination signal " + str(_STOP_REQUEST))

def termination_preflight():
    """Isolated real-signal regression; no candidate files or source premises."""
    global _STOP_REQUEST, _CLEANING, _LAUNCHING
    assert _STOP_REQUEST is None and not _CLEANING and not _LAUNCHING
    handlers = {s: signal.getsignal(s) for s in (signal.SIGTERM, signal.SIGINT)}
    real_popen = subprocess.Popen
    passed = []
    try:
        for sig in handlers:
            signal.signal(sig, request_stop)
        for phase in ("registration", "wait"):
            spawned = []
            def interrupted_popen(*args, **kwargs):
                proc = real_popen(*args, **kwargs)
                spawned.append(proc)
                if phase == "registration":
                    os.kill(os.getpid(), signal.SIGTERM)
                return proc
            subprocess.Popen = interrupted_popen
            try:
                with managed_process(
                    [sys.executable, "-c", "import time; time.sleep(30)"],
                    stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL
                ) as proc:
                    assert phase == "wait", "Deferred signal was not raised"
                    os.kill(os.getpid(), signal.SIGTERM)
                    raise AssertionError("Signal did not interrupt wait")
            except Termination:
                assert _STOP_REQUEST == signal.SIGTERM
            finally:
                subprocess.Popen = real_popen
            assert len(spawned) == 1 and spawned[0].poll() is not None
            assert not _LAUNCHING
            passed.append(phase)
            _STOP_REQUEST = None
    finally:
        subprocess.Popen = real_popen
        for sig, handler in handlers.items():
            signal.signal(sig, handler)
        _STOP_REQUEST = None
        _LAUNCHING = False
        _CLEANING = False
    emit("MAIN60_FORCING_COMPOSITION_TERMINATION_PREFLIGHT",
         {"candidate_only": True, "complete_source": False,
          "real_SIGTERM_cases": passed, "all_children_reaped": True})

def immutable(path,raw):
    path=Path(path)
    assert path.resolve().is_relative_to(HERE/"runs") and not path.is_symlink()
    path.parent.mkdir(parents=True,exist_ok=True)
    if path.exists():assert path.read_bytes()==raw;return
    temp=path.with_name(path.name+".pending");assert not temp.is_symlink()
    with temp.open("wb") as stream:
        assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
    os.replace(temp,path)

def export(spec,out):
    assert out.is_dir();pins=b.inputs(spec);b.recheck(pins)
    lock=(out/"writer.lock").open("a");fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    try:
        fixed={"bootstrap.json","artifact_api.json","composition.json","grafts.json","source_index.json",
               "verified.json","performance.json","driver_report.json","failure.txt","termination_preflight.json"}
        files={};total=0;original_sources={}
        for path in sorted(out.rglob("*")):
            relative=path.relative_to(out)
            if relative.parts[0] in ("artifact","exports","source"):continue
            assert not path.is_symlink(),path
            if path.is_dir() or path.name=="writer.lock":continue
            if relative.parts[0]=="batches":
                assert len(relative.parts)==3 and relative.parts[1] in {"batch-"+str(k).zfill(2) for k in range(24)}
                assert path.name in ("source.json","verified.json","verification_performance.json") or path.name.endswith((".pending",".next"))
            else:
                assert len(relative.parts)==1 and (path.name in fixed or path.suffix==".log" or path.name.endswith((".pending",".next")))
            raw=path.read_bytes();total+=len(raw);assert len(raw)<=16<<20 and total<=64<<20
            files[relative.as_posix()]={**raw_meta(raw),"encoding":"base64","content":base64.b64encode(raw).decode()}
            b.rss()
        checked=[];family_complete=False;candidate_complete=False;prepared=False;validation_error=None
        try:
            pins=b.prepared_inputs(spec,out)
            boot=b.load(out/"bootstrap.json")
            for name,pin in boot["source_files"].items():
                assert b.meta(out/name)==pin;original_sources[name]=pin
                pins[str((out/name).relative_to(ROOT))]=pin
            assert len(original_sources)==48
            prepared=True
            if (out/"composition.json").is_file():
                composition=b.load(out/"composition.json")
                assert composition["complete_candidate"] is True and composition["expected"]==b.EXPECTED
                for record in composition["batches"]:
                    assert b.meta(b.batch_path(out,record["batch"],"source.json"))==record["source"]
                assert len(composition["batches"])==24
                candidate_complete=True
            plan=b.load(b.safe(spec["plan"]));all_indices=[t["index"] for t in plan["targets"]]
            for batch in range(24):
                path=b.batch_path(out,batch,"verified.json")
                if not path.is_file():continue
                receipt=b.load(path)
                assert receipt["format"]=="MAIN60-FORCING-COMPOSITION-BATCH-COLD-V1"
                assert receipt["complete_exact_subset"] is True and receipt["batch"]==batch
                assert receipt["complete_indices"]==all_indices[128*batch:128*(batch+1)] and receipt["unknown_indices"]==[]
                assert receipt["proof_inputs"]==b.prepared_inputs(spec,out,batch)
                assert receipt["actual_terminal_occurrences"]==receipt["actual_callbacks"]==111*len(receipt["complete_indices"])
                b.recheck(receipt["proof_inputs"]);checked.extend(receipt["complete_indices"])
            if (out/"verified.json").is_file():
                receipt=b.load(out/"verified.json")
                assert receipt["format"]=="MAIN60-FORCING-COMPOSITION-COLD-FAMILY-V1"
                assert receipt["complete_exact_subset"] is True and receipt["complete_forcing_family"] is True
                assert receipt["root_count"]==2963 and receipt["root_indices"]==checked==all_indices
                assert receipt["actual_callbacks"]==receipt["actual_terminal_occurrences"]==328893
                assert receipt["unknown_indices"]==[] and receipt["whole_main60_complete"] is False
                assert receipt["old_receipts_expanded"] is False and receipt["native_queries"]==0
                b.recheck(receipt["proof_inputs"]);family_complete=True
            b.recheck(pins)
        except Exception as error:
            validation_error=type(error).__name__+": "+str(error)
            checked=[];family_complete=False;candidate_complete=False
        value={"format":"MAIN60-FORCING-COMPOSITION-EXPORT-V1","validation_only":True,"whole_main60_complete":False,
               "source_run":os.environ.get("GITHUB_RUN_ID"),"source_attempt":os.environ.get("GITHUB_RUN_ATTEMPT"),
               "source_head":os.environ.get("GITHUB_SHA"),"source_fanout_run":49033182951,"repair_run":49045232128,
               "output":str(out.relative_to(ROOT)),"authority":b.meta(HERE/"authority.json"),
               "inputs":dict(sorted(pins.items())),"prepared_inputs_valid":prepared,
               "validation_error":validation_error,"candidate_family_complete":candidate_complete,
               "complete_forcing_family":family_complete,"cold_checked_indices":checked,
               "files":files,"all_available_composed_policies_included":True,
               "original_source_files_artifact_only":original_sources,"original_source_zip_artifact_only":True,
               "native_queries":0}
        raw=encoded(value);packed=gzip.compress(raw,compresslevel=9,mtime=0);b.rss()
        assert len(raw)<=96<<20 and len(packed)<=12<<20
        header={"format":"MAIN60-FORCING-COMPOSITION-LOG-V1","gzip":raw_meta(packed),"json":raw_meta(raw),
                "members":len(files),"complete_forcing_family":family_complete,"cold_checked_roots":len(checked),
                "validation_error":validation_error,"whole_main60_complete":False,"native_queries":0}
        folder=out/"exports";folder.mkdir(exist_ok=True)
        immutable(folder/"bundle.json.gz",packed);immutable(folder/"manifest.json",encoded(header))
        text=base64.b64encode(packed).decode();chunks=(len(text)+4095)//4096
        print("MAIN60_FORCING_COMPOSITION_BUNDLE_BEGIN "+encoded({**header,"chunks":chunks}).decode().strip(),flush=True)
        for i in range(chunks):print("MAIN60_FORCING_COMPOSITION_BUNDLE_CHUNK "+str(i)+" "+text[4096*i:4096*(i+1)],flush=True)
        print("MAIN60_FORCING_COMPOSITION_BUNDLE_END "+header["gzip"]["sha256"],flush=True)
        immutable(folder/"log_complete.json",encoded(header))
    finally:fcntl.flock(lock,fcntl.LOCK_UN);lock.close()

def phase(name,argv,seconds,out,deadline,observation):
    remaining=deadline-time.monotonic()
    assert remaining>0,"Whole composition budget exhausted"
    limit=min(seconds,remaining)
    path=out/(name+".log");assert not path.exists()
    started=time.monotonic()
    record={"name":name,"argv":list(map(str,argv)),"limit_seconds":limit}
    observation["phases"].append(record)
    try:
        with path.open("wb") as log:
            with managed_process(list(map(str,argv)),cwd=ROOT,stdout=log,stderr=subprocess.STDOUT) as proc:
                code=proc.wait(timeout=limit)
                record["returncode"]=code
                if code:raise subprocess.CalledProcessError(code,argv)
        emit("MAIN60_FORCING_COMPOSITION_PHASE",{"name":name,"returncode":code,"seconds":time.monotonic()-started})
    except BaseException:
        record["failed"]=True
        if path.exists():
            raw=path.read_bytes()[-65536:]
            print("MAIN60_FORCING_COMPOSITION_PHASE_LOG "+name+"\n"+raw.decode("utf-8","replace"),flush=True)
        raise
    finally:
        record["seconds"]=time.monotonic()-started
        if path.exists():record["log"]=b.meta(path)

def run(spec,out):
    assert not out.exists();out.parent.mkdir(parents=True,exist_ok=True)
    termination_preflight()
    observation={"format":"MAIN60-FORCING-COMPOSITION-DRIVER-V1","validation_only":True,
                 "whole_main60_complete":False,"phases":[],"native_queries":0}
    handlers={sig:signal.getsignal(sig) for sig in (signal.SIGTERM,signal.SIGINT)}
    for sig in handlers:signal.signal(sig,request_stop)
    started=time.monotonic();deadline=started+6000;failed=False
    try:
        prelog=out.with_name(out.name+".restore.log");assert not prelog.exists()
        argv=[sys.executable,"-B","-u",str(HERE/"restore.py"),"--authority-sha256",
              b.meta(HERE/"authority.json")["sha256"],"--output",str(out)]
        record={"name":"restore","argv":argv,"limit_seconds":600};observation["phases"].append(record)
        try:
            with prelog.open("wb") as log:
                with managed_process(argv,cwd=ROOT,stdout=log,stderr=subprocess.STDOUT) as proc:
                    code=proc.wait(timeout=600);record["returncode"]=code
                    if code:raise subprocess.CalledProcessError(code,argv)
        finally:
            out.mkdir(parents=True,exist_ok=True)
            if prelog.exists():os.replace(prelog,out/"restore.log");record["log"]=b.meta(out/"restore.log")
        immutable(out/"termination_preflight.json",encoded({"registration":True,"wait":True,
                    "all_children_reaped":True,"source_or_search_executed":False}))
        args=["--authority-sha256",b.meta(HERE/"authority.json")["sha256"],"--output",str(out)]
        phase("compose",[sys.executable,"-B","-u",str(HERE/"compose.py"),*args],600,out,deadline,observation)
        for batch in range(24):
            phase("cold"+str(batch).zfill(2),
                  [sys.executable,"-B","-u",str(HERE/"verify.py"),*args,"--batch",str(batch),"--seconds","1800"],
                  1800,out,deadline,observation)
        phase("aggregate",[sys.executable,"-B","-u",str(HERE/"aggregate.py"),*args],600,out,deadline,observation)
        receipt=b.load(out/"verified.json");assert receipt["complete_forcing_family"] is True
        assert receipt["root_count"]==2963 and receipt["actual_terminal_occurrences"]==328893
        b.recheck(receipt["proof_inputs"]);observation["complete_forcing_family"]=True
    except BaseException:
        failed=True;out.mkdir(parents=True,exist_ok=True)
        immutable(out/"failure.txt",traceback.format_exc().encode());raise
    finally:
        for sig,handler in handlers.items():signal.signal(sig,handler)
        observation.update(failed=failed,seconds=time.monotonic()-started,
                           all_managed_children_stopped_before_export=True)
        out.mkdir(parents=True,exist_ok=True)
        with b.protected():
            immutable(out/"driver_report.json",encoded(observation))
            export(spec,out)

def main():
    p=argparse.ArgumentParser();p.add_argument("mode",choices=("authenticate","run","export"))
    p.add_argument("--authority-sha256",required=True);p.add_argument("--output",type=Path,required=True)
    a=p.parse_args();spec=b.authenticate(a.authority_sha256);out=a.output.resolve()
    assert out==a.output.absolute() and out.is_relative_to(HERE/"runs") and out!=HERE/"runs"
    if a.mode=="authenticate":
        assert not out.exists();print("Exact24-batch source and accepted96 repair authenticated.",flush=True)
    elif a.mode=="run":run(spec,out)
    elif not (out/"exports/log_complete.json").exists():export(spec,out)

if __name__=="__main__":main()
