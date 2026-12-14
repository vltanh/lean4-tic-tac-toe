"""Authenticate five accepted H6 providers and their complete default input union."""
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
OWN=("__init__.py","domains.py","common.py","source.py","verify.py","driver.py","delivery.py")
ROLES=d.ROLES
BOUNDARY_COUNTS={"o30":337,"o30_3100":391,"narrow90":37,"shared9":55,"family44":43}
EXPECTED_STATIC_COUNT=520
EXPECTED_INITIAL_COUNT=521
MAX_REMAINING={"o30":3,"o30_3100":3,"narrow90":2,"shared9":113,"family44":113}
RANK_SEMANTICS={role:("actual_free_cells" if role in d.EARLY_ROLES else "finite_stage_then_pure") for role in ROLES}
PREFIX_BASE="exploration/recovered_second_frontier001/root_shared_early0_001/"
PREFIXES={"o30":PREFIX_BASE+"alternate30_h6_subset2552_controller001",
          "o30_3100":PREFIX_BASE+"alternate30_h6_additional3100_controller001",
          "narrow90":PREFIX_BASE+"narrow90_h6_adapter001",
          "shared9":PREFIX_BASE+"early104_shared9_source001",
          "family44":PREFIX_BASE+"early104_family44_source001"}
DEFAULT_FORMATS={"o30":"O30-H6-2552-DEFAULT-V1","o30_3100":"O30-H6-3100-DEFAULT-V1",
    "shared9":"EARLY104-SHARED9-DEFAULT-V1","family44":"EARLY104-FAMILY44-DEFAULT-V1"}
OUTPUTS=("geometry.json","runtime.json",*(f"fixtures{i:03d}.json" for i in range(d.FIXTURE_BATCHES)),"guards.json")
COMPLETION_FLAGS=("all_start_boards_and_O5_legal","all_legal_X6_interfaces_checked",
    "all_earlier_terminals_checked","all_child_payload_identities_preserved",
    "inherited_policy_methods_unchanged","closed_foreign_and_fabricated_states_rejected",
    "runtime_restored_after_nested_exception","completed_children_required_in_verifier",
    "ordinary_terminal_timing_checked","issued_state_and_descendant_mutations_rejected",
    "all_role_hooks_authenticated","full_board_DRAW_guard_checked",
    "fresh_explicit_and_default_constructors_checked","actual_free_cell_rank_checked",
    "heterogeneous_child_state_contracts_checked","early_virtual_descendant_seals_checked",
    "shared_family_identity_checked","all_reachable_finite_prefixes_checked",
    "sequential_closed_family_disposal_checked",
    "failed_constructor_probe_disposal_checked","aggregate_reduction_without_live_family",
    "phase_envelopes_released_after_validation")
def encoded(value):return d.encoded(value)
def read(raw):
    def unique(pairs):
        result=dict(pairs);assert len(result)==len(pairs),"Duplicate JSON key";return result
    def bad(value):raise ValueError(value)
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)
def part(pin):
    assert isinstance(pin,dict)
    assert type(pin["bytes"]) is int and 0<=pin["bytes"]<=512<<20
    digest=pin["sha256"]
    assert isinstance(digest,str) and len(digest)==64 and set(digest)<=set("0123456789abcdef")
    return {"bytes":pin["bytes"],"sha256":digest}
def meta(path):
    path=Path(path);assert path.is_file() and not path.is_symlink()
    h=hashlib.sha256();size=0
    with path.open("rb") as stream:
        for raw in iter(lambda:stream.read(1<<20),b""):
            h.update(raw);size+=len(raw);assert size<=512<<20
    return {"bytes":size,"sha256":h.hexdigest()}
def relative(name,existing=True):
    assert isinstance(name,str) and name and not Path(name).is_absolute()
    assert str(Path(name))==name and ".." not in Path(name).parts and "\\" not in name
    path=ROOT/name;assert path.resolve()==path and not path.is_symlink()
    if existing:assert path.is_file()
    return path
def load(path,limit=16<<20):
    path=Path(path);assert path.is_file() and not path.is_symlink() and path.stat().st_size<=limit
    with path.open("rb") as stream:raw=stream.read(limit+1)
    assert len(raw)<=limit;return read(raw)
