"""Bounded quiet-pilot authority, archive hints and unchanged actual-check boundary."""
if not __debug__:
    raise RuntimeError("Assertions required")
from contextlib import contextmanager
import base64
import gzip
import io
import gc
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import signal
import sys
import geometry as g

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
MAIN=ROOT/"exploration/recovered_second_frontier001/root_shared_early0_001/main60"
FRAME="960fe8dbe1d9d637abd6f27e9c6e95fef6d6dd7af25a18130d3e410852c05e31"
LIMITS={"rss_kib":245760,"setup_seconds":600,"profile_seconds":170,
        "profiles":3,"queries_per_profile":128,"queries_per_root_per_profile":8,
        "maximum_native_queries":384,"cold_seconds":600,"maximum_targets":16}
PROFILES=[
 {"axes":[1,0,2],"growth":0,"options":512,"local_calls":500000,"nodes":500000,"per_query":1.5,"seed":604001},
 {"axes":[2,0,1],"growth":8,"options":512,"local_calls":500000,"nodes":500000,"per_query":2.0,"seed":604019},
 {"axes":[0,1,2],"growth":16,"options":512,"local_calls":1000000,"nodes":1000000,"per_query":3.0,"seed":604037}]

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def read(raw):
    def unique(pairs):
        out=dict(pairs);assert len(out)==len(pairs),"Duplicate JSON key"
        return out
    def bad(value):raise ValueError(value)
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)

def load(path,limit=32<<20):
    path=Path(path);assert path.is_file() and not path.is_symlink() and path.stat().st_size<=limit
    return read(path.read_bytes())

def meta(path):
    path=Path(path);assert path.is_file() and not path.is_symlink()
    h=hashlib.sha256();size=0
    with path.open("rb") as f:
        for block in iter(lambda:f.read(1<<20),b""):h.update(block);size+=len(block)
    return {"bytes":size,"sha256":h.hexdigest()}

def part(pin):return {k:pin[k] for k in ("bytes","sha256")}

def safe(name):
    assert isinstance(name,str) and name and not Path(name).is_absolute()
    assert str(Path(name))==name and ".." not in Path(name).parts
    path=ROOT/name;assert path.resolve()==path and path.is_file() and not path.is_symlink()
    return path

def exact(path,raw):
    path=Path(path);assert path.resolve().is_relative_to(ROOT)
    path.parent.mkdir(parents=True,exist_ok=True)
    with path.open("xb") as f:assert f.write(raw)==len(raw);f.flush();os.fsync(f.fileno())

def atomic(path,value):
    path=Path(path);temp=path.with_name(path.name+".next")
    assert not path.is_symlink() and not temp.is_symlink()
    with temp.open("wb") as f:
        raw=encoded(value);assert f.write(raw)==len(raw);f.flush();os.fsync(f.fileno())
    os.replace(temp,path)

def authenticate(expected):
    raw=(HERE/"authority.json").read_bytes();assert hashlib.sha256(raw).hexdigest()==expected
    spec=read(raw)
    assert spec["format"]=="MAIN60-QUIET-H7-PILOT-AUTHORITY-V1" and spec["bound"] is True
    assert spec["candidate_only"] is True and spec["complete_source"] is False
    assert isinstance(spec["basis"],str) and len(spec["basis"])==40
    assert spec["hint_checkpoint"]=="e918598d8c4b35ef1049cf05f257120f97d1ab13"
    assert spec["prefix"]==str(HERE.relative_to(ROOT))
    assert spec["limits"]==LIMITS and spec["profiles"]==PROFILES
    assert spec["target_source"]["root_accepted"] is True
    assert spec["target_source"]["run"]==49042136468 and spec["target_source"]["job"]==150850823983
    assert spec["target_source"]["head"]=="621380271e4b2177dceab1d61e220ba083f1cfb1"
    assert spec["target_source"]["attempt"]==1
    assert spec["positive_records"]==45689 and spec["positive_bytes"]==18245859
    assert spec["positive_sha256"]=="1c37b299336e95ebe9857ee1e176559d1114cfb0f018131d65d5cf2341730561"
    assert len(spec["positive_pieces"])==len(set(spec["positive_pieces"]))==16
    archived=spec["archived_positive"]
    assert archived["source_path"]==spec["positive_pieces"][13]
    assert set(spec["positive_pieces"])-{archived["source_path"]}<=set(spec["files"])
    assert archived["member"]=="work/positive.jsonl"
    assert archived["pin"]=={"bytes":5760370,
        "sha256":"2a4e08fdc90ebae6366c8a3f9f74e4e61a0afefc484ffff37211d50ed6dcd3e0",
        "git_blob":"cb711186993a50b8244f5c5723f727aebd0a2570"}
    for name,pin in spec["files"].items():
        assert set(pin) in ({"bytes","sha256"},{"bytes","sha256","git_blob"})
        path=safe(name);assert meta(path)==part(pin),name
        if "git_blob" in pin:
            data=path.read_bytes()
            assert hashlib.sha1(b"blob "+str(len(data)).encode()+b"\0"+data).hexdigest()==pin["git_blob"],name
    for name in spec["absent_initializers"]:
        assert not (ROOT/name).exists(),name
    return spec

