"""Authenticate the H6 wrapper and its exact completed main60 premise."""
if not __debug__:
    raise RuntimeError("Assertions required")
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
HERE=d.HERE
ROOT=d.ROOT
CASE=d.CASE
CHILD=ROOT/"exploration/recovered_second_frontier001/winning_attack/main60_whole_source001"
CHILD_AUTHORITY_SHA256="39ec3647a5883df16cc44e6d6f7cdeca1444e35c1070c581de61a13b6d83cff5"
OWN=("__init__.py","domains.py","common.py","source.py","geometry_check.cpp","verify.py","delivery.py","driver.py")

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
    assert spec["format"]=="MAIN60-H6-ADAPTER-AUTHORITY-V1"
    assert spec["prefix"]==str(HERE.relative_to(ROOT))
    assert spec["frame"]==d.frame() and spec["child_authority_sha256"]==CHILD_AUTHORITY_SHA256
    assert spec["completed_child_required"] is True and spec["whole_H6_router_complete"] is False
    assert set(spec["code"])=={str((HERE/name).relative_to(ROOT)) for name in OWN}
    for name,pin in spec["code"].items():assert part(spec["files"][name])==part(pin)
    recheck(spec["files"])
    for name in spec["absent_initializers"]:
        path=ROOT/name;assert path.resolve()==path and not path.exists()
    assert meta(CHILD/"authority.json")["sha256"]==CHILD_AUTHORITY_SHA256
    child_spec=load(CHILD/"authority.json")
    assert child_spec["format"]=="MAIN60-WHOLE-AUTHORITY-V1"
    assert child_spec["code"]==spec["child_code"]
    recheck(spec["child_code"])
    return spec

def own_inputs(spec):
    result=merge(spec["files"],spec["child_code"])
    result[str((HERE/"authority.json").relative_to(ROOT))]=meta(HERE/"authority.json")
    return dict(sorted(result.items()))

def dependency(spec):
    assert part(spec["files"][spec["dependency"]["path"]])==part(spec["dependency"])
    path=safe(spec["dependency"]["path"])
    assert meta(path)==part(spec["dependency"])
    value=load(path,16<<20)
    assert value["format"]=="MAIN60-H6-COMPLETED-CHILD-V1"
    assert value["accepted_completed_source"] is True and value["child_prefix"]==str(CHILD.relative_to(ROOT))
    assert value["authority"]==meta(CHILD/"authority.json")
    assert value["authority"]["sha256"]==CHILD_AUTHORITY_SHA256
    assert value["default_descriptor"]["path"]==str((CHILD/"complete.json").relative_to(ROOT))
    assert meta(safe(value["default_descriptor"]["path"]))==part(value["default_descriptor"])
    descriptor=load(CHILD/"complete.json")
    assert descriptor["format"]=="MAIN60-WHOLE-DEFAULT-V1" and descriptor["authority"]==value["authority"]
    assert value["receipt"]["path"]==descriptor["root"]+"/verified.json"
    assert meta(safe(value["receipt"]["path"]))==part(value["receipt"])==descriptor["verified"]
    recheck(value["proof_inputs"])
    return value

def child_module(spec):
    name="_main60_h7_completed_for_h6_v1"
    if name not in sys.modules:
        initializer=CHILD/"__init__.py"
        assert meta(initializer)==part(spec["child_code"][str(initializer.relative_to(ROOT))])
        package_spec=importlib.util.spec_from_file_location(name,initializer,submodule_search_locations=[str(CHILD)])
        package=importlib.util.module_from_spec(package_spec);sys.modules[name]=package
        package_spec.loader.exec_module(package)
    else:
        assert Path(sys.modules[name].__file__).resolve()==CHILD/"__init__.py"
    api=importlib.import_module(name+".source")
    assert Path(api.__file__).resolve()==CHILD/"source.py"
    assert api.BASE==d.BASE and api.BEFORE==d.AFTER
    assert set(api.d.LINES)==set(d.LINES)
    return api

def rss():
    size=int(Path("/proc/self/statm").read_text().split()[1])*os.sysconf("SC_PAGE_SIZE")//1024
    assert size<=245760,("H6 wrapper RSS cap",size)
    return size
