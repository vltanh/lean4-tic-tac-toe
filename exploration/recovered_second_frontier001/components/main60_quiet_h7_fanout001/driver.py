"""Independent quiet-H7 batch launch with stopped lossless candidate/subset export."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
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
import time
import boundary as b
g=b.g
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
    emit("MAIN60_TERMINATION_PREFLIGHT",
         {"candidate_only": True, "complete_source": False,
          "real_SIGTERM_cases": passed, "all_children_reaped": True})

def diagnostics(out):
    path=b.HERE/"diagnostics"/out.name
    assert path.resolve()==path and not path.is_symlink()
    return path

def status(spec,out):
    if not (out/"candidate.json").is_file() or not (out/"report.json").is_file():
        return {"present":False,"complete_indices":[],"unknown_indices":spec["selected_indices"],
                "complete_candidate":False,"ready_for_cold":False}
    candidate=b.load(out/"candidate.json");report=b.load(out/"report.json")
    pre=b.load(out/"preflight.json");target=b.load(out/"targets.json")
    tasks=g.task_map(target["targets"])
    assert sorted(tasks)==spec["selected_indices"] and target["targets"]==pre["targets"]
    assert target["batch"]==pre["batch"]==candidate["batch"]==report["batch"]==spec["active_batch"]
    assert pre["format"]=="MAIN60-QUIET-H7-FANOUT-PREFLIGHT-V1" and pre["complete_preflight"] is True
    assert pre["inputs"]==b.prepared_inputs(spec,out)
    assert pre["target_file"]==b.meta(out/"targets.json")
    assert pre["mask_hints"]==b.meta(out/"mask_hints.json")
    pins={**pre["inputs"],**{str((out/name).relative_to(b.ROOT)):b.meta(out/name)
          for name in ("preflight.json","mask_hints.json","targets.json")}}
    lease=b.load(out/"inputs.json")
    assert lease["format"]=="MAIN60-QUIET-H7-FANOUT-LEASE-V1"
    assert lease["targets"]==g.tasks(pre["targets"]) and lease["inputs"]==dict(sorted(pins.items()))
    assert lease["batch"]==spec["active_batch"]
    assert report["inputs"]==dict(sorted(pins.items()))
    assert candidate["format"]=="MAIN60-QUIET-H7-FANOUT-CANDIDATE-V1"
    assert candidate["candidate_only"] is True and candidate["complete_source"] is False
    assert candidate["target_indices"]==sorted(tasks) and candidate["base_x"]==sorted(g.BASE)
    assert candidate["before_o6"]==sorted(g.BEFORE)
    unknown=candidate["unknown_indices"]
    assert isinstance(unknown,list) and all(type(i) is int and i in tasks for i in unknown)
    assert unknown==sorted(set(unknown))
    complete=sorted(set(tasks)-set(unknown))
    assert set(candidate["entries"])=={str(i) for i in complete}
    for index in complete:
        entry=candidate["entries"][str(index)]
        assert set(entry)=={"reply","policy"} and type(entry["reply"]) is int
        assert entry["reply"] in g.safe_replies(g.cells(tasks[index]["x7"]),g.BEFORE)
        assert g.flat(entry["policy"]),"This launch admits new flat policies only"
    assert candidate["complete_candidate"]==(not unknown)
    assert report["format"]=="MAIN60-QUIET-H7-FANOUT-SEARCH-REPORT-V1"
    assert report["candidate_only"] is True and report["complete_source"] is False
    assert report["complete_indices"]==complete and report["unknown_indices"]==unknown
    assert report["complete_roots"]==len(complete) and report["targets"]==len(tasks)
    assert report["whole_main60_complete"] is False
    assert report["statistics"]["total_saved_starts"]<=1536
    matches=(report["positive"]==b.meta(out/"positive.jsonl")
             and report["attempts"]==b.meta(out/"attempts.jsonl")
             and report["lease_sha256"]==b.meta(out/"inputs.json")["sha256"])
    ready=bool(complete) and matches and report["resume_complete"] is True
    ready=ready and report["runtime_restored"] is True and report["error"] is None
    return {"present":True,"complete_indices":complete,"unknown_indices":unknown,
            "complete_candidate":not unknown,"journal_matches":matches,
            "ready_for_cold":ready,"requested_stop":report["requested_stop"],
            "resume_complete":report["resume_complete"],
            "runtime_restored":report["runtime_restored"],"error":report["error"],
            "native_query_starts":report["statistics"]["total_saved_starts"]}

def checked_receipt(spec,out,current):
    if not (out/"verified.json").exists():return None
    assert current["ready_for_cold"]
    receipt=b.load(out/"verified.json")
    assert receipt["format"]=="MAIN60-QUIET-H7-FANOUT-COLD-SUBSET-V1"
    assert receipt["complete_exact_subset"] is True and receipt["target_count"]==len(spec["selected_indices"])
    assert receipt["batch"]==spec["active_batch"] and receipt["batch_count"]==g.BATCH_COUNT
    assert receipt["complete_indices"]==current["complete_indices"]
    assert receipt["unknown_indices"]==current["unknown_indices"]
    assert receipt["root_count"]==len(current["complete_indices"])>0
    assert receipt["all_target_roots_complete"]==(not current["unknown_indices"])
    assert receipt["base_x"]==sorted(g.BASE) and receipt["before_o6"]==sorted(g.BEFORE)
    assert receipt["whole_main60_complete"] is False and receipt["new_opening_claimed"] is False
    assert receipt["fresh_every_actual_terminal"] is True and receipt["flat_certificate_reduction_checked"] is True
    assert receipt["no_OWIN_shortcut"] is True and receipt["full_board_DRAW_only"] is True
    assert receipt["runtime_restored"] is True
    assert receipt["actual_terminal_occurrences"]==receipt["root_count"]
    assert receipt["actual_callbacks"]==receipt["finite_nodes"]==receipt["max_reply_remaining"]==0
    assert receipt["remaining_by_root"]=={str(i):0 for i in current["complete_indices"]}
    assert [p["index"] for p in receipt["pure_continuation_fixtures"]]==current["complete_indices"]
    assert all(p["result"]=="DRAW" and p["continued_checks"]>0 for p in receipt["pure_continuation_fixtures"])
    pins={str((b.HERE/"authority.json").relative_to(b.ROOT)):b.meta(b.HERE/"authority.json")}
    for name,pin in spec["files"].items():
        if name in spec["pilot_source"]["proof_inputs"] or name==spec["pilot_source"]["receipt"] or name.startswith("ordinary-5x5x5/") or name in (
                str((b.HERE/"cold.py").relative_to(b.ROOT)),str((b.HERE/"geometry.py").relative_to(b.ROOT)),
                *[spec["target_source"][k] for k in ("receipt","remaining","report","seed")]):
            pins[name]=b.part(pin)
    for name in ("candidate.json","report.json","inputs.json","positive.jsonl","attempts.jsonl","targets.json"):
        pins[str((out/name).relative_to(b.ROOT))]=b.meta(out/name)
    assert len(pins)==40 and receipt["proof_inputs"]==dict(sorted(pins.items()))
    assert set(receipt["loaded_repository_python"])<=set(pins)
    b.recheck(pins)
    return receipt

def immutable(path,raw):
    if path.exists():
        assert path.is_file() and not path.is_symlink() and path.read_bytes()==raw
    else:b.exact(path,raw)

def export(spec,out):
    pins=b.inputs(spec);b.recheck(pins)
    out.mkdir(parents=True,exist_ok=True)
    lock=(out/"writer.lock").open("a")
    fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    old_mask=signal.pthread_sigmask(signal.SIG_BLOCK,{signal.SIGTERM,signal.SIGINT})
    try:
        files={};total=0;logs={};reproducible_hints={}
        def add(name,raw):
            nonlocal total
            assert name not in files and not Path(name).is_absolute() and ".." not in Path(name).parts
            total+=len(raw);assert len(raw)<=16<<20 and total<=32<<20
            files[name]={**raw_meta(raw),"encoding":"base64","content":base64.b64encode(raw).decode()}
        for path in sorted(out.iterdir()):
            assert not path.is_symlink()
            if path.is_file() and path.name!="writer.lock":
                add(path.name,path.read_bytes())
            else:assert path.name in ("writer.lock","exports")
        logdir=diagnostics(out)
        if logdir.exists():
            assert logdir.is_dir() and not logdir.is_symlink()
            for path in sorted(logdir.glob("*.log")):
                assert path.is_file() and path.resolve()==path and not path.is_symlink()
                pin=b.meta(path)
                with path.open("rb") as stream:
                    stream.seek(max(0,pin["bytes"]-65536));tail=stream.read()
                name="diagnostics/"+path.name+".tail"
                add(name,tail)
                logs[path.name]={"full":pin,"tail":raw_meta(tail),
                                "full_in_artifact":True,"truncated":pin["bytes"]>len(tail)}
        current=receipt=None;validation_error=None;target_summary=None
        try:
            current=status(spec,out)
            receipt=checked_receipt(spec,out,current)
            if (out/"targets.json").is_file():
                target_summary=g.tasks(b.load(out/"targets.json")["targets"])
                assert [row["index"] for row in target_summary]==spec["selected_indices"]
        except BaseException as exc:
            validation_error=type(exc).__name__+": "+str(exc)
        value={"format":"MAIN60-QUIET-H7-FANOUT-EXPORT-V1","candidate_only":True,"complete_source":False,
               "whole_main60_complete":False,"source_head":os.environ.get("GITHUB_SHA"),
               "source_run":os.environ.get("GITHUB_RUN_ID"),"source_attempt":os.environ.get("GITHUB_RUN_ATTEMPT"),
               "output":str(out.relative_to(b.ROOT)),"batch":spec["active_batch"],"batch_count":g.BATCH_COUNT,
               "authority":b.meta(b.HERE/"authority.json"),
               "inputs":pins,"selected_indices":spec["selected_indices"],
               "targets":target_summary,
               "files":files,"diagnostics":logs,"reproducible_hint_files":reproducible_hints,
               "candidate_status":current,"candidate_validation_error":validation_error,
               "complete_exact_subset":receipt is not None,
               "cold_checked_indices":[] if receipt is None else receipt["complete_indices"],
               "all_target_roots_complete":receipt is not None and receipt["all_target_roots_complete"],
               "all_new_candidate_and_journal_bytes_preserved":True,
               "partial_or_torn_files_do_not_establish_validity":True}
        raw=b.encoded(value);assert len(raw)<=48<<20
        packed=gzip.compress(raw,compresslevel=9,mtime=0);assert len(packed)<=8<<20
        header={"format":"MAIN60-QUIET-H7-FANOUT-LOG-V1","gzip":raw_meta(packed),"json":raw_meta(raw),
                "members":len(files),"batch":spec["active_batch"],"batch_count":g.BATCH_COUNT,
                "candidate_only":True,"complete_source":False,
                "complete_exact_subset":receipt is not None,
                "all_target_roots_complete":value["all_target_roots_complete"]}
        folder=out/"exports"/header["gzip"]["sha256"];folder.mkdir(parents=True,exist_ok=True)
        immutable(folder/"bundle.json.gz",packed);immutable(folder/"manifest.json",b.encoded(header))
        text=base64.b64encode(packed).decode();chunks=(len(text)+4095)//4096
        emit("MAIN60_QUIET_H7_FANOUT_BEGIN",{**header,"chunks":chunks})
        for i in range(chunks):
            print("MAIN60_QUIET_H7_FANOUT_CHUNK "+str(i)+" "+text[4096*i:4096*(i+1)],flush=True)
        print("MAIN60_QUIET_H7_FANOUT_END "+header["gzip"]["sha256"],flush=True)
        immutable(folder/"log_complete.json",b.encoded(header))
    finally:
        fcntl.flock(lock,fcntl.LOCK_UN);lock.close()
        signal.pthread_sigmask(signal.SIG_SETMASK,old_mask)

def run(spec,out,authority_sha256):
    global _CLEANING
    assert not out.exists() and not diagnostics(out).exists()
    termination_preflight()
    logs=diagnostics(out);logs.mkdir(parents=True,exist_ok=False)
    started=time.monotonic();end=started+2700
    records=[];error=None;finished=False;current=None;receipt=None
    handlers={sig:signal.getsignal(sig) for sig in (signal.SIGTERM,signal.SIGINT)}
    for sig in handlers:signal.signal(sig,request_stop)
    def child(label,script,extra,maximum):
        remaining=end-time.monotonic()
        assert remaining>0,"Overall quiet H7 batch deadline"
        timeout=min(maximum,remaining)
        argv=[sys.executable,"-B","-u",str(b.HERE/script),"--authority-sha256",authority_sha256,
              "--output",str(out),"--batch",str(spec["active_batch"]),*extra]
        log=logs/(label+".log");before=time.monotonic()
        record={"stage":label,"argv":argv,"timeout_seconds":timeout,"returncode":None}
        records.append(record)
        try:
            with log.open("xb") as stream:
                with managed_process(argv,cwd=b.ROOT,stdout=stream,stderr=subprocess.STDOUT,
                                     env={**os.environ,"PYTHONDONTWRITEBYTECODE":"1"}) as proc:
                    record["returncode"]=proc.wait(timeout=timeout)
            if record["returncode"]!=0:
                raise RuntimeError("Child failed: "+label+" code "+str(record["returncode"]))
        finally:
            record["seconds"]=time.monotonic()-before
            if log.exists():
                record["log"]=b.meta(log)
                with log.open("rb") as stream:
                    stream.seek(max(0,record["log"]["bytes"]-65536));tail=stream.read()
                print("MAIN60_QUIET_H7_FANOUT_DIAGNOSTIC_BEGIN "+label,flush=True)
                print(tail.decode("utf-8",errors="replace"),end="",flush=True)
                print("\nMAIN60_QUIET_H7_FANOUT_DIAGNOSTIC_END "+label,flush=True)
    try:
        child("prepare","prepare.py",[],660)
        preflight=b.load(out/"preflight.json")
        assert preflight["complete_preflight"] is True and preflight["runtime_restored"] is True
        assert preflight["inputs"]==b.prepared_inputs(spec,out) and preflight["native_queries"]==0
        for profile in range(3):
            child("profile"+str(profile),"search.py",["--profile",str(profile)],360)
            current=status(spec,out)
            assert current["present"] and current["resume_complete"] is True
            assert current["runtime_restored"] is True and current["error"] is None
            assert current["requested_stop"] is False
            if current["complete_candidate"]:break
        if current["ready_for_cold"]:
            child("cold","cold.py",[],660)
            receipt=checked_receipt(spec,out,current)
            assert receipt is not None
        finished=True
    except BaseException as exc:
        error={"type":type(exc).__name__,"message":str(exc)}
        raise
    finally:
        # Every managed child group has been killed and reaped before this point.
        _CLEANING=True
        try:
            out.mkdir(parents=True,exist_ok=True)
            result={"format":"MAIN60-QUIET-H7-FANOUT-RUN-V1","candidate_only":True,"complete_source":False,
                    "whole_main60_complete":False,"completed_bounded_run":finished,
                    "error":error,"stages":records,"seconds":time.monotonic()-started,
                    "run_budget_seconds":2700,"child_caps":{"prepare":660,"profile":360,"cold":660},
                    "native_query_budget":1536,"profile_query_seconds":170,"rss_kib":245760,
                    "batch":spec["active_batch"],"batch_count":g.BATCH_COUNT,
                    "source_head":os.environ.get("GITHUB_SHA"),"source_run":os.environ.get("GITHUB_RUN_ID"),
                    "source_attempt":os.environ.get("GITHUB_RUN_ATTEMPT"),
                    "complete_exact_subset":receipt is not None,
                    "all_target_roots_complete":receipt is not None and receipt["all_target_roots_complete"]}
            b.atomic(out/"run_result.json",result)
            b.recheck(b.inputs(spec))
            export(spec,out)
        finally:
            for sig,handler in handlers.items():signal.signal(sig,handler)
            _CLEANING=False

def main():
    p=argparse.ArgumentParser()
    p.add_argument("mode",choices=("authenticate","run","export"))
    p.add_argument("--authority-sha256",required=True)
    p.add_argument("--output",type=Path,required=True);p.add_argument("--batch",type=int,required=True)
    a=p.parse_args();spec=g.bind_batch(b.authenticate(a.authority_sha256),a.batch)
    out=b.output(a.output.resolve(),a.batch);assert out==a.output.absolute()
    assert spec["run_budget_seconds"]==2700
    assert spec["child_caps"]=={"prepare":660,"profile":360,"cold":660}
    if a.mode=="authenticate":
        assert not out.exists() and not diagnostics(out).exists()
        emit("MAIN60_QUIET_H7_FANOUT_AUTHENTICATED",{"inputs":len(b.inputs(spec)),"batch":spec["active_batch"],"targets":len(spec["selected_indices"]),
             "candidate_only":True,"whole_main60_complete":False})
    elif a.mode=="run":
        run(spec,out,a.authority_sha256)
    else:
        export(spec,out)

if __name__=="__main__":main()
