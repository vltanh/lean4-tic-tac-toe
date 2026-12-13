"""Authenticate four exact completed H7 boundaries and their retiming union."""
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
OWN=("__init__.py","domains.py","common.py","source.py","verify.py","driver.py","delivery.py")
ROLES=("main60","direct","finite26","finite22")
BOUNDARY_COUNTS={"main60":843,"direct":45,"finite26":65,"finite22":63}
MAX_REMAINING={"main60":2,"direct":0,"finite26":2,"finite22":2}
PREFIX_BASE="exploration/recovered_second_frontier001/root_shared_early0_001/"
PREFIXES={"main60":"exploration/recovered_second_frontier001/winning_attack/main60_whole_source001",
          "direct":PREFIX_BASE+"alternate30_direct_h7_source001",
          "finite26":PREFIX_BASE+"forced_h7_finite_source001",
          "finite22":PREFIX_BASE+"forced_h7_finite_source002"}
MODULES={"main60":"source","direct":"ordinary","finite26":"source","finite22":"source"}
OUTPUTS=("geometry.json","runtime.json")
COMPLETION_FLAGS=("exact_actual_virtual_board_equalities","all_earlier_terminals_checked",
    "all_child_payload_identities_preserved","inherited_policy_methods_unchanged",
    "closed_foreign_and_fabricated_states_rejected","runtime_restored_after_nested_exception",
    "completed_children_required_in_verifier","ordinary_terminal_timing_checked",
    "issued_state_and_descendant_mutations_rejected","all_role_hooks_authenticated",
    "cached_public_access_rechecks_loaded_modules","all_special_indices_bound",
    "nested_finite_decrements_checked","fresh_explicit_and_default_constructors_checked")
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

def safe(name):
    return relative(name)

def authority(expected=None):
    path=HERE/"authority.json"
    if expected is not None:
        assert meta(path)["sha256"]==expected
    spec=load(path)
    assert spec["format"]=="RETIMING44-ORDINARY-H6-AUTHORITY-V2"
    assert spec["bound_completed_children"] is True
    assert spec["prefix"]==str(HERE.relative_to(ROOT)) and spec["frame"]==d.frame()
    for flag in ("whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"):
        assert spec[flag] is False,flag
    assert set(spec["code"])=={str((HERE/name).relative_to(ROOT)) for name in OWN}
    assert set(spec["providers"])==set(ROLES)
    for name,pin in spec["code"].items():
        assert part(spec["files"][name])==part(pin)
    for name in spec["absent_initializers"]:
        assert not relative(name,existing=False).exists()
    for role,item in spec["providers"].items():
        assert set(item)=={"prefix","module","code","dependency"}
        assert item["prefix"]==PREFIXES[role] and item["module"]==MODULES[role]
        directory=relative(item["prefix"],existing=False)
        assert directory.is_dir()
        for name in ("__init__.py","common.py","source.py",item["module"]+".py"):
            path=str((directory/name).relative_to(ROOT))
            assert path in item["code"] and part(spec["files"][path])==part(item["code"][path])
        for name,pin in item["code"].items():
            assert name.startswith(item["prefix"]+"/") and part(spec["files"][name])==part(pin)
        dependency_path=item["dependency"]["path"]
        assert dependency_path==str((HERE/"dependencies"/(role+".json")).relative_to(ROOT))
        assert part(spec["files"][dependency_path])==part(item["dependency"])
        if role=="main60":
            assert part(item["code"][item["prefix"]+"/source.py"])==MAIN_SOURCE
    assert part(spec["files"][spec["expected_geometry"]["path"]])==part(spec["expected_geometry"])
    assert spec["pre_restore_files_exclude_restored_logical_inputs"] is True
    recheck(spec["files"])
    return spec

def own_inputs(spec):
    result=merge(spec["files"])
    result[str((HERE/"authority.json").relative_to(ROOT))]=meta(HERE/"authority.json")
    return dict(sorted(result.items()))