def merge(*maps):
    result={}
    for pins in maps:
        assert isinstance(pins,dict)
        for name,pin in pins.items():
            relative(name,False);value=part(pin)
            if name in result:assert result[name]==value,("Conflicting input",name)
            result[name]=value
    return dict(sorted(result.items()))
def recheck(pins):
    for name,pin in pins.items():assert meta(relative(name))==part(pin),name
def loaded_bound(pins):
    result=[]
    for module in tuple(sys.modules.values()):
        filename=getattr(module,"__file__",None)
        if not filename:continue
        path=Path(filename).resolve()
        if path.suffix==".py" and path.is_relative_to(ROOT):
            name=str(path.relative_to(ROOT));assert pins.get(name)==meta(path),("Unbound repository module",name)
            result.append(name)
    return sorted(set(result))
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
    assert all(type(n) is int and n>0 for n in BOUNDARY_COUNTS.values()),"Unbound completed-child default"
    assert type(EXPECTED_STATIC_COUNT) is int and type(EXPECTED_INITIAL_COUNT) is int,"Unbound parent input union"
    spec=load(path)
    assert spec["format"]=="H5-44-84-PAIR-AUTHORITY-V1" and spec["bound_completed_children"] is True
    assert spec["prefix"]==str(HERE.relative_to(ROOT)) and spec["frame"]==d.frame()
    assert spec["all_logical_inputs_present_before_execution"] is True
    for key in ("whole_H5_router_complete","ordinary_opening_complete","concrete_Lean_instance"):assert spec[key] is False
    assert set(spec["code"])=={str((HERE/name).relative_to(ROOT)) for name in OWN}
    assert set(spec["providers"])==set(ROLES)
    required=set(spec["code"])
    for name,pin in spec["code"].items():assert part(spec["files"][name])==part(pin)
    for name in spec["absent_initializers"]:assert not relative(name,False).exists()
    for role,item in spec["providers"].items():
        assert set(item)=={"prefix","module","code","dependency"}
        assert item["prefix"]==PREFIXES[role] and item["module"]=="source"
        for name in ("__init__.py","common.py","domains.py","source.py"):
            path=item["prefix"]+"/"+name;assert path in item["code"]
        for path,pin in item["code"].items():
            assert path.startswith(item["prefix"]+"/") and part(spec["files"][path])==part(pin)
        path=item["dependency"]["path"]
        assert path==str((HERE/"dependencies"/(role+".json")).relative_to(ROOT))
        assert part(spec["files"][path])==part(item["dependency"])
        required.add(path);required.update(load(relative(path))["proof_inputs"])
    for field in ("expected_geometry","expected_fixture_plan"):
        pin=spec[field];assert part(spec["files"][pin["path"]])==part(pin);required.add(pin["path"])
    assert set(spec["files"])==required and len(required)==EXPECTED_STATIC_COUNT
    recheck(spec["files"]);return spec
def own_inputs(spec):
    result=merge(spec["files"]);result[str((HERE/"authority.json").relative_to(ROOT))]=meta(HERE/"authority.json")
    assert len(result)==EXPECTED_INITIAL_COUNT;return dict(sorted(result.items()))
