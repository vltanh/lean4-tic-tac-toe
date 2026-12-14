"""Authenticate sixteen exact completed H7 boundaries for the 4-root subset."""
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
ROLES=d.ROLES
BOUNDARY_COUNTS={"direct":45,"primary":99,"alternate":41,"finite26":65,
                 "finite22":63,"finite4":50,"narrow":47,"primary002":69,"primary004":47,"primary005":44,"primary006":44,"primary007":44,"primary008":44,"primary009":45,"primary010":45,"primary011":45}
MAX_REMAINING={"direct":0,"primary":1,"alternate":1,"finite26":2,
               "finite22":2,"finite4":2,"narrow":2,"primary002":1,"primary004":1,"primary005":1,"primary006":1,"primary007":1,"primary008":1,"primary009":1,"primary010":1,"primary011":1}
PREFIX_BASE="exploration/recovered_second_frontier001/root_shared_early0_001/"
PREFIXES={"direct":PREFIX_BASE+"alternate30_direct_h7_source001",
          "primary":PREFIX_BASE+"primary32_counter_h7_source001",
          "alternate":PREFIX_BASE+"alternate30_counter362_h7_source001",
          "finite26":PREFIX_BASE+"forced_h7_finite_source001",
          "finite22":PREFIX_BASE+"forced_h7_finite_source002",
          "finite4":PREFIX_BASE+"forced_h7_finite_source003",
          "narrow":PREFIX_BASE+"force30_free_o7_source001",
          "primary002":PREFIX_BASE+"primary32_counter_h7_source003",
          "primary004":PREFIX_BASE+"primary32_counter_h7_source004",
          "primary005":PREFIX_BASE+"primary32_counter_h7_source005_repair002",
          "primary006":PREFIX_BASE+"primary32_counter_h7_source006",
          "primary007":PREFIX_BASE+"primary32_counter_h7_source007",
          "primary008":PREFIX_BASE+"primary32_counter_h7_source008",
          "primary009":PREFIX_BASE+"primary32_counter_h7_source009",
          "primary010":PREFIX_BASE+"primary32_counter_h7_source010",
          "primary011":PREFIX_BASE+"primary32_counter_h7_source011"}
MODULES={role:("ordinary" if role=="direct" else "source") for role in ROLES}
RUNTIME_BATCH_SIZE=160
RUNTIME_BATCHES=1
FIXTURES=10
OUTPUTS=("geometry.json",*(f"runtime-{i:03d}.json" for i in range(RUNTIME_BATCHES)),
         "fixtures.json","guards.json")
