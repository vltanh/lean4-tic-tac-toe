"""Bounded fresh root batches, aggregate completion, and permanent stopped-output export."""
if not __debug__:raise RuntimeError("Assertions required")
from contextlib import contextmanager
import argparse
import fcntl
import os
from pathlib import Path
import re
import signal
import subprocess
import sys
import time
import traceback
if __package__:
    from . import common as b
    from . import delivery
else:
    import common as b
    import delivery
HERE=b.HERE
ROOT=b.ROOT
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

def stop(proc):
    # The group can outlive its leader; stop descendants before exporting.
    try:os.killpg(proc.pid,signal.SIGKILL)
    except ProcessLookupError:pass
    try:proc.wait(timeout=20)
    except subprocess.TimeoutExpired:
        raise RuntimeError("Managed child could not be reaped: "+str(proc.pid))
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
    emit("ADAPTIVE_H7_FINITE_TERMINATION_PREFLIGHT",
         {"candidate_only": True, "complete_source": False,
          "real_SIGTERM_cases": passed, "all_children_reaped": True})


@contextmanager
def protected():
    saved={s:signal.getsignal(s) for s in (signal.SIGTERM,signal.SIGINT)}
    for s in saved:signal.signal(s,signal.SIG_IGN)
    try:yield
    finally:
        for s,handler in saved.items():signal.signal(s,handler)

def phase(name,argv,seconds,out,deadline,observation):
    remaining=deadline-time.monotonic();assert remaining>0,"Forced-H7 overall budget exhausted"
    limit=min(seconds,remaining);log=out.with_name(out.name+"."+name+".log");assert not log.exists()
    record={"name":name,"argv":list(map(str,argv)),"limit_seconds":limit}
    observation["phases"].append(record);started=time.monotonic()
    try:
        with log.open("wb") as stream:
            with managed_process(list(map(str,argv)),cwd=ROOT,stdout=stream,stderr=subprocess.STDOUT) as proc:
                until=time.monotonic()+limit
                while proc.poll() is None:
                    if log.stat().st_size>512<<10:raise RuntimeError("process_log_cap")
                    remaining=until-time.monotonic()
                    if remaining<=0:raise subprocess.TimeoutExpired(argv,limit)
                    try:proc.wait(timeout=min(1,remaining))
                    except subprocess.TimeoutExpired:pass
                code=proc.returncode;record["returncode"]=code
                assert log.stat().st_size<=512<<10,"process_log_cap"
                if code:raise subprocess.CalledProcessError(code,argv)
        emit("ADAPTIVE_H7_FINITE_PHASE",{"name":name,"returncode":code,"seconds":time.monotonic()-started})
    except BaseException:
        record["failed"]=True
        if log.exists():
            with log.open("rb") as stream:
                stream.seek(max(0,log.stat().st_size-65536));tail=stream.read(65536)
            print("ADAPTIVE_H7_FINITE_PHASE_LOG "+name+"\n"+tail.decode("utf-8","replace"),flush=True)
        raise
    finally:
        record["seconds"]=time.monotonic()-started
        if log.exists():record["log"]=b.meta(log)

