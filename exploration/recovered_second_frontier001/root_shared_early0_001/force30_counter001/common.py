"""Exact local inputs and the pinned public pure-policy primitives."""
if not __debug__:raise RuntimeError("Assertions required")
import hashlib
import importlib
import importlib.util
import json
import os
from pathlib import Path
import sys
if __package__:
    from . import domains as d
else:
    import domains as d
HERE,ROOT,CASE=d.HERE,d.ROOT,d.CASE
PURE=ROOT/"exploration/recovered_second_frontier001/b30/root_early0/h7_preemptive/source_proof"
PURE_SHA256="eca28372a48fcf8ceb93246fe9073815d5a0cb133925bb2593310ef189a9ffe9"
OWN=("__init__.py","domains.py","common.py","collision.py","source.py","assemble.py","geometry_check.cpp","verify.py")
_METHODS=None

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def read(raw):
    def unique(pairs):
        out=dict(pairs);assert len(out)==len(pairs),"Duplicate JSON key";return out
    def bad(value):raise ValueError(value)
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)

def load(path,limit=8<<20):
    path=Path(path)
    assert path.is_file() and not path.is_symlink() and path.stat().st_size<=limit
    with path.open("rb") as stream:raw=stream.read(limit+1)
    assert len(raw)<=limit
    return read(raw)

def part(pin):
    return {k:pin[k] for k in ("bytes","sha256")}

def meta(path):
    path=Path(path);assert path.is_file() and not path.is_symlink()
    digest=hashlib.sha256();size=0
    with path.open("rb") as stream:
        for raw in iter(lambda:stream.read(1<<20),b""):digest.update(raw);size+=len(raw)
    return {"bytes":size,"sha256":digest.hexdigest()}

def safe(name):
    assert isinstance(name,str) and name and not Path(name).is_absolute()
    assert str(Path(name))==name and ".." not in Path(name).parts and "\\" not in name
    path=ROOT/name;assert path.resolve()==path and path.is_file() and not path.is_symlink()
    return path

def recheck(pins):
    for name,pin in pins.items():assert meta(safe(name))==part(pin),name

def merge(*maps):
    result={}
    for pins in maps:
        for name,pin in pins.items():
            value=part(pin)
            if name in result:assert result[name]==value,("Conflicting input",name)
            result[name]=value
    return dict(sorted(result.items()))

def exact(path,raw):
    path=Path(path);assert path.resolve()==path and path.is_relative_to(HERE) and not path.is_symlink()
    path.parent.mkdir(parents=True,exist_ok=True)
    if path.exists():assert path.read_bytes()==raw;return
    temporary=path.with_name(path.name+".next");assert not temporary.exists()
    with temporary.open("xb") as stream:
        assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
    os.replace(temporary,path)

def loaded_bound(pins):
    result=[]
    for module in tuple(sys.modules.values()):
        name=getattr(module,"__file__",None)
        if not name:continue
        path=Path(name).resolve()
        if path.suffix==".py" and path.is_relative_to(ROOT):
            relative=str(path.relative_to(ROOT))
            assert pins.get(relative)==meta(path),("Unbound loaded repository module",relative)
            result.append(relative)
    return sorted(set(result))

def authority(expected=None):
    path=HERE/"authority.json"
    if expected is not None:assert meta(path)["sha256"]==expected
    spec=load(path)
    assert spec["format"]=="FORCE30-H6-COUNTER-AUTHORITY-V1"
    assert spec["prefix"]==str(HERE.relative_to(ROOT)) and spec["frame"]==d.frame()
    assert spec["candidate_inputs_supply_no_validity"] is True
    assert spec["whole_H6_router_complete"] is False and spec["concrete_Lean_instance"] is False
    assert set(spec["code"])=={str((HERE/name).relative_to(ROOT)) for name in OWN}
    for name,pin in spec["code"].items():assert part(spec["files"][name])==part(pin)
    assert set(spec["candidate_inputs"])=={"endpoint32","endpoint34","collision"}
    for pin in spec["candidate_inputs"].values():assert part(spec["files"][pin["path"]])==part(pin)
    assert isinstance(spec["additional_collision_proposals"],list) and len(spec["additional_collision_proposals"])<=16
    for pin in spec["additional_collision_proposals"]:assert part(spec["files"][pin["path"]])==part(pin)
    for pin in spec["census"].values():assert part(spec["files"][pin["path"]])==part(pin)
    for name,pin in spec["runtime_inputs"].items():assert part(spec["files"][name])==part(pin)
    assert meta(PURE/"source.py")["sha256"]==PURE_SHA256
    assert part(spec["runtime_inputs"][str((PURE/"source.py").relative_to(ROOT))])==meta(PURE/"source.py")
    recheck(spec["files"])
    for name in spec["absent_initializers"]:
        path=ROOT/name;assert path.resolve()==path and not path.exists()
    return spec

def initial_inputs(spec):
    pins=merge(spec["files"])
    pins[str((HERE/"authority.json").relative_to(ROOT))]=meta(HERE/"authority.json")
    return dict(sorted(pins.items()))

