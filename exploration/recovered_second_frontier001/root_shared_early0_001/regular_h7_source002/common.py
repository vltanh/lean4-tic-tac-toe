"""Pinned inputs and indexed data for literal regular-H7 finite books."""
if not __debug__:raise RuntimeError("Assertions required")
import base64
from bisect import bisect_right
import hashlib
from math import comb
import importlib
import importlib.util
import json
import os
from pathlib import Path
import sys
sys.dont_write_bytecode=True
if __package__:
    from . import domains as d
    from . import policy as p
else:
    import domains as d
    import policy as p
HERE,ROOT,CASE=d.HERE,d.ROOT,d.CASE
PURE=ROOT/"exploration/recovered_second_frontier001/b30/root_early0/h7_preemptive/source_proof"
PURE_SHA256="eca28372a48fcf8ceb93246fe9073815d5a0cb133925bb2593310ef189a9ffe9"
OWN=("__init__.py","domains.py","common.py","policy.py","source.py",
     "assemble.py","source_check.cpp","verify.py","driver.py","delivery.py")
DATA=("source.json","finite.index.json","finite.policies.jsonl","source.txt")
RESULTS=("native.json",)+tuple("public-"+str(i)+".json" for i in d.INDICES)+("runtime.json",)
MAX_POLICY_BYTES=1<<20
MAX_POLICIES_BYTES=8<<20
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

def residual_boundary(spec):
    pin=spec["residual_input"]
    assert pin["path"]==str((HERE/"residual141.json").relative_to(ROOT))
    assert pin["git_blob"]=="534cb5c84491fab91f176bb1ab8e18446362d28c"
    assert part(spec["files"][pin["path"]])==part(pin)
    exclusion=spec["accepted001_exclusion"]
    assert exclusion=={"accepted_source_git_blob":"8f1920c73b25facc3cc9ba31631e4808069a5f81",
        "H7":[123213,124583,124905,125507,219932],
        "H8":[115177,116507,116821,117409,208089],"source_validity_inherited":False}
    exclusion2=spec["accepted002_exclusion"]
    assert exclusion2=={"accepted_source_git_blob":"f0036d222462a575467b2fbc37b5a2c6ccdcf13b",
        "H7":[121692,121998,122168,122828,122987,123272,124277,124662,124988,138156],
        "H8":[113771,114016,114176,114806,114959,115234,116209,116584,116902,129513],"source_validity_inherited":False}
    exclusion3=spec["accepted_regular001_exclusion"]
    assert exclusion3=={"accepted_source_git_blob":"207774e67401cb2236bafe62881b9fb57cc9b794",
        "H7":[2251,142514],"H8":[2251,133686],"source_validity_inherited":False}
    value=load(safe(pin["path"]))
    assert value["format"]=="PRIMARY-H7-RESIDUAL141-V1"
    assert (value["target_count"],value["regular_query_count"],value["hard_pair_count"],
        value["accepted_primary_positions"],value["full_primary_positions"])==(141,68,73,60254,60395)
    assert value["accepted_positions_are_external_premises"] is True
    assert value["accepted_sources_revalidated_here"] is False
    assert [p["git_blob"] for p in value["accepted_sources"][-3:]]==[
        exclusion["accepted_source_git_blob"],exclusion2["accepted_source_git_blob"],exclusion3["accepted_source_git_blob"]]
    assert value["hard_pair"]==[20,100]
    frame=value["frame"];base=frozenset((0,1,34,60,120));before=d.BEFORE|{32}
    variables=tuple(sorted(d.BOARD-base-before))
    assert frame=={"name":"alternate30_counter32_h8","base_x":sorted(base),
        "before_o":sorted(before),"degree":3,"variables":list(variables),"raw":234136}
    mask=value["target_mask"]
    assert mask["encoding"]=="LSB0-COLEX-BITSET-V1" and mask["universe"]==234136
    raw=base64.b64decode(mask["base64"],validate=True)
    assert len(raw)==mask["bytes"]==29267
    assert hashlib.sha256(raw).hexdigest()==mask["sha256"]=="91bfd9f03c760f25e43b57b3ea387c44db6828b6c4907e0a6097bd59eaf09da3"
    indices=[8*j+k for j,byte in enumerate(raw) if byte for k in range(8) if byte&(1<<k)]
    assert len(indices)==141
    hard=0
    for index in indices:
        k=bisect_right(tuple(comb(v,3) for v in range(115)),index)-1
        left=index-comb(k,3)
        j=bisect_right(tuple(comb(v,2) for v in range(115)),left)-1
        i=left-comb(j,2);assert 0<=i<j<k<len(variables)
        if {20,100}<={variables[i],variables[j],variables[k]}:hard+=1
    assert hard==73 and len(indices)-hard==68
    for excluded in (exclusion,exclusion2,exclusion3):
        assert not set(excluded["H7"])&set(d.INDICES)
        assert not set(excluded["H8"])&set(indices)
    rank={p:i for i,p in enumerate(variables)}
    for index,expected in zip(d.INDICES,d.H8_INDICES,strict=True):
        x=d.decode(index)|{34};i,j,k=sorted(rank[p] for p in x-base)
        h8=i+comb(j,2)+comb(k,3)
        assert h8==expected and h8 in indices
        assert h8 not in exclusion["H8"] and h8 not in exclusion2["H8"] and h8 not in exclusion3["H8"]
        assert tuple(sorted(d.decode(index)-d.BASE))==d.ROOT_TRIPLES[index]
        assert not {20,100}<=set(d.ROOT_TRIPLES[index])
    return value

