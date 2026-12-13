"""Bounded actual quiet-H7 batches with a shared immutable proposal mask table."""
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
        "profiles":3,"queries_per_profile":512,"queries_per_root_per_profile":8,
        "maximum_native_queries":1536,"cold_seconds":600,"maximum_targets":64}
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
    assert spec["format"]=="MAIN60-QUIET-H7-FANOUT-AUTHORITY-V1" and spec["bound"] is True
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
    pilot=spec["pilot_source"]
    assert pilot["root_accepted"] is True and pilot["run"]==49045232115 and pilot["job"]==150860893863
    assert pilot["head"]=="c942238433d71260242794ecb906a8898216c654" and pilot["attempt"]==1
    assert spec["remaining_actual_quiet"]==3918 and spec["batch_count"]==62
    assert spec["maximum_parallel_jobs"]==12
    assert len(pilot["proof_inputs"])==30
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

def output(path,batch):
    path=Path(path);assert path.resolve()==path and path.is_relative_to(HERE/"runs")
    tail=path.relative_to(HERE/"runs").parts
    assert len(tail)==1 and tail[0].startswith("actions-")
    pieces=tail[0].split("-")
    assert len(pieces)==5 and pieces[0]=="actions" and pieces[3]=="batch"
    assert all(p.isdigit() and int(p)>0 for p in pieces[1:3])
    assert type(batch) is int and 0<=batch<g.BATCH_COUNT and pieces[4]==str(batch)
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
        name="main60_quiet_h7_fanout_frozen_engine";assert name not in sys.modules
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
    pilot=prior_pilot(spec)
    selected=g.selection(remaining,receipt,pilot,spec["active_batch"])
    assert selected["selected_indices"]==spec["selected_indices"]
    return selected

def prior_pilot(spec):
    src=spec["pilot_source"]
    receipt=load(safe(src["receipt"]));candidate=load(safe(src["candidate"]))
    assert receipt["format"]=="MAIN60-QUIET-H7-PILOT-COLD-SUBSET-V1"
    assert receipt["proof_inputs"]==src["proof_inputs"] and len(receipt["proof_inputs"])==30
    assert all(inputs(spec).get(n)==p for n,p in receipt["proof_inputs"].items())
    recheck(receipt["proof_inputs"])
    assert receipt["complete_exact_subset"] is True and receipt["all_target_roots_complete"] is True
    assert receipt["complete_indices"]==list(g.PILOT_INDICES) and receipt["unknown_indices"]==[]
    assert receipt["target_count"]==receipt["root_count"]==16
    assert receipt["terminal_signature_sha256"]=="ff1b9c1132c69f1b3539006b766fa5564cc3d5542ca5edf375fa2f3ec67c4ecf"
    assert candidate["format"]=="MAIN60-QUIET-H7-PILOT-CANDIDATE-V1"
    assert candidate["candidate_only"] is True and candidate["complete_source"] is False
    assert candidate["target_indices"]==list(g.PILOT_INDICES) and candidate["unknown_indices"]==[]
    assert candidate["complete_candidate"] is True
    assert set(candidate["entries"])=={str(i) for i in g.PILOT_INDICES}
    return receipt

def shared_hint(spec):
    """Reuse exact accepted mask bytes as proposal data; no source defense is imported."""
    src=spec["pilot_source"];path=safe(src["mask_hints"])
    hint=load(path);pre=load(safe(src["preflight"]))
    assert hint["format"]=="MAIN60-QUIET-H7-PILOT-MASK-HINTS-V1"
    assert hint["candidate_only"] is True and hint["complete_source"] is False
    assert hint["validity_adopted"] is False and hint["coverage_reconstructed"] is False and hint["native_queries"]==0
    assert pre["format"]=="MAIN60-QUIET-H7-PILOT-PREFLIGHT-V1"
    assert pre["complete_preflight"] is True and pre["runtime_restored"] is True
    assert pre["mask_hints"]==meta(path) and pre["inputs"]==hint["inputs"]
    masks=hint["masks"];origin=hint["source"]
    assert masks==sorted(set(masks)) and len(masks)==13042
    assert all(type(m) is int and 0<=m<1<<25 for m in masks)
    assert origin["records"]==origin["distinct_rows"]==45689
    assert origin["bytes"]==18245859 and origin["ordered_journal_sha256"]==spec["positive_sha256"]
    assert origin["source_masks"]==6777 and origin["masks"]==13042 and origin["transpose_hints_added"]==6265
    assert origin["transpose_hints_only"] is True and origin["frequency_hints_only"] is True
    assert sum(origin["reply_frequencies"].values())==45689
    assert [p["source_path"] for p in origin["pieces"]]==spec["positive_pieces"]
    return hint

def restore_hint(spec,out,r):
    """Record shared hint provenance without repeating archive extraction or pool replay."""
    hint=shared_hint(spec)
    record={"format":"MAIN60-QUIET-H7-FANOUT-HINT-SOURCE-V1","candidate_only":True,
            "complete_source":False,"batch":spec["active_batch"],
            "source_mask_hints":meta(safe(spec["pilot_source"]["mask_hints"])),
            "source_preflight":meta(safe(spec["pilot_source"]["preflight"])),
            "original_records":hint["source"]["records"],"proposal_masks":len(hint["masks"]),
            "shared_immutable_hints":True,"historical_validity_adopted":False,
            "source_code_executed":False,"coverage_reconstructed":False,
            "memory":r.runtime.collect_and_check()}
    exact(out/"hint_source.json",encoded(record))
    return record

def prepared_inputs(spec,out):
    pins=inputs(spec);record=load(out/"hint_source.json")
    assert record["format"]=="MAIN60-QUIET-H7-FANOUT-HINT-SOURCE-V1"
    assert record["batch"]==spec["active_batch"] and record["shared_immutable_hints"] is True
    assert record["source_mask_hints"]==meta(safe(spec["pilot_source"]["mask_hints"]))
    assert record["source_preflight"]==meta(safe(spec["pilot_source"]["preflight"]))
    assert record["historical_validity_adopted"] is False and record["source_code_executed"] is False
    assert record["coverage_reconstructed"] is False
    pins[str((out/"hint_source.json").relative_to(ROOT))]=meta(out/"hint_source.json")
    recheck(pins)
    return dict(sorted(pins.items()))

def mask_pool(spec,out,r):
    """Use shared masks and reply-frequency hints; smoke-check an explicit old actual board."""
    hint=shared_hint(spec);prior_pilot(spec)
    candidate=load(safe(spec["pilot_source"]["candidate"]))
    index=g.PILOT_INDICES[0];entry=candidate["entries"][str(index)]
    assert set(entry)=={"reply","policy"} and g.flat(entry["policy"])
    x=g.decode(index);q=entry["reply"]
    assert type(q) is int and q in g.safe_replies(x,g.BEFORE)
    smoke={"x":sorted(x),"o":sorted(g.BEFORE|{q}),"cert":entry["policy"]}
    assert r.runtime.current_rss()<=245760
    return list(hint["masks"]),dict(hint["source"]),smoke
