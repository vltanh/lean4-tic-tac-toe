"""Exact source restoration and structural composition; no certificate validity is adopted."""
if not __debug__:raise RuntimeError("Assertions required")
from contextlib import contextmanager
import copy
import hashlib
import json
import os
from pathlib import Path
import signal
import sys
import geometry as g

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE=ROOT/"ordinary-5x5x5"
EXPECTED={"parents":2963,"batches":24,"bindings":328893,"old_known_bindings":328763,
          "repair_parents":96,"replaced_unknown_aliases":130,"actual_repair_boards":74,
          "remaining":0,"max_remaining":1,"all_H8_quiet":True}
LIMITS={"rss_kib":245760,"restore_seconds":600,"compose_seconds":600,
        "cold_seconds_per_batch":1800,"aggregate_seconds":600,"overall_seconds":6000,
        "native_queries":0}

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def read(raw):
    def unique(pairs):
        result=dict(pairs);assert len(result)==len(pairs),"Duplicate JSON key"
        return result
    def bad(value):raise ValueError(value)
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)

def load(path,limit=32<<20):
    path=Path(path);assert path.is_file() and not path.is_symlink() and path.stat().st_size<=limit
    return read(path.read_bytes())

def meta(path):
    path=Path(path);assert path.is_file() and not path.is_symlink()
    digest=hashlib.sha256();size=0
    with path.open("rb") as stream:
        for raw in iter(lambda:stream.read(1<<20),b""):
            digest.update(raw);size+=len(raw)
    return {"bytes":size,"sha256":digest.hexdigest()}

def part(pin):
    return {k:pin[k] for k in ("bytes","sha256")}

def safe(name):
    assert isinstance(name,str) and name and not Path(name).is_absolute()
    assert str(Path(name))==name and ".." not in Path(name).parts
    path=ROOT/name
    assert path.resolve()==path and path.is_file() and not path.is_symlink(),name
    return path

def recheck(pins):
    for name,pin in pins.items():assert meta(safe(name))==part(pin),name

def exact(path,raw):
    path=Path(path);assert path.resolve().is_relative_to(HERE/"runs") and not path.is_symlink()
    path.parent.mkdir(parents=True,exist_ok=True)
    if path.exists():assert path.read_bytes()==raw;return
    temp=path.with_name(path.name+".pending");assert not temp.exists()
    with temp.open("xb") as stream:
        assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
    os.replace(temp,path)

def rss():
    value=int(Path("/proc/self/statm").read_text().split()[1])*os.sysconf("SC_PAGE_SIZE")//1024
    assert value<=245760,("Composition RSS cap",value)
    return value

class RequestedStop(BaseException):pass

@contextmanager
def deadline(seconds):
    assert 0<seconds<=6000 and signal.getitimer(signal.ITIMER_REAL)==(0.0,0.0)
    old=signal.getsignal(signal.SIGALRM)
    def stop(*_):raise TimeoutError("Bounded forcing composition phase")
    signal.signal(signal.SIGALRM,stop);signal.setitimer(signal.ITIMER_REAL,seconds)
    try:yield
    finally:signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,old)

@contextmanager
def protected():
    old={sig:signal.signal(sig,signal.SIG_IGN) for sig in (signal.SIGTERM,signal.SIGINT)}
    try:yield
    finally:
        for sig,handler in old.items():signal.signal(sig,handler)

def loaded_bound(pins):
    names=[]
    for module in tuple(sys.modules.values()):
        raw=getattr(module,"__file__",None)
        if raw:
            path=Path(raw).resolve()
            if path.is_relative_to(ROOT) and path.suffix==".py":
                name=str(path.relative_to(ROOT));assert pins.get(name)==meta(path),("Unbound Python",name)
                names.append(name)
    return sorted(set(names))

