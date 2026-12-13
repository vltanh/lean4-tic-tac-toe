"""Bounded generation, kernel compilation, axiom audit and exact evidence export."""
if not __debug__:raise RuntimeError("Assertions required")
from contextlib import contextmanager
from pathlib import Path
import argparse
import base64
import fcntl
import gzip
import hashlib
import json
import os
import re
import resource
import selectors
import signal
import subprocess
import sys
import time
import traceback
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE=ROOT/"ordinary-5x5x5"
GENERATED=CASE/"FiveCube/Hard131268Early24"
AUDIT=CASE/"scripts/AuditHard131268Early24.lean"
MODULE="FiveCube.Hard131268Early24"
TAG="HARD24_LEAN_EVIDENCE"
LOG_CAP=2<<20
BLOCK=65536
THREAD_ENV={"LEAN_NUM_THREADS":"1","LEAN_STACK_SIZE_KB":"65536","LEAN_MAIN_USE_THREAD":"1"}
LIMITS={"max_files":160,"max_file_bytes":4<<20,"max_raw_bytes":32<<20,
    "max_envelope_bytes":72<<20,"max_gzip_bytes":8<<20,"max_stdout_bytes":12<<20}
def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),ensure_ascii=False,allow_nan=False)+"\n").encode()
def read(raw):
    def unique(items):
        out=dict(items);assert len(out)==len(items);return out
    return json.loads(raw,object_pairs_hook=unique,parse_constant=lambda x:(_ for _ in ()).throw(ValueError(x)))
def raw_meta(raw):
    return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}
def meta(path):
    return raw_meta(Path(path).read_bytes())
def exact(path,raw):
    path=Path(path);assert path.resolve()==path and not path.is_symlink()
    assert path.is_relative_to(HERE) or path==AUDIT or path.is_relative_to(GENERATED)
    path.parent.mkdir(parents=True,exist_ok=True)
    if path.exists():assert path.read_bytes()==raw;return
    temporary=path.with_name(path.name+".next");assert not temporary.exists()
    with temporary.open("xb") as stream:
        assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
    os.replace(temporary,path)
def check_inputs(spec):
    for name,pin in spec["files"].items():
        relative=Path(name);path=ROOT/name
        assert name and not relative.is_absolute() and str(relative)==name and ".." not in relative.parts
        assert path.resolve()==path and path.is_file() and not path.is_symlink()
        assert path.stat().st_size==pin["bytes"]<=8<<20
        raw=path.read_bytes();assert raw_meta(raw)=={k:pin[k] for k in ("bytes","sha256")}
        assert hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()==pin["git_blob"]
def authority(expected):
    path=HERE/"authority.json"
    assert path.is_file() and not path.is_symlink() and path.stat().st_size<=1<<20
    raw=path.read_bytes();assert hashlib.sha256(raw).hexdigest()==expected
    spec=read(raw)
    assert spec["format"]=="HARD131268-EARLY24-LEAN-AUTHORITY-V1"
    assert spec["prefix"]==str(HERE.relative_to(ROOT)) and spec["module"]==MODULE
    assert spec["toolchain"]=="leanprover/lean4:v4.36.0" and spec["pynauty_version"]=="2.8.8.1"
    assert spec["limits"]==LIMITS
    assert spec["resource_plan"]["thread_environment"]==THREAD_ENV
    assert spec["resource_plan"]["toolchain_address_space_bytes_per_process"]==8<<30
    assert spec["resource_plan"]["compiler_address_space_bytes_per_process"]==8<<30
    assert spec["expected"]=={"H6_index":131268,"H6_roots":1,"reply_O6":24,
        "H7_interfaces":113,"direct_H7_bindings":112,"virtual_books":2,
        "virtual_children":[109,109],"pure_leaf_bindings":330,"candidate_rows":105,"used_supports":96}
    check_inputs(spec);return spec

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
    emit("HARD24_LEAN_TERMINATION_PREFLIGHT",
         {"source_or_search_executed": False, "concrete_Lean_instance": False,
          "real_SIGTERM_cases": passed, "all_children_reaped": True})


@contextmanager
def protected():
    saved={s:signal.getsignal(s) for s in (signal.SIGTERM,signal.SIGINT)}
    for s in saved:signal.signal(s,signal.SIG_IGN)
    try:yield
    finally:
        for s,handler in saved.items():signal.signal(s,handler)