def authority(expected=None):
    path=HERE/"authority.json"
    if expected is not None:assert meta(path)["sha256"]==expected
    spec=load(path)
    assert spec["format"]=="REGULAR-H7-FINITE-AUTHORITY-V1"
    assert spec["prefix"]==str(HERE.relative_to(ROOT)) and spec["scope"]==d.scope()
    assert spec["statistics"]==d.statistics()
    assert spec["candidate_inputs_supply_no_validity"] is True
    assert spec["complete_broad_H7_source"] is False and spec["concrete_Lean_instance"] is False
    assert set(spec["code"])=={str((HERE/name).relative_to(ROOT)) for name in OWN}
    for name,pin in spec["code"].items():assert part(spec["files"][name])==part(pin)
    for key in ("candidate_input","origins_input"):
        pin=spec[key];assert part(spec["files"][pin["path"]])==part(pin)
    assert set(spec["book_inputs"])==set(d.BOOK_KEYS)
    for pin in spec["book_inputs"].values():
        assert part(spec["files"][pin["path"]])==part(pin)
    for name,pin in spec["runtime_inputs"].items():assert part(spec["files"][name])==part(pin)
    assert spec["native_inputs"]=={}
    assert meta(PURE/"source.py")["sha256"]==PURE_SHA256
    assert part(spec["runtime_inputs"][str((PURE/"source.py").relative_to(ROOT))])==meta(PURE/"source.py")
    recheck(spec["files"])
    residual_boundary(spec)
    for name in spec["absent_initializers"]:
        path=ROOT/name;assert path.resolve()==path and not path.exists()
    return spec

def initial_inputs(spec):
    pins=merge(spec["files"])
    pins[str((HERE/"authority.json").relative_to(ROOT))]=meta(HERE/"authority.json")
    return dict(sorted(pins.items()))

def public(spec,pins):
    global _METHODS
    name="_regular_h7_pinned_pure_primitives_v1"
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

def data_inputs(root):
    return {str((root/name).relative_to(ROOT)):meta(root/name) for name in DATA}

def receipt_inputs(spec,root):
    return merge(initial_inputs(spec),data_inputs(root),
        {str((root/name).relative_to(ROOT)):meta(root/name) for name in RESULTS})

def data(spec,root):
    description=load(root/"source.json")
    assert set(description)=={"format","candidate_only","complete_source","scope","proof_inputs","statistics","origins_input","book_inputs"}
    assert description["format"]=="REGULAR-H7-FINITE-DATA-V1"
    assert description["candidate_only"] is True and description["complete_source"] is False
    assert description["scope"]==d.scope() and description["statistics"]==d.statistics()
    assert description["proof_inputs"]==initial_inputs(spec)
    assert description["origins_input"]==part(spec["origins_input"])
    assert description["book_inputs"]=={key:part(pin) for key,pin in spec["book_inputs"].items()}
    index=load(root/"finite.index.json")
    assert index["format"]=="REGULAR-H7-FINITE-INDEX-V1"
    assert index["candidate_only"] is True and index["complete_source"] is False
    assert index["scope"]==d.scope()
    assert index["policies"]==meta(root/"finite.policies.jsonl")
    assert index["policies"]["bytes"]<=MAX_POLICIES_BYTES
    entries={};end=0;combined=p.empty_stats()
    for item in index["entries"]:
        assert set(item)=={"index","reply","remaining","offset","bytes","sha256","statistics","terminal_sha256","input"}
        i=item["index"];assert type(i) is int and i in d.INDICES and i not in entries
        assert type(item["offset"]) is int and item["offset"]==end
        assert type(item["bytes"]) is int and 0<item["bytes"]<=MAX_POLICY_BYTES
        assert isinstance(item["sha256"],str) and len(item["sha256"])==64
        assert type(item["remaining"]) is int and item["remaining"]==d.DEPTHS[i]
        assert type(item["reply"]) is int and p.legal_reply(d.decode(i),d.BEFORE,item["reply"])
        assert d.entry_reply_valid(d.decode(i),item["reply"])
        assert item["statistics"]["roots"]==1 and item["statistics"]["root_child_bindings"]==111
        assert item["statistics"]["max_remaining"]==item["remaining"]
        assert item["input"]==spec["candidate_input"]["path"]
        p.add_stats(combined,item["statistics"]);entries[i]=item;end+=item["bytes"]
    assert tuple(entries)==d.INDICES and end==index["policies"]["bytes"]
    assert index["root_count"]==len(d.INDICES) and index["statistics"]==combined==d.statistics()
    return entries,index

def rss():
    size=int(Path("/proc/self/statm").read_text().split()[1])*os.sysconf("SC_PAGE_SIZE")//1024
    assert size<=245760,("Regular-H7 RSS cap",size)
    return size