def public(spec,pins):
    global _METHODS
    name="_force30_pinned_pure_primitives_v1"
    if name not in sys.modules:
        initializer=PURE/"__init__.py"
        assert meta(initializer)==part(spec["runtime_inputs"][str(initializer.relative_to(ROOT))])
        module_spec=importlib.util.spec_from_file_location(name,initializer,submodule_search_locations=[str(PURE)])
        module=importlib.util.module_from_spec(module_spec);sys.modules[name]=module
        module_spec.loader.exec_module(module)
    else:assert Path(sys.modules[name].__file__).resolve()==PURE/"__init__.py"
    api=importlib.import_module(name+".source")
    assert Path(api.__file__).resolve()==PURE/"source.py"
    assert meta(PURE/"source.py")["sha256"]==PURE_SHA256
    assert set(api.d.LINES)==set(d.LINES)==set(map(frozenset,api.v.LINES))
    assert api.BOARD==d.BOARD and api.ROOT==ROOT and api.CASE==CASE
    assert Path(api.runtime.__file__).resolve()==CASE/"last4_early104_guards/runtime.py"
    assert Path(api.v.__file__).resolve()==CASE/"three_round/verify.py"
    assert Path(api.response.__file__).resolve()==CASE/"delayed_counter/response.py"
    methods=(api.pure_policy,api.pure_step,api.flat)
    if _METHODS is None:_METHODS=methods
    assert methods==_METHODS
    for method in methods:assert Path(method.__code__.co_filename).resolve()==PURE/"source.py"
    loaded_bound(pins)
    return api

def check_census(spec):
    value=d.census()
    parent=load(safe(spec["census"]["parent"]["path"]))
    peer=load(safe(spec["census"]["independent"]["path"]))
    assert parent["format"]=="FORCE30-H6-TWO-ENDPOINT-REDUCTION-AUDIT-V1"
    assert peer["format"]=="FORCE30-H6-COUNTER-INDEPENDENT-AUDIT-V1"
    assert parent["base_x5"]==peer["base_x"]==sorted(d.BASE)
    assert parent["before_o6"]==peer["after_o6"]==sorted(d.AFTER)
    assert peer["before_o5"]==sorted(d.BEFORE)
    assert peer["root_bounds"]==value["root_bounds"]
    assert peer["endpoint_tasks"]==value["endpoint_tasks"] and peer["collision"]==value["collision"]
    expected=[{"designated_reply":row["reply_o"],"name":d.endpoint_key(row["v"],row["endpoint_x"]),
        "o":row["o7"],"root_variable":row["v"],"x":row["x7"]} for row in value["endpoint_tasks"]]
    assert parent["targets"]==expected
    assert parent["H6_roots"]==114 and parent["endpoint_targets"]==224
    assert parent["legal_X7_interfaces"]==12882 and parent["delayed_counter_states"]==12432
    assert parent["delayed_source_steps"]==12432 and parent["delayed_O8_wins"]==1367520
    assert peer["counts"]=={"H6":114,"regular":112,"exceptional":2,"X7":12882,
        "immediate_endpoint":224,"delayed":12432,"O8_wins":1367520,"delayed_book_steps":12432,
        "exceptional_endpoint":224,"collision":2}
    assert parent["H6_live_max"]==peer["H6_live_max"]==2 and peer["two_future_X_max"]==4
    return value

def normalized_row(raw,api):
    assert isinstance(raw,list) and len(raw)==3
    oo,axis,masks=raw;o=d.cells(oo)
    assert oo==sorted(o) and len(o)==7 and d.AFTER<o and not o&d.BASE
    api.flat([axis,masks])
    return [list(oo),axis,list(masks)]

def load_source(spec,root,api):
    data=load(root/"source.json")
    assert data["format"]=="FORCE30-H6-COUNTER-CANDIDATE-V1"
    assert data["candidate_only"] is True and data["complete_controller"] is False
    assert data["frame"]==d.frame() and data["proof_inputs"]==initial_inputs(spec)
    rows=[normalized_row(row,api) for row in data["supports"]]
    assert rows==data["supports"] and len(rows)==len({encoded(row) for row in rows})
    assert data["collision"]=={"kind":"pure","target":"collision"}
    targets=data["targets"];assert set(targets)==set(d.TARGETS)
    used=set()
    for key,target in targets.items():
        expected=d.TARGETS[key]
        assert set(target)=={"x","before","reply","o","token"}
        assert target["x"]==expected["x"] and target["before"]==expected["before"]
        token=target["token"];assert type(token) is int and 1<=token<=len(rows)
        oo,axis,masks=rows[token-1];o=d.cells(oo);x=d.cells(target["x"])
        q=target["reply"];assert type(q) is int and q in d.BOARD-x-d.AFTER
        assert target["o"]==oo==sorted(d.AFTER|{q}) and not x&o and not d.won(x)
        if key!="collision":assert q==expected["reply"]
        used.add(token)
    assert used==set(range(1,len(rows)+1))
    return data

def rss():
    size=int(Path("/proc/self/statm").read_text().split()[1])*os.sysconf("SC_PAGE_SIZE")//1024
    assert size<=245760,("Force30 RSS cap",size)
    return size
