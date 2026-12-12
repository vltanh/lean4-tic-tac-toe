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
    assert len(tasks)==10 and len(known)==1105 and len(groups)==1105
    excluded=b.prior_replies(spec,groups)
    assert len(excluded)==5 and all(len(qs)==1 for qs in excluded.values())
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
            "complete_source":False,"roots":10,"known_bindings":1105,
            "unknown_bindings":5,"distinct_unknown_actual_boards":5,
            "old_reply_exclusions":{k:sorted(v) for k,v in excluded.items()},
            "all1110_actual_children_quiet":True,"fresh_actual_H8_smoke":True,
            "native_library_compiled":True,"native_game_queries":0,
            "runtime_restored":True,"inputs":pins,"seconds":time.monotonic()-started}
    out.mkdir(parents=True,exist_ok=False)
    b.exact(out/"preflight.json",b.encoded(report))
    print(b.encoded({k:v for k,v in report.items() if k!="inputs"}).decode(),end="",flush=True)

def cold_complete(spec,out):
    path=out/"verified.json"
    if not path.exists():
        return False
    receipt=b.read(path.read_bytes())
    assert receipt["format"]=="MAIN60-FORK10-COLD-SUBSET-V1" and receipt["complete_exact_subset"] is True
    assert receipt["root_count"]==10 and receipt["root_child_bindings"]==1110
    assert receipt["preserved_seed_leaf_bindings"]==1105 and receipt["unknown"]==[]
    assert receipt["fresh_every_actual_terminal"] is True and receipt["all_legal_children_checked"] is True
    assert receipt["old_certificate_validity_assumed"] is False and receipt["no_OWIN_shortcut"] is True
    assert receipt["runtime_restored_after_normal_and_nested_exception"] is True
    assert receipt["whole_main60_complete"] is False and receipt["new_opening_claimed"] is False
    assert receipt["root_indices"]==[6914,6919,2235843,3381507,3454257,3454280,4398027,4399315,4760930,5542303]
    nested=receipt["nested_H8_nodes"]
    assert len(nested)<=5 and receipt["actual_terminal_occurrences"]==1110+108*len(nested)
    assert receipt["actual_callbacks"]==1110+109*len(nested)
    assert receipt["max_reply_remaining"]==(2 if nested else 1)
    assert len(receipt["pure_full_board_plays"])==3
    assert all(p["terminal"]=="DRAW" for p in receipt["pure_full_board_plays"])
    deps=b.read((b.HERE/"dependencies.json").read_bytes())
    expected={n:b.part(p) for n,p in deps["files"].items()}
    for path in (b.HERE/"cold.py",b.HERE/"geometry.py",b.HERE/"dependencies.json",out/"candidate.json"):
        expected[str(path.relative_to(b.ROOT))]=b.meta(path)
    seed_path=b.safe(spec["native_seed"]["candidate"])
    expected[str(seed_path.relative_to(b.ROOT))]=b.meta(seed_path)
    assert receipt["proof_inputs"]==expected and len(expected)==22
    b.recheck(expected)
    return True

def candidate_ready(spec,out):
    if not (out/"candidate.json").exists() or not (out/"report.json").exists():
        return False
    candidate=b.read((out/"candidate.json").read_bytes())
    report=b.read((out/"report.json").read_bytes())
    assert candidate["format"]=="MAIN60-FORK-FINITE-CANDIDATES-V1"
    assert candidate["candidate_only"] is True and candidate["complete_source"] is False
    assert report["candidate_only"] is True and report["complete_source"] is False
    assert report["inputs"]==b.inputs(spec) and report["expected_H8_bindings"]==1110
    return (candidate["complete_candidate"] is True and report["all_roots_complete_candidate"] is True
            and report["seed_fully_rechecked"] is True and report["runtime_restored"] is True
            and report["actual_H8_leaves"]==1110 and report["unknown_H8_bindings"]==0
            and report["complete_roots"]==10)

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
               "candidate.json","missing.json","report.json","verified.json","verification_performance.json")
        files={};total=0
        for name in names:
            path=out/name
            if not path.exists():continue
            assert path.is_file() and not path.is_symlink()
            raw=path.read_bytes();total+=len(raw)
            assert len(raw)<=8<<20 and total<=24<<20
            files[name]={**raw_meta(raw),"encoding":"base64","content":base64.b64encode(raw).decode()}
        complete=candidate_ready(spec,out)
        certified=cold_complete(spec,out)
        assert not certified or complete
        value={"format":"MAIN60-FORK-NATIVE-EXPORT-V1","candidate_only":True,
               "complete_source":False,"complete_candidate":complete,"complete_exact_subset":certified,
               "source_head":os.environ.get("GITHUB_SHA"),"source_run":os.environ.get("GITHUB_RUN_ID"),
               "source_attempt":os.environ.get("GITHUB_RUN_ATTEMPT"),"authority":b.meta(b.HERE/"authority.json"),
               "inputs":pins,"output":str(out.relative_to(b.ROOT)),"files":files}
        raw=b.encoded(value);assert len(raw)<=40<<20
        packed=gzip.compress(raw,compresslevel=9,mtime=0)
        header={"format":"MAIN60-FORK-NATIVE-EXPORT-HEADER-V1","gzip":raw_meta(packed),
                "json":raw_meta(raw),"members":len(files),"candidate_only":True,
                "complete_source":False,"complete_candidate":complete,"complete_exact_subset":certified}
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
    p.add_argument("mode",choices=("authenticate","preflight","status","export"))
    p.add_argument("--authority-sha256",required=True)
    p.add_argument("--output",type=Path,required=True)
    a=p.parse_args();spec=b.authenticate(a.authority_sha256);out=a.output.resolve()
    assert out.is_relative_to(b.HERE/"runs") and out!=b.HERE/"runs"
    if a.mode=="authenticate":
        assert not out.exists()
        print("Pinned candidate-only fork inputs authenticated.",flush=True)
    elif a.mode=="preflight":
        preflight(spec,out)
    elif a.mode=="status":
        ready=candidate_ready(spec,out)
        if "GITHUB_OUTPUT" in os.environ:
            with open(os.environ["GITHUB_OUTPUT"],"a") as stream:
                stream.write("complete_candidate="+str(ready).lower()+"\n")
        print(b.encoded({"complete_candidate":ready,"complete_source":False}).decode(),end="")
    else:
        export(spec,out)

if __name__=="__main__":
    main()