def authenticate(expected):
    raw=(HERE/"authority.json").read_bytes()
    assert hashlib.sha256(raw).hexdigest()==expected
    spec=read(raw)
    assert spec["format"]=="MAIN60-FORCING-COMPOSITION-AUTHORITY-V1"
    assert spec["prefix"]==str(HERE.relative_to(ROOT))
    assert spec["validation_only"] is True and spec["whole_main60_complete"] is False
    assert spec["expected"]==EXPECTED and spec["limits"]==LIMITS
    assert spec["base_x"]==sorted(g.BASE) and spec["before_o6"]==sorted(g.BEFORE)
    assert spec["prior_receipts_supply_no_terminal_validity"] is True
    assert spec["no_Finder_or_saved_selectors"] is True
    recheck(spec["files"])
    for name in spec["absent_initializers"]:
        path=ROOT/name;assert path.resolve()==path and not path.exists()
    assert len(spec["public_files"])==17 and all(n in spec["files"] for n in spec["public_files"])
    source=load(safe(spec["source_map"]));plan=load(safe(spec["plan"]))
    assert source["format"]=="MAIN60-FORCING-COMPOSITION-SOURCE-MAP-V1" and source["expected"]==EXPECTED
    assert source["source_run"]==49033182951 and source["source_attempt"]==1
    assert source["source_head"]=="65c3b3f51ff6d101e1ced6532d15b6993b129ddb"
    assert len(source["batches"])==24 and [b["batch"] for b in source["batches"]]==list(range(24))
    assert meta(safe(spec["plan"]))==part(source["plan"])
    assert plan["remaining_four_parents"]==2963 and plan["H8_bindings"]==328893
    assert plan["base_x"]==sorted(g.BASE) and plan["before_o6"]==sorted(g.BEFORE)
    tasks=plan["targets"];indices=[t["index"] for t in tasks]
    assert len(indices)==2963 and indices==sorted(set(indices))
    actual={t["index"]:t for t in g.four_tasks()}
    for task in tasks:
        i=task["index"];assert type(i) is int and g.cells(task["x7"])==g.decode(i)
        assert actual[i]==task
    assert len(plan["batches"])==24
    for batch in range(24):
        record=source["batches"][batch];p=plan["batches"][batch]
        assert record["indices"]==p["indices"]==indices[128*batch:128*(batch+1)]
        assert record["count"]==p["count"]==len(record["indices"])==(19 if batch==23 else 128)
        transport=load(safe(record["observer_transport"]["path"]))
        assert meta(safe(record["observer_transport"]["path"]))==part(record["observer_transport"])
        assert transport["batch"]==batch and transport["source_job"]==record["job"]
        assert transport["source_output"]==record["source_output"]
        assert transport["members"]==record["members"]
        assert transport["header"]["gzip"]==record["gzip"] and transport["header"]["json"]==record["json"]
    receipt=load(safe(spec["repair"]["receipt"]))
    assert receipt["format"]=="MAIN60-ALL-RESIDUAL-H8-COLD-SUBSET-V1"
    assert receipt["complete_exact_subset"] is True and receipt["complete_indices"]==source["repair"]["indices"]
    assert receipt["unknown_indices"]==[] and receipt["unknown_H8_bindings"]==0
    assert receipt["root_count"]==96 and receipt["actual_terminal_occurrences"]==10656
    assert receipt["original_known_bindings_retained"]==10526
    assert receipt["new_actual_H8_boards"]==74 and receipt["new_H8_bindings"]==130
    assert receipt["max_reply_remaining"]==1 and receipt["whole_main60_complete"] is False
    assert len(receipt["proof_inputs"])==95
    for name,pin in receipt["proof_inputs"].items():
        assert name in spec["files"] and part(spec["files"][name])==pin
    recheck(receipt["proof_inputs"])
    for name in ("seed.json","candidate.json","verified.json","targets.json"):
        path=source["repair"]["output"]+"/"+name
        assert meta(safe(path))==part(source["repair"]["members"][name])
    return spec

def inputs(spec):
    result={name:part(pin) for name,pin in spec["files"].items()}
    result[str((HERE/"authority.json").relative_to(ROOT))]=meta(HERE/"authority.json")
    assert len(result)==spec["expected_static_inputs"]
    return dict(sorted(result.items()))

def flat(raw):
    return (isinstance(raw,list) and len(raw)==2 and type(raw[0]) is int and raw[0] in range(3)
            and isinstance(raw[1],list) and len(raw[1])==5
            and all(type(mask) is int and 0<=mask<1<<25 for mask in raw[1]))

def batch_path(out,batch,name):
    assert type(batch) is int and 0<=batch<24
    return out/"batches"/("batch-"+str(batch).zfill(2))/name

def source_pair(spec,out,batch):
    source=load(safe(spec["source_map"]));record=source["batches"][batch]
    folder=out/"source"/("batch-"+str(batch).zfill(2))
    for local,old in (("candidate.json","materialized/candidate.json"),("targets.json","targets.json")):
        assert meta(folder/local)==record["members"][old]
    prior=load(folder/"candidate.json");target_file=load(folder/"targets.json")
    plan=load(safe(spec["plan"]));tasks=plan["targets"][128*batch:128*(batch+1)]
    ids=[t["index"] for t in tasks]
    assert target_file["format"]=="MAIN60-FORCING-FANOUT-TARGETS-V1"
    assert target_file["batch"]==batch and target_file["all_batch_count"]==24
    assert target_file["targets"]==tasks and prior["target_indices"]==ids
    assert prior["format"]=="MAIN60-FORCING-FANOUT-CANDIDATES-V1"
    assert prior["candidate_only"] is True and prior["complete_source"] is False
    assert prior["base_x"]==sorted(g.BASE) and prior["before_o6"]==sorted(g.BEFORE)
    assert set(prior["entries"])==set(map(str,ids))
    return tasks,prior

