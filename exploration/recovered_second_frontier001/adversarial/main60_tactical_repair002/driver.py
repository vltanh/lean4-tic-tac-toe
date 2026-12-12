"""Read-only authentication/preflight and stopped native-repair exports."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import base64
import fcntl
import gzip
import hashlib
import os
from pathlib import Path
import signal
import time
import boundary as b

def raw_meta(raw):
    return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}

def immutable(path,raw):
    if path.exists():
        assert path.read_bytes()==raw
        return
    b.exact(path,raw)

def preflight(spec,out):
    assert not out.exists()
    tasks,seed,groups,known=b.seed(spec)
    assert len(tasks)==10 and len(known)==685 and len(groups)==1105
    pins=b.inputs(spec);r,engine=b.runtime(spec)
    old=r.runtime.state();started=time.monotonic()
    with r.runtime.bounded_runtime(),engine.limits(address_mib=512):
        i,xp,q,cert=known[0];node=seed["entries"][str(i)]["node"]
        xx=b.g.cells(node["x"])|{xp};oo=b.g.cells(node["o"])|{q}
        r.v.check_cert(set(xx),set(oo),cert)
        engine.build();r.runtime.collect_and_check()
    assert r.runtime.state()==old
    b.recheck(pins)
    report={"format":"MAIN60-FORK-NATIVE-PREFLIGHT-V1","candidate_only":True,
            "complete_source":False,"roots":10,"known_bindings":685,
            "unknown_bindings":425,"distinct_unknown_actual_boards":424,
            "all1110_actual_children_quiet":True,"fresh_actual_H8_smoke":True,
            "native_library_compiled":True,"native_game_queries":0,
            "runtime_restored":True,"inputs":pins,"seconds":time.monotonic()-started}
    out.mkdir(parents=True,exist_ok=False)
    b.exact(out/"preflight.json",b.encoded(report))
    print(b.encoded({k:v for k,v in report.items() if k!="inputs"}).decode(),end="",flush=True)

def export(spec,out):
    pins=b.inputs(spec);b.recheck(pins)
    if not out.exists():
        out.mkdir(parents=True)
    lock=(out/"writer.lock").open("a")
    fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    # A stopped writer is required before output is read. No cleanup API is
    # needed here: the native Finder runs inside the bounded repair process.
    old_mask=signal.pthread_sigmask(signal.SIG_BLOCK,{signal.SIGTERM,signal.SIGINT})
    try:
        names=("preflight.json","inputs.json","positive.jsonl","attempts.jsonl",
               "candidate.json","missing.json","report.json")
        files={};total=0
        for name in names:
            path=out/name
            if not path.exists():continue
            assert path.is_file() and not path.is_symlink()
            raw=path.read_bytes();total+=len(raw)
            assert len(raw)<=8<<20 and total<=24<<20
            files[name]={**raw_meta(raw),"encoding":"base64","content":base64.b64encode(raw).decode()}
        complete=False
        if (out/"candidate.json").exists() and (out/"report.json").exists():
            candidate=b.read((out/"candidate.json").read_bytes())
            report=b.read((out/"report.json").read_bytes())
            assert candidate["format"]=="MAIN60-FORK-FINITE-CANDIDATES-V1"
            assert candidate["candidate_only"] is True and candidate["complete_source"] is False
            assert report["candidate_only"] is True and report["complete_source"] is False
            assert report["inputs"]==pins and report["expected_H8_bindings"]==1110
            complete=(candidate["complete_candidate"] is True
                      and report["all_roots_complete_candidate"] is True
                      and report["seed_fully_rechecked"] is True
                      and report["runtime_restored"] is True
                      and report["actual_H8_leaves"]==1110
                      and report["unknown_H8_bindings"]==0 and report["complete_roots"]==10)
        value={"format":"MAIN60-FORK-NATIVE-EXPORT-V1","candidate_only":True,
               "complete_source":False,"complete_candidate":complete,
               "source_head":os.environ.get("GITHUB_SHA"),"source_run":os.environ.get("GITHUB_RUN_ID"),
               "source_attempt":os.environ.get("GITHUB_RUN_ATTEMPT"),"authority":b.meta(b.HERE/"authority.json"),
               "inputs":pins,"output":str(out.relative_to(b.ROOT)),"files":files}
        raw=b.encoded(value);assert len(raw)<=40<<20
        packed=gzip.compress(raw,compresslevel=9,mtime=0)
        header={"format":"MAIN60-FORK-NATIVE-EXPORT-HEADER-V1","gzip":raw_meta(packed),
                "json":raw_meta(raw),"members":len(files),"candidate_only":True,
                "complete_source":False,"complete_candidate":complete}
        folder=out/"exports"/header["gzip"]["sha256"];folder.mkdir(parents=True,exist_ok=True)
        immutable(folder/"bundle.json.gz",packed);immutable(folder/"manifest.json",b.encoded(header))
        print("MAIN60_FORK_NATIVE_BEGIN "+b.encoded(header).decode().strip(),flush=True)
        text=base64.b64encode(packed).decode()
        for i in range(0,len(text),4096):
            print(text[i:i+4096],flush=True)
        print("MAIN60_FORK_NATIVE_END",flush=True)
        immutable(folder/"log_complete.json",b.encoded(header))
    finally:
        fcntl.flock(lock,fcntl.LOCK_UN);lock.close()
        signal.pthread_sigmask(signal.SIG_SETMASK,old_mask)

def main():
    p=argparse.ArgumentParser()
    p.add_argument("mode",choices=("authenticate","preflight","export"))
    p.add_argument("--authority-sha256",required=True)
    p.add_argument("--output",type=Path,required=True)
    a=p.parse_args();spec=b.authenticate(a.authority_sha256);out=a.output.resolve()
    assert out.is_relative_to(b.HERE/"runs") and out!=b.HERE/"runs"
    if a.mode=="authenticate":
        assert not out.exists()
        print("Pinned candidate-only fork inputs authenticated.",flush=True)
    elif a.mode=="preflight":
        preflight(spec,out)
    else:
        export(spec,out)

if __name__=="__main__":
    main()
