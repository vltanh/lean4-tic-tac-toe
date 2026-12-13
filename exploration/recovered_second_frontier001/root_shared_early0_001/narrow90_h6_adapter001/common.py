"""Authenticate the unchanged published narrow90 H7 source and its ordinary wrapper."""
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
CHILD_PREFIX="exploration/recovered_second_frontier001/b30/root_early0/h7_preemptive/source_proof"
CHILD=ROOT/CHILD_PREFIX
DEPENDENCY={"bytes":5478,"sha256":"95140eaa3e8bcc9be2096dc66d336f63df39e2406813eb51c60f0221a396e197"}
CHILD_RECEIPT={"bytes":6306,"sha256":"701d919d9328e267e2e63ea52ee6768c8cad0c64a60fe8b2265d931200e84ec6"}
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
    assert spec["format"]=="NARROW90-ORDINARY-H6-AUTHORITY-V1"
    assert spec["prefix"]==str(HERE.relative_to(ROOT)) and spec["frame"]==d.frame()
    assert spec["completed_child_required"] is True
    assert spec["whole_H6_router_complete"] is False
    assert spec["ordinary_opening_complete"] is False and spec["concrete_Lean_instance"] is False
    own={str((HERE/name).relative_to(ROOT)) for name in OWN}
    dependency_path=str((HERE/"completed_child.json").relative_to(ROOT))
    assert set(spec["code"])==own and set(spec["files"])==own|{dependency_path}
    for name,pin in spec["code"].items():
        assert part(spec["files"][name])==part(pin)
    assert part(spec["files"][dependency_path])==DEPENDENCY
    recheck(spec["files"])
    for name in spec["absent_initializers"]:
        assert not relative(name,existing=False).exists()
    return spec

def own_inputs(spec):
    result=merge(spec["files"])
    result[str((HERE/"authority.json").relative_to(ROOT))]=meta(HERE/"authority.json")
    return dict(sorted(result.items()))

def dependency():
    path=HERE/"completed_child.json"
    assert meta(path)==DEPENDENCY
    dep=load(path)
    assert dep["format"]=="NARROW90-H6-COMPLETED-CHILD-V1"
    assert dep["provider_prefix"]==CHILD_PREFIX and dep["frame_name"]=="force90"
    assert dep["accepted_completed_source"] is True and dep["max_reply_remaining"]==1
    assert dep["frame"]==d.child_frame() and len(dep["proof_inputs"])==27
    assert dep["receipt"]["path"]==CHILD_PREFIX+"/complete/force90/verified.json"
    assert part(dep["receipt"])==CHILD_RECEIPT
    assert part(dep["proof_inputs"][dep["receipt"]["path"]])==CHILD_RECEIPT
    recheck(dep["proof_inputs"])
    report=load(relative(dep["receipt"]["path"]))
    assert report["format"]=="B30-EARLY0-H7-FRAME-VERIFIED-V1"
    assert report["complete_source"] is True and report["frame"]==d.child_frame()
    assert report["raw_positions"]==6441 and report["nonwinning_positions"]==6441
    assert report["direct_positions"]==6440 and report["finite_positions"]==1
    assert report["local_originals"]==788 and report["max_reply_remaining"]==1
    assert report["excluded_X_win_indices"]==[] and report["current_fours"]==report["quiet_forks"]==0
    assert report["finite_tree_counts"]=={"bindings_to_O8":111,"nodes_after_O7":1,"pure_O8":111}
    assert merge(report["proof_inputs"],{dep["receipt"]["path"]:CHILD_RECEIPT})==merge(dep["proof_inputs"])
    for key in ("fresh_all_original_local_games","fresh_every_direct_matching",
                "fresh_every_finite_terminal","native_geometry_matches_python",
                "runtime_restored_after_normal_and_nested_exception","no_virtual_OWIN",
                "full_board_DRAW_tested","loaded_python_inputs_bound"):
        assert report[key] is True,key
    return dep,report

def child_module(dep):
    sys.dont_write_bytecode=True
    name="_narrow90_completed_h7_for_h6_v1"
    if name not in sys.modules:
        initializer=CHILD/"__init__.py"
        assert meta(initializer)==part(dep["proof_inputs"][str(initializer.relative_to(ROOT))])
        package_spec=importlib.util.spec_from_file_location(name,initializer,submodule_search_locations=[str(CHILD)])
        assert package_spec is not None and package_spec.loader is not None
        package=importlib.util.module_from_spec(package_spec)
        sys.modules[name]=package
        try:
            package_spec.loader.exec_module(package)
        except BaseException:
            sys.modules.pop(name,None)
            raise
    else:
        assert Path(sys.modules[name].__file__).resolve()==CHILD/"__init__.py"
    api=importlib.import_module(name+".source")
    assert Path(api.__file__).resolve()==CHILD/"source.py"
    assert meta(CHILD/"source.py")==part(dep["source_code"])
    assert set(api.d.LINES)==set(d.LINES)
    assert api.d.frame("force90").spec()==d.child_frame()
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

def payload_pin(value):
    raw=encoded(value)
    assert len(raw)<=1<<20
    return len(raw),hashlib.sha256(raw).hexdigest()
