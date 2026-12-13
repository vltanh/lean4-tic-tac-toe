"""Authenticate, restore, stop and export the exact all-batch H8 residual repair."""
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
import boundary as b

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
    emit("MAIN60_ALL_RESIDUAL_H8_TERMINATION_PREFLIGHT",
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
    assert out.is_dir()
    pins=b.inputs(spec);b.recheck(pins)
    lock=(out/"writer.lock").open("a")
    fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    try:
        fixed={"seed.json","targets.json","bootstrap.json","artifact_api.json","preflight.json",
               "inputs.json","candidate.json","missing.json","report.json","positive.jsonl",
               "attempts.jsonl","results.jsonl","verified.json","verification_performance.json",
               "driver_report.json","failure.txt","termination_preflight.json"}
        names=[]
        for path in sorted(out.rglob("*")):
            relative=path.relative_to(out)
            if relative.parts[0] in ("artifact","exports"):continue
            assert not path.is_symlink(),path
            if path.is_dir():continue
            if relative.as_posix()=="writer.lock":continue
            if relative.parts[0]=="source":
                assert len(relative.parts)==3 and relative.parts[1].startswith("batch-")
                assert relative.parts[2] in ("candidate.json","targets.json")
            else:
                assert len(relative.parts)==1
                assert path.name in fixed or path.suffix==".log" or ".torn." in path.name or path.name.endswith((".next",".pending"))
            assert path.is_file();names.append(relative.as_posix())
        files={};total=0
        for name in names:
            raw=(out/name).read_bytes();total+=len(raw)
            assert len(raw)<=16<<20 and total<=32<<20
            files[name]={**raw_meta(raw),"encoding":"base64","content":base64.b64encode(raw).decode()}
        verified=[];candidate_complete=False;validation_error=None;prepared=False
        try:
            if (out/"bootstrap.json").is_file():
                pins=b.inputs(spec,out);b.recheck(pins)
                seed,groups,known=b.seed(spec,out);prepared=True
            else:raise AssertionError("Bootstrap incomplete")
            if (out/"candidate.json").is_file():
                candidate=b.load(out/"candidate.json")
                b.retained(seed,candidate);candidate_complete=candidate["complete_candidate"]
            if (out/"verified.json").is_file():
                receipt=b.load(out/"verified.json")
                assert receipt["format"]=="MAIN60-ALL-RESIDUAL-H8-COLD-SUBSET-V1"
                assert receipt["complete_exact_subset"] is True and receipt["whole_main60_complete"] is False
                assert receipt["selected_parent_count"]==receipt["preserved_seed_parent_count"]==96
                assert receipt["old_receipts_expanded"] is False
                assert receipt["complete_indices"]==sorted(set(receipt["complete_indices"]))
                assert set(receipt["complete_indices"])<=set(b.REPAIR_PARENTS)
                assert receipt["root_count"]==receipt["new_completed_roots"]==len(receipt["complete_indices"])>0
                assert receipt["actual_callbacks"]==receipt["actual_terminal_occurrences"]==111*receipt["root_count"]
                assert receipt["proof_inputs"][str((out/"candidate.json").relative_to(ROOT))]==b.meta(out/"candidate.json")
                b.recheck(receipt["proof_inputs"]);verified=receipt["complete_indices"]
        except Exception as error:
            validation_error=type(error).__name__+": "+str(error)
            verified=[];candidate_complete=False
        value={"format":"MAIN60-ALL-RESIDUAL-H8-EXPORT-V1","candidate_only":True,"complete_source":False,
               "source_run":os.environ.get("GITHUB_RUN_ID"),"source_attempt":os.environ.get("GITHUB_RUN_ATTEMPT"),
               "source_head":os.environ.get("GITHUB_SHA"),"source_fanout_run":49033182951,
               "repair_parent_indices":list(b.REPAIR_PARENTS),"candidate_validation_error":validation_error,
               "output":str(out.relative_to(ROOT)),"inputs":pins,"prepared_inputs_valid":prepared,
               "authority":b.meta(HERE/"authority.json"),"candidate_subset_complete":candidate_complete,
               "cold_checked_indices":verified,"whole_main60_complete":False,"files":files,
               "all_partial_policies_and_full_journals_included":True,"source_zip_artifact_only":True}
        raw=encoded(value);packed=gzip.compress(raw,compresslevel=9,mtime=0)
        assert len(raw)<=48<<20 and len(packed)<=6<<20
        header={"format":"MAIN60-ALL-RESIDUAL-H8-LOG-ENVELOPE-V1","gzip":raw_meta(packed),"json":raw_meta(raw),
                "members":len(files),"candidate_only":True,"complete_source":False,
                "cold_checked_roots":len(verified),"candidate_validation_error":validation_error}
        folder=out/"exports";folder.mkdir(exist_ok=True)
        immutable(folder/"bundle.json.gz",packed);immutable(folder/"manifest.json",encoded(header))
        text=base64.b64encode(packed).decode();chunks=(len(text)+4095)//4096
        print("MAIN60_ALL_RESIDUAL_H8_BUNDLE_BEGIN "+encoded({**header,"chunks":chunks}).decode().strip(),flush=True)
        for i in range(chunks):
            print("MAIN60_ALL_RESIDUAL_H8_BUNDLE_CHUNK "+str(i)+" "+text[4096*i:4096*(i+1)],flush=True)
        print("MAIN60_ALL_RESIDUAL_H8_BUNDLE_END "+header["gzip"]["sha256"],flush=True)
        immutable(folder/"log_complete.json",encoded(header))
    finally:
        fcntl.flock(lock,fcntl.LOCK_UN);lock.close()

def phase(name,argv,seconds,out,deadline,observation):
    remaining=deadline-time.monotonic()
    assert remaining>0,"Whole pilot budget exhausted"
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
    except BaseException:
        record["failed"]=True
        if path.exists():
            raw=path.read_bytes()[-65536:]
            print("MAIN60_ALL_RESIDUAL_H8_PHASE_LOG "+name+"\n"+raw.decode("utf-8","replace"),flush=True)
        raise
    finally:
        record["seconds"]=time.monotonic()-started
        if path.exists():record["log"]=b.meta(path)

def run(spec,out):
    assert not out.exists()
    out.parent.mkdir(parents=True,exist_ok=True)
    termination_preflight()
    observation={"format":"MAIN60-ALL-RESIDUAL-H8-DRIVER-V1","candidate_only":True,
                 "complete_source":False,"profiles":[0,1,2],"phases":[]}
    handlers={sig:signal.getsignal(sig) for sig in (signal.SIGTERM,signal.SIGINT)}
    for sig in handlers:signal.signal(sig,request_stop)
    started=time.monotonic();deadline=started+6000
    failed=False
    try:
        # Bootstrap creates the new output; its log is moved only after cleanup.
        prelog=out.with_name(out.name+".bootstrap.log");assert not prelog.exists()
        argv=[sys.executable,"-B","-u",str(HERE/"bootstrap.py"),
              "--authority-sha256",b.meta(HERE/"authority.json")["sha256"],"--output",str(out)]
        record={"name":"bootstrap","argv":argv,"limit_seconds":600};observation["phases"].append(record)
        try:
            with prelog.open("wb") as log:
                with managed_process(argv,cwd=ROOT,stdout=log,stderr=subprocess.STDOUT) as proc:
                    code=proc.wait(timeout=600);record["returncode"]=code
                    if code:raise subprocess.CalledProcessError(code,argv)
        finally:
            out.mkdir(parents=True,exist_ok=True)
            if prelog.exists():os.replace(prelog,out/"bootstrap.log");record["log"]=b.meta(out/"bootstrap.log")
        immutable(out/"termination_preflight.json",encoded({"registration":True,"wait":True,
                    "all_children_reaped":True,"source_or_search_executed":False}))
        phase("preflight",[sys.executable,"-B","-u",str(HERE/"preflight.py"),
              "--authority-sha256",b.meta(HERE/"authority.json")["sha256"],"--output",str(out)],
              600,out,deadline,observation)
        for pid in (0,1,2):
            argv=[sys.executable,"-B","-u",str(HERE/"repair.py"),
                  "--authority-sha256",b.meta(HERE/"authority.json")["sha256"],
                  "--output",str(out),"--profile",str(pid)]
            phase("repair"+str(pid),argv,900,out,deadline,observation)
            report=b.load(out/"report.json")
            assert report["seed_fully_rechecked"] is True and report["runtime_restored"] is True
            if report["unknown_H8_bindings"]==0:break
        if report["new_complete_parents"]>0:
            phase("cold",[sys.executable,"-B","-u",str(HERE/"verify.py"),
                  "--authority-sha256",b.meta(HERE/"authority.json")["sha256"],"--output",str(out)],
                  1800,out,deadline,observation)
            receipt=b.load(out/"verified.json")
            assert receipt["complete_exact_subset"] is True
            assert receipt["complete_indices"]==report["new_complete_indices"]
            assert receipt["root_count"]==report["new_complete_parents"]
            assert receipt["actual_callbacks"]==receipt["actual_terminal_occurrences"]==111*receipt["root_count"]
            assert receipt["old_receipts_expanded"] is False
            b.recheck(receipt["proof_inputs"])
            observation["independent_cold_completed"]=True
            observation["fresh_cold_indices"]=receipt["complete_indices"]
        else:
            assert report["new_complete_indices"]==[] and not (out/"verified.json").exists()
            observation["independent_cold_completed"]=False
            observation["fresh_cold_indices"]=[]
            observation["cold_skipped_reason"]="No newly completed selected parent"
    except BaseException:
        failed=True;out.mkdir(parents=True,exist_ok=True)
        immutable(out/"failure.txt",traceback.format_exc().encode())
        raise
    finally:
        for sig,handler in handlers.items():signal.signal(sig,handler)
        observation.update(failed=failed,seconds=time.monotonic()-started,
                           all_managed_children_stopped_before_export=True)
        out.mkdir(parents=True,exist_ok=True)
        with b.protected():
            immutable(out/"driver_report.json",encoded(observation))
            export(spec,out)

def main():
    p=argparse.ArgumentParser()
    p.add_argument("mode",choices=("authenticate","run","export"))
    p.add_argument("--authority-sha256",required=True)
    p.add_argument("--output",type=Path,required=True)
    a=p.parse_args();spec=b.authenticate(a.authority_sha256);out=a.output.resolve()
    assert out==a.output.absolute() and out.is_relative_to(HERE/"runs") and out!=HERE/"runs"
    if a.mode=="authenticate":
        assert not out.exists();print("Exact all-batch H8 residual inputs, artifact pins and code authenticated.",flush=True)
    elif a.mode=="run":run(spec,out)
    elif not (out/"exports/log_complete.json").exists():export(spec,out)

if __name__=="__main__":main()