def inputs(spec):
    return dict(sorted({**{n:part(p) for n,p in spec["files"].items()},
                         str((HERE/"authority.json").relative_to(ROOT)):meta(HERE/"authority.json")}.items()))

def recheck(pins):
    for name,pin in pins.items():assert meta(safe(name))==pin,name

def output(path):
    path=Path(path);assert path.resolve()==path and path.is_relative_to(HERE/"runs")
    tail=path.relative_to(HERE/"runs").parts
    assert len(tail)==1 and tail[0].startswith("actions-")
    pieces=tail[0].split("-");assert len(pieces)==3 and all(p.isdigit() and int(p)>0 for p in pieces[1:])
    return path

def loaded(pins):
    result=[]
    for module in tuple(sys.modules.values()):
        raw=getattr(module,"__file__",None)
        if raw:
            path=Path(raw).resolve()
            if path.is_relative_to(ROOT) and path.suffix==".py":
                name=str(path.relative_to(ROOT));assert pins.get(name)==meta(path),("Unbound loaded module",name)
                result.append(name)
    return sorted(set(result))

def runtime(spec,*,native=False):
    assert all(name not in sys.modules for name in ("domains","common","marking_v2"))
    sys.dont_write_bytecode=True;sys.path.insert(0,str(MAIN))
    import common as r
    assert Path(r.__file__).resolve()==MAIN/"common.py" and Path(r.d.__file__).resolve()==MAIN/"domains.py"
    assert r.d.BASE==g.BASE and r.d.BEFORE==g.BEFORE and set(r.d.LINES)==set(g.LINES)
    pins=inputs(spec);assert all(pins.get(n)==v for n,v in r.inputs().items())
    engine=None
    if native:
        name="main60_quiet_h7_pilot_frozen_engine";assert name not in sys.modules
        specmod=importlib.util.spec_from_file_location(name,MAIN/"engine/engine.py")
        engine=importlib.util.module_from_spec(specmod);sys.modules[name]=engine;specmod.loader.exec_module(engine)
        assert engine.CASE==r.d.CASE and engine.v is r.v
    loaded(pins)
    return r,engine

class BudgetStop(Exception):pass
class RequestedStop(Exception):pass

@contextmanager
def protected():
    old=signal.pthread_sigmask(signal.SIG_BLOCK,{signal.SIGALRM,signal.SIGTERM,signal.SIGINT})
    try:yield
    finally:signal.pthread_sigmask(signal.SIG_SETMASK,old)

@contextmanager
def deadline(seconds):
    assert 0<seconds<=600 and signal.getitimer(signal.ITIMER_REAL)==(0.0,0.0)
    old=signal.getsignal(signal.SIGALRM)
    def stop(*_):raise BudgetStop()
    signal.signal(signal.SIGALRM,stop);signal.setitimer(signal.ITIMER_REAL,seconds)
    try:yield
    finally:signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,old)


def raw_meta(raw):
    return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}

def check_raw(raw,pin):
    assert raw_meta(raw)==part(pin)
    if "git_blob" in pin:
        h=hashlib.sha1();h.update(b"blob "+str(len(raw)).encode()+b"\0");h.update(raw)
        assert h.hexdigest()==pin["git_blob"]

