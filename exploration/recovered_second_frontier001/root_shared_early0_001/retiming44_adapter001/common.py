"""Exact code and completed-child boundary for the unbound retiming wrapper."""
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

HERE,ROOT,CASE=d.HERE,d.ROOT,d.CASE
OWN=("__init__.py","domains.py","common.py","source.py","verify.py")
ROLES=("main60","broad30")
MAIN_PREFIX="exploration/recovered_second_frontier001/winning_attack/main60_whole_source001"
MAIN_AUTHORITY_SHA256="39ec3647a5883df16cc44e6d6f7cdeca1444e35c1070c581de61a13b6d83cff5"
MAIN_SOURCE={"bytes":10309,"sha256":"168bc09a674f5e876aecbed558a444e35d5afeca67ea12a56860117f01423d78"}
MAIN_RECEIPT={"bytes":217829,"sha256":"26b1e9dba48c93dafb33cdeb32f893b73574cdcb571390793ac34bee2c5cad97"}

def encoded(value):
    return d.encoded(value)

def read(raw):
    def unique(pairs):
        out=dict(pairs)
        assert len(out)==len(pairs),"Duplicate JSON key"
        return out
    def bad(value):
        raise ValueError(value)
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)

def part(pin):
    assert isinstance(pin,dict)
    assert type(pin["bytes"]) is int and 0<=pin["bytes"]<=512<<20
    digest=pin["sha256"]
    assert isinstance(digest,str) and len(digest)==64 and set(digest)<=set("0123456789abcdef")
    return {k:pin[k] for k in ("bytes","sha256")}

def meta(path):
    path=Path(path)
    assert path.is_file() and not path.is_symlink()
    h=hashlib.sha256();size=0
    with path.open("rb") as stream:
        for raw in iter(lambda:stream.read(1<<20),b""):
            h.update(raw);size+=len(raw)
            assert size<=512<<20
    return {"bytes":size,"sha256":h.hexdigest()}

def relative(name,existing=True):
    assert isinstance(name,str) and name and not Path(name).is_absolute()
    assert str(Path(name))==name and ".." not in Path(name).parts and "\\" not in name
    path=ROOT/name
    assert path.resolve()==path and not path.is_symlink()
    if existing:
        assert path.is_file()
    return path

def load(path,limit=16<<20):
    path=Path(path)
    assert path.is_file() and not path.is_symlink() and path.stat().st_size<=limit
    with path.open("rb") as stream:
        raw=stream.read(limit+1)
    assert len(raw)<=limit
    return read(raw)

def merge(*maps):
    result={}
    for pins in maps:
        assert isinstance(pins,dict)
        for name,pin in pins.items():
            relative(name,existing=False)
            value=part(pin)
            if name in result:
                assert result[name]==value,("Conflicting input",name)
            result[name]=value
    return dict(sorted(result.items()))

def recheck(pins):
    for name,pin in pins.items():
        assert meta(relative(name))==part(pin),name

def loaded_bound(pins):
    result=[]
    for module in tuple(sys.modules.values()):
        filename=getattr(module,"__file__",None)
        if not filename:
            continue
        path=Path(filename).resolve()
        if path.suffix==".py" and path.is_relative_to(ROOT):
            name=str(path.relative_to(ROOT))
            assert pins.get(name)==meta(path),("Unbound repository module",name)
            result.append(name)
    return sorted(set(result))

def exact(path,raw):
    path=Path(path)
    assert path.resolve()==path and path.is_relative_to(HERE) and not path.is_symlink()
    path.parent.mkdir(parents=True,exist_ok=True)
    if path.exists():
        assert path.read_bytes()==raw
        return
    temporary=path.with_name(path.name+".next")
    assert not temporary.exists()
    with temporary.open("xb") as stream:
        assert stream.write(raw)==len(raw)
        stream.flush();os.fsync(stream.fileno())
    os.replace(temporary,path)

def authority(expected=None):
    path=HERE/"authority.json"
    if expected is not None:
        assert meta(path)["sha256"]==expected
    spec=load(path)
    assert spec["format"]=="RETIMING44-ORDINARY-H6-AUTHORITY-V1"
    assert spec["bound_completed_children"] is True
    assert spec["prefix"]==str(HERE.relative_to(ROOT)) and spec["frame"]==d.frame()
    assert spec["whole_H6_router_complete"] is False
    assert spec["ordinary_opening_complete"] is False and spec["concrete_Lean_instance"] is False
    assert set(spec["code"])=={str((HERE/name).relative_to(ROOT)) for name in OWN}
    assert set(spec["providers"])==set(ROLES)
    for name,pin in spec["code"].items():
        assert part(spec["files"][name])==part(pin)
    recheck(spec["files"])
    for name in spec["absent_initializers"]:
        path=relative(name,existing=False)
        assert not path.exists()
    for role,item in spec["providers"].items():
        assert set(item)=={"prefix","code","dependency"}
        prefix=item["prefix"]
        assert isinstance(prefix,str) and prefix.startswith("exploration/recovered_second_frontier001/")
        directory=relative(prefix,existing=False)
        assert directory.is_dir()
        assert str((directory/"source.py").relative_to(ROOT)) in item["code"]
        assert str((directory/"__init__.py").relative_to(ROOT)) in item["code"]
        recheck(item["code"])
        dependency_path=item["dependency"]["path"]
        assert part(spec["files"][dependency_path])==part(item["dependency"])
        if role=="main60":
            assert prefix==MAIN_PREFIX
            assert part(item["code"][prefix+"/source.py"])==MAIN_SOURCE
    return spec

