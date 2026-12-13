"""Pinned pending-child binding and exact ordinary-counter receipts."""
if not __debug__:raise RuntimeError("Assertions required")
import hashlib
import importlib
import importlib.util
import json
from pathlib import Path
import re
import sys
sys.dont_write_bytecode=True
if __package__:from . import domains as d
else:import domains as d
HERE,ROOT=d.HERE,d.ROOT
OWN=("__init__.py","domains.py","common.py","source.py","interface_check.cpp","verify.py")
RESULTS=("native.json","parent.flags.bin","H8.routes.bin","runtime.json")
MAX_CHILD_REMAINING=2
_MODULE=None
_CLASS_METHODS=None
_PUBLIC_METHOD=None
_STATE_CLASS=None

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def read(raw):
    def unique(pairs):
        value=dict(pairs);assert len(value)==len(pairs),"Duplicate JSON key";return value
    def bad(value):raise ValueError(value)
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)

def load(path,limit=8<<20):
    path=Path(path);assert path.is_file() and not path.is_symlink() and path.stat().st_size<=limit
    with path.open("rb") as stream:raw=stream.read(limit+1)
    assert len(raw)<=limit
    return read(raw)

def part(pin):
    assert type(pin["bytes"]) is int and 0<=pin["bytes"]<=256<<20
    assert isinstance(pin["sha256"],str) and re.fullmatch("[0-9a-f]{64}",pin["sha256"])
    return {key:pin[key] for key in ("bytes","sha256")}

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
    path=Path(path);path.parent.mkdir(parents=True,exist_ok=True)
    assert path.resolve()==path and not path.is_symlink()
    if path.exists():assert path.read_bytes()==raw
    else:
        with path.open("xb") as stream:stream.write(raw)
    assert meta(path)=={"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}

def loaded_bound(pins):
    loaded=[]
    for module in tuple(sys.modules.values()):
        raw=getattr(module,"__file__",None)
        if not raw:continue
        path=Path(raw).resolve()
        if path.suffix==".py" and path.is_relative_to(ROOT):
            name=str(path.relative_to(ROOT))
            assert pins.get(name)==meta(path),("Unbound loaded repository module",name)
            loaded.append(name)
    return sorted(set(loaded))

def authority(expected=None):
    path=HERE/"authority.json"
    if expected is not None:assert meta(path)["sha256"]==expected
    spec=load(path)
    assert spec["format"]=="ALTERNATE30-COUNTER-AUTHORITY-V1"
    assert spec["prefix"]==str(HERE.relative_to(ROOT)) and spec["domain"]==d.domain()
    assert spec["whole_H6_router_complete"] is False
    assert spec["ordinary_opening_complete"] is False and spec["concrete_Lean_instance"] is False
    assert set(spec["code"])=={str((HERE/name).relative_to(ROOT)) for name in OWN}
    for name,pin in spec["code"].items():assert part(spec["files"][name])==part(pin)
    dep=spec["dependency"]
    assert part(spec["files"][dep["path"]])==part(dep)
    recheck(spec["files"])
    for name in spec["absent_initializers"]:
        path=ROOT/name;assert path.resolve()==path and not path.exists()
    return spec

def dependency(spec):
    pin=spec["dependency"]
    assert meta(safe(pin["path"]))==part(pin)
    value=load(safe(pin["path"]))
    assert value["format"]=="ALTERNATE30-H8-DEPENDENCY-V1"
    assert value["scope"] in ("without90","all")
    assert value["domains"]==d.child_domains(value["scope"])
    assert set(value["max_remaining"])==set(d.NAMES)
    assert all(type(n) is int and 0<=n<=MAX_CHILD_REMAINING for n in value["max_remaining"].values())
    inputs=merge(value["proof_inputs"]);assert inputs==value["proof_inputs"]
    root=ROOT/value["module_root"]
    assert root.resolve()==root and root.is_dir()
    output=ROOT/value["output_root"]
    assert output.resolve()==output and output.parent==root/"runs"
    assert re.fullmatch(r"actions-[0-9]+-[0-9]+",output.name)
    for key,name in (("initializer",str((root/"__init__.py").relative_to(ROOT))),
                     ("module",str((root/"source.py").relative_to(ROOT))),
                     ("receipt",str((output/"verified.json").relative_to(ROOT))),
                     ("default",str((root/"complete.json").relative_to(ROOT)))):
        item=value[key];assert item["path"]==name and inputs[name]==part(item)
    accepted=value["acceptance"]
    assert part(spec["files"][accepted["path"]])==part(accepted)
    acceptance=load(safe(accepted["path"]))
    assert acceptance["status"]=="ACCEPT_COMPLETE_ALTERNATE30_H8_PROVIDER"
    assert acceptance["domains"]==value["domains"]
    assert acceptance["verified"]==part(value["receipt"])
    assert acceptance["default_proof_inputs"]==inputs
    recheck(inputs)
    report=load(safe(value["receipt"]["path"]),16<<20)
    assert report["format"]=="ALTERNATE30-H8-COMPLETE-V1"
    assert report["complete_source"] is True and report["complete_H8_provider"] is True
    assert report["domains"]==value["domains"] and report["max_reply_remaining"]==value["max_remaining"]
    assert report["whole_H6_router_complete"] is False
    assert report["ordinary_opening_complete"] is False and report["concrete_Lean_instance"] is False
    default=load(safe(value["default"]["path"]))
    assert default["format"]=="ALTERNATE30-H8-DEFAULT-V1"
    assert default["root"]==value["output_root"] and default["verified"]==part(value["receipt"])
    return value,report

def initial_inputs(spec,dep):
    return merge(spec["files"],dep["proof_inputs"],
        {str((HERE/"authority.json").relative_to(ROOT)):meta(HERE/"authority.json")})

def receipt_inputs(spec,dep,out):
    return merge(initial_inputs(spec,dep),
        {str((out/name).relative_to(ROOT)):meta(out/name) for name in RESULTS})

def child_module(dep,pins):
    global _MODULE,_CLASS_METHODS,_PUBLIC_METHOD,_STATE_CLASS
    root=ROOT/dep["module_root"];name="_alternate30_h8_provider_v1"
    if name not in sys.modules:
        spec=importlib.util.spec_from_file_location(name,root/"__init__.py",
                                                  submodule_search_locations=[str(root)])
        module=importlib.util.module_from_spec(spec);sys.modules[name]=module
        spec.loader.exec_module(module)
    else:assert Path(sys.modules[name].__file__).resolve()==root/"__init__.py"
    module=importlib.import_module(name+".source")
    assert Path(module.__file__).resolve()==root/"source.py"
    assert meta(root/"source.py")==part(dep["module"])
    if _MODULE is None:_MODULE=module
    assert _MODULE is module
    methods={key:getattr(module.Family,key) for key in
        ("__init__","_public","reply","step","max_remaining","pin_check","completed_receipt","proof_inputs","close")}
    if _CLASS_METHODS is None:_CLASS_METHODS=methods
    assert methods==_CLASS_METHODS
    for method in methods.values():assert Path(method.__code__.co_filename).resolve()==root/"source.py"
    assert Path(module.b.__file__).resolve()==root/"common.py"
    assert Path(module.b.public.__code__.co_filename).resolve()==root/"common.py"
    if _PUBLIC_METHOD is None:_PUBLIC_METHOD=module.b.public
    if _STATE_CLASS is None:_STATE_CLASS=module._State
    assert module.b.public is _PUBLIC_METHOD and module._State is _STATE_CLASS
    loaded_bound(pins)
    return module

def child_identities(module):
    assert module is _MODULE and module._State is _STATE_CLASS
    assert module.b.public is _PUBLIC_METHOD
    assert {key:getattr(module.Family,key) for key in _CLASS_METHODS}==_CLASS_METHODS

def public_for(parent,child,pins):
    assert not parent._closed and not child._closed
    assert type(child) is parent._Child and child._bridge_parent is parent
    assert parent._module is _MODULE
    child_identities(parent._module)
    api=parent._module.b.public(child._spec,pins)
    assert api.ROOT==ROOT and api.BOARD==d.BOARD
    assert set(api.d.LINES)==set(d.LINES)==set(map(frozenset,api.v.LINES))
    if child._api is None:child._api=api
    assert child._api is api
    loaded_bound(pins)
    return api