def target_selection(spec):
    src=spec["target_source"]
    receipt=load(safe(src["receipt"]));report=load(safe(src["report"]))
    remaining=load(safe(src["remaining"]));seed=load(safe(src["seed"]))
    assert receipt["verification"]==meta(safe(src["report"]))
    assert report["format"]=="MAIN60-LITERAL4-FRESH-VERIFICATION-V1"
    assert report["measurement_complete"] is True and report["error"] is None
    assert report["runtime_restored"] is True and report["separate_fresh_process"] is True
    assert report["full_selector_and_retained_equality"] is True
    assert report["saved_selectors_used"] is False and report["native_game_queries"]==0
    assert report["inputs"]==receipt["proof_inputs"]
    assert report["result"]["files"]["remaining.json"]==meta(safe(src["remaining"]))
    assert report["seed"]==meta(safe(src["seed"]))
    assert seed["format"]=="MAIN60-LITERAL4-SEED-V1" and seed["candidate_only"] is True
    assert seed["complete_source"] is False and seed["original_records"]==45689
    assert seed["duplicate_originals"]==0 and seed["ordered_original_concatenation"] is True
    assert seed["positive_seed"]=={"bytes":spec["positive_bytes"],"sha256":spec["positive_sha256"]}
    assert seed["saved_selector_used"] is False and seed["old_worker_lease_reused"] is False
    assert seed["native_game_queries"]==0
    for key in ("covered","retained_originals","remaining_required","remaining_by_flag","new_candidate_positions"):
        assert report["result"][key]==receipt[key]==src["expected"][key]
    selected=g.selection(remaining,receipt)
    assert selected["selected_indices"]==spec["selected_indices"]
    return selected

def positive_path(spec,out,name):
    return out/"hints/xy001_positive.jsonl" if name==spec["archived_positive"]["source_path"] else safe(name)

def restore_hint(spec,out,r):
    """Restore one exact journal as data; execute no archived code or prior candidate validity."""
    archive=load(safe(spec["archived_positive"]["archive"]))
    assert archive["format"]=="MAIN60-XY-LOSSLESS-ARTIFACT-ARCHIVE-V1"
    selection=archive["selection"];chosen=selection["selected_export"]
    assert selection["source_run"]==49012155102 and selection["source_job"]==150753762903
    assert selection["source_attempt"]==1 and selection["parts"]==16
    assert selection["source_head"]=="516834451056c011452d2bcf6402ddc59f122d4f"
    assert chosen["gzip"]["bytes"]==4689483 and chosen["json"]["bytes"]==21285561
    assert archive["members"][spec["archived_positive"]["member"]]==spec["archived_positive"]["pin"]
    packed=bytearray();cursor=0
    for number,item in enumerate(archive["ranges"]):
        assert item["index"]==number and number<16
        assert part(item)==part(spec["files"][item["path"]])
        chunk=load(safe(item["path"]),1<<20)
        assert chunk["format"]==archive["range_format"] and chunk["encoding"]=="base64"
        assert chunk["artifact_provenance"] is True and chunk["original_stdout_reconstruction"] is False
        info=chunk["range"]
        assert info["format"]=="MAIN60-XY-EXACT-GZIP-PART-V1"
        assert info["index"]==number and info["parts"]==16 and info["begin"]==cursor
        assert info["full_gzip"]==chosen["gzip"] and info["full_json"]==chosen["json"]
        assert info["source_run"]==selection["source_run"] and info["source_job"]==selection["source_job"]
        assert info["source_head"]==selection["source_head"] and info["source_attempt"]==1
        assert info["artifact"]==selection["artifact"]
        assert info["selection_sha256"]==archive["selection_pin"]["sha256"]
        assert info["zip_member"]==chosen["zip_member"] and info["exact_artifact_bytes"] is True
        assert info["original_stdout_reconstruction"] is False
        data=base64.b64decode(chunk["content"],validate=True);check_raw(data,info["payload"])
        assert len(data)==info["end"]-info["begin"] and len(data)<=300000
        packed.extend(data);cursor=info["end"]
        assert len(packed)==cursor and cursor<=chosen["gzip"]["bytes"]
        assert r.runtime.current_rss()<=245760
    assert len(archive["ranges"])==16 and cursor==chosen["gzip"]["bytes"]
    check_raw(packed,chosen["gzip"])
    with gzip.GzipFile(fileobj=io.BytesIO(packed),mode="rb") as stream:
        raw=stream.read((32<<20)+1)
        assert len(raw)<=32<<20 and not stream.read(1)
    assert r.runtime.current_rss()<=245760
    check_raw(raw,chosen["json"]);del packed,chunk,data
    value=read(raw);assert r.runtime.current_rss()<=245760;del raw
    assert value["format"]=="MAIN60-XY-EXPORT-V1"
    assert value["candidate_only"] is True and value["complete_source"] is False
    member=value["files"][spec["archived_positive"]["member"]]
    assert member["encoding"]=="base64" and part(member)==part(spec["archived_positive"]["pin"])
    raw=base64.b64decode(member["content"],validate=True);check_raw(raw,spec["archived_positive"]["pin"])
    assert r.runtime.current_rss()<=245760
    del member,value
    path=positive_path(spec,out,spec["archived_positive"]["source_path"])
    assert not path.exists()
    with protected():exact(path,raw)
    del raw;memory=r.runtime.collect_and_check()
    record={"format":"MAIN60-QUIET-H7-PILOT-HINT-RESTORE-V1","candidate_only":True,
            "complete_source":False,"source_archive":meta(safe(spec["archived_positive"]["archive"])),
            "source_member":spec["archived_positive"]["member"],"restored_path":str(path.relative_to(ROOT)),
            "restored":meta(path),"historical_validity_adopted":False,"source_code_executed":False,
            "memory":memory}
    exact(out/"hint_restore.json",encoded(record))
    return record

