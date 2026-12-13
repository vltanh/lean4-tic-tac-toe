"""Bounded independent phases for the complete fixed main60 source."""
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
if __package__:
    from . import common as b
    from . import durable
else:
    import common as b
    import durable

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
    emit("MAIN60_WHOLE_SOURCE_TERMINATION_PREFLIGHT",
         {"candidate_only": True, "complete_source": False,
          "real_SIGTERM_cases": passed, "all_children_reaped": True})

def immutable(path,raw):
    b.exact(path,raw)

def phase(name,argv,seconds,out,deadline,observation):
    remaining=deadline-time.monotonic()
    assert remaining>0,"Whole source budget exhausted"
    limit=min(seconds,remaining);path=out/(name+".log");assert not path.exists()
    started=time.monotonic();record={"name":name,"argv":list(map(str,argv)),"limit_seconds":limit}
    observation["phases"].append(record)
    try:
        with path.open("wb") as log:
            with managed_process(list(map(str,argv)),cwd=ROOT,stdout=log,stderr=subprocess.STDOUT) as proc:
                code=proc.wait(timeout=limit);record["returncode"]=code
                if code:raise subprocess.CalledProcessError(code,argv)
        emit("MAIN60_WHOLE_SOURCE_PHASE",{"name":name,"returncode":code,"seconds":time.monotonic()-started})
    except BaseException:
        record["failed"]=True
        if path.exists():
            with path.open("rb") as stream:
                stream.seek(max(0,path.stat().st_size-65536));raw=stream.read(65536)
            print("MAIN60_WHOLE_SOURCE_PHASE_LOG "+name+"\n"+raw.decode("utf-8","replace"),flush=True)
        raise
    finally:
        record["seconds"]=time.monotonic()-started
        if path.exists():record["log"]=b.meta(path)

def run(spec,out):
    assert not out.exists();out.parent.mkdir(parents=True,exist_ok=True)
    termination_preflight()
    plan=b.premises(spec)
    observation={"format":"MAIN60-WHOLE-DRIVER-V1","local_H7_only":True,
        "ordinary_opening_complete":False,"phases":[],"new_search_queries":0}
    handlers={sig:signal.getsignal(sig) for sig in (signal.SIGTERM,signal.SIGINT)}
    for sig in handlers:signal.signal(sig,request_stop)
    started=time.monotonic();deadline=started+b.LIMITS["overall_seconds"];failed=False
    try:
        prelog=out.with_name(out.name+".restore.log");assert not prelog.exists()
        argv=[sys.executable,"-B","-u",str(HERE/"restore.py"),"--authority-sha256",
              b.meta(HERE/"authority.json")["sha256"],"--output",str(out)]
        record={"name":"restore","argv":argv,"limit_seconds":b.LIMITS["restore_seconds"]}
        observation["phases"].append(record)
        try:
            with prelog.open("wb") as log:
                with managed_process(argv,cwd=ROOT,stdout=log,stderr=subprocess.STDOUT) as proc:
                    code=proc.wait(timeout=b.LIMITS["restore_seconds"]);record["returncode"]=code
                    if code:raise subprocess.CalledProcessError(code,argv)
        finally:
            out.mkdir(parents=True,exist_ok=True)
            if prelog.exists():
                os.replace(prelog,out/"restore.log");record["log"]=b.meta(out/"restore.log")
        immutable(out/"termination_preflight.json",encoded({"registration":True,"wait":True,
            "all_children_reaped":True,"source_or_search_executed":False}))
        args=["--authority-sha256",b.meta(HERE/"authority.json")["sha256"],"--output",str(out)]
        phase("assemble",[sys.executable,"-B","-u",str(HERE/"assemble.py"),*args],
              b.LIMITS["assemble_seconds"],out,deadline,observation)
        order=["native","local"]+["finite-"+item["name"] for item in plan["finite_providers"]]+["interface"]
        assert sorted(order)==sorted(b.phase_names(plan))
        for name in order:
            phase(name,[sys.executable,"-B","-u",str(HERE/"gate.py"),*args,"--phase",name],
                  b.LIMITS["phase_seconds"],out,deadline,observation)
        phase("aggregate",[sys.executable,"-B","-u",str(HERE/"gate.py"),*args,"--phase","aggregate"],
              b.LIMITS["aggregate_seconds"],out,deadline,observation)
        receipt=b.load(out/"verified.json",16<<20)
        assert receipt["complete_source"] is True and receipt["local_H7_only"] is True
        assert receipt["direct_positions"]==7157109 and receipt["finite_positions"]==3125
        assert receipt["finite_statistics"]==b.p.FINITE_EXPECTED
        b.recheck(receipt["proof_inputs"]);observation["complete_source"]=True
    except BaseException:
        failed=True;out.mkdir(parents=True,exist_ok=True)
        immutable(out/"failure.txt",traceback.format_exc().encode());raise
    finally:
        for sig,handler in handlers.items():signal.signal(sig,handler)
        observation.update(failed=failed,seconds=time.monotonic()-started,
            all_managed_children_stopped_before_export=not _UNREAPED,
            unreaped_children=sorted(_UNREAPED))
        out.mkdir(parents=True,exist_ok=True)
        with b.protected():
            immutable(out/"driver_report.json",encoded(observation))
            if not _UNREAPED:
                durable.export(spec,out)
            else:
                emit("MAIN60_WHOLE_EXPORT_BLOCKED",{"unreaped_children":sorted(_UNREAPED),
                    "complete_source":False})

def main():
    parser=argparse.ArgumentParser();parser.add_argument("mode",choices=("authenticate","run","export"))
    parser.add_argument("--authority-sha256",required=True);parser.add_argument("--output",type=Path,required=True)
    args=parser.parse_args();spec=b.authority(args.authority_sha256);out=args.output.resolve()
    assert out==args.output.absolute() and out.is_relative_to(HERE/"runs") and out!=HERE/"runs"
    if args.mode=="authenticate":
        assert not out.exists()
        plan=b.premises(spec);pins=b.static_inputs(spec,plan);b.loaded_bound(pins)
        emit("MAIN60_WHOLE_SOURCE_AUTHENTICATED",{"static_inputs":len(pins),
            "bootstrap_inputs":len(plan["bootstrap_inputs"]),"finite_roots":3125,"quiet_additions":3934})
    elif args.mode=="run":run(spec,out)
    else:
        durable.export(spec,out)

if __name__=="__main__":main()
