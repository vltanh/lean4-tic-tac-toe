"""Bounded byte export for the additional341 ordinary wrapper; no strategy imports."""
if not __debug__:
    raise RuntimeError("Assertions required")
import base64
import fcntl
import gzip
import hashlib
import os
from pathlib import Path
import re
if __package__:
    from . import common as b
else:
    import common as b
HERE,ROOT=b.HERE,b.ROOT
WORKFLOW=".github/workflows/alternate30_direct341_h6_adapter001.yml"
OUTPUTS=("geometry.json","runtime.json","default_contract.json","verified.json",
         "source.json","driver_report.json","termination_preflight.json","verify.log","failure.txt")
REQUIRED=set(OUTPUTS)-{"failure.txt"}
LIMITS={"files":12,"file_bytes":1<<20,"member_bytes":4<<20,"bundle_bytes":6<<20,
        "gzip_bytes":2<<20,"base64_characters":3<<20,"chunk_characters":8192}
GATE_LIMITS={"wall_seconds":1860,"process_group_rss_kib":245760,
             "address_bytes":512<<20,"log_bytes":512<<10}

def pin(raw):
    return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}

def launch_contract(expected):
    path=HERE/"launch.json"
    assert b.meta(path)["sha256"]==expected
    launch=b.load(path,64<<10)
    assert launch["format"]=="ALTERNATE30-DIRECT341-H6-LAUNCH-V1"
    assert launch["prefix"]==str(HERE.relative_to(ROOT))
    assert launch["workflow_path"]==WORKFLOW
    assert launch["authority"]==b.meta(HERE/"authority.json")
    assert launch["gate_limits"]==GATE_LIMITS and launch["export_limits"]==LIMITS
    assert launch["input_counts"]=={"initial":52,"receipt":54,"default":55}
    own={str((HERE/n).relative_to(ROOT)) for n in ("driver.py","delivery.py")}
    assert set(launch["files"])==own
    b.recheck(launch["files"])
    assert launch["complete_local_H6_controller"] is False
    assert launch["whole_H6_router_complete"] is False
    assert launch["ordinary_opening_complete"] is False and launch["concrete_Lean_instance"] is False
    return launch

def source_identity(launch,out):
    assert out.resolve()==out and out.parent==HERE/"runs"
    run=int(os.environ["GITHUB_RUN_ID"]);attempt=int(os.environ["GITHUB_RUN_ATTEMPT"])
    head=os.environ["GITHUB_SHA"]
    assert run>0 and attempt>0 and re.fullmatch(r"[a-f0-9]{40}",head)
    assert out.name==f"actions-{run}-{attempt}"
    return {"format":"ALTERNATE30-DIRECT341-H6-SOURCE-RUN-V1","run_id":run,"run_attempt":attempt,
            "head_sha":head,"workflow_path":WORKFLOW,"output":str(out.relative_to(ROOT)),
            "authority":b.meta(HERE/"authority.json"),"launch":b.meta(HERE/"launch.json"),
            "frame":b.d.frame(),"completed_child_required":True,
            "whole_H6_router_complete":False,"ordinary_opening_complete":False,
            "concrete_Lean_instance":False}

