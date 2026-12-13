"""Exact literal-domain H7 inputs and the pinned public pure-policy API."""
if not __debug__:raise RuntimeError("Assertions required")
import base64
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
OWN=("__init__.py","domains.py","common.py","policy.py","source.py","ordinary.py",
     "assemble.py","source_check.cpp","verify.py","driver.py","delivery.py")
DATA=("source.json","source.coverage","source.mask","source.txt")
RESULTS=("native.json","flags.bin","certificates.json","runtime.json","ordinary.json")
MAX_SUPPORTS=4096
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
    assert spec["format"]=="ALTERNATE30-DIRECT-H7-AUTHORITY-V1"
    assert spec["prefix"]==str(HERE.relative_to(ROOT)) and spec["frame"]==d.frame()
    assert spec["selected_positions"]==d.SELECTED and spec["domain_mask"]==part(spec["mask_input"])
    assert spec["candidate_inputs_supply_no_validity"] is True
    for flag in ("whole_H7_frame_complete","whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"):
        assert spec[flag] is False
    assert set(spec["code"])=={str((HERE/name).relative_to(ROOT)) for name in OWN}
    for name,pin in spec["code"].items():assert part(spec["files"][name])==part(pin)
    assert isinstance(spec["candidate_inputs"],list) and len(spec["candidate_inputs"])==1
    for pin in spec["candidate_inputs"]:assert part(spec["files"][pin["path"]])==part(pin)
    assert part(spec["files"][spec["mask_input"]["path"]])==part(spec["mask_input"])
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
    name="_alternate30_direct_pinned_pure_primitives_v1"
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

def selected_mask(spec):
    value=load(safe(spec["mask_input"]["path"]))
    assert set(value)=={"encoding","universe","bytes","sha256","set_bits","base64"}
    assert value["encoding"]=="LSB0-COLEX-BITSET-V1"
    assert value["universe"]==d.TOTAL and value["bytes"]==d.MASK_BYTES
    assert value["set_bits"]==d.SELECTED
    assert isinstance(value["base64"],str) and len(value["base64"])==4*((d.MASK_BYTES+2)//3)
    raw=base64.b64decode(value["base64"],validate=True)
    assert base64.b64encode(raw).decode()==value["base64"]
    assert len(raw)==d.MASK_BYTES and raw[-1]>>1==0
    assert hashlib.sha256(raw).hexdigest()==value["sha256"]
    assert sum(v.bit_count() for v in raw)==d.SELECTED
    assert spec["selected_mask_bytes"]=={"bytes":len(raw),"sha256":value["sha256"]}
    return raw

def scope(spec):
    return {"frame":d.frame(),"selected_positions":d.SELECTED,
        "selected_mask":spec["selected_mask_bytes"],"literal_selected_domain_only":True}

def data(spec,root):
    direct=load(root/"source.json")
    assert set(direct)=={"format","candidate_only","complete_source","scope","proof_inputs","supports"}
    assert direct["format"]=="ALTERNATE30-DIRECT-H7-SOURCE-V1"
    assert direct["candidate_only"] is True and direct["complete_source"] is False
    assert direct["scope"]==scope(spec) and direct["proof_inputs"]==initial_inputs(spec)
    assert isinstance(direct["supports"],list) and 0<len(direct["supports"])<=MAX_SUPPORTS
    rows=[p.normalize(row) for row in direct["supports"]]
    assert len(rows)==len({encoded(row) for row in rows})
    mask=selected_mask(spec)
    path=root/"source.mask"
    assert path.is_file() and not path.is_symlink() and path.stat().st_size==d.MASK_BYTES
    assert path.read_bytes()==mask
    tokens=binary(root/"source.coverage");used=set();direct_count=0
    for i,token in enumerate(tokens):
        assert 0<=token<=len(rows) and bool(token)==d.selected(mask,i)
        if token:used.add(token);direct_count+=1
    assert used==set(range(1,len(rows)+1)) and direct_count==d.SELECTED
    return rows,tokens,mask

def rss():
    size=int(Path("/proc/self/statm").read_text().split()[1])*os.sysconf("SC_PAGE_SIZE")//1024
    assert size<=245760,("Literal-domain H7 RSS cap",size)
    return size