def check_receipt(role,report):
    assert report["complete_local_H6_controller"] is True
    for key in ("whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"):assert report[key] is False
    if role=="shared9":
        assert report["format"]=="EARLY104-SHARED9-COMPLETE-V1" and report["complete_source"] is True
        assert report["rank_semantics"]=="actual_free_cells" and report["max_start_remaining"]==113
        assert report["runtime_H6_starts"]==18 and report["runtime_H7_interfaces"]==2034
        assert report["runtime_initial_counter_interfaces"]==1998
        assert report["canonical_H6_starts"]==9 and report["canonical_H7_interfaces"]==1017
        assert report["canonical_initial_counter_interfaces"]==999
        assert report["pure_bindings"]==2862 and report["family_pure_bindings"]==2970
        assert report["mirrored_pure_bindings"]==2862 and report["mirrored_actual_certificate_checks"]==3402
        assert report["selected_supports"]==report["used_supports"]==540
        assert report["public_batches"]==5 and report["runtime_batches"]==9
        assert report["pure_full_board_fixture_count"]==540 and report["ordinary_counter_fixture_count"]==999
        assert report["pure_fixture_steps"]==29536
        assert report["initial_counter_cases"]=={"endpoint":18,"equal":558,"unequal":423,"full_pass":0}
        assert report["initial_unequal_safeNext_checks"]==46530 and report["pending_counter_callbacks"]==46107
        assert report["pending_actual_OWIN"]==45684 and report["pending_pure_handoffs"]==423
        scope=report["scope"]
        assert scope["family_values"]==list(d.SHARED_SOURCE_VALUES) and scope["families"]==d.SHARED_FAMILIES
        assert scope["supported_H6_roots"]==18 and scope["unique_selected_shared_boards"]==2862
        assert scope["per_family_selected_bindings"]==2970 and scope["shared_degree"]==2
        assert scope["special_X7"]==90 and scope["special_O7"]==30 and scope["counter_endpoints"]==[32,34]
        assert scope["rank_semantics"]=="actual_free_cells" and scope["max_start_remaining"]==113
        mirror=report["mirrored"]
        assert mirror["runtime_H6_starts"]==9 and mirror["runtime_H7_interfaces"]==1017
        assert mirror["runtime_initial_counter_interfaces"]==999 and mirror["ordinary_counter_fixture_count"]==999
        for key in ("actual_free_cell_rank_checked","all_mirrored_actual_X_before_O_checked","exact_XY_state_projection_checked"):
            assert mirror[key] is True,key
        for key in ("all_local_games_fresh","all_native_matchings_fresh","all_public_bindings_fresh",
                    "ordinary_X_before_O_checked","virtual_O_wins_do_not_stop","equal_preview_invariant_checked",
                    "unequal_preview_safeNext_checked","full_virtual_pass_guard_checked",
                    "all_initial_interfaces_replayed","actual_free_cell_rank_checked",
                    "opaque_descendant_identity_preserved","issued_state_mutations_rejected",
                    "runtime_restored_after_nested_exception","ordinary_terminal_stops",
                    "XY_projection_checked","mirrored_native_matchings_fresh","mirrored_certificates_fresh",
                    "mirrored_initial_interfaces_replayed","mirrored_ordinary_fullplays_checked",
                    "mirrored_issued_state_guards_checked","family_identity_checked"):
            assert report[key] is True,key
        assert report["runtime_access_scope"]=="authenticated_cache_inside_bounded_phases"
        assert report["strict_rehash_at_every_runtime_callback"] is False
        assert report["candidate_validity_inherited"] is False and report["saved_candidate_selector_used"] is False
        return
    if role=="family44":
        assert report["format"]=="EARLY104-FAMILY44-COMPLETE-V1" and report["complete_source"] is True
        assert report["rank_semantics"]=="actual_free_cells" and report["max_start_remaining"]==113
        assert report["runtime_H6_starts"]==2 and report["runtime_H7_interfaces"]==226
        assert report["runtime_initial_counter_interfaces"]==222
        assert report["canonical_H6_starts"]==1 and report["canonical_H7_interfaces"]==113
        assert report["canonical_initial_counter_interfaces"]==111
        assert report["pure_bindings"]==330 and report["family_pure_bindings"]==330
        assert report["mirrored_pure_bindings"]==330 and report["mirrored_actual_certificate_checks"]==449
        assert report["selected_supports"]==report["used_supports"]==119
        assert report["public_batches"]==1 and report["runtime_batches"]==1
        assert report["pure_full_board_fixture_count"]==119 and report["ordinary_counter_fixture_count"]==111
        assert report["pure_fixture_steps"]==6508
        assert report["initial_counter_cases"]=={"endpoint":2,"equal":74,"unequal":35,"full_pass":0}
        assert report["initial_unequal_safeNext_checks"]==3850 and report["pending_counter_callbacks"]==3815
        assert report["pending_actual_OWIN"]==3780 and report["pending_pure_handoffs"]==35
        scope=report["scope"]
        assert scope["family_values"]==list(d.FAMILY44_SOURCE_VALUES) and scope["families"]==d.FAMILY44_FAMILIES
        assert scope["supported_H6_roots"]==2 and scope["unique_selected_shared_boards"]==330
        assert scope["per_family_selected_bindings"]==330 and scope["shared_degree"]==2
        assert scope["special_X7"]==90 and scope["special_O7"]==30 and scope["counter_endpoints"]==[32,34]
        assert scope["rank_semantics"]=="actual_free_cells" and scope["max_start_remaining"]==113
        mirror=report["mirrored"]
        assert mirror["runtime_H6_starts"]==1 and mirror["runtime_H7_interfaces"]==113
        assert mirror["runtime_initial_counter_interfaces"]==111 and mirror["ordinary_counter_fixture_count"]==111
        for key in ("actual_free_cell_rank_checked","all_mirrored_actual_X_before_O_checked","exact_XY_state_projection_checked"):
            assert mirror[key] is True,key
        for key in ("all_local_games_fresh","all_native_matchings_fresh","all_public_bindings_fresh",
                    "ordinary_X_before_O_checked","virtual_O_wins_do_not_stop","equal_preview_invariant_checked",
                    "unequal_preview_safeNext_checked","full_virtual_pass_guard_checked",
                    "all_initial_interfaces_replayed","actual_free_cell_rank_checked",
                    "opaque_descendant_identity_preserved","issued_state_mutations_rejected",
                    "runtime_restored_after_nested_exception","ordinary_terminal_stops",
                    "XY_projection_checked","mirrored_native_matchings_fresh","mirrored_certificates_fresh",
                    "mirrored_initial_interfaces_replayed","mirrored_ordinary_fullplays_checked",
                    "mirrored_issued_state_guards_checked","family_identity_checked"):
            assert report[key] is True,key
        assert report["runtime_access_scope"]=="authenticated_cache_inside_bounded_phases"
        assert report["strict_rehash_at_every_runtime_callback"] is False
        assert report["candidate_validity_inherited"] is False and report["saved_candidate_selector_used"] is False
        return
    assert report["child_certificates_replayed"] is False
    for key in ("all_child_payload_identities_preserved","ordinary_terminal_timing_checked",
                "closed_foreign_and_fabricated_states_rejected","runtime_restored_after_nested_exception"):
        assert report[key] is True,key
    if role in d.FIXED_ROLES:
        roots,interfaces={"o30":(2552,288376),"o30_3100":(3100,350300)}[role]
        assert report["format"]==f"O30-H6-{roots}-COMPLETE-V1" and report["complete_source"] is True
        assert report["runtime_H6_starts"]==roots and report["runtime_X7_interfaces"]==interfaces
        assert report["max_start_remaining"]==3
        assert report["child_validity_inherited_from_completed_receipts"] is True
        assert report["issued_state_and_descendant_mutations_rejected"] is True
        assert report["frame"]=={"base_x":[0,1,60,120],"before_o5":[4,31,33,62,91],"selected_O6":30,
            "global_base_x":[0,1,120],"global_raw_positions":260130,"local_pair_positions":6555,"selected_H6_roots":roots}
    else:
        assert role=="narrow90" and report["format"]=="NARROW90-ORDINARY-H6-COMPLETE-V1"
        assert report["runtime_H6_starts"]==114 and report["runtime_X7_interfaces"]==12882
        assert report["direct_interfaces"]==12880 and report["finite_interfaces"]==2
        assert report["finite_callbacks_checked"]==222 and report["max_start_remaining"]==2
        assert report["child_validity_inherited_from_completed_receipt"] is True
        assert report["mutated_legacy_payload_rejected"] is True
        assert report["frame"]=={"admitted_H6":114,"base_x6":[0,1,30,60,120],"before_o5":[4,31,33,62,91],
            "child_H7":6441,"each_child_multiplicity":2,"legal_X7_interfaces":12882,"local_H6_only":True,
            "raw_H6":115,"reply_o6":90,"whole_H6_router_complete":False}