def group_memory(pgid):
    resident=0;virtual=0
    for entry in Path("/proc").iterdir():
        if not entry.name.isdecimal():continue
        try:
            if os.getpgid(int(entry.name))!=pgid:continue
            pages=(entry/"statm").read_text().split();page_size=os.sysconf("SC_PAGE_SIZE")
            resident+=int(pages[1])*page_size;virtual+=int(pages[0])*page_size
        except (FileNotFoundError,ProcessLookupError,PermissionError,ValueError,IndexError):continue
    return resident,virtual

def phase(name,argv,seconds,address_space,out,deadline,observations):
    remaining=deadline-time.monotonic();assert remaining>0,"Overall Lean deadline"
    limit=min(seconds,remaining)
    record={"name":name,"argv":list(map(str,argv)),"limit_seconds":limit,
        "address_space_limit_bytes":address_space,"group_rss_watchdog_bytes":4<<30,
        "log_limit_bytes":LOG_CAP,"captured_log_complete":False,"thread_environment":dict(THREAD_ENV)}
    observations.append(record);started=time.monotonic()
    log=out/(name+".log");assert not log.exists()
    def limits():
        resource.setrlimit(resource.RLIMIT_AS,(address_space,address_space))
        resource.setrlimit(resource.RLIMIT_CORE,(0,0))
        resource.setrlimit(resource.RLIMIT_FSIZE,(128<<20,128<<20))
    size=0;peak=0;peak_virtual=0
    try:
        with log.open("xb") as stream:
            with managed_process(list(map(str,argv)),cwd=CASE,stdout=subprocess.PIPE,
                stderr=subprocess.STDOUT,preexec_fn=limits,env={**os.environ,**THREAD_ENV}) as proc:
                selector=selectors.DefaultSelector()
                try:
                    os.set_blocking(proc.stdout.fileno(),False)
                    selector.register(proc.stdout,selectors.EVENT_READ)
                    while selector.get_map() or proc.poll() is None:
                        assert time.monotonic()-started<limit,("Phase deadline",name)
                        resident,virtual=group_memory(proc.pid)
                        peak=max(peak,resident);peak_virtual=max(peak_virtual,virtual)
                        assert peak<=4<<30,("Process group RSS watchdog",name,peak)
                        for key,_ in selector.select(timeout=0.1):
                            block=os.read(key.fileobj.fileno(),BLOCK)
                            if not block:
                                selector.unregister(key.fileobj);continue
                            assert stream.write(block)==len(block);size+=len(block)
                            if size>LOG_CAP:
                                record["log_overflow"]=True
                                raise RuntimeError("Phase log exceeded capture budget: "+name)
                    code=proc.wait(timeout=1);record["returncode"]=code
                    record["captured_log_complete"]=True
                    if code:raise subprocess.CalledProcessError(code,argv)
                finally:
                    selector.close();proc.stdout.close()
        emit("HARD24_LEAN_PHASE",{"name":name,"returncode":0,"seconds":time.monotonic()-started})
    except BaseException:
        record["failed"]=True;raise
    finally:
        record["seconds"]=time.monotonic()-started;record["peak_group_rss_bytes"]=peak
        record["peak_group_virtual_bytes"]=peak_virtual
        if log.exists():record["log"]=meta(log)

def generation():
    report=read((GENERATED/"generation.json").read_bytes())
    assert report["format"]=="HARD131268-EARLY24-LEAN-GENERATION-V1"
    assert report["module"]==MODULE and report["pure_leaf_bindings"]==330
    assert report["direct_H7_bindings"]==112 and report["virtual_book_children"]==[109,109]
    assert report["candidate_rows"]==105 and report["used_supports"]==96
    assert report["initial_X6"]==[0,1,20,60,100,120] and report["before_O5"]==[4,31,33,62,91]
    assert report["reply_O6"]==24 and report["proof_checks"]=="decide +kernel"
    assert report["local_proofs_are_explicit_terms"] is True
    assert report["external_defender_truth_is_not_a_Lean_premise"] is True
    assert report["concrete_Lean_instance"] is False and report["empty_board_claimed"] is False
    assert report["input_authority"]==meta(HERE/"authority.json")
    assert 1<=report["local_proofs"]<=10000 and 1<=report["maximum_local_cells"]<=25
    assert len(report["files"])<=128 and report["total_bytes"]<=16<<20
    actual={str(p.relative_to(ROOT)) for p in GENERATED.glob("*.lean")}
    actual.add(str(AUDIT.relative_to(ROOT)))
    assert set(report["files"])==actual
    assert sum(pin["bytes"] for pin in report["files"].values())==report["total_bytes"]
    for name,pin in report["files"].items():
        path=ROOT/name
        assert path.resolve()==path and not path.is_symlink() and meta(path)==pin
        raw=path.read_bytes()
        assert len(raw)<=4<<20 and b"sorry" not in raw and b"native_decide" not in raw
    return report

