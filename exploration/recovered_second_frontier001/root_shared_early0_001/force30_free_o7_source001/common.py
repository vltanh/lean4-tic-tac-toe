"""Exact free-O7 source inputs and pinned public pure-policy primitives."""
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
    from . import policy as p
else:
    import domains as d
    import policy as p
HERE,ROOT,CASE=d.HERE,d.ROOT,d.CASE
PURE=ROOT/"exploration/recovered_second_frontier001/b30/root_early0/h7_preemptive/source_proof"
PURE_SHA256="eca28372a48fcf8ceb93246fe9073815d5a0cb133925bb2593310ef189a9ffe9"
OWN=("__init__.py","domains.py","common.py","policy.py","source.py","h6.py",
     "assemble.py","source_check.cpp","verify.py","driver.py","delivery.py")
DATA=("source.json","source.coverage","finite.index.json","finite.policies.jsonl","source.txt")
RESULTS=("native.json","flags.bin","multiplicity.bin","certificates.json","runtime.json","h6.json")
MAX_POLICY_BYTES=8<<20
MAX_POLICIES_BYTES=64<<20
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
    assert spec["format"]=="FORCE30-FREE-O7-AUTHORITY-V1"
    assert spec["prefix"]==str(HERE.relative_to(ROOT)) and spec["frame"]==d.frame()
    assert spec["controller_frame"]==d.controller_frame()
    assert spec["candidate_inputs_supply_no_validity"] is True
    assert spec["whole_H6_router_complete"] is False and spec["concrete_Lean_instance"] is False
    assert set(spec["code"])=={str((HERE/name).relative_to(ROOT)) for name in OWN}
    for name,pin in spec["code"].items():assert part(spec["files"][name])==part(pin)
    for key,limit in (("candidate_inputs",64),("finite_inputs",256)):
        assert isinstance(spec[key],list) and len(spec[key])<=limit
        for pin in spec[key]:assert part(spec["files"][pin["path"]])==part(pin)
    for key in ("runtime_inputs","native_inputs"):
        for name,pin in spec[key].items():assert part(spec["files"][name])==part(pin)
    assert set(spec["native_inputs"])=={str((CASE/name).relative_to(ROOT)) for name in
        ("bulk_verify/check.cpp","matching_reduction/hall_components.hpp")}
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
    name="_free30_pinned_pure_primitives_v1"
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

def binary(path):
    import array
    path=Path(path);assert path.is_file() and not path.is_symlink()
    assert path.stat().st_size==4*d.TOTAL
    raw=array.array("I");raw.frombytes(path.read_bytes())
    assert raw.itemsize==4 and len(raw)==d.TOTAL
    if sys.byteorder!="little":raw.byteswap()
    return raw

def binary_bytes(values):
    import array
    out=array.array("I",values);assert out.itemsize==4 and len(out)==d.TOTAL
    if sys.byteorder!="little":out.byteswap()
    return out.tobytes()

def data_inputs(root):
    return {str((root/name).relative_to(ROOT)):meta(root/name) for name in DATA}

def receipt_inputs(spec,root):
    return merge(initial_inputs(spec),data_inputs(root),
        {str((root/name).relative_to(ROOT)):meta(root/name) for name in RESULTS})

def data(spec,root):
    direct=load(root/"source.json")
    assert set(direct)=={"format","candidate_only","complete_source","frame","proof_inputs","supports"}
    assert direct["format"]=="FORCE30-FREE-O7-DIRECT-V1"
    assert direct["candidate_only"] is True and direct["complete_source"] is False
    assert direct["frame"]==d.frame() and direct["proof_inputs"]==initial_inputs(spec)
    rows=[p.normalize(row) for row in direct["supports"]]
    assert len(rows)<=d.TOTAL and len(rows)==len({encoded(row) for row in rows})
    index=load(root/"finite.index.json")
    assert index["format"]=="FORCE30-FREE-O7-FINITE-INDEX-V1"
    assert index["candidate_only"] is True and index["complete_source"] is False
    assert index["frame"]==d.frame() and index["policies"]==meta(root/"finite.policies.jsonl")
    assert index["policies"]["bytes"]<=MAX_POLICIES_BYTES
    entries={};end=0;combined=p.empty_stats()
    for item in index["entries"]:
        assert set(item)=={"index","reply","remaining","offset","bytes","sha256","statistics","terminal_sha256","input"}
        i=item["index"];assert type(i) is int and 0<=i<d.TOTAL and i not in entries
        assert type(item["offset"]) is int and item["offset"]==end
        assert type(item["bytes"]) is int and 0<item["bytes"]<=MAX_POLICY_BYTES
        assert isinstance(item["sha256"],str) and len(item["sha256"])==64
        assert type(item["remaining"]) is int and item["remaining"] in (1,2)
        assert type(item["reply"]) is int and p.legal_reply(d.decode(i),d.BEFORE,item["reply"])
        assert item["statistics"]["roots"]==1 and item["statistics"]["root_child_bindings"]==111
        assert item["statistics"]["max_remaining"]==item["remaining"]
        assert item["input"] in [pin["path"] for pin in spec["finite_inputs"]]
        p.add_stats(combined,item["statistics"]);entries[i]=item;end+=item["bytes"]
    assert list(entries)==sorted(entries) and end==index["policies"]["bytes"]
    assert index["root_count"]==len(entries) and index["statistics"]==combined
    tokens=binary(root/"source.coverage");used=set();direct_count=0
    for i,token in enumerate(tokens):
        assert 0<=token<=len(rows) and bool(token)+int(i in entries)==1
        if token:used.add(token);direct_count+=1
    assert used==set(range(1,len(rows)+1)) and direct_count+len(entries)==d.TOTAL
    return rows,tokens,entries,index

def rss():
    size=int(Path("/proc/self/statm").read_text().split()[1])*os.sysconf("SC_PAGE_SIZE")//1024
    assert size<=245760,("Free-O7 force30 RSS cap",size)
    return size
