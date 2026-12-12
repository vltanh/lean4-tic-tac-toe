"""Bounded H9 complement, stopped lossless exports and a separate cold replay."""
if not __debug__:raise RuntimeError("Assertions required")
from contextlib import contextmanager
import argparse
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
import traceback
import boundary as b

HERE=b.HERE
ROOT=b.ROOT
encoded=b.encoded
RUN_LIMITS={"driver_seconds":6000,"search_deadline_seconds":4200,"cold_seconds":1800,
            "bootstrap_seconds":300,"preflight_seconds":650,"prepare_seconds":1100,
            "shadow_process_seconds":1600,"native_process_seconds":900,
            "export_member_bytes":16777216,"export_total_bytes":33554432,
            "export_json_bytes":50331648,"export_gzip_bytes":6291456}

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
    return json.loads(raw,object_pairs_hook=pairs,parse_constant=bad)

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
    emit("MAIN24_H9_TERMINATION_PREFLIGHT",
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
        fixed={"seed.json","obligations.json","preflight.json","shadow_hints.json",
               "reconstruction.json","preparation_manifest.json","inputs.json",
               "candidate.json","missing.json","report.json","positive.jsonl",
               "attempts.jsonl","results.jsonl","verified.json","driver_report.json",
               "failure.txt","termination_preflight.json"}
        names=[]
        for path in out.iterdir():
            if path.name in ("writer.lock","exports"):continue
            assert path.is_file() and not path.is_symlink(),path
            assert (path.name in fixed or path.suffix==".log" or ".torn." in path.name
                    or path.name.endswith((".next",".pending"))),path
            names.append(path.name)
        files={};total=0
        for name in sorted(names):
            raw=(out/name).read_bytes();total+=len(raw)
            assert len(raw)<=RUN_LIMITS["export_member_bytes"] and total<=RUN_LIMITS["export_total_bytes"]
            files[name]={**raw_meta(raw),"encoding":"base64","content":base64.b64encode(raw).decode()}
        verified=[];candidate_complete=False
        if (out/"seed.json").is_file():
            assert (out/"seed.json").read_bytes()==b.safe(spec["seed_path"]).read_bytes()
        if (out/"candidate.json").is_file():
            seed=b.load(b.safe(spec["seed_path"]));candidate=b.load(out/"candidate.json")
            b.retained(seed,candidate);candidate_complete=candidate["complete_candidate"]
        if (out/"verified.json").is_file():
            receipt=b.load(out/"verified.json")
            assert receipt["format"]=="MAIN24-H9-COMPLEMENT-COLD-SUBSET-V1"
            assert receipt["complete_exact_subset"] is True and receipt["whole_main24_complete"] is False
            assert receipt["new_H10_expansion"] is False and receipt["new_opening_claimed"] is False
            assert receipt["proof_inputs"][str((out/"candidate.json").relative_to(ROOT))]==b.meta(out/"candidate.json")
            b.recheck(receipt["proof_inputs"]);verified=receipt["complete_indices"]
        value={"format":"MAIN24-H9-COMPLEMENT-EXPORT-V1","candidate_only":True,"complete_source":False,
               "source_run":os.environ.get("GITHUB_RUN_ID"),"source_attempt":os.environ.get("GITHUB_RUN_ATTEMPT"),
               "source_head":os.environ.get("GITHUB_SHA"),"basis_commit":spec["basis_commit"],
               "seed_source_run":spec["source_run"],"seed_source_head":spec["source_head"],
               "output":str(out.relative_to(ROOT)),"inputs":pins,
               "authority":b.meta(HERE/"authority.json"),"candidate_subset_complete":candidate_complete,
               "cold_checked_indices":verified,"whole_main24_complete":False,"new_H10_expansion":False,
               "files":files,"all_partial_policies_and_full_journals_included":True,
               "temporary_proposal_selector_is_not_an_exported_policy":True}
        raw=encoded(value);packed=gzip.compress(raw,compresslevel=9,mtime=0)
        assert len(raw)<=RUN_LIMITS["export_json_bytes"] and len(packed)<=RUN_LIMITS["export_gzip_bytes"]
        header={"format":"MAIN24-H9-COMPLEMENT-LOG-ENVELOPE-V1","gzip":raw_meta(packed),"json":raw_meta(raw),
                "members":len(files),"candidate_only":True,"complete_source":False,
                "cold_checked_roots":len(verified)}
        folder=out/"exports";folder.mkdir(exist_ok=True)
        immutable(folder/"bundle.json.gz",packed);immutable(folder/"manifest.json",encoded(header))
        text=base64.b64encode(packed).decode();chunks=(len(text)+4095)//4096
        print("MAIN24_H9_BUNDLE_BEGIN "+encoded({**header,"chunks":chunks}).decode().strip(),flush=True)
        for i in range(chunks):
            print("MAIN24_H9_BUNDLE_CHUNK "+str(i)+" "+text[4096*i:4096*(i+1)],flush=True)
        print("MAIN24_H9_BUNDLE_END "+header["gzip"]["sha256"],flush=True)
        immutable(folder/"log_complete.json",encoded(header))
    finally:
        fcntl.flock(lock,fcntl.LOCK_UN);lock.close()

def phase(name,argv,seconds,path,deadline,observation):
    remaining=deadline-time.monotonic()
    assert remaining>0,"Whole phase budget exhausted"
    limit=min(seconds,remaining)
    assert not path.exists() and not path.is_symlink()
    started=time.monotonic()
    record={"name":name,"argv":list(map(str,argv)),"limit_seconds":limit}
    observation["phases"].append(record)
    try:
        with path.open("wb") as log:
            with managed_process(list(map(str,argv)),cwd=ROOT,stdout=log,stderr=subprocess.STDOUT) as proc:
                code=proc.wait(timeout=limit);record["returncode"]=code
                if code:raise subprocess.CalledProcessError(code,argv)
    except BaseException:
        record["failed"]=True
        if path.exists():
            with path.open("rb") as log:
                log.seek(max(0,path.stat().st_size-65536));raw=log.read()
            print("MAIN24_H9_PHASE_LOG "+name+"\n"+raw.decode("utf-8","replace"),flush=True)
        raise
    finally:
        record["seconds"]=time.monotonic()-started
        if path.exists():record["log"]=b.meta(path)

def run(spec,out):
    assert not out.exists()
    out.parent.mkdir(parents=True,exist_ok=True)
    termination_preflight()
    observation={"format":"MAIN24-H9-COMPLEMENT-DRIVER-V1","candidate_only":True,
                 "complete_source":False,"run_limits":RUN_LIMITS,"profiles_requested":[0,1,2],
                 "phases":[],"whole_main24_complete":False,"new_H10_expansion":False}
    handlers={sig:signal.getsignal(sig) for sig in (signal.SIGTERM,signal.SIGINT)}
    for sig in handlers:signal.signal(sig,request_stop)
    started=time.monotonic();deadline=started+RUN_LIMITS["driver_seconds"]
    search_deadline=started+RUN_LIMITS["search_deadline_seconds"]
    external={n:out.with_name(out.name+"."+n+".log") for n in ("bootstrap","preflight")}
    assert all(not p.exists() for p in external.values())
    digest=b.meta(HERE/"authority.json")["sha256"]
    common=["--authority-sha256",digest,"--output",str(out)]
    failed=False
    def collect_external():
        out.mkdir(parents=True,exist_ok=True)
        for name,path in external.items():
            if path.exists():
                target=out/(name+".log");assert not target.exists()
                os.replace(path,target)
    try:
        phase("bootstrap",[sys.executable,"-B","-u",str(HERE/"prepare.py"),
              "--authority-sha256",digest,"--bootstrap"],RUN_LIMITS["bootstrap_seconds"],
              external["bootstrap"],search_deadline,observation)
        # Preflight alone creates the new output after all actual seed checks.
        phase("preflight",[sys.executable,"-B","-u",str(HERE/"preflight.py"),*common],
              RUN_LIMITS["preflight_seconds"],external["preflight"],search_deadline,observation)
        collect_external()
        immutable(out/"termination_preflight.json",encoded({"registration":True,"wait":True,
                    "all_children_reaped":True,"source_or_search_executed":False}))
        phase("prepare",[sys.executable,"-B","-u",str(HERE/"prepare.py"),*common],
              RUN_LIMITS["prepare_seconds"],out/"prepare.log",search_deadline,observation)
        phase("shadow",[sys.executable,"-B","-u",str(HERE/"materialize.py"),*common,"--phase","shadow"],
              RUN_LIMITS["shadow_process_seconds"],out/"shadow.log",search_deadline,observation)
        report=b.load(out/"report.json")
        assert report["seed_fully_checked"] is True and report["journal_replay_complete"] is True
        assert report["runtime_restored"] is True and report["error"] is None
        for pid in (0,1,2):
            if report["remaining_H8_bindings"]==0:break
            if search_deadline-time.monotonic()<RUN_LIMITS["native_process_seconds"]:
                observation["native_rounds_skipped_for_cold_reserve"]=list(range(pid,3));break
            phase("native"+str(pid),[sys.executable,"-B","-u",str(HERE/"materialize.py"),
                  *common,"--phase","native","--profile",str(pid)],
                  RUN_LIMITS["native_process_seconds"],out/("native"+str(pid)+".log"),
                  search_deadline,observation)
            report=b.load(out/"report.json")
            assert report["seed_fully_checked"] is True and report["journal_replay_complete"] is True
            assert report["runtime_restored"] is True and report["error"] is None
        assert deadline-time.monotonic()>=RUN_LIMITS["cold_seconds"]-1
        phase("cold",[sys.executable,"-B","-u",str(HERE/"verify.py"),*common],
              RUN_LIMITS["cold_seconds"],out/"cold.log",deadline,observation)
        receipt=b.load(out/"verified.json")
        observation["independent_cold_completed"]=True
        observation["cold_complete_roots"]=receipt["root_count"]
        observation["remaining_H8_bindings"]=receipt["remaining_H8_bindings"]
    except BaseException:
        failed=True;out.mkdir(parents=True,exist_ok=True)
        immutable(out/"failure.txt",traceback.format_exc().encode())
        raise
    finally:
        for sig,handler in handlers.items():signal.signal(sig,handler)
        observation.update(failed=failed,seconds=time.monotonic()-started,
                           all_managed_children_stopped_before_export=True)
        with b.protected():
            collect_external()
            immutable(out/"driver_report.json",encoded(observation))
            export(spec,out)

def main():
    p=argparse.ArgumentParser()
    p.add_argument("mode",choices=("authenticate","run","export"))
    p.add_argument("--authority-sha256",required=True)
    p.add_argument("--output",type=Path,required=True)
    a=p.parse_args();spec=b.authenticate(a.authority_sha256);out=a.output.resolve()
    assert spec["run_limits"]==RUN_LIMITS
    assert out==a.output.absolute() and out.is_relative_to(HERE/"runs") and out!=HERE/"runs"
    run_id=os.environ.get("GITHUB_RUN_ID");attempt=os.environ.get("GITHUB_RUN_ATTEMPT")
    if run_id is not None or attempt is not None:
        assert run_id and attempt and run_id.isdecimal() and attempt.isdecimal()
        assert out.name=="actions-"+run_id+"-"+attempt
    if a.mode=="authenticate":
        assert not out.exists();print("Exact H9 source, code and public inputs authenticated.",flush=True)
    elif a.mode=="run":run(spec,out)
    elif not (out/"exports/log_complete.json").exists():export(spec,out)

if __name__=="__main__":main()