COMPLETION_FLAGS=("all_start_boards_and_O6_legal","all_legal_X7_interfaces_checked",
    "all_earlier_terminals_checked","all_child_payload_identities_preserved",
    "inherited_policy_methods_unchanged","closed_foreign_and_fabricated_states_rejected",
    "runtime_restored_after_nested_exception","completed_children_required_in_verifier",
    "ordinary_terminal_timing_checked","issued_state_and_descendant_mutations_rejected",
    "all_role_hooks_authenticated","cached_public_phase_boundaries_recheck_loaded_modules",
    "all_runtime_batches_complete","all_reachable_finite_entries_wrapped",
    "nested_finite_decrements_checked","fresh_explicit_and_default_constructors_checked")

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
    assert spec["format"]=="O30-H6-4-AUTHORITY-V1"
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
    required=set(spec["code"])|{d.ROOTS_PATH,str((HERE/"routing.json").relative_to(ROOT))}
    assert part(spec["files"][d.ROOTS_PATH])==d.ROOTS_PIN
    assert part(spec["files"][str((HERE/"routing.json").relative_to(ROOT))])==d.ROUTING_PIN
    for field in ("expected_geometry","expected_fixture_plan","expected_interfaces"):
        assert part(spec["files"][spec[field]["path"]])==part(spec[field])
        required.add(spec[field]["path"])
    for item in spec["providers"].values():
        required.add(item["dependency"]["path"])
        dep=load(relative(item["dependency"]["path"]))
        required.update(dep["proof_inputs"])
    assert set(spec["files"])==required
    assert spec["all_logical_inputs_present_before_execution"] is True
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
    assert dep["format"]=="O30-H6-4-COMPLETED-H7-PREMISE-V1"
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
    assert role in ROLES and receipt["complete_source"] is True
    assert receipt["ordinary_opening_complete"] is False and receipt["concrete_Lean_instance"] is False
    assert receipt["whole_H6_router_complete"] is False
    assert receipt["max_reply_remaining"]==MAX_REMAINING[role]
    if role=="direct":
        assert receipt["format"]=="ALTERNATE30-DIRECT-H7-COMPLETE-V1"
        assert receipt["complete_ordinary_H7"] is True and receipt["whole_H7_frame_complete"] is False
        assert receipt["raw_positions"]==246905 and receipt["selected_positions"]==186095
        assert receipt["direct_positions"]==186095 and receipt["original_supports"]==1651
        assert receipt["forced_initial_replies_checked"]==4
        frame=receipt["scope"]["frame"]
        assert frame["base_x"]==sorted(d.BASE) and frame["before_o"]==sorted(d.AFTER)
        for flag in ("all_selected_matchings_fresh","all_direct_certificates_public_checked",
                     "all_selected_X7_nonwinning","all_initial_forced_holes_blocked",
                     "all_ordinary_terminal_guards_checked"):
            assert receipt[flag] is True,flag
    elif role in ("primary","primary002","primary004","primary005","primary006","primary007","primary008","primary009","primary010","primary011","alternate"):
        primary=role!="alternate"
        positions,supports,public_batches,runtime_batches={"primary":(53262,3761,30,27),
            "primary002":(6188,2894,23,4),"primary004":(525,418,4,1),
            "primary005":(30,12,1,1),"primary006":(150,116,1,1),"primary007":(36,28,1,1),"primary008":(34,34,1,1),"primary009":(5,2,1,1),"primary010":(5,2,1,1),"primary011":(2,2,1,1),"alternate":(362,70,0,0)}[role]
        expected_format="PRIMARY32-COUNTER-COMPLETE-V1" if primary else "ALTERNATE30-COUNTER362-COMPLETE-V1"
        assert receipt["format"]==expected_format
        assert receipt["complete_declared_domain"] is True and receipt["complete_ordinary_H7"] is True
        assert receipt["whole_H7_frame_complete"] is False
        scope=receipt["scope"]
        assert scope["frame"]["base_x"]==sorted(d.BASE) and scope["frame"]["before_o"]==sorted(d.AFTER)
        assert scope["selected_positions"]==positions
        assert (scope["counter_O7"],scope["forced_X8"])==((32,34) if primary else (34,32))
        assert receipt["runtime_source_replies"]==positions
        assert receipt["runtime_pure_handoffs"]==positions
        assert receipt["selected_supports"]==supports
        if primary:
            assert receipt["runtime_counter_callbacks"]==2*positions and receipt["runtime_actual_OWIN_samples"]==positions
            assert receipt["native_counter_callbacks"]==111*positions and receipt["native_actual_OWIN_deviations"]==110*positions
            assert receipt["public_batches"]==public_batches
            assert receipt["runtime_batches"]==runtime_batches
            for flag in ("all_selected_supports_public_checked","all_runtime_forced_handoffs_replayed",
                         "all_runtime_OWIN_samples_actual","all_required_batches_complete"):
                assert receipt[flag] is True,flag
        else:
            assert scope["selected_indices"]==list(d.provider_indices(role))
            assert receipt["runtime_counter_callbacks"]==40182 and receipt["runtime_actual_OWIN_deviations"]==39820
            assert receipt["all_pure_bindings_public_checked"] is True
            assert receipt["all_runtime_counter_callbacks_replayed"] is True
        for flag in ("all_native_interfaces_fresh","all_native_matchings_fresh",
                     "all_OWIN_deviations_actual","issued_state_mutations_rejected"):
            assert receipt[flag] is True,flag
    elif role in ("finite26","finite22","finite4"):
        assert receipt["format"]=="FORCED-H7-FINITE-COMPLETE-V1"
        assert receipt["complete_declared_domain"] is True and receipt["local_H7_only"] is True
        assert receipt["base_x"]==sorted(d.BASE) and receipt["before_o6"]==sorted(d.AFTER)
        expected={"finite26":(26,3104,3102,2886,216),"finite22":(22,15195,15078,2442,12636),
                  "finite4":(4,3932,3900,444,3456)}[role]
        assert tuple(receipt[key] for key in ("runtime_source_replies","runtime_finite_callbacks",
            "runtime_finite_terminals","public_pure_leaf_checks","public_OWIN_leaf_checks"))==expected
        assert receipt["scope"]["literal_indices"]==list(d.provider_indices(role))
        for flag in ("all_native_interfaces_fresh","all_native_matchings_fresh",
                     "all_pure_leaves_public_checked","all_OWIN_leaves_actual",
                     "all_runtime_callbacks_replayed","issued_state_mutations_rejected"):
            assert receipt[flag] is True,flag
        assert receipt["complete_broad_H7_source"] is False
    else:
        assert role=="narrow" and receipt["format"]=="FORCE30-FREE-O7-COMPLETE-V1"
        assert receipt["complete_local_H6_controller"] is True
        assert receipt["frame"]["base_x"]==sorted(d.BASE|{90})
        assert receipt["frame"]["before_o"]==sorted(d.AFTER)
        assert receipt["raw_positions"]==receipt["nonwinning_positions"]==6441
        assert receipt["direct_positions"]==6440 and receipt["finite_positions"]==1
        assert receipt["runtime_source_replies"]==6441
        assert receipt["runtime_finite_callbacks"]==220 and receipt["runtime_finite_terminals"]==219
        for flag in ("all_selected_matchings_fresh","all_direct_certificates_public_checked",
                     "all_finite_leaves_public_checked","all_actual_X7_nonwinning",
                     "all_child_payload_identities_preserved","all_ordinary_terminal_guards_checked"):
            assert receipt[flag] is True,flag