def olean_pins(report):
    pins={};total=0
    for name in report["files"]:
        path=ROOT/name
        if path==AUDIT:continue
        relative=path.relative_to(CASE).with_suffix(".olean")
        compiled=CASE/".lake/build/lib/lean"/relative
        assert compiled.is_file() and not compiled.is_symlink() and compiled.stat().st_size<=128<<20
        pin=meta(compiled);pins[str(compiled.relative_to(ROOT))]=pin;total+=pin["bytes"]
    assert total<=512<<20
    return pins

def export(spec,out,receipt):
    assert not _UNREAPED
    check_inputs(spec)
    files={}
    paths=list(sorted(GENERATED.glob("*.lean"))) if GENERATED.exists() else []
    if (GENERATED/"generation.json").is_file():paths.append(GENERATED/"generation.json")
    if AUDIT.is_file():paths.append(AUDIT)
    paths.extend(sorted(p for p in out.iterdir() if p.is_file() and p.name in
        {"toolchain.log","generate.log","build.log","axioms.log","run_receipt.json","failure.txt"}))
    total=0
    for path in paths:
        assert path.resolve()==path and not path.is_symlink()
        assert path.stat().st_size<=LIMITS["max_file_bytes"]
        raw=path.read_bytes();value=raw_meta(raw);total+=len(raw)
        files[str(path.relative_to(ROOT))]={**value,"content":raw.decode("utf-8","strict")}
    assert len(files)<=LIMITS["max_files"] and total<=LIMITS["max_raw_bytes"]
    raw=encoded({"format":"HARD131268-EARLY24-LEAN-FILES-V1","files":files})
    assert len(raw)<=LIMITS["max_envelope_bytes"]
    packed=gzip.compress(raw,compresslevel=9,mtime=0)
    assert len(packed)<=LIMITS["max_gzip_bytes"]
    run=os.environ["GITHUB_RUN_ID"];attempt=os.environ["GITHUB_RUN_ATTEMPT"];head=os.environ["GITHUB_SHA"]
    assert run.isdecimal() and attempt.isdecimal() and re.fullmatch("[0-9a-f]{40}",head)
    assert out.name=="actions-"+run+"-"+attempt
    payload=base64.b64encode(packed).decode();chunks=(len(payload)+4095)//4096
    manifest={"format":"HARD131268-EARLY24-LEAN-LOG-V1","authority":meta(HERE/"authority.json"),
        "source_run":run,"source_attempt":attempt,"source_head":head,"output":str(out.relative_to(ROOT)),
        "concrete_Lean_instance":receipt["concrete_Lean_instance"],
        "complete_singleton_H6_nonloss":receipt["complete_singleton_H6_nonloss"],
        "ordinary_opening_complete":False,"module":MODULE,"files":{k:{a:v[a] for a in ("bytes","sha256")} for k,v in files.items()},
        "raw_file_count":len(files),"total_raw_bytes":total,"envelope":raw_meta(raw),"gzip":raw_meta(packed),
        "chunks":chunks,"limits":LIMITS,"all_children_reaped":True,
        "generated_sources_are_complete":receipt["concrete_Lean_instance"],
        "compiled_olean_bytes_are_reproducible_not_exported":True}
    begin=TAG+"_BEGIN "+encoded(manifest).decode().strip();finish=TAG+"_END "+manifest["gzip"]["sha256"]
    framed=len(begin.encode())+1+len(finish.encode())+1
    framed+=sum(len(TAG+"_CHUNK "+str(i)+" ")+len(payload[4096*i:4096*(i+1)])+1 for i in range(chunks))
    assert framed<=LIMITS["max_stdout_bytes"]
    exact(out/"exports/evidence.json.gz",packed);exact(out/"exports/manifest.json",encoded(manifest))
    print(begin,flush=True)
    for i in range(chunks):print(TAG+"_CHUNK "+str(i)+" "+payload[4096*i:4096*(i+1)],flush=True)
    print(finish,flush=True)
    exact(out/"exports/log_complete.json",encoded({"manifest":meta(out/"exports/manifest.json"),
        "gzip":raw_meta(packed),"application_stdout_bytes":framed,"all_members_emitted":True}))
    return manifest

