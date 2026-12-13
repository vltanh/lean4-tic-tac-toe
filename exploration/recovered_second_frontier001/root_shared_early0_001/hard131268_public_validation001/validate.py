"""Fresh public-tree compilation of the accepted concrete hard24 Lean sources."""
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
import tempfile
import time
import traceback
HERE=Path(__file__).resolve().parent
DRIVER_ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
ROOT=None
CASE=None
GENERATED=None
AUDIT=None
MODULE="FiveCube.Hard131268Early24"
THEOREM=MODULE+".nonloss_before_O6"
PUBLIC_BASE="e0434aa29996b9a4b6d7f8a09c3a5b4ef21f584b"
TAG="HARD24_PUBLIC_LEAN_EVIDENCE"
LOG_CAP=2<<20
BLOCK=65536
THREAD_ENV={"LEAN_NUM_THREADS":"1","LEAN_STACK_SIZE_KB":"65536","LEAN_MAIN_USE_THREAD":"1"}
LIMITS={"max_files":8,"max_file_bytes":4<<20,"max_raw_bytes":8<<20,
    "max_envelope_bytes":20<<20,"max_gzip_bytes":8<<20,"max_stdout_bytes":12<<20}
RESOURCE_PLAN={"overall_seconds":7200,"phase_seconds":{"toolchain":120,"build":5400,"axioms":900},"address_space_bytes_per_process":8589934592,"group_rss_watchdog_bytes":4294967296,"group_rss_poll_seconds":0.1,"log_bytes_per_phase":2097152,"thread_environment":{"LEAN_NUM_THREADS":"1","LEAN_STACK_SIZE_KB":"65536","LEAN_MAIN_USE_THREAD":"1"},"compiled_olean_total_bytes":536870912,"outer_timeout_seconds":7260,"workflow_gate_step_minutes":123,"workflow_job_minutes":150,"compiler_arguments":["-j1","-DElab.async=false"],"fresh_public_project_objects_required":True}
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
    path=Path(path);assert path.resolve()==path and path.is_relative_to(HERE) and not path.is_symlink()
    path.parent.mkdir(parents=True,exist_ok=True)
    if path.exists():assert path.read_bytes()==raw;return
    temporary=path.with_name(path.name+".next");assert not temporary.exists()
    with temporary.open("xb") as stream:
        assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
    os.replace(temporary,path)
def checked_file(root,name,pin):
    rel=Path(name);path=root/rel
    assert name and not rel.is_absolute() and str(rel)==name and ".." not in rel.parts and "\\" not in name
    assert path.resolve()==path and path.is_file() and not path.is_symlink()
    assert path.stat().st_size==pin["bytes"]<=8<<20
    raw=path.read_bytes()
    assert raw_meta(raw)=={k:pin[k] for k in ("bytes","sha256")}
    assert hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()==pin["git_blob"]
    return raw
def git_bytes(*args):
    def limits():
        resource.setrlimit(resource.RLIMIT_FSIZE,(2<<20,2<<20))
        resource.setrlimit(resource.RLIMIT_CORE,(0,0))
    with tempfile.TemporaryFile() as stdout,tempfile.TemporaryFile() as stderr:
        with managed_process(["git",*args],cwd=ROOT,stdout=stdout,stderr=stderr,preexec_fn=limits) as proc:
            assert proc.wait(timeout=30)==0,("Git metadata failed",args)
        stdout.seek(0);raw=stdout.read((2<<20)+1);assert len(raw)<=2<<20
        return raw