def provider_module(spec,role):
    sys.dont_write_bytecode=True
    item=spec["providers"][role]
    directory=relative(item["prefix"],existing=False)
    name="_o30_h64_completed_"+role+"_v1"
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
    assert value["format"]=="O30-H6-4-GEOMETRY-V1" and value["frame"]==d.frame()
    return value

def rss():
    pages=int(Path("/proc/self/statm").read_text().split()[1])
    value=pages*os.sysconf("SC_PAGE_SIZE")//1024
    assert value<=245760,("O30 subset wrapper RSS cap",value)
    return value

def expected_fixture_plan(spec):
    pin=spec["expected_fixture_plan"]
    assert meta(relative(pin["path"]))==part(pin)
    value=load(relative(pin["path"]))
    assert value["format"]=="O30-H6-4-FIXTURE-PLAN-V1"
    assert len(value["fixtures"])==FIXTURES
    return value["fixtures"]

def runtime_roots(number):
    assert type(number) is int and 0<=number<RUNTIME_BATCHES
    return d.ROOT_ROWS[number*RUNTIME_BATCH_SIZE:min((number+1)*RUNTIME_BATCH_SIZE,4)]

def expected_interfaces(spec):
    pin=spec["expected_interfaces"]
    assert meta(relative(pin["path"]))==part(pin)
    value=load(relative(pin["path"]))
    assert value["format"]=="O30-H6-4-INTERFACE-EXPECTATIONS-V1"
    assert value["runtime_H6_starts"]==4 and value["runtime_X7_interfaces"]==452
    assert len(value["runtime_batches"])==RUNTIME_BATCHES
    assert value["fixture_plan"]==part(spec["expected_fixture_plan"])
    return value