def run(spec,out):
    assert out.parent==HERE/"runs" and not out.exists()
    assert re.fullmatch(r"actions-[0-9]+-[0-9]+",out.name)
    assert not GENERATED.exists() and not AUDIT.exists()
    assert not (CASE/".lake/build/lib/lean/FiveCube/Hard131268Early24").exists()
    out.mkdir(parents=True)
    lock=(HERE/"writer.lock").open("a");fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    termination_preflight()
    handlers={s:signal.getsignal(s) for s in (signal.SIGTERM,signal.SIGINT)}
    for s in handlers:signal.signal(s,request_stop)
    started=time.monotonic();deadline=started+5400
    receipt={"format":"HARD131268-EARLY24-LEAN-RUN-V1","scope":spec["expected"],
        "authority":meta(HERE/"authority.json"),"basis":spec["basis"],"module":MODULE,
        "concrete_Lean_instance":False,"complete_singleton_H6_nonloss":False,
        "ordinary_opening_complete":False,"phases":[],"failed":True,"required_theorems":spec["required_theorems"],
        "allowed_axioms":["propext","Classical.choice","Quot.sound"],"native_decide_used":False,
        "proof_inputs":spec["files"],"compiled_olean_bytes_are_reproducible_not_exported":True}
    try:
        phase("toolchain",["lean","-j1","-s65536","--version"],120,8<<30,out,deadline,receipt["phases"])
        version=(out/"toolchain.log").read_text();assert re.search(r"version 4\.36\.0(?:[, )])",version)
        receipt["toolchain_version"]=version.strip()
        phase("generate",[sys.executable,"-B",str(HERE/"generate.py"),"--authority-sha256",
            meta(HERE/"authority.json")["sha256"]],630,768<<20,out,deadline,receipt["phases"])
        report=generation()
        phase("build",["lake","build",MODULE+".Strategy"],3600,8<<30,out,deadline,receipt["phases"])
        receipt["compiled_oleans"]=olean_pins(report)
        phase("axioms",["lake","env","lean","-j1","-s65536",str(AUDIT.relative_to(CASE))],900,8<<30,out,deadline,receipt["phases"])
        audit=(out/"axioms.log").read_text()
        matches=re.findall(r"HARD24_AXIOM_AUDIT_OK declarations=(\d+) required=(\d+)",audit)
        assert len(matches)==1 and int(matches[0][0])>0 and int(matches[0][1])==5
        assert generation()==report
        check_inputs(spec)
        receipt.update(concrete_Lean_instance=True,complete_singleton_H6_nonloss=True,failed=False,
            generation=meta(GENERATED/"generation.json"),generated_file_count=len(report["files"]),
            generated_source_bytes=report["total_bytes"],local_proofs=report["local_proofs"],
            audit_checked_declarations=int(matches[0][0]),audit_required_theorems=5)
    except BaseException:
        receipt.update(concrete_Lean_instance=False,complete_singleton_H6_nonloss=False,failed=True)
        exact(out/"failure.txt",traceback.format_exc().encode())
    finally:
        with protected():
            receipt.update(seconds=time.monotonic()-started,
                all_managed_children_stopped_before_export=not _UNREAPED,unreaped_children=sorted(_UNREAPED))
            exact(out/"run_receipt.json",encoded(receipt))
            fcntl.flock(lock,fcntl.LOCK_UN);lock.close()
            if not _UNREAPED:export(spec,out,receipt)
            else:emit("HARD24_LEAN_EXPORT_BLOCKED",{"unreaped_children":sorted(_UNREAPED),"concrete_Lean_instance":False})
        for s,handler in handlers.items():signal.signal(s,handler)
    return 1 if receipt["failed"] or _UNREAPED else 0

def main():
    parser=argparse.ArgumentParser();parser.add_argument("mode",choices=("authenticate","run"))
    parser.add_argument("--authority-sha256",required=True);parser.add_argument("--output",type=Path,required=True)
    args=parser.parse_args();spec=authority(args.authority_sha256);out=args.output.resolve()
    assert out==args.output.absolute() and out.parent==HERE/"runs"
    if args.mode=="authenticate":
        assert not out.exists() and not GENERATED.exists() and not AUDIT.exists()
        print(encoded({"authenticated_files":len(spec["files"])+1,"scope":spec["expected"],
            "concrete_Lean_instance":False}).decode(),end="",flush=True)
    else:return run(spec,out)
    return 0

def entrypoint():
    try:return main()
    except BaseException:
        # The log collector can reorder stderr relative to stdout. Keep any final
        # failure diagnostic on stdout, after the envelope or before its start.
        # An interrupted envelope remains invalid; never emit an uncaught traceback.
        try:
            emit("HARD24_LEAN_RUNNER_FAILURE",{"concrete_Lean_instance":False,
                "traceback_tail":traceback.format_exc()[-4096:]})
        except BaseException:
            pass
        return 1

if __name__=="__main__":raise SystemExit(entrypoint())