def dependency(spec,role):
    item=spec["providers"][role];path=item["dependency"]["path"]
    assert meta(relative(path))==part(item["dependency"])
    assert part(spec["files"][path])==part(item["dependency"])
    dep=load(relative(path))
    assert set(dep)=={"format","role","prefix","module","accepted_completed_source","authority",
                     "default_descriptor","receipt","proof_inputs"}
    assert dep["format"]=="H5-44-84-PAIR-COMPLETED-H6-PREMISE-V1"
    assert dep["role"]==role and dep["prefix"]==item["prefix"] and dep["module"]=="source"
    assert dep["accepted_completed_source"] is True
    pins=merge(dep["proof_inputs"]);assert len(pins)==BOUNDARY_COUNTS[role]
    assert dep["authority"]["path"]==item["prefix"]+"/authority.json"
    for field in ("authority","receipt"):
        pin=dep[field];assert pin["path"].startswith(item["prefix"]+"/")
        assert meta(relative(pin["path"]))==part(pin) and pins[pin["path"]]==part(pin)
    for name,pin in item["code"].items():assert pins[name]==part(pin)
    report=load(relative(dep["receipt"]["path"]));check_receipt(role,report)
    expected=merge(report["proof_inputs"],{dep["receipt"]["path"]:dep["receipt"]})
    if role!="narrow90":
        pin=dep["default_descriptor"];assert pin["path"]==item["prefix"]+"/complete.json"
        assert meta(relative(pin["path"]))==part(pin) and pins[pin["path"]]==part(pin)
        descriptor=load(relative(pin["path"]))
        assert descriptor["format"]==DEFAULT_FORMATS[role]
        assert descriptor["authority"]==part(dep["authority"]) and descriptor["verified"]==part(dep["receipt"])
        assert dep["receipt"]["path"]==descriptor["root"]+"/verified.json"
        assert relative(descriptor["root"],False).is_relative_to(ROOT/item["prefix"]/"runs")
        expected=merge(expected,{pin["path"]:pin})
    else:
        assert dep["default_descriptor"] is None
        assert dep["receipt"]["path"]==item["prefix"]+"/verified.json"
    assert pins==expected;recheck(pins);return dep,report
