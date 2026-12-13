"""One bounded additional341 ordinary H6 gate over the accepted literal H7 child."""
if not __debug__:
    raise RuntimeError("Assertions required")
from contextlib import contextmanager
import argparse
import fcntl
import os
from pathlib import Path
import re
import resource
import signal
import subprocess
import sys
import time
import traceback
sys.dont_write_bytecode=True
if __package__:
    from . import common as b
    from . import delivery
else:
    import common as b
    import delivery
HERE,ROOT=b.HERE,b.ROOT
encoded=b.encoded
_STOP_REQUEST = None
_LAUNCHING = False
_CLEANING = False
_UNREAPED = set()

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

def group_rss(group):
    total=0;members=[]
    for path in Path("/proc").iterdir():
        if not path.name.isdigit():
            continue
        pid=int(path.name)
        try:
            if os.getpgid(pid)!=group:
                continue
            members.append(pid)
            for line in (path/"status").read_text().splitlines():
                if line.startswith("VmRSS:"):
                    total+=int(line.split()[1]);break
        except (FileNotFoundError,ProcessLookupError):
            pass
    return total,members

def stop(proc):
    try:
        os.killpg(proc.pid,signal.SIGKILL)
    except ProcessLookupError:
        pass
    proc.wait(timeout=20)
    deadline=time.monotonic()+5
    while group_rss(proc.pid)[1] and time.monotonic()<deadline:
        time.sleep(0.05)
    assert not group_rss(proc.pid)[1],"Managed process group was not stopped"
    assert proc.poll() is not None
    _UNREAPED.discard(proc.pid)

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
            _UNREAPED.add(proc.pid)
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
    assert _STOP_REQUEST is None and not _CLEANING and not _LAUNCHING and not _UNREAPED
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
            assert len(spawned) == 1 and spawned[0].poll() is not None and not _UNREAPED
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
    emit("DIRECT341_H6_TERMINATION_PREFLIGHT",
         {"candidate_only": True, "complete_local_H6_controller": False,
          "real_SIGTERM_cases": passed, "all_children_reaped": True})


@contextmanager
def protected():
    saved={s:signal.getsignal(s) for s in (signal.SIGTERM,signal.SIGINT)}
    for s in saved:signal.signal(s,signal.SIG_IGN)
    try:yield
    finally:
        for s,handler in saved.items():signal.signal(s,handler)

def limit_child():
    cap=512<<20
    resource.setrlimit(resource.RLIMIT_AS,(cap,cap))
    resource.setrlimit(resource.RLIMIT_CORE,(0,0))

def verify_phase(out,observation):
    log=out.with_name(out.name+".verify.log")
    assert not log.exists()
    argv=[sys.executable,"-B","-u",str(HERE/"verify.py"),
          "--authority-sha256",b.meta(HERE/"authority.json")["sha256"],
          "--output",str(out)]
    record={"name":"verify","wall_cap_seconds":1860,"rss_cap_kib":245760,
            "address_cap_bytes":512<<20,"log_cap_bytes":512<<10,
            "returncode":None,"stop_reason":None,"all_children_stopped":False,
            "peak_process_group_rss_kib":0}
    observation["phases"].append(record)
    started=time.monotonic()
    proc=None
    try:
        with log.open("wb") as stream:
            with managed_process(argv,cwd=ROOT,stdout=stream,stderr=subprocess.STDOUT,
                                 preexec_fn=limit_child,
                                 env={**os.environ,"PYTHONDONTWRITEBYTECODE":"1"}) as proc:
                while proc.poll() is None:
                    rss,_=group_rss(proc.pid)
                    record["peak_process_group_rss_kib"]=max(record["peak_process_group_rss_kib"],rss)
                    if time.monotonic()-started>1860:
                        record["stop_reason"]="process_wall_cap"
                    elif rss>245760:
                        record["stop_reason"]="process_group_rss_cap"
                    elif log.stat().st_size>512<<10:
                        record["stop_reason"]="process_log_cap"
                    if record["stop_reason"]:
                        raise RuntimeError(record["stop_reason"])
                    time.sleep(0.2)
                record["returncode"]=proc.returncode
                if proc.returncode:
                    raise subprocess.CalledProcessError(proc.returncode,argv)
    finally:
        record["seconds"]=time.monotonic()-started
        if proc is not None:
            record["returncode"]=proc.returncode
            record["all_children_stopped"]=proc.poll() is not None and proc.pid not in _UNREAPED
        if log.exists():
            if log.stat().st_size>512<<10:
                with log.open("r+b") as stream:
                    stream.truncate(512<<10)
                record["stop_reason"]=record["stop_reason"] or "process_log_cap"
            record["log"]=b.meta(log)
    assert record["stop_reason"] is None and record["all_children_stopped"]
    emit("DIRECT341_H6_PHASE",record)