def run(spec,out):
    assert not out.exists() and not (HERE/"complete.json").exists()
    out.parent.mkdir(parents=True,exist_ok=True);termination_preflight()
    lock=(HERE/"writer.lock").open("a");fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    phase_names=("assemble","native")+tuple("public-"+str(i) for i in b.d.INDICES)+("runtime","aggregate")
    observation={"format":"ADAPTIVE-H7-FINITE-DRIVER-V1","scope":b.d.scope(),
        "complete_source":False,"complete_declared_domain":False,
        "complete_broad_H7_source":False,"whole_H6_router_complete":False,
        "ordinary_opening_complete":False,"concrete_Lean_instance":False,
        "phases":[],"artifact_downloads":0,"candidate_validity_inherited":False}
    handlers={s:signal.getsignal(s) for s in (signal.SIGTERM,signal.SIGINT)}
    for s in handlers:signal.signal(s,request_stop)
    started=time.monotonic();deadline=started+3600;failed=False
    authority=b.meta(HERE/"authority.json")["sha256"]
    common_args=["--authority-sha256",authority,"--output",str(out)]
    verify=[sys.executable,"-B","-u",str(HERE/"verify.py"),*common_args]
    try:
        phase("assemble",[sys.executable,"-B","-u",str(HERE/"assemble.py"),*common_args],
            120,out,deadline,observation)
        phase("native",[*verify,"--phase","native"],300,out,deadline,observation)
        for index in b.d.INDICES:
            phase("public-"+str(index),[*verify,"--phase","public","--index",str(index)],
                300,out,deadline,observation)
        phase("runtime",[*verify,"--phase","runtime"],1800,out,deadline,observation)
        phase("aggregate",[*verify,"--phase","aggregate"],300,out,deadline,observation)
        assert [r["name"] for r in observation["phases"]]==list(phase_names)
        assert all(r["returncode"]==0 and not r.get("failed",False) for r in observation["phases"])
        receipt=b.load(out/"verified.json",16<<20)
        assert receipt["complete_source"] is True and receipt["complete_declared_domain"] is True
        assert receipt["scope"]==b.d.scope() and receipt["statistics"]==b.d.statistics()
        assert receipt["runtime_source_replies"]==len(b.d.INDICES) and receipt["runtime_finite_callbacks"]==b.d.statistics()["callbacks"]
        assert receipt["runtime_finite_terminals"]==b.d.statistics()["terminals"]
        for flag in ("complete_broad_H7_source","whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"):
            assert receipt[flag] is False
        descriptor=b.load(HERE/"complete.json")
        assert descriptor["root"]==str(out.relative_to(ROOT))
        assert descriptor["authority"]==b.meta(HERE/"authority.json")
        assert descriptor["verified"]==b.meta(out/"verified.json")
        assert b.load(out/"performance.json")["fresh_explicit_and_no_argument_defaults_passed"] is True
        assert receipt["proof_inputs"]==b.receipt_inputs(spec,out)
        b.recheck(receipt["proof_inputs"])
        observation.update(complete_source=True,complete_declared_domain=True)
    except BaseException:
        failed=True;observation.update(complete_source=False,complete_declared_domain=False)
        out.mkdir(parents=True,exist_ok=True)
        b.exact(out/"failure.txt",traceback.format_exc().encode());raise
    finally:
        with protected():
            out.mkdir(parents=True,exist_ok=True)
            for name in phase_names:
                log=out.with_name(out.name+"."+name+".log")
                if log.exists():
                    target=out/(name+".log");assert not target.exists();os.replace(log,target)
            b.exact(out/"termination_preflight.json",b.encoded({"registration":True,"wait":True,
                "all_children_reaped":True,"source_or_search_executed":False}))
            observation.update(failed=failed,seconds=time.monotonic()-started,
                all_managed_children_stopped_before_export=not _UNREAPED,unreaped_children=sorted(_UNREAPED))
            b.exact(out/"driver_report.json",b.encoded(observation))
            fcntl.flock(lock,fcntl.LOCK_UN);lock.close()
            if not _UNREAPED:delivery.export(spec,out)
            else:emit("ADAPTIVE_H7_FINITE_EXPORT_BLOCKED",{"unreaped_children":sorted(_UNREAPED),
                "complete_source":False,"complete_declared_domain":False})
        for s,handler in handlers.items():signal.signal(s,handler)

def main():
    parser=argparse.ArgumentParser();parser.add_argument("mode",choices=("authenticate","run","export"))
    parser.add_argument("--authority-sha256",required=True);parser.add_argument("--output",type=Path,required=True)
    args=parser.parse_args();spec=b.authority(args.authority_sha256);out=args.output.resolve()
    assert out==args.output.absolute() and out.parent==HERE/"runs"
    assert re.fullmatch(r"actions-[0-9]+-[0-9]+",out.name)
    if args.mode=="authenticate":
        pins=b.initial_inputs(spec);b.loaded_bound(pins);assert not out.exists() and not (HERE/"complete.json").exists()
        emit("ADAPTIVE_H7_FINITE_AUTHENTICATED",{"static_inputs":len(pins),"H7_roots":len(b.d.INDICES),
            "finite_callbacks":b.d.statistics()["callbacks"],"candidate_validity_inherited":False,
            "complete_broad_H7_source":False,"whole_H6_router_complete":False})
    elif args.mode=="run":run(spec,out)
    else:delivery.export(spec,out)

if __name__=="__main__":main()
