"""Operational equivalence/RSS gate for the private duplicate-flags release.

No candidate selector is a reconstruction input. No source completeness claim.
Each CLI phase runs in a fresh Python process under unchanged resource ceilings.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import ast
import base64
import fcntl
from collections import Counter
import gc
import gzip
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import signal
import sys
import time

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
MAIN=ROOT/"exploration/recovered_second_frontier001/root_shared_early0_001/main60"
FORK=ROOT/"exploration/recovered_second_frontier001/adversarial/main60_tactical001"

def encoded(v):
    return (json.dumps(v,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def read(raw):
    def unique(items):
        out=dict(items);assert len(out)==len(items);return out
    def bad(v):
        raise ValueError(v)
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)

def meta(path):
    path=Path(path);assert path.is_file() and not path.is_symlink()
    h=hashlib.sha256();size=0
    with path.open("rb") as f:
        for block in iter(lambda:f.read(1<<20),b""):
            size+=len(block);h.update(block)
    return {"bytes":size,"sha256":h.hexdigest()}

def safe(name):
    assert isinstance(name,str) and name and not Path(name).is_absolute()
    rel=Path(name);assert str(rel)==name and ".." not in rel.parts
    path=ROOT/rel;assert path.resolve()==path and path.is_file() and not path.is_symlink()
    for p in path.parents:
        if p==ROOT:break
        assert not p.is_symlink()
    return path

def part(pin):
    return {k:pin[k] for k in ("bytes","sha256")}

def exact(path,raw):
    path=Path(path);path.parent.mkdir(parents=True,exist_ok=True)
    with path.open("xb") as f:
        assert f.write(raw)==len(raw);f.flush();os.fsync(f.fileno())

def authenticate(expected):
    raw=(HERE/"authority.json").read_bytes()
    assert hashlib.sha256(raw).hexdigest()==expected
    spec=read(raw)
    assert spec["format"]=="MAIN60-SEARCH-MEMORY-GATE-AUTHORITY-V1"
    assert spec["candidate_only"] is True and spec["complete_source"] is False
    assert spec["source_checkpoint"]=="4792208b0355b8487b38dbe05830397c007a681e"
    assert spec["expected_reconstruction"]=={
        "covered":7062174,"retained_originals":29539,
        "remaining_by_flag":{"0":94719,"1":11,"2":3331,"3":10}}
    assert spec["limits"]=={"rss_kib":245760,"reconstruct_seconds":600,
                             "search_seconds":170,"search_queries":32}
    for name,pin in spec["files"].items():
        assert meta(safe(name))==part(pin),name
    return spec

def inputs(spec):
    return {**{n:part(v) for n,v in spec["files"].items()},
            str((HERE/"authority.json").relative_to(ROOT)):meta(HERE/"authority.json")}

def recheck(pins):
    for name,pin in pins.items():
        assert meta(safe(name))==pin,name

def load(path,name):
    spec=importlib.util.spec_from_file_location(name,path)
    module=importlib.util.module_from_spec(spec)
    assert name not in sys.modules
    sys.modules[name]=module;spec.loader.exec_module(module)
    return module

def fork_authority(spec):
    assert "geometry" not in sys.modules
    sys.path.insert(0,str(FORK))
    b=load(FORK/"reconstruct.py","main60_memory_frozen_fork_authority")
    assert Path(b.g.__file__).resolve()==FORK/"geometry.py"
    source=b.authenticate(spec["fork_authority_sha256"])
    assert source["expected_reconstruction"]==spec["expected_reconstruction"]
    assert source["positive_union"]==spec["positive_union"]
    assert source["positive_pieces"]==spec["positive_pieces"]
    return b,source

def check_delta(spec):
    delta=read(safe(spec["delta"]).read_bytes())
    donor=safe(spec["donor"]).read_text()
    private=safe(spec["private_worker"]).read_text()
    assert delta["format"]=="MAIN60-SEARCH-MEMORY-PRIVATE-DELTA-V1"
    edits=delta["exact_changes"];assert len(edits)==2
    first,second=edits
    assert first["kind"]=="insert_before" and second["kind"]=="replace_once"
    assert donor.count(first["anchor"])==1 and donor.count(second["old"])==1
    expected=donor.replace(first["anchor"],first["text"]+first["anchor"]).replace(second["old"],second["new"])
    assert expected==private
    assert private.count(first["text"])==1 and private.count(second["new"])==1
    assert private.replace(first["text"],"").replace(second["new"],second["old"])==donor
    old_ast=ast.parse(donor);new_ast=ast.parse(private)
    helper=[n for n in new_ast.body if isinstance(n,ast.FunctionDef) and n.name=="release_duplicate_classification"]
    assert len(helper)==1
    new_ast.body.remove(helper[0])
    calls=0
    class RemoveCall(ast.NodeTransformer):
        def visit_Expr(self,node):
            nonlocal calls
            if (isinstance(node.value,ast.Call) and isinstance(node.value.func,ast.Name)
                and node.value.func.id=="release_duplicate_classification"):
                assert ast.dump(node.value,include_attributes=False)==ast.dump(
                    ast.parse("release_duplicate_classification(cover)").body[0].value,include_attributes=False)
                calls+=1;return None
            return self.generic_visit(node)
    RemoveCall().visit(new_ast)
    assert calls==1 and ast.dump(old_ast,include_attributes=False)==ast.dump(new_ast,include_attributes=False)
    return {"exact_two_edit_reversal":True,"protected_AST_equality":True,
            "donor":meta(safe(spec["donor"])),"private":meta(safe(spec["private_worker"]))}

def prepare(spec,out):
    assert not out.exists()
    pins=inputs(spec);delta=check_delta(spec)
    b,source=fork_authority(spec)
    assert all(pins.get(n)==p for n,p in b.inputs(source).items())
    out.mkdir(parents=True)
    copies={}
    for variant in ("reference","private"):
        folder=out/(variant+"_runtime")
        mapping=dict(spec["runtime_copies"])
        mapping["worker.py"]=spec["donor"] if variant=="reference" else spec["private_worker"]
        local={}
        for destination,source_name in mapping.items():
            rel=Path(destination)
            assert not rel.is_absolute() and ".." not in rel.parts
            original=safe(source_name);raw=original.read_bytes()
            path=folder/rel;exact(path,raw)
            assert meta(path)==meta(original)
            local[str(path.relative_to(ROOT))]=meta(path)
        provenance={"format":"MAIN60-MEMORY-GATE-PRIVATE-COPIES-V1",
                    "candidate_only":True,"complete_source":False,"variant":variant,
                    "mapping":mapping,"source_inputs":pins,
                    "no_historical_worker_lease_reused":True}
        exact(folder/"copied_inputs.json",encoded(provenance))
        local[str((folder/"copied_inputs.json").relative_to(ROOT))]=meta(folder/"copied_inputs.json")
        copies[variant]=local
    report={"format":"MAIN60-MEMORY-GATE-PREPARATION-V1","candidate_only":True,
            "complete_source":False,"inputs":pins,"copies":copies,"delta":delta}
    exact(out/"preparation.json",encoded(report));recheck(pins)
    print(encoded({"phase":"prepare","source_pins":len(pins),"copy_files":sum(map(len,copies.values())),
                   "candidate_only":True,"complete_source":False}).decode(),end="",flush=True)

def prepared(spec,out,variant):
    pre=read((out/"preparation.json").read_bytes())
    assert pre["format"]=="MAIN60-MEMORY-GATE-PREPARATION-V1" and pre["inputs"]==inputs(spec)
    assert variant in ("reference","private")
    mapping=dict(spec["runtime_copies"])
    mapping["worker.py"]=spec["donor"] if variant=="reference" else spec["private_worker"]
    folder=out/(variant+"_runtime");derived={}
    for destination,source_name in mapping.items():
        path=folder/destination
        assert path.resolve()==path and meta(path)==part(spec["files"][source_name])
        derived[str(path.relative_to(ROOT))]=meta(path)
    provenance={"format":"MAIN60-MEMORY-GATE-PRIVATE-COPIES-V1",
                "candidate_only":True,"complete_source":False,"variant":variant,
                "mapping":mapping,"source_inputs":inputs(spec),
                "no_historical_worker_lease_reused":True}
    assert (folder/"copied_inputs.json").read_bytes()==encoded(provenance)
    derived[str((folder/"copied_inputs.json").relative_to(ROOT))]=meta(folder/"copied_inputs.json")
    assert pre["copies"][variant]==derived
    pins={**inputs(spec),**derived,
          str((out/"preparation.json").relative_to(ROOT)):meta(out/"preparation.json")}
    recheck(pins)
    return pins

def modules(spec,out,variant):
    pins=prepared(spec,out,variant)
    assert all(n not in sys.modules for n in ("domains","common","marking_v2","snapshot_stream001"))
    b,source=fork_authority(spec)
    folder=out/(variant+"_runtime");sys.path.insert(0,str(folder))
    import common as r
    import marking_v2 as m
    import snapshot_stream001 as streaming
    assert Path(r.__file__).resolve()==folder/"common.py"
    assert Path(r.d.__file__).resolve()==folder/"domains.py"
    assert Path(m.__file__).resolve()==folder/"marking_v2.py"
    assert Path(streaming.__file__).resolve()==folder/"snapshot_stream001.py"
    assert r.d.BASE==b.g.BASE and r.d.BEFORE==b.g.BEFORE and set(r.d.LINES)==set(b.g.LINES)
    assert r.d.counts()==(7154957,11,5223,54)
    assert all(pins.get(n)==v for n,v in {**r.inputs(),**m.native_inputs()}.items())
    worker=load(folder/"worker.py","main60_memory_operational_worker")
    assert worker.r is r and worker.Coverage is m.Coverage
    return pins,b,source,r,m,streaming,worker

def rss_and_flags(cover,r,worker,variant):
    assert r.d.flags.cache_info().currsize==1
    assert type(cover.flags) is bytes and len(cover.flags)==7160245
    assert cover.flags is not r.d.flags() and cover.flags==r.d.flags()
    cached_id=id(r.d.flags());native_id=id(cover.flags)
    cached_size=sys.getsizeof(r.d.flags());before_hash=hashlib.sha256(cover.flags).hexdigest()
    before=r.runtime.collect_and_check()
    if variant=="private":
        worker.release_duplicate_classification(cover)
        assert r.d.flags.cache_info().currsize==0
    else:
        assert not hasattr(worker,"release_duplicate_classification")
    after=r.runtime.collect_and_check()
    assert id(cover.flags)==native_id and hashlib.sha256(cover.flags).hexdigest()==before_hash
    assert r.d.flags.cache_info().currsize==(0 if variant=="private" else 1)
    result={"payload_bytes":7160245,"cached_object_bytes":cached_size,
            "distinct_classification_objects":cached_id!=native_id,"flags_sha256":before_hash,
            "before_clear":before,"after_clear":after,
            "rss_reduction_kib":before["current_rss_kib"]-after["current_rss_kib"],
            "cache_entries_after":r.d.flags.cache_info().currsize}
    if variant=="private":
        assert result["rss_reduction_kib"]>0,"RSS reduction was not observed; no operational memory PASS"
    return result

def loaded_inputs(pins):
    loaded=[]
    for module in tuple(sys.modules.values()):
        raw=getattr(module,"__file__",None)
        if raw:
            path=Path(raw).resolve()
            if path.is_file() and path.is_relative_to(ROOT):
                name=str(path.relative_to(ROOT))
                assert name in pins,("Unbound loaded repository file",name)
                loaded.append(name)
    return sorted(set(loaded))

def rebuild(spec,out,variant):
    pins,b,source,r,m,streaming,worker=modules(spec,out,variant)
    folder=out/variant;assert not folder.exists();folder.mkdir()
    rows=b.original_rows(source,r);assert len(rows)==29709
    old=r.runtime.state();started=time.monotonic()
    try:
        with r.runtime.bounded_runtime():
            with m.Coverage() as cover:
                memory=rss_and_flags(cover,r,worker,variant)
                with b.deadline(600):
                    retained=cover.reconstruct(rows,fresh=False)
                rows.clear();gc.collect()
                assert cover.statistics["probes"]==29709 and len(retained)==29539 and cover.next_token==29540
                count,gaps,stream=streaming.write_selector(folder/"selector.bin",cover,7062174,
                                                          r.runtime.collect_and_check,excluded_flags=(1,))
                assert count==7062174 and {str(k):v for k,v in gaps.items()}==spec["expected_reconstruction"]["remaining_by_flag"]
                exact(folder/"flags.bin",cover.flags)
                exact(folder/"retained.json",encoded(retained))
                assert r.d.flags.cache_info().currsize==(0 if variant=="private" else 1)
                statistics=dict(cover.statistics)
                del retained;gc.collect();rss=r.runtime.collect_and_check()
        assert r.runtime.state()==old
        recheck(pins)
        report={"format":"MAIN60-MEMORY-ORIGINAL-REBUILD-V1","candidate_only":True,
                "complete_source":False,"variant":variant,"consumed_originals":29709,
                "covered":count,"retained_originals":29539,"next_token":29540,
                "remaining_by_flag":dict(gaps),"statistics":statistics,"memory":memory,
                "stream":stream,"runtime_restored":True,"rss":rss,"inputs":pins,
                "loaded_repository_files":loaded_inputs(pins),
                "files":{n:meta(folder/n) for n in ("flags.bin","selector.bin","retained.json")},
                "seconds":time.monotonic()-started}
        exact(folder/"report.json",encoded(report))
        print(encoded({k:report[k] for k in ("variant","covered","retained_originals","remaining_by_flag","memory","seconds")}).decode(),end="",flush=True)
    finally:
        assert r.runtime.state()==old

def same_file(a,b):
    assert a.stat().st_size==b.stat().st_size
    size=0
    with a.open("rb") as fa,b.open("rb") as fb:
        while True:
            x,y=fa.read(65536),fb.read(65536)
            assert x==y
            if not x:break
            size+=len(x)
    return size

def compare(spec,out):
    reports={}
    for variant in ("reference","private"):
        prepared(spec,out,variant)
        folder=out/variant;report=read((folder/"report.json").read_bytes())
        assert report["format"]=="MAIN60-MEMORY-ORIGINAL-REBUILD-V1"
        assert report["variant"]==variant and report["runtime_restored"] is True
        assert report["inputs"]==prepared(spec,out,variant)
        for n,pin in report["files"].items():assert meta(folder/n)==pin
        reports[variant]=report
    for name in ("covered","consumed_originals","retained_originals","next_token","remaining_by_flag","statistics","files"):
        assert reports["reference"][name]==reports["private"][name],name
    compared={n:same_file(out/"reference"/n,out/"private"/n) for n in ("flags.bin","selector.bin","retained.json")}
    assert compared["flags.bin"]==7160245 and compared["selector.bin"]==7160245*4
    assert reports["private"]["memory"]["rss_reduction_kib"]>0
    report={"format":"MAIN60-MEMORY-FULL-EQUIVALENCE-V1","candidate_only":True,"complete_source":False,
            "independent_original_only_reconstructions":True,"full_byte_equality":compared,
            "retained_row_order_equal":True,"statistics_equal":True,
            "observed_rss_reduction_kib":reports["private"]["memory"]["rss_reduction_kib"],
            "inputs":inputs(spec),"phase_reports":{v:meta(out/v/"report.json") for v in reports}}
    exact(out/"equivalence.json",encoded(report))
    print(encoded({k:v for k,v in report.items() if k!="inputs"}).decode(),end="",flush=True)

def seed_smoke(spec,out):
    prepared(spec,out,"private")
    eq=read((out/"equivalence.json").read_bytes())
    assert eq["format"]=="MAIN60-MEMORY-FULL-EQUIVALENCE-V1"
    assert eq["inputs"]==inputs(spec) and eq["observed_rss_reduction_kib"]>0
    folder=out/"smoke";assert not folder.exists();folder.mkdir()
    h=hashlib.sha256();size=0;lines=0
    with (folder/"positive.jsonl").open("xb") as f:
        for name in spec["positive_pieces"]:
            with safe(name).open("rb") as source:
                for line in source:
                    assert line.endswith(b"\n");h.update(line);size+=len(line);lines+=1
                    assert f.write(line)==len(line)
        f.flush();os.fsync(f.fileno())
    assert {"bytes":size,"sha256":h.hexdigest(),"records":lines}==spec["positive_union"]
    exact(folder/"attempts.jsonl",b"")
    marker={"format":"MAIN60-MEMORY-FRESH-SMOKE-SEED-V1","candidate_only":True,
            "complete_source":False,"original_prefix":meta(folder/"positive.jsonl"),
            "original_records":lines,"attempts":0,"old_lease_or_selector_input":False,
            "private_runtime":read((out/"preparation.json").read_bytes())["copies"]["private"],
            "inputs":inputs(spec)}
    exact(out/"smoke_seed.json",encoded(marker))
    print(encoded({"phase":"seed_smoke","records":lines,"old_lease_or_selector_input":False}).decode(),end="",flush=True)

def smoke_inputs(r,m,folder):
    pins={**r.inputs(),**m.native_inputs()}
    names=("worker.py","snapshot_stream001.py","marking_v2.py","copied_inputs.json",
           "worker_v2_delta.json","worker_v3_delta.json","engine/engine.py",
           "engine/native_finder.cpp","catalog001.json")
    for name in names:
        path=folder/name;pins[str(path.relative_to(ROOT))]=meta(path)
    return pins

def snapshot(out):
    folder=out/"smoke"
    latest=read((folder/"latest.json").read_bytes())
    where=(ROOT/latest["snapshot"]).resolve()
    assert where.parent==folder/"snapshots" and where.is_dir()
    assert meta(where/"manifest.json")==latest["manifest"]
    manifest=read((where/"manifest.json").read_bytes())
    assert manifest["candidate_only"] is True and manifest["complete_source"] is False
    assert set(manifest["files"])=={"table.json","table.coverage","classification.bin","report.json"}
    for name,pin in manifest["files"].items():
        assert meta(where/name)==pin
    return where,manifest

def checkpoint_zero(spec,out):
    pins=prepared(spec,out,"private")
    seed=read((out/"smoke_seed.json").read_bytes())
    assert seed["inputs"]==inputs(spec) and seed["original_records"]==29709
    where,manifest=snapshot(out)
    report=read((where/"report.json").read_bytes())
    assert report["candidate_only"] is True and report["complete_source"] is False
    assert report["queries"]==0 and report["parameters"]["search_budget_seconds"]==1
    assert report["parameters"]["reconstruction_budget_seconds"]==600
    assert report["current_rss_kib"]<=245760
    record={"format":"MAIN60-MEMORY-ZERO-QUERY-SNAPSHOT-V1","candidate_only":True,
            "complete_source":False,"snapshot":str(where.relative_to(ROOT)),
            "manifest":meta(where/"manifest.json"),"report":meta(where/"report.json"),
            "positive_prefix":meta(out/"smoke/positive.jsonl"),
            "attempt_prefix":meta(out/"smoke/attempts.jsonl"),"inputs":pins}
    exact(out/"zero_query.json",encoded(record))
    print(encoded({k:v for k,v in record.items() if k!="inputs"}).decode(),end="",flush=True)

def verify_smoke(spec,out):
    pins,b,source,r,m,streaming,worker=modules(spec,out,"private")
    zero=read((out/"zero_query.json").read_bytes())
    assert zero["format"]=="MAIN60-MEMORY-ZERO-QUERY-SNAPSHOT-V1" and zero["inputs"]==pins
    for filename,field in (("positive.jsonl","positive_prefix"),("attempts.jsonl","attempt_prefix")):
        expected=zero[field];h=hashlib.sha256();left=expected["bytes"]
        with (out/"smoke"/filename).open("rb") as stream:
            while left:
                chunk=stream.read(min(65536,left));assert chunk
                h.update(chunk);left-=len(chunk)
        assert h.hexdigest()==expected["sha256"]
    old_folder=ROOT/zero["snapshot"]
    assert meta(old_folder/"manifest.json")==zero["manifest"]
    assert meta(old_folder/"report.json")==zero["report"]
    where,manifest=snapshot(out)
    report=read((where/"report.json").read_bytes())
    table=read((where/"table.json").read_bytes())
    result_folder=out/"smoke_independent";assert not result_folder.exists();result_folder.mkdir()
    expected_supports=table.pop("supports")
    exact(result_folder/"expected_retained.json",encoded(expected_supports))
    del expected_supports;gc.collect()
    assert report["candidate_only"] is True and report["complete_source"] is False
    assert 1<=report["queries"]<=32 and report["parameters"]["search_budget_seconds"]==170
    assert report["parameters"]["reconstruction_budget_seconds"]==600
    assert report["current_rss_kib"]<=245760
    expected=smoke_inputs(r,m,out/"private_runtime")
    lease=read((out/"smoke/inputs.json").read_bytes())
    assert lease["format"]=="SHARED-EARLY0-MAIN60-DISCOVERY-INPUTS-V1"
    assert lease["inputs"]==expected and table["inputs"]==expected
    assert all(pins.get(k)==v for k,v in expected.items())
    assert table["frame"]==r.d.frame() and lease["frame"]==r.d.frame()
    assert table["candidate_only"] is True and table["complete_source"] is False
    assert table["saved_selectors_used"] is False
    rows=[];seen=set();prefix=hashlib.sha256();size=count=0
    new_records=[];original=spec["positive_union"]
    frame=r.digest(r.encoded(r.d.frame()))
    with (out/"smoke/positive.jsonl").open("rb") as stream:
        for line in stream:
            assert line.endswith(b"\n") and len(line)<=65536
            if count<original["records"]:
                prefix.update(line);size+=len(line)
            item=read(line)
            assert item["candidate_only"] is True and item["public_checked"] is True
            assert item["frame_sha256"]==frame
            x=b.g.decode(item["witness"]);assert item["witness_x"]==sorted(x)
            row=r.normalize(item["row"]);key=r.encoded(row)
            assert key not in seen;seen.add(key);rows.append(row)
            assert not x&frozenset(row[0])
            if count>=original["records"]:
                new_records.append((x,row))
            count+=1
    assert count>=29709
    assert {"bytes":size,"sha256":prefix.hexdigest(),"records":29709}==original
    seen.clear();gc.collect()
    attempts=[]
    with (out/"smoke/attempts.jsonl").open("rb") as stream:
        for line in stream:
            assert line.endswith(b"\n")
            item=read(line);assert item["result"] in ("POSITIVE","UNKNOWN")
            assert item["frame_sha256"]==frame and item["x"]==sorted(b.g.decode(item["index"]))
            attempts.append(item)
    assert 1<=len(attempts)==report["queries"]<=32
    saved=r.runtime.state();started=time.monotonic()
    try:
        with r.runtime.bounded_runtime():
            with b.deadline(300):
                for n,(x,row) in enumerate(new_records):
                    r.check_certificate(x,frozenset(row[0]),row[1:])
                    if n%32==0:r.runtime.collect_and_check()
            new_count=len(new_records);new_records.clear();gc.collect()
            with m.Coverage() as cover:
                memory=rss_and_flags(cover,r,worker,"private")
                with b.deadline(600):
                    retained=cover.reconstruct(rows,fresh=False)
                assert cover.statistics["probes"]==count
                rows.clear();gc.collect()
                assert cover.next_token==len(retained)+1
                fresh_count,gaps,stream=streaming.write_selector(result_folder/"selector.bin",cover,
                                     table["covered"],r.runtime.collect_and_check,excluded_flags=(1,))
                assert fresh_count==table["covered"]==report["covered"]
                assert dict(gaps)=={int(k):v for k,v in report["remaining_by_flag"].items()}
                assert len(retained)==report["retained_originals"]
                exact(result_folder/"flags.bin",cover.flags)
                exact(result_folder/"retained.json",encoded(retained))
                same_file(result_folder/"retained.json",result_folder/"expected_retained.json")
                assert same_file(result_folder/"selector.bin",where/"table.coverage")==7160245*4
                assert same_file(result_folder/"flags.bin",where/"classification.bin")==7160245
                assert r.d.flags.cache_info().currsize==0
                del retained;gc.collect();final_rss=r.runtime.collect_and_check()
        assert r.runtime.state()==saved
        recheck(pins)
        final={"format":"MAIN60-SEARCH-MEMORY-OPERATIONAL-PASS-V1","candidate_only":True,
               "complete_source":False,"actual_gate_executed":True,
               "exact_private_delta":check_delta(spec),"frozen_fork_pool_changed":False,
               "reference_private_full_bytes_equal":read((out/"equivalence.json").read_bytes()),
               "zero_query_snapshot":zero,"smoke_snapshot":str(where.relative_to(ROOT)),
               "smoke_snapshot_manifest":meta(where/"manifest.json"),
               "smoke_queries":len(attempts),"all_new_actual_certificates_rechecked":new_count,
               "smoke_total_originals":count,"smoke_retained_originals":report["retained_originals"],
               "smoke_covered":fresh_count,"smoke_flags_selectors_rows_independently_equal":True,
               "smoke_rebuild_memory":memory,"smoke_fresh_rebuild_statistics":dict(cover.statistics),
               "runtime_restored":True,"final_rss":final_rss,"rss_ceiling_kib":245760,
               "wall_clock_native_outcomes_not_assumed_identical":True,
               "source_or_opening_completion_claim":False,"inputs":pins,
               "loaded_repository_files":loaded_inputs(pins),
               "worker_journals":{n:meta(out/"smoke"/n) for n in ("positive.jsonl","attempts.jsonl")},
               "seconds":time.monotonic()-started}
        exact(out/"verified.json",encoded(final))
        print(encoded({k:final[k] for k in ("format","smoke_queries","all_new_actual_certificates_rechecked",
              "smoke_total_originals","smoke_covered","final_rss","seconds")}).decode(),end="",flush=True)
    finally:
        assert r.runtime.state()==saved

def export(spec,out):
    pins=inputs(spec);recheck(pins)
    names=("preparation.json","reference/report.json","private/report.json","equivalence.json",
           "smoke_seed.json","zero_query.json","verified.json","smoke/inputs.json","smoke/attempts.jsonl")
    files={};diagnostics={}
    for name in names:
        path=out/name
        if path.exists():
            raw=path.read_bytes();assert len(raw)<=4<<20
            files[name]={"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest(),
                         "encoding":"base64","content":base64.b64encode(raw).decode()}
    for variant in ("reference","private","smoke"):
        path=out/(variant+".log")
        if path.is_file():
            with path.open("rb") as f:
                f.seek(max(0,path.stat().st_size-65536));raw=f.read()
            files[variant+".log.tail"]={"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest(),
                         "encoding":"base64","content":base64.b64encode(raw).decode()}
    # Large selector/original files remain in the unconditional artifact;
    # compact stdout carries every equality hash and the complete new suffix.
    passed=False
    try:
        journal=out/"smoke/positive.jsonl"
        if journal.is_file():
            with journal.open("rb") as f:
                h=hashlib.sha256();size=0
                for _ in range(29709):
                    line=f.readline();assert line.endswith(b"\n");h.update(line);size+=len(line)
                assert {"bytes":size,"sha256":h.hexdigest(),"records":29709}==spec["positive_union"]
                suffix=f.read((8<<20)+1);assert len(suffix)<=8<<20
            files["smoke/new_positive.jsonl"]={"bytes":len(suffix),"sha256":hashlib.sha256(suffix).hexdigest(),
                             "encoding":"base64","content":base64.b64encode(suffix).decode()}
        passed=False
        if "verified.json" in files:
            report=read((out/"verified.json").read_bytes())
            assert report["format"]=="MAIN60-SEARCH-MEMORY-OPERATIONAL-PASS-V1"
            assert report["candidate_only"] is True and report["complete_source"] is False
            assert report["source_or_opening_completion_claim"] is False
            assert report["rss_ceiling_kib"]==245760 and report["smoke_queries"]<=32
            assert report["inputs"]==prepared(spec,out,"private")
            for name,pin in report["worker_journals"].items():
                assert meta(out/"smoke"/name)==pin
            assert read((out/"equivalence.json").read_bytes())==report["reference_private_full_bytes_equal"]
            assert read((out/"zero_query.json").read_bytes())==report["zero_query_snapshot"]
            assert meta(ROOT/report["smoke_snapshot"]/"manifest.json")==report["smoke_snapshot_manifest"]
            passed=True
    except (AssertionError,ValueError,KeyError,OSError) as error:
        passed=False;diagnostics["incomplete_output_validation"]=type(error).__name__+": "+str(error)
    value={"format":"MAIN60-SEARCH-MEMORY-EXPORT-V1","candidate_only":True,"complete_source":False,
           "operational_gate_passed":passed,"source_head":os.environ.get("GITHUB_SHA"),
           "source_run":os.environ.get("GITHUB_RUN_ID"),"inputs":pins,"files":files,
           "diagnostics":diagnostics}
    raw=encoded(value);assert len(raw)<=16<<20
    packed=gzip.compress(raw,compresslevel=9,mtime=0)
    header={"json":{"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()},
            "gzip":{"bytes":len(packed),"sha256":hashlib.sha256(packed).hexdigest()},
            "members":len(files),"operational_gate_passed":passed,
            "candidate_only":True,"complete_source":False}
    folder=out/"exports"/header["gzip"]["sha256"];folder.mkdir(parents=True,exist_ok=True)
    for name,data in (("bundle.json.gz",packed),("manifest.json",encoded(header))):
        path=folder/name
        if path.exists():assert path.read_bytes()==data
        else:exact(path,data)
    print("MAIN60_SEARCH_MEMORY_BEGIN "+encoded(header).decode().strip(),flush=True)
    text=base64.b64encode(packed).decode()
    for i in range(0,len(text),4096):print(text[i:i+4096],flush=True)
    print("MAIN60_SEARCH_MEMORY_END",flush=True)
    marker=folder/"log_complete.json"
    if marker.exists():assert marker.read_bytes()==encoded(header)
    else:exact(marker,encoded(header))

def main():
    p=argparse.ArgumentParser()
    p.add_argument("mode",choices=("prepare","reference","private","compare","seed-smoke","checkpoint-zero","verify-smoke","export"))
    p.add_argument("--authority-sha256",required=True)
    p.add_argument("--output",type=Path,required=True)
    a=p.parse_args();spec=authenticate(a.authority_sha256);out=a.output.resolve()
    assert out.is_relative_to(HERE/"runs") and out!=HERE/"runs"
    out.parent.mkdir(parents=True,exist_ok=True)
    gate_lock=Path(str(out)+".lock").open("a")
    fcntl.flock(gate_lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    writer=None
    try:
        if a.mode in ("checkpoint-zero","verify-smoke","export") and (out/"smoke/writer.lock").exists():
            writer=(out/"smoke/writer.lock").open("a")
            fcntl.flock(writer,fcntl.LOCK_EX|fcntl.LOCK_NB)
        if a.mode=="prepare":prepare(spec,out)
        elif a.mode in ("reference","private"):rebuild(spec,out,a.mode)
        elif a.mode=="compare":compare(spec,out)
        elif a.mode=="seed-smoke":seed_smoke(spec,out)
        elif a.mode=="checkpoint-zero":checkpoint_zero(spec,out)
        elif a.mode=="verify-smoke":verify_smoke(spec,out)
        else:export(spec,out)
    finally:
        if writer is not None:
            fcntl.flock(writer,fcntl.LOCK_UN);writer.close()
        fcntl.flock(gate_lock,fcntl.LOCK_UN);gate_lock.close()

if __name__=="__main__":
    main()