def provider_module(spec,role):
    sys.dont_write_bytecode=True;item=spec["providers"][role];directory=relative(item["prefix"],False)
    name="_h5_44_84_pair_completed_"+role+"_v1"
    if name not in sys.modules:
        initializer=directory/"__init__.py"
        package_spec=importlib.util.spec_from_file_location(name,initializer,submodule_search_locations=[str(directory)])
        assert package_spec is not None and package_spec.loader is not None
        package=importlib.util.module_from_spec(package_spec);sys.modules[name]=package
        try:package_spec.loader.exec_module(package)
        except BaseException:sys.modules.pop(name,None);raise
    else:assert Path(sys.modules[name].__file__).resolve()==directory/"__init__.py"
    api=importlib.import_module(name+".source")
    assert Path(api.__file__).resolve()==directory/"source.py"
    assert set(api.d.LINES)==set(d.LINES);return api
def public(pins,cached=None):
    sys.dont_write_bytecode=True
    sys.path[:0]=[str(CASE),str(CASE/"strategy_extensions")]
    from last4_early104_guards import runtime
    assert Path(runtime.__file__).resolve()==CASE/"last4_early104_guards/runtime.py"
    assert set(map(frozenset,runtime.proof.v.LINES))==set(d.LINES)
    if cached is not None:assert runtime is cached
    loaded_bound(pins);return runtime
def expected_geometry(spec):
    pin=spec["expected_geometry"];assert meta(relative(pin["path"]))==part(pin)
    value=load(relative(pin["path"]))
    assert value["format"]=="H5-44-84-PAIR-GEOMETRY-V1" and value["frame"]==d.frame()
    return value
def expected_fixtures(spec):
    pin=spec["expected_fixture_plan"];assert meta(relative(pin["path"]))==part(pin)
    value=load(relative(pin["path"]))
    assert value["format"]=="H5-44-84-PAIR-FIXTURE-PLAN-V1" and value["frame"]==d.frame()
    assert value["ordinary_fixture_count"]==d.ORDINARY_FIXTURES;return value
def receipt_inputs(spec,out):
    return merge(own_inputs(spec),{str((out/name).relative_to(ROOT)):meta(out/name) for name in OUTPUTS})
def scope(spec):return spec["frame"]
def rss():
    import resource
    value=resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
    assert value<=245760,("RSS bound",value);return value
