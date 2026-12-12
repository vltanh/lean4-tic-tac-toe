"""Small candidate continuation using the operationally verified private worker.

No saved selectors, historical worker leases, or completed-source receipts are
used to reconstruct candidate coverage. Every new positive keeps the frozen
actual-public-check, journal-before-commit boundary.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
from collections import Counter
from contextlib import contextmanager
from pathlib import Path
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
import traceback

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
FRAME="960fe8dbe1d9d637abd6f27e9c6e95fef6d6dd7af25a18130d3e410852c05e31"
LIFECYCLE=None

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

def authenticate(expected):
    raw=(HERE/"authority.json").read_bytes()
    assert hashlib.sha256(raw).hexdigest()==expected
    spec=read(raw)
    assert spec["format"]=="MAIN60-VERIFIED-MEMORY-CONTINUATION008-AUTHORITY-V1"
    assert spec["candidate_only"] is True and spec["complete_source"] is False
    assert spec["source_checkpoint"]=="6e5e0eda9cad27a3b1ca6cc3d50f9456f3c7ffa0"
    assert spec["prefix"]==str(HERE.relative_to(ROOT))
    assert spec["expected_rows"]==33723 and spec["expected_duplicate_rows"]==0
    assert spec["expected_positive_bytes"]==10790607
    assert spec["expected_attempt_records"]==30971 and spec["expected_raw_attempt_bytes"]==13001006
    assert spec["expected_smoke_prefix"]=={"records":29740,"covered":7062450,"retained_originals":29570}
    assert spec["minimum_union_coverage"]==7102469
    assert spec["expected_prior_union"]=={"records":32282,"covered":7090261,"retained_originals":32087}
    assert spec["expected_rebuild"]=={"records":33723,"covered":7102469,"retained_originals":33528}
    assert spec["limits"]=={"rss_kib":245760,"rebuild_seconds":600,"worker_seconds":170,
        "worker_reconstruct_seconds":600,"queries_per_round":512,"rounds":3,
        "child_timeout_seconds":900,"run_budget_seconds":3900}
    assert spec["profile"]=={"axes":[1,2,0],"growth":0,"options":256,"local_calls":300000,
        "nodes":300000,"per_query":1,"kind":"quiet","seeds":[780001,790001,800001]}
    assert len(spec["positive_pieces"])==12 and len(spec["attempt_pieces"])==11
    for name,pin in spec["files"].items():
        path=safe(name);assert meta(path)==part(pin),name
        if "git_blob" in pin:
            raw=path.read_bytes()
            assert hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()==pin["git_blob"],name
    return spec

def inputs(spec):
    return {**{n:part(p) for n,p in spec["files"].items()},
            str((HERE/"authority.json").relative_to(ROOT)):meta(HERE/"authority.json")}

def recheck(pins):
    for name,pin in pins.items():
        assert meta(safe(name))==pin,name

def operational_premise(spec):
    old=read(safe(spec["operational_receipt"]).read_bytes())
    authority=read(safe(spec["operational_authority"]).read_bytes())
    assert old["format"]=="MAIN60-SEARCH-MEMORY-OPERATIONAL-PASS-V1"
    assert old["actual_gate_executed"] is True and old["runtime_restored"] is True
    assert old["candidate_only"] is True and old["complete_source"] is False
    assert old["source_or_opening_completion_claim"] is False and old["rss_ceiling_kib"]==245760
    assert old["smoke_queries"]==32 and old["all_new_actual_certificates_rechecked"]==31
    assert old["smoke_total_originals"]==29740 and old["smoke_retained_originals"]==29570
    assert old["smoke_covered"]==7062450 and old["smoke_flags_selectors_rows_independently_equal"] is True
    assert old["exact_private_delta"]["exact_two_edit_reversal"] is True
    assert old["exact_private_delta"]["protected_AST_equality"] is True
    worker=spec["runtime_copies"]["worker.py"]
    assert old["exact_private_delta"]["private"]==part(spec["files"][worker])
    assert old["reference_private_full_bytes_equal"]["independent_original_only_reconstructions"] is True
    assert old["reference_private_full_bytes_equal"]["statistics_equal"] is True
    assert old["reference_private_full_bytes_equal"]["retained_row_order_equal"] is True
    assert old["reference_private_full_bytes_equal"]["observed_rss_reduction_kib"]==6996
    assert old["worker_journals"]["positive.jsonl"]==part(spec["positive_checkpoints"]["9"])
    # Historical generated private paths are receipt-bound evidence, not current
    # files or new leases. Every presently used immutable source byte is rehashed.
    for name,pin in authority["files"].items():
        if name in spec["files"]:
            assert part(pin)==part(spec["files"][name])
    for name in spec["runtime_copies"].values():
        assert authority["files"][name]==spec["files"][name]
        assert old["inputs"][name]==part(spec["files"][name])
    for name,pin in spec["files"].items():
        if name.startswith("ordinary-5x5x5/"):
            assert old["inputs"][name]==part(pin)
    return {"receipt":meta(safe(spec["operational_receipt"])),
            "historical_runtime_equivalence":True,"historical_smoke_originals":31,
            "no_historical_generated_path_or_lease_reused":True}


def prior_candidate_run(spec):
    p=spec["prior_007"];prefix="exploration/recovered_second_frontier001/adversarial/main60_continuation007"
    out=prefix+"/runs/actions-49001137500-1"
    assert p["run_id"]==49001137500 and p["head"]=="0d5d95b12994a611066bd6b4111ff99a24cd10e6"
    old=read(safe(p["authority"]).read_bytes())
    assert old["format"]=="MAIN60-VERIFIED-MEMORY-CONTINUATION007-AUTHORITY-V1"
    assert old["prefix"]==prefix and old["source_checkpoint"]=="40960db536fbf04d09396af17a1878848f4bd25e"
    assert old["profile"]==spec["profile"] and old["limits"]==spec["limits"] and len(old["files"])==63
    fixed={**{n:part(v) for n,v in old["files"].items()},p["authority"]:meta(safe(p["authority"]))}
    assert all(n in spec["files"] and part(spec["files"][n])==v for n,v in fixed.items())
    previous=read(safe(p["preparation"]).read_bytes())
    assert previous["format"]=="MAIN60-CONTINUATION007-PREPARATION-V1"
    assert previous["candidate_only"] is True and previous["complete_source"] is False
    assert previous["inputs"]==fixed and old["runtime_copies"]==spec["runtime_copies"]
    copies={out+"/runtime/"+n:part(old["files"][source]) for n,source in old["runtime_copies"].items()}
    provenance=encoded({"format":"MAIN60-CONTINUATION007-PRIVATE-COPIES-V1","candidate_only":True,
        "complete_source":False,"mapping":old["runtime_copies"],"source_inputs":fixed,
        "old_runtime_or_lease_reused":False})
    copies[out+"/runtime/copied_inputs.json"]={"bytes":len(provenance),
        "sha256":hashlib.sha256(provenance).hexdigest()}
    assert previous["copies"]==copies
    prepared_inputs={**fixed,p["preparation"]:meta(safe(p["preparation"])),**copies}
    seed=read(safe(p["seed"]).read_bytes())
    assert seed["format"]=="MAIN60-CONTINUATION007-SEED-V1" and seed["inputs"]==prepared_inputs
    assert seed["original_records"]==32282 and seed["attempt_records"]==29435
    assert seed["duplicate_originals"]==0 and seed["positive_prefix"]==part(spec["positive_checkpoints"]["11"])
    assert seed["attempts_are_scheduling_only"] is True and seed["worker_lease_or_selector_seeded"] is False
    union=read(safe(p["union"]).read_bytes())
    assert union["format"]=="MAIN60-CONTINUATION007-FRESH-UNION-V1"
    assert union["candidate_only"] is True and union["complete_source"] is False
    assert union["inputs"]==prepared_inputs and union["seed"]==meta(safe(p["seed"]))
    assert union["input_originals"]==32282 and union["covered"]==7090261 and union["retained_originals"]==32087
    assert union["statistics"]["probes"]==32282 and union["runtime_restored"] is True
    assert union["rss_ceiling_kib"]==245760 and union["no_old_selector_or_source_validity_premise"] is True
    zero=read(safe(p["zero"]).read_bytes())
    assert zero["format"]=="MAIN60-CONTINUATION007-ZERO-QUERY-PASS-V1" and zero["inputs"]==prepared_inputs
    assert zero["union_report"]==meta(safe(p["union"])) and zero["worker_lease"]==meta(safe(p["worker_inputs"]))
    assert zero["covered"]==7090261 and zero["retained_originals"]==32087
    assert zero["all_selector_flags_and_rows_equal"] is True and zero["original_seed_unchanged"] is True
    lease=read(safe(p["worker_inputs"]).read_bytes())
    assert lease["format"]=="SHARED-EARLY0-MAIN60-DISCOVERY-INPUTS-V1"
    assert all(prepared_inputs.get(n)==v for n,v in lease["inputs"].items())
    result=read(safe(p["result"]).read_bytes())
    assert result["format"]=="MAIN60-CONTINUATION007-RUN-RESULT-V1"
    assert result["candidate_only"] is True and result["complete_source"] is False
    assert result["error"] is None and result["rounds_requested"]==result["rounds_passed"]==3
    assert result["profile"]==spec["profile"] and len(result["rounds"])==3
    assert sum(x["queries"] for x in result["rounds"])==1536
    assert sum(x["positive_queries"] for x in result["rounds"])==1441
    assert max(x["rss"] for x in result["rounds"])==215572
    for i,row in enumerate(result["rounds"]):
        assert row["round"]==i+1 and 0<=row["positive_queries"]<=row["queries"]<=512
        assert row["rss"]<=245760 and row["parameters"]["search_budget_seconds"]==170
        assert row["parameters"]["axes"]==[1,2,0] and row["parameters"]["seed"]==spec["profile"]["seeds"][i]
    final=result["rounds"][-1]
    assert final["covered"]==7102469 and final["retained_originals"]==33528
    assert final["remaining_by_flag"]=={"0":54457,"1":11,"2":3299,"3":9}
    assert final["positive"]==part(spec["positive_checkpoints"]["12"])
    assert final["attempts"]=={"bytes":5301107,
        "sha256":"05b0cab75b95b6721715456d687c156fda687d68de55e3bc37f7bfb0aa1f4078"}
    return {"run_id":p["run_id"],"head":p["head"],
        "reports":{key:meta(safe(p[key])) for key in ("authority","preparation","seed","union","zero","worker_inputs","result")},
        "source_originals":32282,"new_actual_originals":1441,"new_attempt_occurrences":1536,
        "final_originals":33723,"final_covered":7102469,"final_retained_originals":33528,
        "max_reported_completed_round_rss_kib":215572,"rss_ceiling_kib":245760,
        "elapsed_driver_seconds":result["seconds"],"old_runtime_or_selector_or_lease_reused":False}

def prepared(spec,out):
    report=read((out/"preparation.json").read_bytes())
    assert report["format"]=="MAIN60-CONTINUATION008-PREPARATION-V1"
    assert report["inputs"]==inputs(spec)
    pins={**report["inputs"],str((out/"preparation.json").relative_to(ROOT)):meta(out/"preparation.json")}
    for name,pin in report["copies"].items():
        assert meta(safe(name))==pin
        pins[name]=pin
    return pins

def runtime(spec,out,worker=False):
    pins=prepared(spec,out)
    assert all(n not in sys.modules for n in ("domains","common","marking_v2","snapshot_stream001"))
    folder=out/"runtime";sys.path.insert(0,str(folder))
    import common as r
    assert Path(r.__file__).resolve()==folder/"common.py"
    assert Path(r.d.__file__).resolve()==folder/"domains.py"
    assert r.d.BASE==frozenset((0,1,120)) and r.d.BEFORE==frozenset((4,31,33,60,62,91))
    assert r.d.counts()==(7154957,11,5223,54) and r.digest(r.encoded(r.d.frame()))==FRAME
    assert all(pins.get(n)==v for n,v in r.inputs().items())
    if not worker:return pins,r
    import marking_v2 as m
    import snapshot_stream001 as streaming
    assert Path(m.__file__).resolve()==folder/"marking_v2.py"
    assert Path(streaming.__file__).resolve()==folder/"snapshot_stream001.py"
    assert all(pins.get(n)==v for n,v in m.native_inputs().items())
    w=load(folder/"worker.py","main60_continuation008_exact_worker")
    assert w.r is r and w.Coverage is m.Coverage
    return pins,r,m,streaming,w

def original(line,r):
    assert line.endswith(b"\n") and len(line)<=65536
    item=read(line)
    assert item["candidate_only"] is True and item["public_checked"] is True
    assert item["frame_sha256"]==FRAME and type(item["witness"]) is int
    x=r.d.decode(item["witness"]);assert item["witness_x"]==sorted(x)
    row=r.normalize(item["row"])
    assert row==item["row"] and not x&frozenset(row[0]) and not r.d.won(x)
    q,=frozenset(row[0])-r.d.BEFORE
    assert q in r.d.BOARD-x-r.d.BEFORE
    return row

def prepare(spec,out):
    assert not out.exists()
    pins=inputs(spec);premise=operational_premise(spec);prior=prior_candidate_run(spec)
    out.mkdir(parents=True);copies={}
    for name,source in spec["runtime_copies"].items():
        rel=Path(name);assert not rel.is_absolute() and ".." not in rel.parts
        path=out/"runtime"/rel;exact(path,safe(source).read_bytes())
        assert meta(path)==part(spec["files"][source])
        copies[str(path.relative_to(ROOT))]=meta(path)
    provenance={"format":"MAIN60-CONTINUATION008-PRIVATE-COPIES-V1","candidate_only":True,
        "complete_source":False,"mapping":spec["runtime_copies"],"source_inputs":pins,
        "old_runtime_or_lease_reused":False}
    exact(out/"runtime/copied_inputs.json",encoded(provenance))
    copies[str((out/"runtime/copied_inputs.json").relative_to(ROOT))]=meta(out/"runtime/copied_inputs.json")
    exact(out/"preparation.json",encoded({"format":"MAIN60-CONTINUATION008-PREPARATION-V1",
        "candidate_only":True,"complete_source":False,"inputs":pins,"copies":copies,
        "operational_premise":premise,"prior_candidate_run":prior}))
    allpins,r=runtime(spec,out)
    work=out/"work";work.mkdir()
    seen=set();count=size=duplicates=0;h=hashlib.sha256();checkpoints={}
    with (work/"positive.jsonl").open("xb") as target:
        for number,name in enumerate(spec["positive_pieces"],1):
            with safe(name).open("rb") as source:
                for line in source:
                    row=original(line,r);key=r.encoded(row)
                    if key in seen:
                        duplicates+=1;continue
                    seen.add(key);assert target.write(line)==len(line)
                    h.update(line);size+=len(line);count+=1
            if str(number) in spec["positive_checkpoints"]:
                got={"bytes":size,"sha256":h.hexdigest(),"records":count}
                assert got==spec["positive_checkpoints"][str(number)],number
                checkpoints[str(number)]=got
        target.flush();os.fsync(target.fileno())
    assert count==33723 and duplicates==0 and size==10790607
    seen.clear();gc.collect()
    attempts=attempt_bytes=0;ah=hashlib.sha256();histogram=Counter();attempt_checkpoints={}
    with (work/"attempts.jsonl").open("xb") as target:
        for number,name in enumerate(spec["attempt_pieces"],1):
            with safe(name).open("rb") as source:
                for line in source:
                    assert line.endswith(b"\n") and len(line)<=65536
                    item=read(line);assert item["frame_sha256"]==FRAME
                    i=item["index"];assert type(i) is int
                    x=r.d.decode(i);assert item["x"]==sorted(x)
                    assert item["result"] in ("POSITIVE","UNKNOWN")
                    q=item["reply"];assert type(q) is int and q in r.d.BOARD-x-r.d.BEFORE
                    # Preserve every scheduling occurrence, including duplicates.
                    # Drop only bulky diagnostic statistics and stale provenance.
                    hint={"frame_sha256":FRAME,"index":i,"x":sorted(x),
                          "reply":q,"result":item["result"]}
                    blob=encoded(hint);assert target.write(blob)==len(blob)
                    ah.update(line);attempt_bytes+=len(line);attempts+=1;histogram[i]+=1
            if str(number) in spec["attempt_checkpoints"]:
                got={"bytes":attempt_bytes,"sha256":ah.hexdigest(),"records":attempts}
                assert got==spec["attempt_checkpoints"][str(number)],number
                attempt_checkpoints[str(number)]=got
        target.flush();os.fsync(target.fileno())
    assert attempts==30971 and attempt_bytes==13001006
    report={"format":"MAIN60-CONTINUATION008-SEED-V1","candidate_only":True,"complete_source":False,
        "inputs":allpins,"original_records":count,"duplicate_originals":duplicates,
        "positive_prefix":meta(work/"positive.jsonl"),"positive_checkpoints":checkpoints,
        "attempt_records":attempts,"attempt_prefix":meta(work/"attempts.jsonl"),
        "raw_attempt_bytes":attempt_bytes,"raw_attempt_sha256":ah.hexdigest(),
        "attempt_checkpoints":attempt_checkpoints,"attempt_target_count":len(histogram),
        "attempt_counts_sha256":hashlib.sha256(encoded(sorted(histogram.items()))).hexdigest(),
        "attempts_are_scheduling_only":True,"compact_hints_preserve_all_occurrences":True,
        "worker_lease_or_selector_seeded":False,"union_coverage_claim":False}
    exact(out/"seed.json",encoded(report));recheck(allpins)
    print(encoded({k:report[k] for k in ("format","original_records","duplicate_originals",
        "attempt_records","attempt_target_count","positive_prefix","attempt_prefix")}).decode(),end="",flush=True)

def seed_check(spec,out,require_unchanged=False):
    pins=prepared(spec,out);seed=read((out/"seed.json").read_bytes())
    assert seed["format"]=="MAIN60-CONTINUATION008-SEED-V1" and seed["inputs"]==pins
    assert seed["original_records"]==33723 and seed["attempt_records"]==30971
    for filename,field in (("positive.jsonl","positive_prefix"),("attempts.jsonl","attempt_prefix")):
        expected=seed[field];path=out/"work"/filename
        h=hashlib.sha256();left=expected["bytes"]
        with path.open("rb") as stream:
            while left:
                block=stream.read(min(left,65536));assert block
                h.update(block);left-=len(block)
            if require_unchanged:assert not stream.read(1)
        assert h.hexdigest()==expected["sha256"],filename
    return pins,seed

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

def rebuild(spec,out):
    seed_check(spec,out,True)
    pins,r,m,stream,w=runtime(spec,out,True)
    folder=out/"union";assert not folder.exists();folder.mkdir()
    seen=set();consumed=0;prefix=None;prior_union=None
    old=r.runtime.state();started=time.monotonic()
    try:
        with r.runtime.bounded_runtime():
            with m.Coverage() as cover:
                before=r.runtime.collect_and_check()
                w.release_duplicate_classification(cover)
                after=r.runtime.collect_and_check()
                def rows():
                    nonlocal consumed,prefix,prior_union
                    with (out/"work/positive.jsonl").open("rb") as source:
                        for line in source:
                            if consumed==29740:
                                assert cover.statistics["probes"]==29740 and cover.next_token==29571
                                values,count=cover.copy();r.runtime.collect_and_check()
                                assert count==7062450
                                del values;gc.collect()
                                prefix={"records":29740,"covered":count,"retained_originals":29570}
                            if consumed==32282:
                                assert cover.statistics["probes"]==32282 and cover.next_token==32088
                                values,count=cover.copy();r.runtime.collect_and_check()
                                assert count==7090261
                                del values;gc.collect()
                                prior_union={"records":32282,"covered":count,"retained_originals":32087}
                            row=original(line,r);key=r.encoded(row)
                            assert key not in seen;seen.add(key);consumed+=1
                            yield row
                with w.reconstruction_deadline(600):
                    retained=cover.reconstruct(rows(),fresh=False)
                assert consumed==33723 and cover.statistics["probes"]==33723
                assert prefix==spec["expected_smoke_prefix"] and prior_union==spec["expected_prior_union"]
                seen.clear();gc.collect()
                values,count=cover.copy();r.runtime.collect_and_check()
                assert count==7102469 and len(retained)==33528
                del values;gc.collect()
                actual,gaps,stream_report=stream.write_selector(folder/"selector.bin",cover,count,
                    r.runtime.collect_and_check,excluded_flags=(1,))
                assert actual==count and gaps[1]==11 and cover.next_token==len(retained)+1
                exact(folder/"flags.bin",cover.flags)
                exact(folder/"retained.json",encoded(retained))
                statistics=dict(cover.statistics);retained_count=len(retained)
                del retained;gc.collect();final_rss=r.runtime.collect_and_check()
                assert r.d.flags.cache_info().currsize==0
        assert r.runtime.state()==old;recheck(pins)
        report={"format":"MAIN60-CONTINUATION008-FRESH-UNION-V1","candidate_only":True,
            "complete_source":False,"inputs":pins,"seed":meta(out/"seed.json"),
            "input_originals":consumed,"smoke_prefix":prefix,"previous_union_prefix":prior_union,"covered":count,
            "retained_originals":retained_count,"remaining_by_flag":dict(gaps),
            "statistics":statistics,"stream":stream_report,"before_clear":before,
            "after_clear":after,"final_rss":final_rss,"rss_ceiling_kib":245760,
            "runtime_restored":True,"loaded_repository_files":loaded(pins),
            "no_old_selector_or_source_validity_premise":True,
            "files":{n:meta(folder/n) for n in ("selector.bin","flags.bin","retained.json")},
            "seconds":time.monotonic()-started}
        exact(folder/"report.json",encoded(report))
        print(encoded({k:report[k] for k in ("format","input_originals","smoke_prefix","covered",
            "retained_originals","remaining_by_flag","before_clear","after_clear","seconds")}).decode(),end="",flush=True)
    finally:
        assert r.runtime.state()==old

def same_file(a,b):
    assert a.stat().st_size==b.stat().st_size
    with a.open("rb") as x,b.open("rb") as y:
        while True:
            u=x.read(1<<20);v=y.read(1<<20);assert u==v
            if not u:break

def snapshot(out):
    ref=read((out/"work/latest.json").read_bytes())
    folder=(ROOT/ref["snapshot"]).resolve()
    assert folder.parent==out/"work/snapshots" and meta(folder/"manifest.json")==ref["manifest"]
    manifest=read((folder/"manifest.json").read_bytes())
    for name,pin in manifest["files"].items():
        assert name in ("table.json","table.coverage","classification.bin","report.json")
        assert meta(folder/name)==pin
    assert set(manifest["files"])=={"table.json","table.coverage","classification.bin","report.json"}
    report=read((folder/"report.json").read_bytes())
    assert report["candidate_only"] is True and report["complete_source"] is False
    assert report["current_rss_kib"]<=245760
    return folder,report

def zero_check(spec,out):
    pins,seed=seed_check(spec,out,True)
    union=read((out/"union/report.json").read_bytes())
    assert union["inputs"]==pins and union["seed"]==meta(out/"seed.json")
    for name,pin in union["files"].items():assert meta(out/"union"/name)==pin
    folder,report=snapshot(out)
    assert report["queries"]==0 and report["covered"]==union["covered"]
    assert report["retained_originals"]==union["retained_originals"]
    assert report["parameters"]["search_budget_seconds"]==1
    assert report["parameters"]["reconstruction_budget_seconds"]==600
    table=read((folder/"table.json").read_bytes())
    assert table["saved_selectors_used"] is False and table["covered"]==report["covered"]
    assert encoded(table["supports"])==(out/"union/retained.json").read_bytes()
    same_file(folder/"table.coverage",out/"union/selector.bin")
    same_file(folder/"classification.bin",out/"union/flags.bin")
    lease=read((out/"work/inputs.json").read_bytes())
    assert lease["frame"]==table["frame"] and lease["inputs"]==table["inputs"]
    assert all(pins.get(n)==p for n,p in lease["inputs"].items())
    record={"format":"MAIN60-CONTINUATION008-ZERO-QUERY-PASS-V1","candidate_only":True,
        "complete_source":False,"inputs":pins,"union_report":meta(out/"union/report.json"),
        "worker_lease":meta(out/"work/inputs.json"),"snapshot":str(folder.relative_to(ROOT)),
        "snapshot_manifest":meta(folder/"manifest.json"),"covered":report["covered"],
        "retained_originals":report["retained_originals"],"all_selector_flags_and_rows_equal":True,
        "original_seed_unchanged":True}
    exact(out/"zero_query.json",encoded(record));recheck(pins)
    print(encoded({k:record[k] for k in ("format","covered","retained_originals",
        "all_selector_flags_and_rows_equal","original_seed_unchanged")}).decode(),end="",flush=True)

def lifecycle(spec):
    global LIFECYCLE
    if LIFECYCLE is None:
        LIFECYCLE=load(safe(spec["lifecycle_helper"]),"main60_continuation007_lifecycle")
    return LIFECYCLE

@contextmanager
def writer_lock(out):
    path=out/"work/writer.lock"
    if not path.parent.exists():
        yield
        return
    with path.open("a") as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        try:yield
        finally:fcntl.flock(lock,fcntl.LOCK_UN)

def bounded(spec,out,label,argv,seconds):
    assert 0<seconds<=900
    log=out/(label+".log")
    print(encoded({"phase":label,"command":list(map(str,argv)),"outer_seconds":seconds,
        "candidate_only":True,"complete_source":False}).decode(),end="",flush=True)
    with log.open("xb") as output:
        with lifecycle(spec).managed_process(list(map(str,argv)),cwd=ROOT,
                stdout=output,stderr=subprocess.STDOUT) as proc:
            try:
                status=proc.wait(timeout=seconds)
            except BaseException:
                raise
            if status:
                raise subprocess.CalledProcessError(status,argv)

def worker_command(spec,out,zero=False,number=0):
    p=spec["profile"];limit=spec["limits"]
    return [sys.executable,"-B","-u",out/"runtime/worker.py","--output",out/"work",
        "--seconds",1 if zero else 170,"--reconstruct-seconds",600,
        "--queries",0 if zero else 512,"--seed",p["seeds"][number],
        "--per-query",p["per_query"],"--growth",p["growth"],"--options",p["options"],
        "--local-calls",p["local_calls"],"--nodes",p["nodes"],"--kind",p["kind"],
        "--axes",*p["axes"]]

def run(spec,out,expected):
    pins,_=seed_check(spec,out,True)
    assert not (out/"run_plan.json").exists() and not (out/"work/inputs.json").exists()
    exact(out/"run_plan.json",encoded({"format":"MAIN60-CONTINUATION008-RUN-PLAN-V1",
        "candidate_only":True,"complete_source":False,"inputs":pins,
        "seed":meta(out/"seed.json"),"limits":spec["limits"],"profile":spec["profile"]}))
    started=time.monotonic();finished=0;stopped=False;error=None;results=[]
    helper=lifecycle(spec)
    try:
        bounded(spec,out,"rebuild",[sys.executable,"-B","-u",__file__,"rebuild",
            "--authority-sha256",expected,"--output",out],750)
        recheck(pins)
        bounded(spec,out,"zero",worker_command(spec,out,True),900)
        with writer_lock(out):zero_check(spec,out)
        union=read((out/"union/report.json").read_bytes())
        baseline=union["covered"];previous=baseline
        for number in range(3):
            if spec["limits"]["run_budget_seconds"]-(time.monotonic()-started)<1020:
                stopped=True;break
            bounded(spec,out,"round_%02d"%(number+1),worker_command(spec,out,False,number),900)
            recheck(pins)
            with writer_lock(out):
                seed_check(spec,out)
                folder,report=snapshot(out)
                assert report["parameters"]["axes"]==[1,2,0]
                assert report["parameters"]["growth"]==0
                assert report["parameters"]["options"]==256
                assert report["parameters"]["local_calls"]==300000
                assert report["parameters"]["per_query"]==1
                assert report["parameters"]["seed"]==spec["profile"]["seeds"][number]
                assert report["parameters"]["search_budget_seconds"]==170
                assert report["parameters"]["reconstruction_budget_seconds"]==600
                assert 0<=report["queries"]<=512 and previous<=report["covered"]<=7160234
                previous=report["covered"]
                record={"round":number+1,"snapshot":str(folder.relative_to(ROOT)),
                    "manifest":meta(folder/"manifest.json"),"covered":report["covered"],
                    "retained_originals":report["retained_originals"],"queries":report["queries"],
                    "positive_queries":report["positive_queries"],"remaining_by_flag":report["remaining_by_flag"],
                    "parameters":report["parameters"],"rss":report["current_rss_kib"],
                    "positive":meta(out/"work/positive.jsonl"),"attempts":meta(out/"work/attempts.jsonl")}
                results.append(record);finished=number+1
                atomic(out/"progress.json",{"candidate_only":True,"complete_source":False,"rounds":results})
            print(encoded({"phase":"round_complete",**record}).decode(),end="",flush=True)
            if previous==7160234:break
    except BaseException as exc:
        error=type(exc).__name__+": "+str(exc)
        raise
    finally:
        previous_cleaning=helper._CLEANING;helper._CLEANING=True
        try:
            atomic(out/"run_result.json",{"format":"MAIN60-CONTINUATION008-RUN-RESULT-V1",
                "candidate_only":True,"complete_source":False,"rounds_requested":3,"rounds_passed":finished,
                "budget_stopped":stopped,"error":error,"rounds":results,
                "seconds":time.monotonic()-started,"profile":spec["profile"]})
            with writer_lock(out):export(spec,out)
        finally:helper._CLEANING=previous_cleaning

def suffix(path,pin,maximum=4<<20):
    h=hashlib.sha256();left=pin["bytes"]
    with path.open("rb") as stream:
        while left:
            chunk=stream.read(min(left,65536));assert chunk
            h.update(chunk);left-=len(chunk)
        assert h.hexdigest()==pin["sha256"]
        raw=stream.read(maximum+1);assert len(raw)<=maximum
    return raw

def export(spec,out):
    fixed=inputs(spec);recheck(fixed)
    files={};diagnostics={};seed=None;union=None;current=None
    def add(name,raw):
        assert len(raw)<=4<<20
        files[name]={"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest(),
            "encoding":"base64","content":base64.b64encode(raw).decode()}
    names=("preparation.json","seed.json","union/report.json","zero_query.json",
           "run_plan.json","run_result.json","progress.json","work/inputs.json","work/latest.json")
    for name in names:
        path=out/name
        if path.is_file():add(name,path.read_bytes())
    if (out/"seed.json").is_file():
        try:
            _,seed=seed_check(spec,out)
            for name,field in (("positive.jsonl","positive_prefix"),("attempts.jsonl","attempt_prefix")):
                raw=suffix(out/"work"/name,seed[field])
                add("new_"+name,raw)
                complete=raw if not raw or raw.endswith(b"\n") else raw[:raw.rfind(b"\n")+1]
                count=len(complete.splitlines())
                for line in complete.splitlines():
                    item=read(line)
                    assert item["frame_sha256"]==FRAME
                    if name=="positive.jsonl":
                        assert item["candidate_only"] is True and item["public_checked"] is True
                    else:assert item["result"] in ("POSITIVE","UNKNOWN")
                diagnostics[name]={"full":meta(out/"work"/name),"seed":seed[field],
                    "new_bytes":len(raw),"complete_new_records":count,
                    "partial_final_bytes":len(raw)-len(complete)}
                if name=="positive.jsonl":assert count<=1536
                else:assert count<=1536
        except (AssertionError,KeyError,ValueError,OSError) as exc:
            diagnostics["journal_validation_error"]=type(exc).__name__+": "+str(exc)
    if (out/"union/report.json").is_file():
        try:
            union=read((out/"union/report.json").read_bytes())
            assert union["format"]=="MAIN60-CONTINUATION008-FRESH-UNION-V1"
            assert union["inputs"]==prepared(spec,out)
            assert union["input_originals"]==33723 and union["covered"]==7102469
            assert union["retained_originals"]==33528
            for name,pin in union["files"].items():assert meta(out/"union"/name)==pin
        except (AssertionError,KeyError,ValueError,OSError) as exc:
            union=None;diagnostics["union_validation_error"]=type(exc).__name__+": "+str(exc)
    if (out/"work/latest.json").is_file():
        try:
            folder,report=snapshot(out)
            for name in ("manifest.json","report.json"):add("latest/"+name,(folder/name).read_bytes())
            current={"snapshot":str(folder.relative_to(ROOT)),"manifest":meta(folder/"manifest.json"),
                "covered":report["covered"],"retained_originals":report["retained_originals"],
                "remaining_by_flag":report["remaining_by_flag"]}
            if union is not None:assert current["covered"]>=union["covered"]
        except (AssertionError,KeyError,ValueError,OSError) as exc:
            current=None;diagnostics["snapshot_validation_error"]=type(exc).__name__+": "+str(exc)
    for path in sorted(out.glob("*.log")):
        with path.open("rb") as stream:
            stream.seek(max(0,path.stat().st_size-65536));raw=stream.read()
        add("logs/"+path.name+".tail",raw)
        diagnostics[path.name]={"full":meta(path),"tail_bytes":len(raw)}
    value={"format":"MAIN60-CONTINUATION008-EXPORT-V1","candidate_only":True,"complete_source":False,
        "source_run":os.environ.get("GITHUB_RUN_ID"),"source_head":os.environ.get("GITHUB_SHA"),
        "inputs":fixed,"files":files,"diagnostics":diagnostics,
        "fresh_union_available":union is not None,
        "fresh_union":None if union is None else {k:union[k] for k in
            ("input_originals","covered","retained_originals","remaining_by_flag","smoke_prefix")},
        "latest_candidate_snapshot":current,"source_or_opening_completion_claim":False}
    raw=encoded(value);assert len(raw)<=16<<20
    packed=gzip.compress(raw,compresslevel=9,mtime=0)
    header={"json":{"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()},
        "gzip":{"bytes":len(packed),"sha256":hashlib.sha256(packed).hexdigest()},
        "members":len(files),"candidate_only":True,"complete_source":False}
    target=out/"exports"/header["gzip"]["sha256"];target.mkdir(parents=True,exist_ok=True)
    for name,data in (("bundle.json.gz",packed),("manifest.json",encoded(header))):
        path=target/name
        if path.exists():assert path.read_bytes()==data
        else:exact(path,data)
    print("MAIN60_CONTINUATION008_BEGIN "+encoded(header).decode().strip(),flush=True)
    text=base64.b64encode(packed).decode()
    for i in range(0,len(text),4096):print(text[i:i+4096],flush=True)
    print("MAIN60_CONTINUATION008_END",flush=True)
    marker=target/"log_complete.json"
    if marker.exists():assert marker.read_bytes()==encoded(header)
    else:exact(marker,encoded(header))

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("mode",choices=("prepare","rebuild","run","export","termination-preflight"))
    parser.add_argument("--authority-sha256",required=True)
    parser.add_argument("--output",type=Path,required=True)
    args=parser.parse_args();spec=authenticate(args.authority_sha256)
    out=args.output.resolve()
    assert out.is_relative_to(HERE/"runs") and out!=HERE/"runs"
    out.parent.mkdir(parents=True,exist_ok=True)
    helper=lifecycle(spec)
    if args.mode=="termination-preflight":
        helper.termination_preflight()
        return
    handlers={s:signal.getsignal(s) for s in (signal.SIGTERM,signal.SIGINT)}
    for s in handlers:signal.signal(s,helper.request_stop)
    lock=Path(str(out)+(".rebuild.lock" if args.mode=="rebuild" else ".driver.lock")).open("a")
    fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    try:
        if args.mode=="prepare":prepare(spec,out)
        elif args.mode=="rebuild":
            with writer_lock(out):rebuild(spec,out)
        elif args.mode=="run":run(spec,out,args.authority_sha256)
        else:
            helper._CLEANING=True
            with writer_lock(out):export(spec,out)
    finally:
        fcntl.flock(lock,fcntl.LOCK_UN);lock.close()
        for s,h in handlers.items():signal.signal(s,h)
        helper._CLEANING=False
    if helper._STOP_REQUEST is not None:raise helper.Termination("Stopped after cleanup/export")

if __name__=="__main__":
    main()
