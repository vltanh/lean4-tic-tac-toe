"""Continue the verified main60 XY pool to its exact remaining image union.

The successful fresh receipt is authenticated separately from the original
failed run. Every pass reconstructs originals, never a saved selector.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
from pathlib import Path
from contextlib import contextmanager
import argparse
import base64
import fcntl
import gc
import gzip
import hashlib
import importlib.util
import json
import os
import signal
import subprocess
import sys
import time

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
FRAME="960fe8dbe1d9d637abd6f27e9c6e95fef6d6dd7af25a18130d3e410852c05e31"
BRIDGE=None

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def read(raw):
    def unique(items):
        result=dict(items);assert len(result)==len(items);return result
    def bad(value):
        raise ValueError(value)
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)

def part(pin):
    return {k:pin[k] for k in ("bytes","sha256")}

def meta(path):
    path=Path(path);assert path.is_file() and not path.is_symlink()
    h=hashlib.sha256();size=0
    with path.open("rb") as stream:
        for block in iter(lambda:stream.read(1<<20),b""):
            h.update(block);size+=len(block)
    return {"bytes":size,"sha256":h.hexdigest()}

def safe(name):
    assert isinstance(name,str) and name and not Path(name).is_absolute()
    rel=Path(name);assert str(rel)==name and ".." not in rel.parts
    path=ROOT/rel;assert path.resolve()==path and path.is_file() and not path.is_symlink()
    for p in path.parents:
        if p==ROOT:break
        assert not p.is_symlink()
    return path

def exact(path,raw):
    path=Path(path);path.parent.mkdir(parents=True,exist_ok=True)
    with path.open("xb") as stream:
        assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())

def atomic(path,value):
    path=Path(path);temporary=path.with_name(path.name+".next")
    with temporary.open("wb") as stream:
        raw=encoded(value);assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
    temporary.replace(path)

def load(path,name):
    assert name not in sys.modules
    spec=importlib.util.spec_from_file_location(name,path)
    module=importlib.util.module_from_spec(spec);sys.modules[name]=module
    spec.loader.exec_module(module)
    return module


def meta_bytes(raw):
    return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}


def authenticate(expected):
    raw=(HERE/"authority.json").read_bytes()
    assert hashlib.sha256(raw).hexdigest()==expected
    spec=read(raw)
    assert spec["format"]=="MAIN60-XY002-ENRICHMENT-AUTHORITY-V1"
    assert spec["candidate_only"] is True and spec["complete_source"] is False
    assert spec["source_checkpoint"]=="9ecab291a6d2570f346a71c80432beb516c20c49"
    assert spec["prefix"]==str(HERE.relative_to(ROOT))
    assert spec["expected_rows"]==43826 and spec["expected_duplicate_rows"]==0
    assert spec["expected_rebuild"]=={"records":43826,"covered":7151149,"retained_originals":43631}
    assert spec["expected_positive_bytes"]==17002825
    assert spec["expected_remaining_by_flag"]=={"0":5915,"1":11,"2":3165,"3":5}
    assert spec["expected_selector"]=={"bytes":28640980,
        "sha256":"69961df8ede97f1e2e1b8e98869cbc1cfa6d4cbdfc2ae1854b37d7daed1e83c3"}
    assert spec["expected_retained"]=={"bytes":3132634,
        "sha256":"71a3034361728d31f6451afd0408af6a79edfa9ed368b554e8f97a6945f2188b"}
    assert spec["expected_classification"]=={"bytes":7160245,
        "sha256":"1fb670d62cdf6d7c043e8c466bd3c16fa062f0db29fb47b3652871670d33fb58"}
    assert spec["limits"]=={"rss_kib":245760,"rebuild_seconds":600,"proposal_seconds":170,
        "donor_proposals_per_pass":4096,"passes":3,"native_queries":0,
        "child_timeout_seconds":900,"run_budget_seconds":3900}
    assert len(spec["positive_pieces"])==14 and len(spec["runtime_copies"])==11
    assert spec["positive_pieces"][-1]==spec["prior_xy"]["source_positive"]
    for name,pin in spec["files"].items():
        path=safe(name);assert meta(path)==part(pin),name
        if "git_blob" in pin:
            raw=path.read_bytes()
            assert hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()==pin["git_blob"]
    return spec


def bridge(spec):
    global BRIDGE
    if BRIDGE is None:
        path=safe(spec["continuation_driver"])
        assert meta(path)==part(spec["files"][spec["continuation_driver"]])
        BRIDGE=load(path,"main60_xy002_frozen008_bridge")
        assert BRIDGE.ROOT==ROOT and BRIDGE.FRAME==FRAME
    return BRIDGE


def inputs(spec):
    return {**{n:part(p) for n,p in spec["files"].items()},
            str((HERE/"authority.json").relative_to(ROOT)):meta(HERE/"authority.json")}


def recheck(pins):
    for name,pin in pins.items():assert meta(safe(name))==pin,name


def prior_xy(spec,out):
    helper=load(HERE/"bootstrap002.py","main60_xy002_history")
    return helper.setup(spec,out/"historical_bootstrap",sys.modules[__name__])

def copy_metadata(spec,out):
    fixed=inputs(spec)
    provenance={"format":"MAIN60-XY002-PRIVATE-COPIES-V1","candidate_only":True,
        "complete_source":False,"mapping":spec["runtime_copies"],"source_inputs":fixed,
        "old_runtime_or_lease_reused":False,"Finder_is_not_instantiated":True}
    copies={str((out/"runtime"/name).relative_to(ROOT)):part(spec["files"][source])
            for name,source in spec["runtime_copies"].items()}
    copies[str((out/"runtime/copied_inputs.json").relative_to(ROOT))]=meta_bytes(encoded(provenance))
    return provenance,copies


def prepared(spec,out):
    report=read((out/"preparation.json").read_bytes())
    assert report["format"]=="MAIN60-XY002-PREPARATION-V1"
    assert report["candidate_only"] is True and report["complete_source"] is False
    assert report["inputs"]==inputs(spec)
    _,copies=copy_metadata(spec,out)
    assert report["copies"]==copies
    previous=spec["prior_xy"]
    old=read(safe(previous["verified"]).read_bytes())
    assert report["history_inputs"]==old["inputs"] and len(old["inputs"])==151
    expected_history={str((out/"historical_bootstrap/bootstrap.json").relative_to(ROOT)):
        meta(safe(previous["bootstrap"]))}
    assert report["history_bootstrap"]==expected_history
    pins={}
    for part_map in (report["inputs"],report["history_inputs"],expected_history,copies,
                    {str((out/"preparation.json").relative_to(ROOT)):meta(out/"preparation.json")}):
        for name,pin in part_map.items():
            assert name not in pins or pins[name]==pin,name
            pins[name]=pin
    recheck(pins)
    return dict(sorted(pins.items()))

def runtime(spec,out):
    pins=prepared(spec,out)
    assert all(n not in sys.modules for n in ("domains","common","marking_v2","snapshot_stream001"))
    folder=out/"runtime";sys.path.insert(0,str(folder))
    import common as r
    assert Path(r.__file__).resolve()==folder/"common.py"
    assert Path(r.d.__file__).resolve()==folder/"domains.py"
    assert r.d.BASE==frozenset((0,1,120)) and r.d.BEFORE==frozenset((4,31,33,60,62,91))
    assert r.digest(r.encoded(r.d.frame()))==FRAME
    assert all(pins.get(n)==v for n,v in r.inputs().items())
    import marking_v2 as m
    import snapshot_stream001 as stream
    assert Path(m.__file__).resolve()==folder/"marking_v2.py"
    assert Path(stream.__file__).resolve()==folder/"snapshot_stream001.py"
    assert all(pins.get(n)==v for n,v in m.native_inputs().items())
    return pins,r,m,stream


def loaded(pins):
    found=[]
    for module in tuple(sys.modules.values()):
        name=getattr(module,"__file__",None)
        if not name:continue
        path=Path(name).resolve()
        if path.suffix==".py" and path.is_relative_to(ROOT):
            rel=str(path.relative_to(ROOT));assert pins.get(rel)==meta(path),rel
            found.append(rel)
    return sorted(set(found))


def prepare(spec,out):
    assert not out.exists()
    fixed=inputs(spec);old=bridge(spec)
    out.mkdir(parents=True)
    previous=prior_xy(spec,out)
    for name,source in spec["runtime_copies"].items():
        rel=Path(name);assert not rel.is_absolute() and ".." not in rel.parts
        exact(out/"runtime"/rel,safe(source).read_bytes())
    provenance,copies=copy_metadata(spec,out)
    exact(out/"runtime/copied_inputs.json",encoded(provenance))
    exact(out/"preparation.json",encoded({"format":"MAIN60-XY002-PREPARATION-V1",
        "candidate_only":True,"complete_source":False,"inputs":fixed,"copies":copies,
        "history_inputs":previous["history_inputs"],
        "history_bootstrap":previous["history_bootstrap"],"prior_xy":previous["summary"]}))
    pins,r,_,_=runtime(spec,out)
    (out/"work").mkdir()
    target=out/"seed/positive.jsonl";target.parent.mkdir()
    seen=set();count=0;total=0;h=hashlib.sha256();checkpoints={};pieces=[]
    with target.open("xb") as output:
        for number,name in enumerate(spec["positive_pieces"],1):
            pin=meta(safe(name));assert pins.get(name)==pin
            before=count
            with safe(name).open("rb") as source:
                for line in source:
                    row=old.original(line,r);key=r.encoded(row)
                    assert key not in seen;seen.add(key)
                    x=r.d.decode(read(line)["witness"])
                    holes=r.d.holes(x)
                    q,=frozenset(row[0])-r.d.BEFORE
                    assert not holes or holes=={q}
                    assert output.write(line)==len(line)
                    h.update(line);count+=1;total+=len(line)
            pieces.append({"path":name,"pin":pin,"records":count-before})
            if str(number) in spec["positive_checkpoints"]:
                got={"records":count,"bytes":total,"sha256":h.hexdigest()}
                assert got==spec["positive_checkpoints"][str(number)]
                checkpoints[str(number)]=got
        output.flush();os.fsync(output.fileno())
    assert count==43826 and total==spec["expected_positive_bytes"]==17002825
    assert pieces[-1]["records"]==8689 and pieces[-1]["pin"]=={
        "bytes":5760370,"sha256":"2a4e08fdc90ebae6366c8a3f9f74e4e61a0afefc484ffff37211d50ed6dcd3e0"}
    seed_pin={"bytes":total,"sha256":h.hexdigest()}
    assert meta(target)==seed_pin
    seen.clear();gc.collect()
    exact(out/"seed.json",encoded({"format":"MAIN60-XY002-SEED-V1","candidate_only":True,
        "complete_source":False,"inputs":pins,"original_records":count,
        "duplicate_originals":0,"positive_seed":seed_pin,"checkpoints":checkpoints,"pieces":pieces,
        "ordered_authenticated_piece_concatenation":True,"successful_fresh_receipt":meta(safe(spec["prior_xy"]["verified"])),
        "saved_selector_or_worker_lease_seeded":False,"attempts_seeded":False,
        "native_queries":0,"union_coverage_claim":False}))
    recheck(pins)
    print(encoded({"phase":"prepare","original_records":count,
        "positive_seed":seed_pin,"native_queries":0}).decode(),end="",flush=True)


def seed_check(spec,out):
    pins=prepared(spec,out);seed=read((out/"seed.json").read_bytes())
    assert seed["format"]=="MAIN60-XY002-SEED-V1" and seed["inputs"]==pins
    assert seed["candidate_only"] is True and seed["complete_source"] is False
    assert seed["original_records"]==43826 and seed["duplicate_originals"]==0
    assert seed["positive_seed"]==meta(out/"seed/positive.jsonl")
    assert seed["positive_seed"]["bytes"]==spec["expected_positive_bytes"]==17002825
    assert seed["checkpoints"]==spec["positive_checkpoints"]
    assert seed["ordered_authenticated_piece_concatenation"] is True
    assert seed["successful_fresh_receipt"]==meta(safe(spec["prior_xy"]["verified"]))
    assert len(seed["pieces"])==14 and [z["path"] for z in seed["pieces"]]==spec["positive_pieces"]
    assert sum(z["records"] for z in seed["pieces"])==43826 and seed["pieces"][-1]["records"]==8689
    assert all(z["pin"]==pins[z["path"]]==meta(safe(z["path"])) for z in seed["pieces"])
    assert seed["saved_selector_or_worker_lease_seeded"] is False and seed["attempts_seeded"] is False
    return pins,seed


def snapshot(spec,out):
    pointer=read((out/"latest.json").read_bytes())
    folder=(ROOT/pointer["snapshot"]).resolve()
    assert folder.parent==out and folder.name.startswith("check")
    assert meta(folder/"manifest.json")==pointer["manifest"]
    manifest=read((folder/"manifest.json").read_bytes())
    assert manifest["candidate_only"] is True and manifest["complete_source"] is False
    assert set(manifest["files"])=={"selector.bin","classification.bin","retained.json","remaining.json","report.json"}
    for name,pin in manifest["files"].items():assert meta(folder/name)==pin
    report=read((folder/"report.json").read_bytes())
    assert report["format"]=="MAIN60-XY002-FRESH-RECONSTRUCTION-V1"
    assert report["inputs"]==prepared(spec,out) and report["seed"]==meta(out/"seed.json")
    assert report["census"]==meta(out/"census.json") and report["lease"]==meta(out/"work/inputs.json")
    assert report["candidate_only"] is True and report["complete_source"] is False
    assert report["native_queries"]==0 and report["all_new_originals_freshly_rechecked"] is True
    assert report["runtime_restored"] is True and report["saved_selectors_used"] is False
    assert report["rss_ceiling_kib"]==245760 and report["final_rss"]["current_rss_kib"]<=245760
    for name,pin in report["journals"].items():assert meta(out/"work"/name)==pin
    return folder,report


def run(spec,out,expected):
    pins,_=seed_check(spec,out)
    assert not (out/"run_plan.json").exists()
    exact(out/"run_plan.json",encoded({"format":"MAIN60-XY002-PLAN-V1",
        "candidate_only":True,"complete_source":False,"inputs":pins,"limits":spec["limits"],
        "seed":meta(out/"seed.json"),"no_Finder":True}))
    old=bridge(spec);helper=old.lifecycle(spec)
    started=time.monotonic();error=None;results=[];stopped=False;verified=False
    try:
        for phase in range(1,4):
            if spec["limits"]["run_budget_seconds"]-(time.monotonic()-started)<1900:
                stopped=True;break
            old.bounded(spec,out,"pass%03d"%phase,[sys.executable,"-B","-u",__file__,"phase",
                "--phase",phase,"--authority-sha256",expected,"--output",out],900)
            recheck(pins)
            pointer=read((out/"last_pass.json").read_bytes())
            assert pointer["phase"]==phase
            path=safe(pointer["report"]);assert path.parent.parent==out and meta(path)==pointer["pin"]
            report=read(path.read_bytes());assert report["phase"]==phase and report["inputs"]==pins
            assert report["native_queries"]==0 and report["error"] is None
            results.append({"phase":phase,"report":pointer["report"],"pin":pointer["pin"],
                "donor_proposals":report["donor_proposals_this_pass"],
                "new_originals":report["new_originals_this_pass"],"setup_complete":report["setup_complete"],
                "budget_stopped":report["budget_stopped"],
                "selected_donors_exhausted":report["selected_donors_exhausted_before_snapshot"]})
            atomic(out/"progress.json",{"candidate_only":True,"complete_source":False,"passes":results})
            if not report["setup_complete"] or report["selected_donors_exhausted_before_snapshot"]:break
        if (out/"work/inputs.json").exists():
            remaining=spec["limits"]["run_budget_seconds"]-(time.monotonic()-started)
            if remaining>=1000:
                old.bounded(spec,out,"fresh_check",[sys.executable,"-B","-u",__file__,"check",
                    "--authority-sha256",expected,"--output",out],900)
                with old.writer_lock(out):snapshot(spec,out)
                verified=True
            else:stopped=True
    except BaseException as exc:
        error=type(exc).__name__+": "+str(exc)
        raise
    finally:
        cleaning=helper._CLEANING;helper._CLEANING=True
        try:
            atomic(out/"run_result.json",{"format":"MAIN60-XY002-RUN-RESULT-V1",
                "candidate_only":True,"complete_source":False,"passes":results,
                "passes_requested":3,"passes_finished":len(results),
                "fresh_final_reconstruction_passed":verified,"native_queries":0,
                "budget_stopped":stopped,"error":error,"seconds":time.monotonic()-started,
                "limits":spec["limits"]})
            with old.writer_lock(out):export(spec,out)
        finally:helper._CLEANING=cleaning


def export(spec,out):
    fixed=inputs(spec);recheck(fixed)
    files={};diagnostics={};current=None
    def add(name,raw):
        rel=Path(name)
        assert str(rel)==name and not rel.is_absolute() and ".." not in rel.parts
        assert len(raw)<=16<<20
        files[name]={"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest(),
            "encoding":"base64","content":base64.b64encode(raw).decode()}
    for name in ("preparation.json","historical_bootstrap/bootstrap.json","seed.json","geometry.json","census.json","run_plan.json",
            "run_result.json","progress.json","last_pass.json","latest.json","work/inputs.json",
            "work/positive.jsonl","work/events.jsonl"):
        path=out/name
        if path.is_file():add(name,path.read_bytes())
    for path in sorted(out.glob("phase*/report.json")):
        add(str(path.relative_to(out)),path.read_bytes())
    for path in sorted((out/"work").glob("*.torn.*")) if (out/"work").exists() else ():
        add(str(path.relative_to(out)),path.read_bytes())
    if (out/"latest.json").is_file():
        try:
            folder,report=snapshot(spec,out)
            for name in ("report.json","manifest.json","remaining.json"):
                add(str((folder/name).relative_to(out)),(folder/name).read_bytes())
            current={"covered":report["covered"],"retained_originals":report["retained_originals"],
                "new_originals":report["new_originals"],"remaining_by_flag":report["remaining_by_flag"],
                "possible_exact_gain":report["possible_exact_gain"],
                "selected_donors_exhausted":report["selected_donors_exhausted"],
                "symmetry_target_reached":report["symmetry_target_reached"],
                "snapshot":str(folder.relative_to(ROOT)),"manifest":meta(folder/"manifest.json")}
        except (AssertionError,KeyError,ValueError,OSError) as exc:
            diagnostics["fresh_snapshot_error"]=type(exc).__name__+": "+str(exc)
    for path in sorted(out.glob("*.log")):
        with path.open("rb") as stream:
            stream.seek(max(0,path.stat().st_size-65536));tail=stream.read()
        add("logs/"+path.name+".tail",tail)
        diagnostics[path.name]={"full":meta(path),"tail_bytes":len(tail)}
    for name in ("positive.jsonl","events.jsonl"):
        path=out/"work"/name
        if path.exists():
            raw=path.read_bytes();full=raw if not raw or raw.endswith(b"\n") else raw[:raw.rfind(b"\n")+1]
            diagnostics[name]={"full":meta(path),"complete_records":len(full.splitlines()),
                "torn_final_bytes":len(raw)-len(full)}
    value={"format":"MAIN60-XY002-EXPORT-V1","candidate_only":True,"complete_source":False,
        "source_run":os.environ.get("GITHUB_RUN_ID"),"source_attempt":os.environ.get("GITHUB_RUN_ATTEMPT"),
        "source_head":os.environ.get("GITHUB_SHA"),"output":str(out.relative_to(ROOT)),
        "inputs":fixed,"files":files,"diagnostics":diagnostics,"latest_fresh_candidate":current,
        "native_queries":0,"all_partial_new_journals_included":True,
        "large_selectors_and_retained_tables_in_artifact":True,
        "source_or_opening_completion_claim":False}
    raw=encoded(value);assert len(raw)<=64<<20
    packed=gzip.compress(raw,compresslevel=9,mtime=0)
    header={"format":"MAIN60-XY002-LOG-ENVELOPE-V1",
        "json":{"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()},
        "gzip":{"bytes":len(packed),"sha256":hashlib.sha256(packed).hexdigest()},
        "members":len(files),"candidate_only":True,"complete_source":False}
    target=out/"exports"/header["gzip"]["sha256"];target.mkdir(parents=True,exist_ok=True)
    for name,data in (("bundle.json.gz",packed),("manifest.json",encoded(header))):
        path=target/name
        if path.exists():assert path.read_bytes()==data
        else:exact(path,data)
    print("MAIN60_XY_ENRICHMENT002_BEGIN "+encoded(header).decode().strip(),flush=True)
    text=base64.b64encode(packed).decode()
    for i in range(0,len(text),4096):
        print("MAIN60_XY_ENRICHMENT002_CHUNK "+str(i//4096)+" "+text[i:i+4096],flush=True)
    print("MAIN60_XY_ENRICHMENT002_END "+header["gzip"]["sha256"],flush=True)
    marker=target/"log_complete.json"
    if marker.exists():assert marker.read_bytes()==encoded(header)
    else:exact(marker,encoded(header))


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("mode",choices=("prepare","phase","check","run","export","termination-preflight"))
    parser.add_argument("--authority-sha256",required=True)
    parser.add_argument("--output",type=Path,required=True)
    parser.add_argument("--phase",type=int)
    args=parser.parse_args();sys.dont_write_bytecode=True
    spec=authenticate(args.authority_sha256)
    out=args.output.resolve()
    assert out.is_relative_to(HERE/"runs") and out!=HERE/"runs"
    out.parent.mkdir(parents=True,exist_ok=True)
    old=bridge(spec);helper=old.lifecycle(spec)
    if args.mode=="termination-preflight":
        helper.termination_preflight()
        return
    handlers={s:signal.getsignal(s) for s in (signal.SIGTERM,signal.SIGINT)}
    for s in handlers:signal.signal(s,helper.request_stop)
    lock=Path(str(out)+(".child.lock" if args.mode in ("phase","check") else ".driver.lock")).open("a")
    fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    try:
        if args.mode=="prepare":prepare(spec,out)
        elif args.mode in ("phase","check"):
            core=load(HERE/"enrich.py","main60_xy002_enrichment_core")
            geometry=load(safe(spec["geometry"]),"main60_xy002_geometry")
            with old.writer_lock(out):
                if args.mode=="phase":core.run(spec,out,args.phase,sys.modules[__name__],geometry)
                else:core.verify(spec,out,sys.modules[__name__],geometry)
        elif args.mode=="run":run(spec,out,args.authority_sha256)
        else:
            helper._CLEANING=True
            with old.writer_lock(out):export(spec,out)
    finally:
        fcntl.flock(lock,fcntl.LOCK_UN);lock.close()
        for s,h in handlers.items():signal.signal(s,h)
        helper._CLEANING=False
    if helper._STOP_REQUEST is not None:raise helper.Termination("Stopped after cleanup/export")


if __name__=="__main__":
    main()
