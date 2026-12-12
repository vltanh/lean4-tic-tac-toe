#!/usr/bin/env python3
"""Bounded, restartable quiet33 candidate recovery. Never emits a source receipt."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import base64
import gzip
import hashlib
import io
import json
import os
from pathlib import Path, PurePosixPath
import shutil
import signal
import subprocess
import sys
import tarfile
import time
import traceback
from contextlib import contextmanager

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

HERE=Path(__file__).resolve().parent
PREFIX="exploration/recovered_second_frontier001/winning_attack/shared_early33_001/recovery_candidate001/"
BASE="5279888b1570ea6da9961609257b2dcfebdc423f"
BASIS_BLOB="eecbe4f5da05ecc818a2595af2f0b8888bf459f9"
BASIS_PIN={"bytes":100258,"sha256":"7660d627f4576519837e837c5320899a6b3781d1461d471789b43eb6c25c3f36"}
RESUME_FILES={"inputs.json","positive.jsonl","attempts.jsonl","restart.json"}

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()
def read(raw):
    def pairs(items):
        out=dict(items);assert len(out)==len(items),"Duplicate JSON keys";return out
    def bad(value):raise ValueError(value)
    return json.loads(raw,object_pairs_hook=pairs,parse_constant=bad)
def meta(raw):
    return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}
def file_meta(path):
    h=hashlib.sha256();size=0
    with Path(path).open("rb")as stream:
        for block in iter(lambda:stream.read(1<<20),b""):h.update(block);size+=len(block)
    return {"bytes":size,"sha256":h.hexdigest()}
def git_blob(raw):
    return hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()
def safe(root,name):
    p=PurePosixPath(name)
    assert not p.is_absolute()and ".."not in p.parts and str(p)==name
    out=root.joinpath(*p.parts)
    for a in [out,*out.parents]:
        if a==root:break
        assert not a.is_symlink(),str(a)
    assert out.resolve().is_relative_to(root)
    return out
def exact(path,raw):
    path.parent.mkdir(parents=True,exist_ok=True)
    if path.exists():assert path.is_file()and not path.is_symlink()and path.read_bytes()==raw
    else:
        with path.open("xb")as stream:
            assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
def emit(tag,value):
    print(tag+" "+encoded(value).decode().rstrip("\n"),flush=True)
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
    emit("QUIET33_TERMINATION_PREFLIGHT",
         {"candidate_only": True, "complete_source": False,
          "real_SIGTERM_cases": passed, "all_children_reaped": True})

def archive_base(repository,target):
    assert not target.exists()
    target.mkdir(parents=True)
    archive_deadline=time.monotonic()+600
    with managed_process(["git","-C",str(repository),"archive","--format=tar",BASE],
                         stdout=subprocess.PIPE) as proc:
        with tarfile.open(fileobj=proc.stdout,mode="r|")as tar:
            for member in tar:
                assert time.monotonic()<archive_deadline,"Base extraction timed out"
                name=member.name.rstrip("/")
                if not name:continue
                path=safe(target,name)
                assert member.isdir()or member.isfile(),("Unexpected archive member",name)
                if member.isdir():path.mkdir(parents=True,exist_ok=True)
                else:
                    path.parent.mkdir(parents=True,exist_ok=True)
                    source=tar.extractfile(member);assert source is not None
                    with path.open("xb")as out:shutil.copyfileobj(source,out,1<<20)
                    path.chmod(member.mode&0o777)
        assert proc.wait(timeout=120)==0
def parse_bundle(raw):
    if raw[:2]==b"\x1f\x8b":
        with gzip.GzipFile(fileobj=io.BytesIO(raw),mode="rb")as stream:
            raw=stream.read((64<<20)+1)
        assert len(raw)<=64<<20
    value=read(raw)
    assert value["format"]=="QUIET33-CANDIDATE-RECOVERY-BUNDLE-V1"
    assert value["candidate_only"]is True and value["complete_source"]is False
    assert set(value["files"])<=RESUME_FILES
    return value

class Runner:
    def __init__(self,args,proposal,job):
        self.a=args;self.proposal=proposal;self.job=job
        self.started=time.monotonic();self.deadline=self.started+args.budget_seconds
        self.root=args.work/"checkpoint"
        self.package=self.root/PREFIX
        self.output=self.package/"discovery"/job["frame"]
        self.logdir=args.work/"logs";self.logdir.mkdir(parents=True)
        self.commands=[];self.passed_rounds=0;self.budget_stopped=False
    def remaining(self,reserve=120):
        return self.deadline-time.monotonic()-reserve
    def command(self,label,argv,limit):
        available=self.remaining()
        assert available>30,"No bounded execution budget remains"
        cap=min(limit,available);log=self.logdir/(label+".log")
        assert not log.exists()
        env=dict(os.environ)
        env.update(PYTHONNOUSERSITE="1",PYTHONDONTWRITEBYTECODE="1",PYTHONHASHSEED="0",PYTHONUNBUFFERED="1")
        env.pop("PYTHONOPTIMIZE",None)
        emit("QUIET33_RUN",{"job":self.a.job,"label":label,"command":list(map(str,argv)),"timeout":cap})
        with log.open("xb")as stream:
            with managed_process(list(map(str,argv)),cwd=self.root,env=env,
                                 stdout=stream,stderr=subprocess.STDOUT) as proc:
                code=proc.wait(timeout=cap)
                if code:raise RuntimeError("Command failed: "+label+" exit "+str(code))
        self.commands.append(label)
        lines=log.read_text(errors="replace").splitlines()
        emit("QUIET33_COMMAND_PASSED",{"job":self.a.job,"label":label,"last_lines":lines[-3:]})
    def check_helpers(self):
        for name,pin in self.proposal["files"].items():
            assert file_meta(safe(self.package,name))=={k:pin[k]for k in ("bytes","sha256")}
    def prepare(self):
        repository=self.a.repository
        found=subprocess.check_output(["git","-C",str(repository),"rev-parse","--verify",BASE+"^{commit}"],timeout=60).decode().strip()
        assert found==BASE
        archive_base(repository,self.root)
        assert not self.package.exists(),"Recovery namespace must be new in the immutable base"
        self.package.mkdir(parents=True)
        for name,pin in self.proposal["files"].items():
            raw=safe(HERE,name).read_bytes()
            assert meta(raw)=={k:pin[k]for k in ("bytes","sha256")}and git_blob(raw)==pin["git_blob"]
            exact(safe(self.package,name),raw)
        exact(self.package/"proposal_manifest.json",(HERE/"proposal_manifest.json").read_bytes())
        basis=subprocess.check_output(["git","-C",str(repository),"cat-file","blob",BASIS_BLOB],timeout=60)
        assert meta(basis)==BASIS_PIN and git_blob(basis)==BASIS_BLOB
        basis_path=self.a.work/"main60_exact_bundle.json";exact(basis_path,basis)
        self.command("termination_preflight",[sys.executable,"-B","-u",
                     self.package/"driver.py","--termination-preflight"],60)
        self.command("prepare",[sys.executable,"-B","-u",self.package/"prepare.py",
                                 "--frame",self.job["frame"],"--proof-bundle",basis_path],600)
        report=self.package/"preflight"/(self.job["frame"]+".json")
        self.command("preflight",[sys.executable,"-B","-u",self.package/"preflight.py",
                                   "--frame",self.job["frame"],"--report",report],600)
        preflight=read(report.read_bytes())
        assert preflight["format"]=="QUIET33-CANDIDATE-PREFLIGHT-V1"
        assert preflight["frame"]==self.job["frame"]and preflight["complete_source"]is False
        assert preflight["native_python_flags_identical"]and preflight["runtime_restored"]
        assert preflight["resume_regression"]["invalid_cases_rejected"]==5
        for name,pin in preflight["inputs"].items():assert file_meta(safe(self.root,name))==pin
        self.output.mkdir(parents=True)
        self.restore_resume()
    def restore_resume(self):
        spec=self.job.get("resume")
        if spec is None:return
        path=safe(self.a.repository,spec["path"])
        assert file_meta(path)=={k:spec[k]for k in ("bytes","sha256")}
        data=parse_bundle(path.read_bytes())
        assert data["frame"]==self.job["frame"]and data["checkpoint"]==BASE
        prepared=self.package/"candidate"/self.job["frame"]
        assert data["prepared"]["copied_inputs"]==file_meta(prepared/"copied_inputs.json")
        assert data["prepared"]["catalog"]==file_meta(prepared/"catalog001.json")
        assert set(data["files"])==RESUME_FILES,"A resumable lease and cursor are required"
        decoded={}
        for name,item in data["files"].items():
            assert item["encoding"]=="utf-8"
            raw=item["content"].encode()
            assert meta(raw)=={k:item[k]for k in ("bytes","sha256")}
            decoded[name]=raw
        identity=read(decoded["inputs.json"])
        cursor=read(decoded["restart.json"])
        assert cursor["format"]=="QUIET33-CANDIDATE-RESTART-V1"
        assert cursor["candidate_only"]is True and cursor["complete_source"]is False
        assert cursor["inputs_sha256"]==hashlib.sha256(encoded(identity)).hexdigest()
        assert cursor["positive_prefix"]==meta(decoded["positive.jsonl"])
        assert not decoded["positive.jsonl"]or decoded["positive.jsonl"].endswith(b"\n")
        assert not decoded["attempts.jsonl"]or decoded["attempts.jsonl"].endswith(b"\n")
        for name,raw in decoded.items():exact(self.output/name,raw)
        emit("QUIET33_RESUME",{"job":self.a.job,"frame":self.job["frame"],
                              "resume_input":spec,"saved_selectors_restored":False})
    def run(self):
        self.prepare()
        worker=self.package/"candidate"/self.job["frame"]/"worker.py"
        for number in range(self.job["rounds"]):
            if self.remaining()<220:
                self.budget_stopped=True;break
            argv=[sys.executable,"-B","-u",worker,"--output",self.output,"--seconds","170",
                  "--reconstruct-seconds","600","--queries",str(self.job["queries"]),
                  "--seed",str(self.job["seed"]+number),"--kind",self.job["kinds"][number],
                  "--per-query",str(self.job["per_query"]),"--options",str(self.job["options"]),
                  "--growth",str(self.job["growth"]),"--local-calls",str(self.job["local_calls"]),
                  "--nodes",str(self.job["nodes"]),"--axes",*map(str,self.job["axes"]),
                  "--preferred",*map(str,self.job["preferred"])]
            self.command("round_"+str(number+1),argv,900)
            self.passed_rounds+=1;self.check_helpers()
            # Every stopped round is independently recoverable from its log.
            self.export("round_"+str(number+1),None,full_artifact=False)
    def latest(self):
        path=self.output/"latest.json"
        if not path.is_file():return None,None
        ref=read(path.read_bytes())
        folder=safe(self.root,ref["snapshot"])
        assert folder.parent==self.output/"snapshots"
        assert file_meta(folder/"manifest.json")==ref["manifest"]
        manifest=read((folder/"manifest.json").read_bytes())
        assert set(manifest["files"])=={"table.json","table.coverage","classification.bin","report.json"}
        for name,pin in manifest["files"].items():assert file_meta(folder/name)==pin
        table=read((folder/"table.json").read_bytes());report=read((folder/"report.json").read_bytes())
        assert table["candidate_only"]is report["candidate_only"]is True
        assert table["complete_source"]is report["complete_source"]is False
        return folder,table
    def export(self,label,error,full_artifact):
        destination=self.a.artifact/label
        destination.mkdir(parents=True,exist_ok=False)
        files={};partial={};identity=None
        lease=self.output/"inputs.json"
        if lease.is_file():
            raw=lease.read_bytes();identity=read(raw)
            files["inputs.json"]={"encoding":"utf-8","content":raw.decode(),**meta(raw)}
        for name in ("positive.jsonl","attempts.jsonl"):
            p=self.output/name
            raw=p.read_bytes()if p.is_file()else b""
            end=raw.rfind(b"\n")+1;complete=raw[:end]
            partial[name]={"bytes":len(raw)-len(complete),"raw":meta(raw)}
            records=[read(line)for line in complete.splitlines()]
            if name=="positive.jsonl":
                assert all(x["candidate_only"]is True and x["public_checked"]is True for x in records)
            elif identity is not None:
                assert all(x["result"]in("POSITIVE","UNKNOWN")for x in records)
            files[name]={"encoding":"utf-8","content":complete.decode(),**meta(complete)}
        folder,table=self.latest()
        cursor=0
        if table is not None:
            assert identity is not None and table["frame"]==identity["frame"]
            assert table["inputs"]==identity["inputs"]and table["import_pool_sha256"]==identity["import_pool_sha256"]
            cursor=table["import_cursor"]
        elif identity is not None and (self.output/"restart.json").is_file():
            prior=read((self.output/"restart.json").read_bytes())
            assert prior["inputs_sha256"]==hashlib.sha256(encoded(identity)).hexdigest()
            prefix=prior["positive_prefix"]
            raw=files["positive.jsonl"]["content"].encode()
            assert len(raw)>=prefix["bytes"]and meta(raw[:prefix["bytes"]])==prefix
            cursor=prior["import_cursor"]
        if identity is not None:
            catalog=read((self.package/"candidate"/self.job["frame"]/"catalog001.json").read_bytes())
            assert type(cursor)is int and 0<=cursor<=len(catalog["supports"])
            restart={"format":"QUIET33-CANDIDATE-RESTART-V1","candidate_only":True,"complete_source":False,
                     "inputs_sha256":hashlib.sha256(encoded(identity)).hexdigest(),"import_cursor":cursor,
                     "positive_prefix":{k:files["positive.jsonl"][k]for k in ("bytes","sha256")}}
            raw=encoded(restart);files["restart.json"]={"encoding":"utf-8","content":raw.decode(),**meta(raw)}
        prepared=self.package/"candidate"/self.job["frame"]
        prepared_pins={name:file_meta(prepared/path)for name,path in
                       (("copied_inputs","copied_inputs.json"),("catalog","catalog001.json"))if (prepared/path).is_file()}
        result={"format":"QUIET33-CANDIDATE-RECOVERY-BUNDLE-V1","candidate_only":True,"complete_source":False,
                "checkpoint":BASE,"job":self.a.job,"frame":self.job["frame"],"label":label,
                "prepared":prepared_pins,"files":files,
                "partial_final_journal_bytes":partial,"passed_rounds":self.passed_rounds,
                "covered_candidates":table["covered"]if table else None,
                "import_cursor":cursor,"saved_selectors_exported_as_proof":False,
                "historical_local_coverage_recovered":False,"error":error,
                "budget_stopped":self.budget_stopped,"seconds":time.monotonic()-self.started}
        raw=encoded(result);compressed=gzip.compress(raw,compresslevel=6,mtime=0)
        exact(destination/"recovery.json.gz",compressed)
        summary={k:v for k,v in result.items()if k!="files"}
        summary["files"]={name:{k:item[k]for k in ("bytes","sha256")}for name,item in files.items()}
        summary["bundle"]={"uncompressed":meta(raw),"compressed":meta(compressed)}
        exact(destination/"summary.json",encoded(summary))
        payload=base64.b64encode(compressed).decode()
        compressed_pin=meta(compressed)
        chunks=[payload[i:i+16384]for i in range(0,len(payload),16384)]
        emit("QUIET33_RECOVERY_BUNDLE",{"job":self.a.job,"label":label,"candidate_only":True,
               "complete_source":False,"uncompressed":meta(raw),"compressed":meta(compressed),
               "chunks":len(chunks),"covered_candidates":result["covered_candidates"],
               "import_cursor":cursor,"error":error})
        for i,chunk in enumerate(chunks):
            emit("QUIET33_RECOVERY_CHUNK",{"job":self.a.job,"label":label,"index":i,"total":len(chunks),
                 "compressed_sha256":compressed_pin["sha256"],"base64":chunk})
        if full_artifact:
            archive=destination/"checkpoint.tar.gz"
            paths=set()
            if self.package.exists():
                for p in self.package.rglob("*"):
                    if p.is_file()and not p.is_symlink()and "build"not in p.parts and p.suffix!=".so":
                        if "/snapshots/"in str(p)and (folder is None or not p.is_relative_to(folder)):continue
                        paths.add(p)
            paths.update(p for p in self.logdir.rglob("*")if p.is_file()and not p.is_symlink())
            with archive.open("xb")as outer:
                with gzip.GzipFile(filename="",mode="wb",fileobj=outer,mtime=0,compresslevel=6)as zipped:
                    with tarfile.open(fileobj=zipped,mode="w|")as tar:
                        for p in sorted(paths):
                            name=p.relative_to(self.a.work).as_posix()
                            info=tarfile.TarInfo(name);info.size=p.stat().st_size;info.mode=0o644
                            with p.open("rb")as source:tar.addfile(info,source)
            emit("QUIET33_ARTIFACT",{"job":self.a.job,"label":label,**file_meta(archive),
                                     "candidate_only":True,"complete_source":False})
        return summary

def emergency_backup(runner,error):
    files={}
    for name in sorted(RESUME_FILES):
        p=runner.output/name
        if p.is_file()and not p.is_symlink():
            raw=p.read_bytes()
            files[name]={**meta(raw),"encoding":"base64","content":base64.b64encode(raw).decode()}
    value={"format":"QUIET33-RAW-CANDIDATE-BACKUP-V1","job":runner.a.job,
           "checkpoint":BASE,"frame":runner.job["frame"],"candidate_only":True,"complete_source":False,
           "records_validated":False,"error":error,"files":files}
    raw=encoded(value);compressed=gzip.compress(raw,compresslevel=6,mtime=0)
    exact(runner.a.artifact/"raw_backup.json.gz",compressed)
    payload=base64.b64encode(compressed).decode()
    chunks=[payload[i:i+16384]for i in range(0,len(payload),16384)]
    pin=meta(compressed)
    emit("QUIET33_RAW_BACKUP",{"job":runner.a.job,"candidate_only":True,"complete_source":False,
         "records_validated":False,"uncompressed":meta(raw),"compressed":pin,"chunks":len(chunks)})
    for i,chunk in enumerate(chunks):
        emit("QUIET33_RAW_BACKUP_CHUNK",{"job":runner.a.job,"index":i,"total":len(chunks),
             "compressed_sha256":pin["sha256"],"base64":chunk})


def main():
    global _CLEANING
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--repository",type=Path,required=True)
    p.add_argument("--proposal-blob",required=True)
    p.add_argument("--work",type=Path,required=True)
    p.add_argument("--artifact",type=Path,required=True)
    p.add_argument("--job",choices=("main_0","main_1","midpoint_0","midpoint_1"),required=True)
    p.add_argument("--budget-seconds",type=int,default=5400)
    a=p.parse_args()
    assert sys.version_info[:2]==(3,11)and shutil.which("g++")
    a.repository=a.repository.resolve();a.work=a.work.resolve();a.artifact=a.artifact.resolve()
    assert a.repository.is_dir()and not a.work.exists()and not a.artifact.exists()
    assert not a.work.is_relative_to(a.repository)and not a.artifact.is_relative_to(a.repository)
    assert 600<=a.budget_seconds<=5400
    raw=(HERE/"proposal_manifest.json").read_bytes()
    assert git_blob(raw)==a.proposal_blob
    proposal=read(raw)
    assert proposal["format"]=="QUIET33-CANDIDATE-PROPOSAL-V1"
    assert proposal["checkpoint"]==BASE and proposal["complete_source"]is False
    for name,pin in proposal["files"].items():
        value=safe(HERE,name).read_bytes()
        assert meta(value)=={k:pin[k]for k in("bytes","sha256")}and git_blob(value)==pin["git_blob"]
    jobs=read((HERE/"jobs.json").read_bytes())
    assert jobs["format"]=="QUIET33-CANDIDATE-JOBS-V1"and jobs["complete_source"]is False
    job=jobs["jobs"][a.job]
    assert job["frame"]in("main","midpoint")and 1<=job["rounds"]<=8
    assert len(job["kinds"])==job["rounds"]and set(job["kinds"])<=set(("all","quiet","four","fork"))
    assert 0<=job["queries"]<=1024 and 0<job["per_query"]<=12
    assert job["axes"]and set(job["axes"])<=set(range(3))
    assert len(job["preferred"])==len(set(job["preferred"]))and set(job["preferred"])<=set(range(125))
    assert job["growth"]>=0 and job["options"]>0 and job["local_calls"]>0 and job["nodes"]>0
    a.work.mkdir(parents=True);a.artifact.mkdir(parents=True)
    runner=Runner(a,proposal,job);error=None
    handlers={s:signal.getsignal(s) for s in (signal.SIGTERM,signal.SIGINT)}
    for sig in handlers:signal.signal(sig,request_stop)
    try:runner.run()
    except BaseException as exc:
        error=repr(exc);traceback.print_exc()
    finally:
        # Managed-process unwinding has already stopped and reaped the writer.
        _CLEANING=True
        try:
            try:runner.export("final",error,full_artifact=True)
            except BaseException:
                traceback.print_exc()
                exact(a.artifact/"export_failure.json",encoded({"candidate_only":True,"complete_source":False,
                      "original_error":error,"export_error":traceback.format_exc()}))
                error=error or "Export failed"
                try:emergency_backup(runner,error)
                except BaseException:traceback.print_exc()
        finally:
            for sig,handler in handlers.items():signal.signal(sig,handler)
            _CLEANING=False
    if _STOP_REQUEST is not None:
        error=error or ("Termination signal "+str(_STOP_REQUEST))
    raise SystemExit(1 if error else 0)

if __name__=="__main__":
    if sys.argv[1:]==["--termination-preflight"]:
        termination_preflight()
    else:
        main()