def validate_completed(spec,out):
    # Exact receipt/closure checks only; the isolated verifier exercises the ordinary API.
    dep,_=b.dependency(spec)
    initial=b.merge(b.own_inputs(spec),dep["proof_inputs"])
    assert len(initial)==52
    b.recheck(initial)
    assert b.meta(out/"verified.json")==b.meta(HERE/"verified.json")
    report=b.load(HERE/"verified.json",1<<20)
    assert report["format"]=="ALTERNATE30-DIRECT341-H6-COMPLETE-V1"
    assert report["complete_local_H6_controller"] is True and report["frame"]==b.d.frame()
    for k in ("whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance",
              "child_certificates_replayed"):
        assert report[k] is False,k
    for k,v in {"runtime_H6_starts":341,"runtime_X7_interfaces":38533,
                "direct_interfaces":38533,"runtime_outside_domain_rejections":6214,
                "max_start_remaining":1,"first_interface_OWIN":0}.items():
        assert type(report[k]) is int and report[k]==v,k
    flags=("all_child_payload_identities_preserved","ordinary_terminal_timing_checked",
           "closed_foreign_and_fabricated_states_rejected","mutated_payload_rejected",
           "authenticated_parent_bridge_checked","runtime_restored_after_nested_exception",
           "premature_DRAW_rejected","actual_X_win_rejected_before_child_reply",
           "completed_child_required_in_verifier","child_validity_inherited_from_completed_receipt")
    for k in flags:assert report[k] is True,k
    assert report["geometry_transcript"]==b.d.GEOMETRY_TRANSCRIPT
    assert report["handoff_sha256"]==spec["expected"]["handoff_sha256"]
    assert report["completed_child_inputs"]==b.merge(dep["proof_inputs"])
    assert re.fullmatch(r"[a-f0-9]{64}",report["fixture_step_sha256"])
    outputs={str((out/n).relative_to(ROOT)):b.meta(out/n) for n in ("geometry.json","runtime.json")}
    assert report["gate_outputs"]==outputs
    pins=b.merge(initial,outputs)
    assert len(pins)==54 and report["proof_inputs"]==pins
    b.recheck(pins)

    geometry=b.load(out/"geometry.json",1<<20)
    assert geometry["format"]=="ALTERNATE30-DIRECT341-H6-GEOMETRY-V1"
    assert geometry["frame"]==b.d.frame() and geometry["proof_inputs"]==initial
    assert geometry["admitted_indices"]==list(b.d.ADMITTED)
    for k,v in {"raw_guard_positions":6555,"admitted_positions":341,"outside_guard_domain":6214,
                "X7_interfaces":38533,"actual_X6_wins":0,"actual_X7_wins":0,"actual_prior_O_wins":0}.items():
        assert type(geometry[k]) is int and geometry[k]==v,k
    for k in ("all_O6_replies_legal","all_H6_initial_X_threats_empty",
              "all_X7_children_selected","independent_endpoint_lines_match"):
        assert geometry[k] is True,k
    assert geometry["child_multiplicity"]=={"0":222588,"1":10540,"2":13338,"3":439}
    assert geometry["interface_transcript"]==b.d.GEOMETRY_TRANSCRIPT
    assert type(geometry["forced_X7_interfaces"]) is int and 0<=geometry["forced_X7_interfaces"]<=12

    runtime=b.load(out/"runtime.json",1<<20)
    assert runtime["format"]=="ALTERNATE30-DIRECT341-H6-RUNTIME-V1"
    assert runtime["frame"]==b.d.frame() and runtime["proof_inputs"]==initial
    for k in ("runtime_H6_starts","runtime_X7_interfaces","direct_interfaces",
              "runtime_outside_domain_rejections","max_start_remaining","first_interface_OWIN",
              "geometry_transcript","handoff_sha256","fixture_step_sha256","ordinary_fixtures"):
        assert runtime[k]==report[k],k
    for k in flags:
        if k in ("completed_child_required_in_verifier","child_validity_inherited_from_completed_receipt"):continue
        assert runtime[k] is report[k] is True,k
    assert runtime["source_opaque_public_payloads"]==38533
    forced=runtime["forced_interfaces"]
    assert isinstance(forced,list) and len(forced)==geometry["forced_X7_interfaces"]
    assert forced==sorted(forced) and len({tuple(row) for row in forced})==len(forced)
    for index,xp,child,q in forced:
        assert all(type(v) is int for v in (index,xp,child,q))
        assert index in b.d.ADMITTED_SET
        x=b.d.decode(index);assert xp in b.d.BOARD-x-b.d.AFTER
        xx=x|{xp};assert child==b.d.child_index(xx) and b.d.holes(xx,b.d.AFTER)=={q}
    loaded=runtime["loaded_repository_python"]
    assert loaded==sorted(set(loaded)) and all(n in initial and n.endswith(".py") for n in loaded)
    assert {str((HERE/n).relative_to(ROOT)) for n in ("domains.py","common.py","source.py","verify.py")}<=set(loaded)
    fixtures=runtime["ordinary_fixtures"];assert len(fixtures)==32
    for ordinal,f in enumerate(fixtures):
        assert set(f)=={"H6_index","first_X7","reverse","calls","result"}
        assert type(f["calls"]) is int and type(f["reverse"]) is bool
        index=b.d.ADMITTED[ordinal*341//32];x=b.d.decode(index)
        assert f["H6_index"]==index and f["reverse"]==bool(ordinal%2)
        assert f["first_X7"]==sorted(b.d.BOARD-x-b.d.AFTER,reverse=f["reverse"])[0]
        assert (f["result"]=="OWIN" and 1<=f["calls"]<=56) or (f["result"]=="DRAW" and f["calls"]==57)
    assert runtime["fixture_opaque_public_payloads"]==sum(f["calls"]-(f["result"]=="DRAW") for f in fixtures)
    default=b.load(out/"default_contract.json",1<<20)
    assert default["format"]=="ALTERNATE30-DIRECT341-H6-DEFAULT-CHECK-V1"
    assert default["actual_no_argument_constructor_checked"] is True
    assert default["starts_checked"]==341 and default["handoffs_checked"]==1
    for k in ("whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"):
        assert default[k] is False
    receipt_pin=b.meta(HERE/"verified.json");assert default["receipt"]==receipt_pin
    final=b.merge(pins,{str((HERE/"verified.json").relative_to(ROOT)):receipt_pin})
    assert len(final)==55 and default["proof_inputs"]==final
    b.recheck(final)
    return report

def validate_driver(out,source_record):
    driver=b.load(out/"driver_report.json",1<<20)
    assert driver["format"]=="ALTERNATE30-DIRECT341-H6-DRIVER-V1"
    assert driver["source"]==source_record and driver["frame"]==b.d.frame()
    assert driver["failed"] is False and driver["complete_local_H6_controller"] is True
    assert driver["all_managed_children_stopped_before_export"] is True and driver["unreaped_children"]==[]
    assert driver["artifact_downloads"]==0 and driver["child_archives_replayed"] is False
    assert driver["whole_H6_router_complete"] is False and driver["ordinary_opening_complete"] is False
    assert len(driver["phases"])==1
    phase=driver["phases"][0]
    for k,v in {"name":"verify","wall_cap_seconds":1860,"rss_cap_kib":245760,
                "address_cap_bytes":512<<20,"log_cap_bytes":512<<10,"returncode":0,
                "stop_reason":None,"all_children_stopped":True}.items():
        assert phase[k]==v,k
    assert phase["log"]==b.meta(out/"verify.log")
    assert 0<=phase["peak_process_group_rss_kib"]<=245760
    assert 0<=phase["seconds"]<=1890
    assert b.load(out/"termination_preflight.json")=={"registration":True,"wait":True,
        "all_children_reaped":True,"source_or_search_executed":False}

def export(spec,launch,out):
    assert out.resolve()==out and out.parent==HERE/"runs" and out.is_dir()
    with (HERE/"writer.lock").open("a") as lock:
        fcntl.flock(lock,fcntl.LOCK_SH|fcntl.LOCK_NB)
        assert b.authority()==spec
        assert launch_contract(b.meta(HERE/"launch.json")["sha256"])==launch
        source_record=source_identity(launch,out)
        assert b.load(out/"source.json",64<<10)==source_record
        completed=False;validation_error=None
        try:
            validate_completed(spec,out)
            validate_driver(out,source_record)
            completed=True
        except (AssertionError,ValueError,KeyError,TypeError,OSError) as exc:
            validation_error={"type":type(exc).__name__,"message":str(exc)[:500]}
        paths={}
        for name in OUTPUTS:
            path=out/name
            if path.exists():
                assert path.is_file() and not path.is_symlink()
                paths[str(path.relative_to(ROOT))]=path
        if completed:
            assert {p.name for p in paths.values()}==REQUIRED
            paths[str((HERE/"verified.json").relative_to(ROOT))]=HERE/"verified.json"
        assert len(paths)<=LIMITS["files"]
        assert not any(p.is_symlink() or p.is_dir() for p in out.iterdir())
        assert {p.name for p in out.iterdir()}<=set(OUTPUTS)
        files={};total=0
        for name,path in sorted(paths.items()):
            size=path.stat().st_size
            assert size<=LIMITS["file_bytes"] and total+size<=LIMITS["member_bytes"]
            with path.open("rb") as stream:
                raw=stream.read(LIMITS["file_bytes"]+1)
            assert len(raw)==size
            files[name]={**pin(raw),"base64":base64.b64encode(raw).decode("ascii")}
            total+=size
        # A partial export never contains the global default receipt.
        assert (str((HERE/"verified.json").relative_to(ROOT)) in files)==completed
        manifest={"format":"ALTERNATE30-DIRECT341-H6-EXPORT-MANIFEST-V1","source":source_record,
            "authority":b.meta(HERE/"authority.json"),"launch":b.meta(HERE/"launch.json"),
            "output":str(out.relative_to(ROOT)),"files":{n:b.part(v) for n,v in files.items()},
            "member_bytes":total,"complete_local_H6_controller":completed,
            "validation_error":validation_error,"initial_inputs":52,"receipt_inputs":54,
            "default_inputs":55,"export_limits":LIMITS,
            "whole_H6_router_complete":False,"ordinary_opening_complete":False,
            "concrete_Lean_instance":False}
        bundle={"format":"ALTERNATE30-DIRECT341-H6-EXPORT-BUNDLE-V1","manifest":manifest,"members":files}
        raw=b.encoded(bundle)
        assert len(raw)<=LIMITS["bundle_bytes"]
        compressed=gzip.compress(raw,compresslevel=6,mtime=0)
        assert len(compressed)<=LIMITS["gzip_bytes"]
        text=base64.b64encode(compressed).decode("ascii")
        assert len(text)<=LIMITS["base64_characters"]
        header={"format":"ALTERNATE30-DIRECT341-H6-EXPORT-LOG-V1","gzip":pin(compressed),"raw":pin(raw),
                "members":len(files),"member_bytes":total,"chunk_characters":8192,
                "complete_local_H6_controller":completed}
        lines=["DIRECT341_H6_BEGIN "+b.encoded(header).decode().rstrip("\n")]
        for index,start in enumerate(range(0,len(text),8192)):
            lines.append(f"DIRECT341_H6_CHUNK {index} "+text[start:start+8192])
        lines.append("DIRECT341_H6_END "+hashlib.sha256(compressed).hexdigest())
        emission="\n".join(lines)+"\n"
        assert len(emission.encode())<=LIMITS["base64_characters"]+(64<<10)
        print(emission,end="",flush=True)
        fcntl.flock(lock,fcntl.LOCK_UN)
        return manifest