def own_inputs(spec):
    result=merge(spec["files"],*(item["code"] for item in spec["providers"].values()))
    result[str((HERE/"authority.json").relative_to(ROOT))]=meta(HERE/"authority.json")
    return dict(sorted(result.items()))

def dependency(spec,role):
    item=spec["providers"][role]
    path=relative(item["dependency"]["path"])
    assert meta(path)==part(item["dependency"])
    dep=load(path)
    assert set(dep)=={"format","role","prefix","accepted_completed_source",
                     "authority","default_descriptor","receipt","proof_inputs"}
    assert dep["format"]=="RETIMING44-COMPLETED-H7-PREMISE-V1"
    assert dep["role"]==role and dep["prefix"]==item["prefix"]
    assert dep["accepted_completed_source"] is True
    for field in ("authority","receipt"):
        pin=dep[field]
        assert pin["path"].startswith(dep["prefix"]+"/")
        assert meta(relative(pin["path"]))==part(pin)
        assert part(dep["proof_inputs"][pin["path"]])==part(pin)
    assert dep["authority"]["path"]==dep["prefix"]+"/authority.json"
    descriptor=dep["default_descriptor"]
    if descriptor is not None:
        assert descriptor["path"]==dep["prefix"]+"/complete.json"
        assert meta(relative(descriptor["path"]))==part(descriptor)
        assert part(dep["proof_inputs"][descriptor["path"]])==part(descriptor)
    for name,pin in item["code"].items():
        assert part(dep["proof_inputs"][name])==part(pin)
    if role=="main60":
        assert dep["authority"]["sha256"]==MAIN_AUTHORITY_SHA256
        assert part(dep["receipt"])==MAIN_RECEIPT and descriptor is not None
        assert len(dep["proof_inputs"])==843
    recheck(dep["proof_inputs"])
    receipt=load(relative(dep["receipt"]["path"]))
    check_receipt(role,receipt)
    return dep,receipt

def check_receipt(role,receipt):
    assert receipt["complete_source"] is True and receipt["local_H7_only"] is True
    assert receipt["ordinary_opening_complete"] is False
    assert receipt["concrete_Lean_instance"] is False
    assert type(receipt["max_reply_remaining"]) is int
    assert 0<=receipt["max_reply_remaining"]<=55
    if role=="main60":
        assert receipt["format"]=="MAIN60-WHOLE-COMPLETE-V1"
        assert receipt["base_x"]==sorted(d.BASE)
        assert receipt["before_o6"]==sorted(d.MAIN_BEFORE)
        assert receipt["raw_positions"]==7160245 and receipt["nonwinning_positions"]==7160234
        assert receipt["excluded_X_win_indices"]==sorted(d.MAIN_WINS)
        assert receipt["max_reply_remaining"]==2
    else:
        assert role=="broad30"
        assert receipt["base_x"]==sorted(d.BROAD_BASE)
        assert receipt["before_o6"]==sorted(d.BROAD_BEFORE)
        assert receipt["raw_positions"]==246905 and receipt["nonwinning_positions"]==246905
        assert receipt["excluded_X_win_indices"]==[]

def provider_module(spec,role):
    sys.dont_write_bytecode=True
    prefix=spec["providers"][role]["prefix"]
    directory=relative(prefix,existing=False)
    name="_retiming44_completed_"+role+"_v1"
    if name not in sys.modules:
        initializer=directory/"__init__.py"
        package_spec=importlib.util.spec_from_file_location(name,initializer,
                                                           submodule_search_locations=[str(directory)])
        assert package_spec is not None and package_spec.loader is not None
        package=importlib.util.module_from_spec(package_spec)
        sys.modules[name]=package
        try:
            package_spec.loader.exec_module(package)
        except BaseException:
            sys.modules.pop(name,None)
            raise
    else:
        assert Path(sys.modules[name].__file__).resolve()==directory/"__init__.py"
    api=importlib.import_module(name+".source")
    assert Path(api.__file__).resolve()==directory/"source.py"
    assert set(api.d.LINES)==set(d.LINES)
    return api

def public(pins,cached=None):
    sys.dont_write_bytecode=True
    sys.path[:0]=[str(CASE),str(CASE/"strategy_extensions")]
    from last4_early104_guards import runtime
    assert Path(runtime.__file__).resolve()==CASE/"last4_early104_guards/runtime.py"
    assert set(map(frozenset,runtime.proof.v.LINES))==set(d.LINES)
    if cached is not None:
        assert runtime is cached
    loaded_bound(pins)
    return runtime

def rss():
    pages=int(Path("/proc/self/statm").read_text().split()[1])
    value=pages*os.sysconf("SC_PAGE_SIZE")//1024
    assert value<=245760,("Retiming wrapper RSS cap",value)
    return value