def check_inputs(spec):
    assert git_bytes("rev-parse","HEAD").decode().strip()==spec["candidate"]["head_sha"]
    assert git_bytes("rev-parse","HEAD^{tree}").decode().strip()==spec["candidate"]["tree_sha"]
    parents=git_bytes("rev-list","--parents","-n","1","HEAD").decode().split()
    assert parents==[spec["candidate"]["head_sha"],PUBLIC_BASE]
    assert git_bytes("diff","--exit-code","--no-ext-diff","--",".")==b""
    assert git_bytes("diff","--cached","--exit-code","--no-ext-diff","--",".")==b""
    assert git_bytes("ls-files","-z","*.olean","*.ilean")==b""
    raw=git_bytes("diff-tree","-r","--no-commit-id","--no-abbrev","--raw","-z","--no-renames",PUBLIC_BASE,"HEAD")
    fields=raw.split(b"\0");assert fields.pop()==b""
    assert len(fields)%2==0
    changes={}
    for at in range(0,len(fields),2):
        mode0,mode1,old,new,status=fields[at].decode().split()
        assert mode0.startswith(":") and mode1=="100644" and status in ("A","M")
        path=fields[at+1].decode("utf-8","strict")
        assert path not in changes
        assert mode0==(":000000" if status=="A" else ":100644")
        changes[path]={"status":status,"old_git_blob":old,"new_git_blob":new}
    assert changes==spec["expected_git_diff"]
    for name,pin in spec["code"].items():checked_file(DRIVER_ROOT,name,pin)
    for name,pin in spec["public_files"].items():checked_file(ROOT,name,pin)
    manifest=read(checked_file(ROOT,spec["certificate_manifest"]["path"],spec["certificate_manifest"]))
    assert manifest["format"]=="HARD131268-EARLY24-PUBLIC-CERTIFICATE-MANIFEST-V1"
    assert manifest["research_compilation_accepted"] is True
    assert manifest["public_base_at_preparation"]==PUBLIC_BASE
    assert manifest["theorem"]==THEOREM and manifest["ordinary_opening_complete"] is False
    assert manifest["fresh_integrated_public_build_and_axiom_audit_required"] is True
    assert manifest["allowed_axioms"]==spec["allowed_axioms"]
    assert manifest["required_theorems"]==spec["required_theorems"]
    assert manifest["scope"]==spec["scope"] and manifest["sources"]==spec["source_files"]
    assert manifest["preserve_public_foundation_git_ids"]==spec["public_foundations"]
    assert manifest["research_source"]==spec["accepted_research_source"]
    assert 1<=manifest["source_files"]<=128 and manifest["source_bytes"]<=16<<20
    assert manifest["source_files"]==len(spec["source_files"])
    assert manifest["source_bytes"]==sum(p["bytes"] for p in spec["source_files"])
    for item in spec["source_files"]:
        name=item["path"];assert name.endswith(".lean")
        assert name.startswith("ordinary-5x5x5/FiveCube/Hard131268Early24/") or name=="ordinary-5x5x5/scripts/AuditHard131268Early24.lean"
        raw=checked_file(ROOT,name,item)
        assert b"sorry" not in raw and b"native_decide" not in raw
    for name,blob in spec["public_foundations"].items():
        assert spec["public_files"][name]["git_blob"]==blob and name not in changes
    assert (ROOT/"lean-toolchain").read_text()==(CASE/"lean-toolchain").read_text()=="leanprover/lean4:v4.36.0\n"
    assert 'moreLeanArgs = ["-j1", "-DElab.async=false"]' in (ROOT/"lakefile.toml").read_text()
    assert 'moreLeanArgs = ["-j1", "-DElab.async=false"]' in (CASE/"lakefile.toml").read_text()
    assert "import FiveCube.Hard131268Early24.Strategy\n" in (CASE/"FiveCube.lean").read_text()
    return {"candidate":spec["candidate"],"public_base":PUBLIC_BASE,
        "changed_files":len(changes),"public_files":len(spec["public_files"]),
        "preserved_foundations":len(spec["public_foundations"]),"accepted_Lean_sources":len(spec["source_files"]),
        "tracked_tree_clean":True,"compiled_objects_tracked":False}