def dependency(spec,role):
    assert role in ROLES
    item=spec["providers"][role]
    path=relative(item["dependency"]["path"])
    assert meta(path)==part(item["dependency"])
    assert part(spec["files"][item["dependency"]["path"]])==part(item["dependency"])
    dep=load(path)
    assert set(dep)=={"format","role","prefix","module","accepted_completed_source",
                     "authority","default_descriptor","receipt","proof_inputs"}
    assert dep["format"]=="RETIMING44-COMPLETED-H7-PREMISE-V2"
    assert dep["role"]==role and dep["prefix"]==item["prefix"] and dep["module"]==item["module"]
    assert dep["accepted_completed_source"] is True
    pins=merge(dep["proof_inputs"])
    assert len(pins)==BOUNDARY_COUNTS[role]
    assert dep["authority"]["path"]==dep["prefix"]+"/authority.json"
    assert dep["default_descriptor"]["path"]==dep["prefix"]+"/complete.json"
    for field in ("authority","receipt","default_descriptor"):
        pin=dep[field]
        assert pin["path"].startswith(dep["prefix"]+"/")
        assert meta(relative(pin["path"]))==part(pin)
        assert pins[pin["path"]]==part(pin)
    for name,pin in item["code"].items():
        assert pins[name]==part(pin)
    if role=="main60":
        assert dep["authority"]["sha256"]==MAIN_AUTHORITY_SHA256
        assert part(dep["receipt"])==MAIN_RECEIPT
    recheck(pins)
    descriptor=load(relative(dep["default_descriptor"]["path"]))
    assert descriptor["authority"]==part(dep["authority"])
    assert descriptor["verified"]==part(dep["receipt"])
    assert dep["receipt"]["path"]==descriptor["root"]+"/verified.json"
    assert relative(descriptor["root"],existing=False).is_relative_to(ROOT/dep["prefix"]/"runs")
    receipt=load(relative(dep["receipt"]["path"]))
    check_receipt(role,receipt)
    expected=merge(receipt["proof_inputs"])
    expected[dep["receipt"]["path"]]=part(dep["receipt"])
    expected[dep["default_descriptor"]["path"]]=part(dep["default_descriptor"])
    assert pins==expected
    return dep,receipt

def check_receipt(role,receipt):
    assert receipt["complete_source"] is True
    assert receipt["ordinary_opening_complete"] is False and receipt["concrete_Lean_instance"] is False
    assert receipt["max_reply_remaining"]==MAX_REMAINING[role]
    if role=="main60":
        assert receipt["format"]=="MAIN60-WHOLE-COMPLETE-V1" and receipt["local_H7_only"] is True
        assert receipt["base_x"]==sorted(d.BASE) and receipt["before_o6"]==sorted(d.MAIN_BEFORE)
        assert receipt["raw_positions"]==7160245 and receipt["nonwinning_positions"]==7160234
        assert receipt["excluded_X_win_indices"]==sorted(d.MAIN_WINS)
    elif role=="direct":
        assert receipt["format"]=="ALTERNATE30-DIRECT-H7-COMPLETE-V1"
        assert receipt["complete_ordinary_H7"] is True
        assert receipt["raw_positions"]==246905 and receipt["selected_positions"]==186095
        assert receipt["direct_positions"]==186095 and receipt["original_supports"]==1651
        assert receipt["forced_initial_replies_checked"]==4
        frame=receipt["scope"]["frame"]
        assert frame["base_x"]==sorted(d.BROAD_BASE) and frame["before_o"]==sorted(d.BROAD_BEFORE)
        for flag in ("all_selected_matchings_fresh","all_direct_certificates_public_checked",
                     "all_selected_X7_nonwinning","all_initial_forced_holes_blocked",
                     "all_ordinary_terminal_guards_checked"):
            assert receipt[flag] is True,flag
        assert receipt["whole_H7_frame_complete"] is False
    else:
        assert role in ("finite26","finite22")
        assert receipt["format"]=="FORCED-H7-FINITE-COMPLETE-V1"
        assert receipt["complete_declared_domain"] is True and receipt["local_H7_only"] is True
        assert receipt["base_x"]==sorted(d.BROAD_BASE) and receipt["before_o6"]==sorted(d.BROAD_BEFORE)
        expected=(26,3104,3102,2886,216) if role=="finite26" else (22,15195,15078,2442,12636)
        assert tuple(receipt[key] for key in ("runtime_source_replies","runtime_finite_callbacks",
            "runtime_finite_terminals","public_pure_leaf_checks","public_OWIN_leaf_checks"))==expected
        indices=receipt["scope"]["literal_indices"]
        assert indices==sorted(set(indices)) and len(indices)==expected[0]
        selected=d.FINITE26 if role=="finite26" else d.FINITE22
        assert selected<=set(indices)
        if role=="finite22":
            assert set(indices)==d.FINITE22
        for flag in ("all_native_interfaces_fresh","all_native_matchings_fresh",
                     "all_pure_leaves_public_checked","all_OWIN_leaves_actual",
                     "all_runtime_callbacks_replayed","issued_state_mutations_rejected"):
            assert receipt[flag] is True,flag
        assert receipt["complete_broad_H7_source"] is False
    if role!="main60":
        assert receipt["whole_H6_router_complete"] is False

def provider_module(spec,role):
    sys.dont_write_bytecode=True
    item=spec["providers"][role]
    directory=relative(item["prefix"],existing=False)
    name="_retiming44_completed_"+role+"_v2"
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
    api=importlib.import_module(name+"."+item["module"])
    assert Path(api.__file__).resolve()==directory/(item["module"]+".py")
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

def expected_geometry(spec):
    pin=spec["expected_geometry"]
    assert meta(relative(pin["path"]))==part(pin)
    value=load(relative(pin["path"]))
    assert value["format"]=="RETIMING44-GEOMETRY-V2" and value["frame"]==d.frame()
    return value

def rss():
    pages=int(Path("/proc/self/statm").read_text().split()[1])
    value=pages*os.sysconf("SC_PAGE_SIZE")//1024
    assert value<=245760,("Retiming wrapper RSS cap",value)
    return value