def prepared_inputs(spec,out):
    pins=inputs(spec);restored=load(out/"hint_restore.json")
    path=positive_path(spec,out,spec["archived_positive"]["source_path"])
    assert restored["format"]=="MAIN60-QUIET-H7-PILOT-HINT-RESTORE-V1"
    assert restored["restored"]==meta(path)==part(spec["archived_positive"]["pin"])
    assert restored["restored_path"]==str(path.relative_to(ROOT))
    assert restored["source_archive"]==meta(safe(spec["archived_positive"]["archive"]))
    assert restored["source_member"]==spec["archived_positive"]["member"]
    assert restored["historical_validity_adopted"] is False and restored["source_code_executed"] is False
    pins[str(path.relative_to(ROOT))]=meta(path)
    pins[str((out/"hint_restore.json").relative_to(ROOT))]=meta(out/"hint_restore.json")
    recheck(pins)
    return dict(sorted(pins.items()))

def mask_pool(spec,out,r):
    """Extract masks only. Historical certificate labels grant no actual-board validity."""
    masks=set();seen=set();records=size=0;h=hashlib.sha256();pieces=[];smoke=None;frequencies={}
    try:
        for name in spec["positive_pieces"]:
            count=0;path=positive_path(spec,out,name)
            with path.open("rb") as f:
                for line in f:
                    assert line.endswith(b"\n") and len(line)<=65536
                    row=read(line)
                    assert row["candidate_only"] is True and row["public_checked"] is True
                    assert row["frame_sha256"]==FRAME and type(row["witness"]) is int
                    x=g.decode(row["witness"]);assert row["witness_x"]==sorted(x)
                    original=r.normalize(row["row"]);key=encoded(original)
                    assert original==row["row"] and key not in seen and not x&frozenset(original[0])
                    seen.add(key);masks.update(original[2]);records+=1;count+=1;size+=len(line);h.update(line)
                    assert g.BEFORE<=frozenset(original[0])
                    q,=frozenset(original[0])-g.BEFORE
                    frequencies[str(q)]=frequencies.get(str(q),0)+1
                    if smoke is None:smoke={"x":sorted(x),"o":original[0],"cert":original[1:]}
                    if records%128==0:r.runtime.collect_and_check()
            pieces.append({"source_path":name,"path":str(path.relative_to(ROOT)),"records":count,"pin":meta(path)})
        assert records==spec["positive_records"] and size==spec["positive_bytes"]
        assert h.hexdigest()==spec["positive_sha256"]
        assert len(seen)==records and masks and all(type(m) is int and 0<=m<1<<25 for m in masks)
        source_masks=len(masks)
        def transpose(mask):
            return sum(1<<(5*c+r) for r in range(5) for c in range(5) if mask&(1<<(5*r+c)))
        masks.update(transpose(mask) for mask in tuple(masks))
        assert all(transpose(transpose(mask))==mask for mask in masks)
        return sorted(masks),{"records":records,"distinct_rows":len(seen),"bytes":size,
               "ordered_journal_sha256":h.hexdigest(),"pieces":pieces,"source_masks":source_masks,
               "masks":len(masks),"transpose_hints_added":len(masks)-source_masks,
               "transpose_hints_only":True,"reply_frequencies":dict(sorted(frequencies.items())),
               "frequency_hints_only":True},smoke
    finally:seen.clear();gc.collect()
