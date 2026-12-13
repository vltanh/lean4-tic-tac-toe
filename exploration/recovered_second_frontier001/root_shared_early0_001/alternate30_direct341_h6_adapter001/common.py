"""Authenticate the completed literal direct H7 provider for the additional341 H6 wrapper."""
if not __debug__:raise RuntimeError("Assertions required")
import hashlib
import importlib
import importlib.util
import json
import os
from pathlib import Path
import sys
if __package__:from . import domains as d
else:import domains as d
HERE,ROOT,CASE=d.HERE,d.ROOT,d.CASE
OWN=("__init__.py","domains.py","common.py","source.py","verify.py")
CHILD_PREFIX="exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_direct_h7_source001"
CHILD=ROOT/CHILD_PREFIX
CHILD_OUTPUT=CHILD_PREFIX+"/runs/actions-49088580528-1"
CHILD_AUTHORITY={"bytes":20315,"sha256":"f30fc42c6d2e7c1d4922c0be9b76ee714ef5d9e4b10e5c08d3d04d61c9934d06"}
CHILD_ORIGIN={"run_id":49088580528,"job_id":150999666066,"run_attempt":1,
    "head_sha":"5bc9589fcb2e31be7564d6cdfc93e60d45176288",
    "workflow_path":".github/workflows/alternate30_direct_h7_source001.yml"}

def encoded(value):return d.encoded(value)

def read(raw):
    def unique(pairs):
        out=dict(pairs);assert len(out)==len(pairs),"Duplicate JSON key";return out
    def bad(value):raise ValueError(value)
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)

def part(pin):
    assert isinstance(pin,dict) and type(pin["bytes"]) is int and 0<=pin["bytes"]<=32<<20
    digest=pin["sha256"]
    assert isinstance(digest,str) and len(digest)==64 and set(digest)<=set("0123456789abcdef")
    return {"bytes":pin["bytes"],"sha256":digest}

def meta(path):
    path=Path(path);assert path.is_file() and not path.is_symlink()
    h=hashlib.sha256();size=0
    with path.open("rb") as stream:
        for raw in iter(lambda:stream.read(1<<20),b""):
            h.update(raw);size+=len(raw);assert size<=32<<20
    return {"bytes":size,"sha256":h.hexdigest()}

def relative(name,existing=True):
    assert isinstance(name,str) and name and not Path(name).is_absolute()
    assert str(Path(name))==name and ".." not in Path(name).parts and "\\" not in name
    path=ROOT/name;assert path.resolve()==path and not path.is_symlink()
    if existing:assert path.is_file()
    return path

def load(path,limit=8<<20):
    path=Path(path)
    assert path.is_file() and not path.is_symlink() and path.stat().st_size<=limit
    with path.open("rb") as stream:raw=stream.read(limit+1)
    assert len(raw)<=limit;return read(raw)

def merge(*maps):
    out={}
    for pins in maps:
        assert isinstance(pins,dict)
        for name,pin in pins.items():
            relative(name,existing=False);value=part(pin)
            if name in out:assert out[name]==value,("Conflicting input",name)
            out[name]=value
    return dict(sorted(out.items()))

def recheck(pins):
    for name,pin in pins.items():assert meta(relative(name))==part(pin),name

def loaded_bound(pins):
    found=[]
    for module in tuple(sys.modules.values()):
        filename=getattr(module,"__file__",None)
        if not filename:continue
        path=Path(filename).resolve()
        if path.suffix==".py" and path.is_relative_to(ROOT):
            name=str(path.relative_to(ROOT))
            assert pins.get(name)==meta(path),("Unbound repository module",name)
            found.append(name)
    return sorted(set(found))

def exact(path,raw):
    path=Path(path);assert path.resolve()==path and path.is_relative_to(HERE) and not path.is_symlink()
    path.parent.mkdir(parents=True,exist_ok=True)
    if path.exists():assert path.read_bytes()==raw;return
    temporary=path.with_name(path.name+".next");assert not temporary.exists()
    with temporary.open("xb") as stream:
        assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
    os.replace(temporary,path)

def authority(expected=None):
    path=HERE/"authority.json"
    if expected is not None:assert meta(path)["sha256"]==expected
    spec=load(path)
    assert spec["format"]=="ALTERNATE30-DIRECT341-H6-AUTHORITY-V1"
    assert spec["prefix"]==str(HERE.relative_to(ROOT)) and spec["frame"]==d.frame()
    assert spec["completed_child_required"] is True and spec["child_authority"]==CHILD_AUTHORITY
    for key in ("whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"):
        assert spec[key] is False
    own={str((HERE/name).relative_to(ROOT)) for name in OWN}
    dependency=str((HERE/"completed_child.json").relative_to(ROOT))
    assert set(spec["code"])==own and set(spec["files"])==own|{dependency}
    for name,pin in spec["code"].items():assert part(spec["files"][name])==part(pin)
    assert part(spec["files"][dependency])==part(spec["completed_child"])
    assert spec["expected"]["geometry_transcript"]==d.GEOMETRY_TRANSCRIPT
    handoff=spec["expected"]["handoff_sha256"]
    assert isinstance(handoff,str) and len(handoff)==64 and set(handoff)<=set("0123456789abcdef")
    assert type(spec["expected"]["initial_inputs"]) is int and spec["expected"]["initial_inputs"]==52
    recheck(spec["files"])
    for name in spec["absent_initializers"]:assert not relative(name,existing=False).exists()
    return spec

