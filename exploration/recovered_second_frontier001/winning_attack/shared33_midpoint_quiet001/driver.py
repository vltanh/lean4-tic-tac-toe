#!/usr/bin/env python3
"""Bounded quiet-tail repair, independent subset replay and stopped lossless export."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import ast
import base64
from contextlib import contextmanager
import fcntl
import gzip
import hashlib
import json
import os
from pathlib import Path
import signal
import subprocess
import sys
import tempfile
import time
import traceback

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
AUTHORITY = "62ef8428f2cc2fc9548adbcd9aad97c2feb7a4b5"
MAX_BYTES = 32 << 20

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


_CLEANUP_CASES = None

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
        # The frozen supervisor waits for workers in its own group. Verify
        # cleanup still stops an inherited worker after its leader has exited.
        with tempfile.TemporaryDirectory(prefix="midpoint-quiet-group-cleanup-") as temp:
            pidfile = Path(temp) / "worker.pid"
            child_code = (
                "import subprocess,sys\n"
                "from pathlib import Path\n"
                "child=subprocess.Popen([sys.executable,'-c','import time; time.sleep(30)'],"
                "stdout=subprocess.DEVNULL,stderr=subprocess.DEVNULL)\n"
                "Path(sys.argv[1]).write_text(str(child.pid))\n"
            )
            with managed_process([sys.executable, "-c", child_code, str(pidfile)],
                                 stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL) as leader:
                assert leader.wait(timeout=10) == 0
                worker = int(pidfile.read_text())
                assert worker != leader.pid
                stop(leader)
                deadline = time.monotonic() + 5
                while True:
                    try:
                        state = Path("/proc", str(worker), "stat").read_text().rsplit(")", 1)[1].split()[0]
                    except FileNotFoundError:
                        break
                    if state in ("Z", "X"):
                        break
                    assert time.monotonic() < deadline, "Inherited worker still running after group cleanup"
                    time.sleep(0.01)
                assert leader.poll() is not None
                passed.append("inherited_worker_after_leader_exit")
    finally:
        subprocess.Popen = real_popen
        for sig, handler in handlers.items():
            signal.signal(sig, handler)
        _STOP_REQUEST = None
        _LAUNCHING = False
        _CLEANING = False
    emit("MIDPOINT_QUIET_TERMINATION_PREFLIGHT",
         {"candidate_only": True, "complete_source": False,
          "cases": passed, "all_managed_leaders_reaped": True,
          "all_test_writers_stopped": True})
    return passed

def encoded(value):
    return (json.dumps(value, sort_keys=True, separators=(",", ":"), allow_nan=False)+"\n").encode()

def read(raw):
    def unique(pairs):
        out = dict(pairs)
        assert len(out) == len(pairs)
        return out
    def bad(value):
        raise ValueError(value)
    return json.loads(raw, object_pairs_hook=unique, parse_constant=bad)

def meta(raw):
    return {"bytes": len(raw), "sha256": hashlib.sha256(raw).hexdigest()}

def emit(label, obj):
    print(label+" "+encoded(obj).decode().rstrip("\n"), flush=True)

def atomic(path, value):
    path = Path(path)
    assert path.resolve().is_relative_to(HERE)
    path.parent.mkdir(parents=True, exist_ok=True)
    temporary = path.with_name(path.name+".pending")
    raw = encoded(value)
    with temporary.open("wb") as stream:
        assert stream.write(raw) == len(raw)
        stream.flush()
        os.fsync(stream.fileno())
    os.replace(temporary, path)

def authenticate():
    manifest=read((HERE/"proposal_manifest.json").read_bytes())
    assert manifest["format"]=="SHARED33-MIDPOINT-QUIET-LAUNCH-V1"
    assert manifest["candidate_only"] is True and manifest["complete_source"] is False
    assert manifest["source_checkpoint"]==AUTHORITY
    assert set(manifest["files"])=={
        "authority.json","geometry.py","boundary.py","prepare.py","repair.py",
        "dependencies.json","cold.py","preflight.py","driver.py","README.md",
        "originals.json","candidate_code.json"}
    for name,pin in manifest["files"].items():
        path=HERE/name
        assert path.is_file() and not path.is_symlink()
        raw=path.read_bytes()
        assert meta(raw)=={k:pin[k] for k in ("bytes","sha256")}
        if name.endswith(".py"):
            ast.parse(raw,filename=str(path))
    return manifest

def checked_output(value):
    output = Path(value).resolve()
    assert output.is_relative_to(HERE/"runs") and output != HERE/"runs"
    output.mkdir(parents=True, exist_ok=True)
    return output

def run_child(command, log, timeout):
    log.parent.mkdir(parents=True, exist_ok=True)
    with log.open("wb") as stream:
        with managed_process(command, cwd=ROOT, stdout=stream,
                             stderr=subprocess.STDOUT) as proc:
            try:
                return proc.wait(timeout=timeout)
            except subprocess.TimeoutExpired:
                raise RuntimeError("Bounded child exceeded "+str(timeout)+" seconds")

def export(output):
    authenticate()
    output=checked_output(output)
    # The repair writer's exclusive lease must be free before any snapshot is read.
    with (output/"writer.lock").open("a+b") as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        files,total={},0
        paths=[HERE/name for name in ("authority.json","tasks.json","prepared.json",
                    "preflight.json","proposal_manifest.json","dependencies.json")]
        paths+=list(output.glob("*.json"))+list(output.glob("*.jsonl"))+list(output.glob("*.bin"))
        paths+=list((output/"gates").glob("*.json"))
        for path in sorted(set(paths)):
            if not path.exists():
                continue
            assert path.is_file() and not path.is_symlink()
            raw=path.read_bytes();total+=len(raw)
            assert len(raw)<=MAX_BYTES and total<=MAX_BYTES
            files[str(path.relative_to(HERE))]={
                **meta(raw),"encoding":"base64","content":base64.b64encode(raw).decode()}
        log_tails={}
        for path in sorted((output/"logs").glob("*.log")):
            assert path.is_file() and not path.is_symlink()
            with path.open("rb") as stream:
                stream.seek(max(0,path.stat().st_size-8192))
                log_tails[path.name]=stream.read().decode(errors="replace")
        payload={"format":"SHARED33-MIDPOINT-QUIET-EXPORT-V1",
                 "candidate_only":True,"complete_source":False,"source_checkpoint":AUTHORITY,
                 "run_head":os.environ.get("GITHUB_SHA"),"run_id":os.environ.get("GITHUB_RUN_ID"),
                 "run_attempt":os.environ.get("GITHUB_RUN_ATTEMPT"),
                 "output":str(output.relative_to(ROOT)),
                 "all_complete_partial_books_and_unknowns_preserved":True,
                 "all_exported_writer_processes_stopped":True,
                 "validation":"Raw candidate records; a listed independent subset receipt is separate. Whole midpoint remains unproved.",
                 "files":files,"log_tails":log_tails}
        raw=encoded(payload);packed=gzip.compress(raw,compresslevel=9,mtime=0)
        folder=output/"exports";folder.mkdir(exist_ok=True)
        (folder/"bundle.json.gz").write_bytes(packed)
        pin={"gzip":meta(packed),"json":meta(raw),"file_count":len(files),
             "expanded_member_bytes":total,"candidate_only":True,"complete_source":False}
        atomic(folder/"manifest.json",pin)
        emit("SHARED33_MIDPOINT_QUIET_BEGIN",pin)
        text=base64.b64encode(packed).decode()
        for start in range(0,len(text),4096):
            print(text[start:start+4096],flush=True)
        print("SHARED33_MIDPOINT_QUIET_END",flush=True)
        atomic(folder/"log_complete.json",{"gzip":pin["gzip"],"json":pin["json"]})
        fcntl.flock(lock,fcntl.LOCK_UN)
    return pin

def run(args):
    global _CLEANING
    authenticate()
    output=checked_output(args.output)
    assert 1<=args.passes<=2 and 0<args.seconds<=900 and 0<=args.queries<=512
    supervisor=(output/"supervisor.lock").open("a+b")
    fcntl.flock(supervisor,fcntl.LOCK_EX|fcntl.LOCK_NB)
    logs=output/"logs";logs.mkdir(exist_ok=True)
    gates=output/"gates";gates.mkdir(exist_ok=True)
    serial=1
    while (logs/("run%03d_prepare.log"%serial)).exists():
        serial+=1
    prefix="run%03d_"%serial
    handlers={sig:signal.getsignal(sig) for sig in (signal.SIGTERM,signal.SIGINT)}
    for sig in handlers:
        signal.signal(sig,request_stop)
    status={"format":"SHARED33-MIDPOINT-QUIET-DRIVER-V1",
            "candidate_only":True,"complete_source":False,"source_checkpoint":AUTHORITY,
            "phase":"starting","passes_requested":args.passes,"seconds_per_pass":args.seconds,
            "queries_per_pass":args.queries,"completed_passes":0,"failure":None,
            "independent_exact_subset_verified":False}
    exit_code=1;started=time.monotonic()
    try:
        code=run_child([sys.executable,"-B","-u",str(HERE/"prepare.py")],
                       logs/(prefix+"prepare.log"),300)
        assert code==0,("Prepare failed",code)
        code=run_child([sys.executable,"-B","-u",str(HERE/"preflight.py")],
                       logs/(prefix+"preflight.log"),300)
        assert code==0,("Domain/admission preflight failed",code)
        task_sha=meta((HERE/"tasks.json").read_bytes())["sha256"]
        tasks=read((HERE/"tasks.json").read_bytes())
        assert tasks["format"]=="SHARED33-MIDPOINT-QUIET-TASKS-V1"
        assert tasks["candidate_only"] is True and tasks["complete_source"] is False
        target_count=tasks["remaining_quiet_count"]
        assert type(target_count) is int and 0<=target_count<=15
        geometry_path=gates/(prefix+"geometry.json")
        command=[sys.executable,"-B","-u",str(HERE/"cold.py"),"--geometry-only",
                 "--tasks",str(HERE/"tasks.json"),"--tasks-sha256",task_sha,
                 "--report",str(geometry_path)]
        code=run_child(command,logs/(prefix+"cold_geometry.log"),180)
        assert code==0,("Independent cold geometry failed",code)
        status["phase"]="prepared";status["target_roots"]=target_count
        status["tasks"]=meta((HERE/"tasks.json").read_bytes())
        atomic(output/"driver_status.json",status)
        for number in range(args.passes):
            authenticate()
            growth,options,axes=(0,256,[0,2,1]) if number==0 else (16,512,[1,2,0])
            status["phase"]="repairing";status["active_pass"]=number+1
            atomic(output/"driver_status.json",status)
            command=[sys.executable,"-B","-u",str(HERE/"repair.py"),
                     "--output",str(output),"--seconds",str(args.seconds),
                     "--queries",str(args.queries),"--query-seconds","0.5",
                     "--direct-trials","12","--leaf-trials","12","--reply-choices","3",
                     "--seed",str(33015+1000*number),"--growth",str(growth),
                     "--options",str(options),"--local-calls","500000","--nodes","1000000",
                     "--axes",*map(str,axes)]
            code=run_child(command,logs/(prefix+"pass%03d.log"%(number+1)),args.seconds+180)
            assert code==0,("Quiet repair failed",code)
            report=read((output/"report.json").read_bytes())
            assert report["format"]=="SHARED33-MIDPOINT-QUIET-REPORT-V1"
            assert report["candidate_only"] is True and report["complete_source"] is False
            assert report["target_roots"]==target_count
            assert report["status"] in ("bounded_pass_finished","budget_exhausted")
            assert 0<=report["complete_candidate_roots"]<=target_count
            status["completed_passes"]=number+1
            status["latest_report"]=meta((output/"report.json").read_bytes())
            status["complete_candidate_roots"]=report["complete_candidate_roots"]
            status["unknown_H8_bindings"]=report["unknown_H8_bindings"]
            atomic(output/"driver_status.json",status)
            emit("MIDPOINT_QUIET_CANDIDATE_PASS",status)
            if report["complete_candidate_roots"]==target_count:
                break
        candidate_path=output/"candidate.json"
        candidate=read(candidate_path.read_bytes())
        if candidate["complete_candidate"] is True:
            assert candidate["target_indices"]==[item["index"] for item in tasks["targets"]]
            cold_path=gates/(prefix+"verified.json")
            status["phase"]="cold_subset_replay"
            atomic(output/"driver_status.json",status)
            command=[sys.executable,"-B","-u",str(HERE/"cold.py"),
                     "--tasks",str(HERE/"tasks.json"),"--tasks-sha256",task_sha,
                     "--catalog",str(candidate_path),
                     "--catalog-sha256",meta(candidate_path.read_bytes())["sha256"],
                     "--report",str(cold_path)]
            code=run_child(command,logs/(prefix+"cold_full.log"),1200)
            assert code==0,("Independent exact-subset replay failed",code)
            proof=read(cold_path.read_bytes())
            assert proof["format"]=="SHARED33-MIDPOINT-QUIET-COLD-VERIFIED-V1"
            assert proof["complete_exact_subset"] is True and proof["whole_midpoint_complete"] is False
            assert proof["root_count"]==target_count and proof["unknown"]==[]
            status["independent_exact_subset_verified"]=True
            status["subset_receipt"]={"path":str(cold_path.relative_to(HERE)),**meta(cold_path.read_bytes())}
        else:
            assert candidate["complete_candidate"] is False
        status["phase"]="stopped";exit_code=0
    except BaseException as error:
        status["phase"]="failed_or_interrupted"
        status["failure"]={"type":type(error).__name__,"message":str(error)}
        traceback.print_exc()
    finally:
        # All managed children and inherited workers have been killed/reaped.
        _CLEANING=True
        try:
            status["elapsed_seconds"]=round(time.monotonic()-started,6)
            atomic(output/"driver_status.json",status)
            export(output)
        finally:
            for sig,handler in handlers.items():
                signal.signal(sig,handler)
            _CLEANING=False
            fcntl.flock(supervisor,fcntl.LOCK_UN)
            supervisor.close()
    return exit_code

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("mode",choices=("run","export","termination-preflight"))
    parser.add_argument("--output")
    parser.add_argument("--seconds",type=float,default=900)
    parser.add_argument("--passes",type=int,default=2)
    parser.add_argument("--queries",type=int,default=512)
    args=parser.parse_args()
    if args.mode=="termination-preflight":
        authenticate()
        termination_preflight()
        return 0
    assert args.output
    if args.mode=="export":
        export(args.output)
        return 0
    return run(args)

if __name__=="__main__":
    raise SystemExit(main())