def shape(entry,task,allow_unknown):
    assert isinstance(entry,dict) and set(entry)=={"reply","node"}
    x=g.cells(task["x7"]);q=entry["reply"];o=g.BEFORE|{q}
    assert type(q) is int and q==task["reply"] and q in g.BOARD-x-g.BEFORE
    assert g.index_of(x)==task["index"] and g.holes(x,g.BEFORE)=={q}
    node=entry["node"];assert isinstance(node,dict) and set(node)=={"x","o","book","unknown"}
    assert node["x"]==sorted(x) and node["o"]==sorted(o)
    assert g.cells(node["x"])==x and g.cells(node["o"])==o
    legal=g.BOARD-x-o;assert len(legal)==111
    assert isinstance(node["book"],dict) and isinstance(node["unknown"],list)
    unknown=node["unknown"];assert unknown==sorted(set(unknown))
    assert all(type(p) is int and p in legal for p in unknown)
    if not allow_unknown:assert unknown==[]
    assert set(node["book"])|set(map(str,unknown))==set(map(str,legal))
    assert not set(node["book"])&set(map(str,unknown))
    for xp in sorted(legal):
        xx=x|{xp};assert g.classify(xx,o)[0]=="quiet"
        value=node["book"].get(str(xp))
        if value is None:assert xp in unknown;continue
        assert isinstance(value,list) and len(value)==2
        reply,cert=value;assert type(reply) is int and reply in g.BOARD-xx-o
        assert flat(cert)
    return len(node["book"]),list(unknown)

def project_batch(spec,out,batch):
    tasks,prior=source_pair(spec,out,batch)
    old_repair=load(safe(spec["repair"]["seed"]))
    repaired=load(safe(spec["repair"]["candidate"]))
    source=load(safe(spec["source_map"]));repair_indices=source["repair"]["indices"]
    assert old_repair["format"]==repaired["format"]=="MAIN60-ALL-RESIDUAL-H8-CANDIDATES-V1"
    assert old_repair["complete_candidate"] is False and repaired["complete_candidate"] is True
    assert old_repair["target_indices"]==repaired["target_indices"]==repair_indices
    assert set(old_repair["entries"])==set(repaired["entries"])==set(map(str,repair_indices))
    entries={};known=0;aliases=[];partial=[]
    for task in tasks:
        i=task["index"];old=prior["entries"][str(i)]
        count,missing=shape(old,task,True);known+=count
        if missing:
            assert i in repair_indices
            assert old_repair["source_batch_by_index"][str(i)]==batch
            assert old_repair["entries"][str(i)]==old
            new=repaired["entries"][str(i)]
            assert new["reply"]==old["reply"] and new["node"]["x"]==old["node"]["x"] and new["node"]["o"]==old["node"]["o"]
            for xp,value in old["node"]["book"].items():assert new["node"]["book"][xp]==value
            assert set(new["node"]["book"])==set(old["node"]["book"])|set(map(str,missing))
            shape(new,task,False)
            for xp in missing:
                x=g.cells(task["x7"])|{xp};o=g.BEFORE|{task["reply"]}
                aliases.append({"batch":batch,"index":i,"arrival":xp,"key":g.group_key(x,o),
                                "reply":new["node"]["book"][str(xp)][0],
                                "certificate":new["node"]["book"][str(xp)][1]})
            entries[str(i)]=copy.deepcopy(new);partial.append(i)
        else:
            assert i not in repair_indices
            entries[str(i)]=copy.deepcopy(old)
    result={"format":"MAIN60-FORCING-COMPOSED-CANDIDATES-V1","candidate_only":True,
            "complete_source":False,"complete_candidate":True,"batch":batch,
            "base_x":sorted(g.BASE),"before_o6":sorted(g.BEFORE),
            "target_indices":[t["index"] for t in tasks],"entries":entries}
    assert known+len(aliases)==111*len(tasks)
    return result,{"batch":batch,"parents":len(tasks),"old_known_bindings":known,
                  "grafted_bindings":len(aliases),"repaired_parent_indices":partial,"aliases":aliases}

def prepared_inputs(spec,out,batch=None):
    pins=inputs(spec);boot=load(out/"bootstrap.json")
    assert boot["format"]=="MAIN60-FORCING-COMPOSITION-BOOTSTRAP-V1"
    assert boot["static_inputs"]==pins and boot["certificate_validity_adopted"] is False
    source=load(safe(spec["source_map"]));expected={}
    for record in source["batches"]:
        folder="source/batch-"+str(record["batch"]).zfill(2)
        for local,old in (("candidate.json","materialized/candidate.json"),("targets.json","targets.json")):
            expected[folder+"/"+local]=record["members"][old]
    assert boot["source_files"]==expected and len(expected)==48
    pins[str((out/"bootstrap.json").relative_to(ROOT))]=meta(out/"bootstrap.json")
    if batch is not None:
        record=source["batches"][batch]
        for local,old in (("candidate.json","materialized/candidate.json"),("targets.json","targets.json")):
            path=out/"source"/("batch-"+str(batch).zfill(2))/local
            assert meta(path)==record["members"][old]
            pins[str(path.relative_to(ROOT))]=meta(path)
        composition=load(out/"composition.json")
        assert composition["format"]=="MAIN60-FORCING-COMPOSITION-PREPARED-V1"
        assert composition["complete_candidate"] is True and composition["whole_main60_complete"] is False
        path=batch_path(out,batch,"source.json")
        assert composition["batches"][batch]["source"]==meta(path)
        pins[str(path.relative_to(ROOT))]=meta(path)
        pins[str((out/"composition.json").relative_to(ROOT))]=meta(out/"composition.json")
    return dict(sorted(pins.items()))