def own_inputs(spec):
    return merge(spec["files"],{str((HERE/"authority.json").relative_to(ROOT)):meta(HERE/"authority.json")})

def dependency(spec):
    path=HERE/"completed_child.json";assert meta(path)==part(spec["completed_child"])
    dep=load(path)
    assert dep["format"]=="ALTERNATE30-DIRECT341-H6-COMPLETED-CHILD-V1"
    assert dep["provider_prefix"]==CHILD_PREFIX and dep["original_source"]==CHILD_ORIGIN
    assert dep["accepted_completed_source"] is True and dep["max_reply_remaining"]==0
    assert dep["scope"]==d.child_scope() and dep["authority"]==CHILD_AUTHORITY
    assert len(dep["proof_inputs"])==45
    assert dep["receipt"]["path"]==CHILD_OUTPUT+"/verified.json"
    assert dep["descriptor"]["path"]==CHILD_PREFIX+"/complete.json"
    pins=merge(dep["proof_inputs"]);recheck(pins)
    assert pins[CHILD_PREFIX+"/authority.json"]==CHILD_AUTHORITY
    assert pins[dep["receipt"]["path"]]==part(dep["receipt"])
    assert pins[dep["descriptor"]["path"]]==part(dep["descriptor"])
    child_spec=load(CHILD/"authority.json");assert meta(CHILD/"authority.json")==CHILD_AUTHORITY
    assert child_spec["format"]=="ALTERNATE30-DIRECT-H7-AUTHORITY-V1"
    assert child_spec["frame"]==d.child_frame() and child_spec["selected_mask_bytes"]==d.MASK_PIN
    for name,pin in child_spec["code"].items():assert pins[name]==part(pin)
    report=load(relative(dep["receipt"]["path"]))
    assert report["format"]=="ALTERNATE30-DIRECT-H7-COMPLETE-V1"
    assert report["complete_source"] is True and report["complete_ordinary_H7"] is True
    assert report["scope"]==d.child_scope() and report["raw_positions"]==246905
    assert report["selected_positions"]==report["direct_positions"]==186095
    assert report["excluded_positions"]==60810 and report["max_reply_remaining"]==0
    assert report["runtime_source_replies"]==report["runtime_ordinary_replies"]==186095
    assert report["runtime_outside_domain_rejections"]==60810 and report["forced_initial_replies_checked"]==4
    for key in ("all_selected_matchings_fresh","all_direct_certificates_public_checked",
                "all_selected_X7_nonwinning","all_initial_forced_holes_blocked",
                "all_child_payload_identities_preserved","all_ordinary_terminal_guards_checked",
                "closed_and_foreign_states_rejected","runtime_restored_after_nested_exception"):
        assert report[key] is True,key
    for key in ("whole_H7_frame_complete","whole_H6_router_complete","ordinary_opening_complete",
                "concrete_Lean_instance","candidate_validity_inherited","saved_candidate_selector_used"):
        assert report[key] is False,key
    assert len(report["proof_inputs"])==43
    assert merge(report["proof_inputs"],{dep["receipt"]["path"]:part(dep["receipt"]),
        dep["descriptor"]["path"]:part(dep["descriptor"])})==pins
    descriptor=load(relative(dep["descriptor"]["path"]))
    assert descriptor=={"format":"ALTERNATE30-DIRECT-H7-DEFAULT-V1","root":CHILD_OUTPUT,
        "authority":CHILD_AUTHORITY,"verified":part(dep["receipt"])}
    return dep,report

def child_module(dep):
    sys.dont_write_bytecode=True
    name="_alternate30_direct_completed_h7_for_direct341_h6_v1"
    initializer=CHILD/"__init__.py"
    assert meta(initializer)==part(dep["proof_inputs"][str(initializer.relative_to(ROOT))])
    if name not in sys.modules:
        spec=importlib.util.spec_from_file_location(name,initializer,submodule_search_locations=[str(CHILD)])
        assert spec is not None and spec.loader is not None
        module=importlib.util.module_from_spec(spec);sys.modules[name]=module
        try:spec.loader.exec_module(module)
        except BaseException:sys.modules.pop(name,None);raise
    else:assert Path(sys.modules[name].__file__).resolve()==initializer
    api=importlib.import_module(name+".ordinary")
    assert Path(api.__file__).resolve()==CHILD/"ordinary.py"
    assert Path(api.source.__file__).resolve()==CHILD/"source.py"
    assert Path(api.b.__file__).resolve()==CHILD/"common.py"
    assert set(api.d.LINES)==set(d.LINES) and api.d.frame()==d.child_frame()
    return api

def public(module,child,pins,cached=None):
    assert isinstance(child,module.Family) and not child._closed and not child._child._closed
    inner=child._child
    api=module.b.public(inner._spec,pins)
    assert set(api.d.LINES)==set(d.LINES)
    if cached is not None:assert api is cached
    if inner._api is None:inner._api=api
    assert inner._api is api
    # The exact pinned child common.public already checks every loaded repository module against pins.
    return api

def payload_pin(child):
    inner=child.child
    raw=encoded({"x":sorted(child.x),"o":sorted(child.o),"remaining":child.remaining,
        "ordinary_result":getattr(child,"result",None),
        "inner_x":sorted(inner.x),"inner_o":sorted(inner.o),"inner_kind":inner.kind,
        "inner_remaining":inner.remaining,"policy":inner.policy})
    assert len(raw)<=1<<20
    return len(raw),hashlib.sha256(raw).hexdigest()