def run(spec,launch,out):
    assert not out.exists() and not (HERE/"verified.json").exists()
    out.parent.mkdir(parents=True,exist_ok=True)
    termination_preflight()
    b.dependency(spec)
    lock=(HERE/"writer.lock").open("a")
    fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    source_record=delivery.source_identity(launch,out)
    observation={"format":"ALTERNATE30-DIRECT341-H6-DRIVER-V1","source":source_record,"frame":b.d.frame(),
        "phases":[],"failed":False,"complete_local_H6_controller":False,
        "artifact_downloads":0,"child_archives_replayed":False,
        "whole_H6_router_complete":False,"ordinary_opening_complete":False}
    handlers={s:signal.getsignal(s) for s in (signal.SIGTERM,signal.SIGINT)}
    for s in handlers:
        signal.signal(s,request_stop)
    started=time.monotonic()
    try:
        verify_phase(out,observation)
        raw=(HERE/"verified.json").read_bytes()
        assert len(raw)<=1<<20
        b.exact(out/"verified.json",raw)
        delivery.validate_completed(spec,out)
        observation["complete_local_H6_controller"]=True
    except BaseException:
        observation["failed"]=True
        out.mkdir(parents=True,exist_ok=True)
        b.exact(out/"failure.txt",traceback.format_exc().encode())
        raise
    finally:
        with protected():
            out.mkdir(parents=True,exist_ok=True)
            log=out.with_name(out.name+".verify.log")
            if log.exists():
                target=out/"verify.log"
                assert not target.exists()
                os.replace(log,target)
            b.exact(out/"source.json",b.encoded(source_record))
            b.exact(out/"termination_preflight.json",b.encoded(
                {"registration":True,"wait":True,"all_children_reaped":True,
                 "source_or_search_executed":False}))
            observation.update(seconds=time.monotonic()-started,
                all_managed_children_stopped_before_export=not _UNREAPED,
                unreaped_children=sorted(_UNREAPED))
            b.exact(out/"driver_report.json",b.encoded(observation))
            fcntl.flock(lock,fcntl.LOCK_UN)
            lock.close()
            if not _UNREAPED:
                delivery.export(spec,launch,out)
            else:
                emit("DIRECT341_H6_EXPORT_BLOCKED",{"unreaped_children":sorted(_UNREAPED),
                                                "complete_local_H6_controller":False})
        for s,handler in handlers.items():
            signal.signal(s,handler)

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("mode",choices=("authenticate","run","export"))
    parser.add_argument("--authority-sha256",required=True)
    parser.add_argument("--launch-sha256",required=True)
    parser.add_argument("--output",type=Path,required=True)
    args=parser.parse_args()
    spec=b.authority(args.authority_sha256)
    launch=delivery.launch_contract(args.launch_sha256)
    out=args.output.resolve()
    assert out==args.output.absolute() and out.parent==HERE/"runs"
    assert re.fullmatch(r"actions-[0-9]+-[0-9]+",out.name)
    if args.mode=="authenticate":
        dep,_=b.dependency(spec)
        pins=b.merge(b.own_inputs(spec),dep["proof_inputs"])
        b.recheck(pins)
        assert len(pins)==52 and not out.exists()
        emit("DIRECT341_H6_AUTHENTICATED",{"initial_inputs":52,"roots":341,"interfaces":38533,
             "completed_child_required":True,"whole_H6_router_complete":False})
    elif args.mode=="run":
        run(spec,launch,out)
    else:
        delivery.export(spec,launch,out)

if __name__=="__main__":
    main()