def authority(expected,candidate_root):
    global ROOT,CASE,GENERATED,AUDIT
    ROOT=candidate_root.resolve();assert ROOT==candidate_root.absolute() and ROOT.is_dir() and not ROOT.is_symlink()
    assert ROOT!=DRIVER_ROOT and not ROOT.is_relative_to(DRIVER_ROOT) and not DRIVER_ROOT.is_relative_to(ROOT)
    CASE=ROOT/"ordinary-5x5x5";GENERATED=CASE/"FiveCube/Hard131268Early24";AUDIT=CASE/"scripts/AuditHard131268Early24.lean"
    path=HERE/"authority.json";assert path.is_file() and not path.is_symlink() and path.stat().st_size<=1<<20
    raw=path.read_bytes();assert hashlib.sha256(raw).hexdigest()==expected
    spec=read(raw)
    assert spec["format"]=="HARD24-PUBLIC-VALIDATION-AUTHORITY-V1" and spec["prefix"]==str(HERE.relative_to(DRIVER_ROOT))
    assert spec["public_base"]==PUBLIC_BASE and spec["module"]==MODULE and spec["theorem"]==THEOREM
    assert spec["concrete_public_Lean_instance"] is False and spec["ordinary_opening_complete"] is False
    assert spec["expected_phases"]==["toolchain","build","axioms"] and spec["limits"]==LIMITS
    assert spec["resource_plan"]==RESOURCE_PLAN
    assert spec["allowed_axioms"]==["propext","Classical.choice","Quot.sound"] and len(spec["required_theorems"])==5
    assert spec["scope"]=={"H6_index":131268,"H6_roots":1,"reply_O6":24,"H7_interfaces":113,
        "direct_H7_bindings":112,"virtual_books":2,"virtual_children":[109,109],"pure_leaf_bindings":330,"candidate_rows":105,"used_supports":96}
    assert set(spec["code"])=={str((HERE/"validate.py").relative_to(DRIVER_ROOT))}
    assert len(spec["public_foundations"])==22
    assert re.fullmatch("[0-9a-f]{40}",spec["candidate"]["head_sha"])
    assert re.fullmatch("[0-9a-f]{40}",spec["candidate"]["tree_sha"])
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
    emit("HARD24_PUBLIC_LEAN_TERMINATION_PREFLIGHT",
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
        emit("HARD24_PUBLIC_LEAN_PHASE",{"name":name,"returncode":0,"seconds":time.monotonic()-started})
    except BaseException:
        record["failed"]=True;raise
    finally:
        record["seconds"]=time.monotonic()-started;record["peak_group_rss_bytes"]=peak
        record["peak_group_virtual_bytes"]=peak_virtual
        if log.exists():record["log"]=meta(log)

def compiled_pins(spec):
    names=[p["path"] for p in spec["source_files"] if p["path"]!="ordinary-5x5x5/scripts/AuditHard131268Early24.lean"]
    names+=list(spec["public_foundations"])+["ordinary-5x5x5/FiveCube.lean"]
    pins={};total=0
    for name in sorted(set(names)):
        path=ROOT/name
        if path.is_relative_to(CASE):
            compiled=CASE/".lake/build/lib/lean"/path.relative_to(CASE).with_suffix(".olean")
        else:
            compiled=ROOT/".lake/build/lib/lean"/path.relative_to(ROOT).with_suffix(".olean")
        assert compiled.resolve()==compiled and compiled.is_file() and not compiled.is_symlink()
        assert compiled.stat().st_size<=128<<20
        pin=meta(compiled);pins[str(compiled.relative_to(ROOT))]=pin;total+=pin["bytes"]
    assert total<=512<<20
    return pins

def export(spec,out,receipt):
    assert not _UNREAPED
    check_inputs(spec)
    allowed={"toolchain.log","build.log","axioms.log","input_audit.json","run_receipt.json","failure.txt"}
    paths=sorted(p for p in out.iterdir() if p.is_file() and p.name in allowed)
    if receipt["concrete_public_Lean_instance"]:
        assert {p.name for p in paths}==allowed-{"failure.txt"}
    files={};total=0
    for path in paths:
        assert path.resolve()==path and not path.is_symlink()
        assert path.stat().st_size<=LIMITS["max_file_bytes"]
        raw=path.read_bytes();value=raw_meta(raw);total+=len(raw)
        files[str(path.relative_to(DRIVER_ROOT))]={**value,"content":raw.decode("utf-8","strict")}
    assert len(files)<=LIMITS["max_files"] and total<=LIMITS["max_raw_bytes"]
    raw=encoded({"format":"HARD24-PUBLIC-VALIDATION-FILES-V1","files":files})
    assert len(raw)<=LIMITS["max_envelope_bytes"]
    packed=gzip.compress(raw,compresslevel=9,mtime=0);assert len(packed)<=LIMITS["max_gzip_bytes"]
    run=os.environ["GITHUB_RUN_ID"];attempt=os.environ["GITHUB_RUN_ATTEMPT"];head=os.environ["GITHUB_SHA"]
    assert run.isdecimal() and attempt.isdecimal() and re.fullmatch("[0-9a-f]{40}",head)
    assert out.name=="actions-"+run+"-"+attempt
    payload=base64.b64encode(packed).decode();chunks=(len(payload)+4095)//4096
    manifest={"format":"HARD24-PUBLIC-VALIDATION-LOG-V1","authority":meta(HERE/"authority.json"),
        "source_run":run,"source_attempt":attempt,"source_head":head,"output":str(out.relative_to(DRIVER_ROOT)),
        "candidate":spec["candidate"],"public_base":PUBLIC_BASE,"theorem":THEOREM,
        "concrete_public_Lean_instance":receipt["concrete_public_Lean_instance"],
        "complete_singleton_H6_nonloss":receipt["complete_singleton_H6_nonloss"],
        "ordinary_opening_complete":False,"files":{k:{a:v[a] for a in ("bytes","sha256")} for k,v in files.items()},
        "raw_file_count":len(files),"total_raw_bytes":total,"envelope":raw_meta(raw),"gzip":raw_meta(packed),
        "chunks":chunks,"limits":LIMITS,"all_children_reaped":True,
        "literal_sources_preserved_in_candidate_commit":True,"compiled_olean_bytes_reproducible_not_exported":True}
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
    out.mkdir(parents=True)
    lock=(HERE/"writer.lock").open("a");fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    termination_preflight()
    handlers={s:signal.getsignal(s) for s in (signal.SIGTERM,signal.SIGINT)}
    for s in handlers:signal.signal(s,request_stop)
    started=time.monotonic();deadline=started+7200
    receipt={"format":"HARD24-PUBLIC-VALIDATION-RUN-V1","scope":spec["scope"],
        "authority":meta(HERE/"authority.json"),"candidate":spec["candidate"],"public_base":PUBLIC_BASE,
        "module":MODULE,"theorem":THEOREM,"concrete_public_Lean_instance":False,
        "complete_singleton_H6_nonloss":False,"ordinary_opening_complete":False,"phases":[],"failed":True,
        "required_theorems":spec["required_theorems"],"allowed_axioms":spec["allowed_axioms"],"resource_plan":RESOURCE_PLAN,
        "native_decide_used":False,"public_files":spec["public_files"],"validation_code":spec["code"],
        "research_source":spec["accepted_research_source"],"candidate_source_manifest":spec["certificate_manifest"],
        "public_ref_changed_by_validator":False,"compiled_olean_bytes_reproducible_not_exported":True}
    try:
        assert not (ROOT/".lake/build").exists() and not (CASE/".lake/build").exists()
        assert git_bytes("ls-files","--others","--exclude-standard","-z")==b""
        initial=check_inputs(spec);initial["fresh_root_and_FiveCube_build_directories_absent"]=True
        exact(out/"input_audit.json",encoded(initial))
        phase("toolchain",["lean","-j1","-s65536","--version"],120,8<<30,out,deadline,receipt["phases"])
        version=(out/"toolchain.log").read_text();assert re.search(r"version 4\.36\.0(?:[, )])",version)
        receipt["toolchain_version"]=version.strip()
        phase("build",["lake","build","FiveCube"],5400,8<<30,out,deadline,receipt["phases"])
        receipt["compiled_oleans"]=compiled_pins(spec)
        phase("axioms",["lake","env","lean","-j1","-s65536",str(AUDIT.relative_to(CASE))],900,8<<30,out,deadline,receipt["phases"])
        audit=(out/"axioms.log").read_text()
        matches=re.findall(r"HARD24_AXIOM_AUDIT_OK declarations=(\d+) required=(\d+)",audit)
        assert len(matches)==1 and int(matches[0][0])>0 and int(matches[0][1])==5
        final=check_inputs(spec);assert final=={k:v for k,v in initial.items() if k!="fresh_root_and_FiveCube_build_directories_absent"}
        receipt.update(concrete_public_Lean_instance=True,complete_singleton_H6_nonloss=True,failed=False,
            audit_checked_declarations=int(matches[0][0]),audit_required_theorems=5,
            whole_public_FiveCube_library_built=True,all22_public_foundations_preserved=True,
            fresh_root_and_FiveCube_builds=True,accepted_sources_unchanged=True,
            input_audit=meta(out/"input_audit.json"))
    except BaseException:
        receipt.update(concrete_public_Lean_instance=False,complete_singleton_H6_nonloss=False,failed=True)
        exact(out/"failure.txt",traceback.format_exc().encode())
    finally:
        with protected():
            receipt.update(seconds=time.monotonic()-started,
                all_managed_children_stopped_before_export=not _UNREAPED,unreaped_children=sorted(_UNREAPED))
            exact(out/"run_receipt.json",encoded(receipt))
            fcntl.flock(lock,fcntl.LOCK_UN);lock.close()
            if not _UNREAPED:export(spec,out,receipt)
            else:emit("HARD24_PUBLIC_LEAN_EXPORT_BLOCKED",{"unreaped_children":sorted(_UNREAPED),"concrete_public_Lean_instance":False})
        for s,handler in handlers.items():signal.signal(s,handler)
    return 1 if receipt["failed"] or _UNREAPED else 0

def main():
    parser=argparse.ArgumentParser();parser.add_argument("mode",choices=("authenticate","run"))
    parser.add_argument("--authority-sha256",required=True);parser.add_argument("--candidate-root",type=Path,required=True)
    parser.add_argument("--output",type=Path,required=True)
    args=parser.parse_args();spec=authority(args.authority_sha256,args.candidate_root);out=args.output.resolve()
    assert out==args.output.absolute() and out.parent==HERE/"runs"
    if args.mode=="authenticate":
        assert not out.exists()
        emit("HARD24_PUBLIC_LEAN_INPUTS",{"candidate":spec["candidate"],"public_base":PUBLIC_BASE,
            "public_files":len(spec["public_files"]),"concrete_public_Lean_instance":False})
    else:return run(spec,out)
    return 0

def entrypoint():
    try:return main()
    except BaseException:
        try:
            emit("HARD24_PUBLIC_LEAN_RUNNER_FAILURE",{"concrete_public_Lean_instance":False,
                "traceback_tail":traceback.format_exc()[-4096:]})
        except BaseException:
            pass
        return 1

if __name__=="__main__":raise SystemExit(entrypoint())
