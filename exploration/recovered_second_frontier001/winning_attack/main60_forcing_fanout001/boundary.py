"""Exact immutable input lease and actual admission for the main60 seed fanout."""
if not __debug__:
    raise RuntimeError("Assertions required")
from contextlib import contextmanager
import gc
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import signal
import sys
import geometry as g

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
FRAME="960fe8dbe1d9d637abd6f27e9c6e95fef6d6dd7af25a18130d3e410852c05e31"
PLANNING_CHECKPOINT="12a41752e3cb5d1d96acf943a3686fe8bae5d62b"
LIMITS={"rss_kib":245760,"bootstrap_seconds":300,"preflight_seconds":600,
        "reconstruction_seconds":900,"materialization_seconds":900,
        "cold_seconds":1800,"export_seconds":300,"maximum_parents":128,"native_queries":0}

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def read(raw):
    def unique(pairs):
        out=dict(pairs);assert len(out)==len(pairs),"Duplicate JSON key"
        return out
    def bad(value):
        raise ValueError(value)
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)

def load(path,limit=32<<20):
    path=Path(path);assert path.is_file() and not path.is_symlink()
    assert path.stat().st_size<=limit
    return read(path.read_bytes())

def part(pin):
    return {k:pin[k] for k in ("bytes","sha256")}

def meta(path):
    path=Path(path);assert path.is_file() and not path.is_symlink()
    h=hashlib.sha256();size=0
    with path.open("rb") as f:
        for block in iter(lambda:f.read(1<<20),b""):
            h.update(block);size+=len(block)
    return {"bytes":size,"sha256":h.hexdigest()}

def safe(name):
    assert isinstance(name,str) and name and not Path(name).is_absolute()
    path=ROOT/name
    assert path.resolve()==path and path.is_file() and not path.is_symlink()
    return path

def exact(path,raw):
    path=Path(path);assert path.resolve().is_relative_to(ROOT)
    path.parent.mkdir(parents=True,exist_ok=True)
    with path.open("xb") as f:
        assert f.write(raw)==len(raw);f.flush();os.fsync(f.fileno())

def atomic(path,value):
    path=Path(path);assert path.resolve().is_relative_to(ROOT)
    path.parent.mkdir(parents=True,exist_ok=True)
    temporary=path.with_name(path.name+".next");raw=encoded(value)
    with temporary.open("wb") as f:
        assert f.write(raw)==len(raw);f.flush();os.fsync(f.fileno())
    os.replace(temporary,path)


def meta_bytes(raw):
    return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}

def authenticate(expected,batch):
    assert type(batch) is int and 0<=batch<24
    raw=(HERE/"authority.json").read_bytes()
    assert hashlib.sha256(raw).hexdigest()==expected
    spec=read(raw)
    assert spec["format"]=="MAIN60-FORCING-SEED-FANOUT-AUTHORITY-V1"
    assert spec["bound"] is True and spec["candidate_only"] is True and spec["complete_source"] is False
    assert spec["planning_checkpoint"]==PLANNING_CHECKPOINT
    assert spec["prefix"]==str(HERE.relative_to(ROOT))
    assert spec["base_x"]==sorted(g.BASE) and spec["before_o6"]==sorted(g.BEFORE)
    assert spec["limits"]==LIMITS and len(spec["runtime_copies"])==5
    assert isinstance(spec["pool"],dict) and spec["pool"]["source_checkpoint"]
    assert spec["pool"]["fresh_final_reconstruction_required"] is True
    for name,pin in spec["files"].items():
        assert set(pin) in ({"bytes","sha256"},{"bytes","sha256","git_blob"})
        path=safe(name);assert meta(path)==part(pin),name
        if "git_blob" in pin:
            raw=path.read_bytes()
            assert hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()==pin["git_blob"]
    for name in spec["absent_initializers"]:
        path=ROOT/name
        assert path.resolve()==path and not path.exists(),name
    spec["_batch"]=batch
    return spec

def inputs(spec):
    pins={n:part(p) for n,p in spec["files"].items()}
    pins[str((HERE/"authority.json").relative_to(ROOT))]=meta(HERE/"authority.json")
    return dict(sorted(pins.items()))

def recheck(pins):
    for n,p in pins.items():
        assert meta(safe(n))==p,n

def loaded_bound(pins):
    paths=set()
    for module in tuple(sys.modules.values()):
        raw=getattr(module,"__file__",None)
        if not raw:
            continue
        path=Path(raw).resolve()
        if path.is_relative_to(ROOT) and path.suffix==".py":
            name=str(path.relative_to(ROOT))
            assert pins.get(name)==meta(path),("Unbound imported code",name)
            paths.add(name)
    return sorted(paths)

def module(path,name):
    assert name not in sys.modules
    spec=importlib.util.spec_from_file_location(name,path)
    value=importlib.util.module_from_spec(spec);sys.modules[name]=value
    spec.loader.exec_module(value)
    return value

def validate_prior_pool(spec):
    """Authenticate failed XY data and its separate fresh-only receipt; no selector input."""
    p=spec["pool"]
    xy=module(safe(p["driver"]),"main60_pilot_xy_authority")
    old=xy.authenticate(p["authority_sha256"])
    assert xy.ROOT==ROOT and old["prefix"]==str(safe(p["authority"]).parent.relative_to(ROOT))
    fixed=xy.inputs(old)
    assert all(inputs(spec).get(n)==pin for n,pin in fixed.items())
    run=ROOT/p["run_prefix"]
    assert run.resolve()==run and run.is_relative_to(xy.HERE/"runs")
    provenance,copies=xy.copy_metadata(old,run)
    prep=load(safe(p["preparation"]))
    assert prep["format"]=="MAIN60-XY-PREPARATION-V1"
    assert prep["inputs"]==fixed and prep["copies"]==copies
    prior=xy.prior008(old)
    assert prep["prior008"]==prior
    prepared={**fixed,p["preparation"]:meta(safe(p["preparation"])),**copies}
    seed=load(safe(p["seed"]))
    assert seed["format"]=="MAIN60-XY-SEED-V1" and seed["inputs"]==prepared
    assert seed["original_records"]==35137 and seed["duplicate_originals"]==0
    assert seed["positive_seed"]==old["expected_positive"]
    assert seed["checkpoints"]==old["positive_checkpoints"]
    assert seed["saved_selector_or_worker_lease_seeded"] is False and seed["attempts_seeded"] is False
    census=load(safe(p["census"]))
    assert census["format"]=="MAIN60-XY-FRESH-CENSUS-V1"
    assert census["candidate_only"] is True and census["complete_source"] is False
    assert census["baseline_originals"]==35137 and census["baseline_covered"]==7111252
    assert census["baseline_retained"]==34942
    assert len(census["zeros"])==48982 and census["remaining_by_flag"]=={"0":45674,"2":3299,"3":9}
    lease=load(safe(p["lease"]))
    assert lease["format"]=="MAIN60-XY-LEASE-V1"
    assert lease["inputs"]==prepared and lease["seed"]==meta(safe(p["seed"]))
    assert lease["positive_seed"]==old["expected_positive"]
    assert lease["census"]==meta(safe(p["census"])) and lease["geometry"]==meta(safe(p["geometry"]))
    assert lease["limits"]==old["limits"] and lease["original_only_reconstruction"] is True
    assert lease["saved_selectors_used"] is False and lease["native_queries"]==0
    # The failed source and the separate fresh-only result are distinct premises.
    result=load(safe(p["run_result"]))
    assert result["format"]=="MAIN60-XY-RUN-RESULT-V1"
    assert result["candidate_only"] is True and result["complete_source"] is False
    assert result["fresh_final_reconstruction_passed"] is False and result["error"] is not None
    assert result["passes_finished"]==result["passes_requested"]==3
    assert result["native_queries"]==0 and result["limits"]==old["limits"]
    f=p["fresh_check"]
    assert f["kind"]=="MAIN60-XY-RECOVERY-FRESH-CHECK-V1"
    assert f["authority_sha256"]=="911e96339878f38bbe516c20fe6c3557cd3eeca7515a5f5d8dc36b1b22999603"
    fresh_raw=safe(f["authority"]).read_bytes()
    assert hashlib.sha256(fresh_raw).hexdigest()==f["authority_sha256"]
    fresh=read(fresh_raw)
    assert fresh["format"]=="MAIN60-XY-FRESH-CHECK-AUTHORITY-V1"
    assert fresh["bound"] is True and fresh["candidate_only"] is True and fresh["complete_source"] is False
    assert fresh["source_checkpoint"]=="34f6257d7639b6d59a4b10f0021e3c0d34372046"
    assert fresh["prefix"]=="exploration/recovered_second_frontier001/components/main60_xy_fresh_check001"
    assert fresh["source"]["run_prefix"]==p["run_prefix"]
    assert fresh["source"]["authority"]==p["authority"] and fresh["source"]["driver"]==p["driver"]
    fresh_fixed={n:part(pin) for n,pin in fresh["files"].items()}
    fresh_fixed[f["authority"]]=meta(safe(f["authority"]))
    assert len(fresh_fixed)==118 and all(inputs(spec).get(n)==pin for n,pin in fresh_fixed.items())
    recheck(fresh_fixed)
    def union(*maps):
        combined={}
        for values in maps:
            for name,pin in values.items():
                pin=part(pin)
                assert name not in combined or combined[name]==pin,name
                combined[name]=pin
        return dict(sorted(combined.items()))
    original_records={p["run_prefix"]+"/"+name:part(pin)
                      for name,pin in fresh["bundle"]["members"].items()}
    assert len(original_records)==18
    restored=union(original_records,copies,
                   {p["run_prefix"]+"/seed/positive.jsonl":old["expected_positive"]})
    assert len(restored)==31 and p["restored_inputs"]==restored
    assert all(inputs(spec).get(n)==pin for n,pin in restored.items())
    recheck(restored)
    fresh_out=ROOT/f["run_prefix"]
    assert fresh_out.resolve()==fresh_out and fresh_out.is_relative_to(ROOT/fresh["prefix"]/"runs")
    assert fresh_out.name=="actions-"+str(f["run_id"])+"-"+str(f["attempt"])
    expected_paths={"bootstrap":"bootstrap.json","lease":"inputs.json","report":"verified.json",
                    "manifest":"manifest.json","completion":"completion.json","remaining":"check/remaining.json"}
    assert all(f[name]==str((fresh_out/relative).relative_to(ROOT)) for name,relative in expected_paths.items())
    assert p["report"]==f["report"] and p["manifest"]==f["manifest"] and p["remaining"]==f["remaining"]
    boot=load(safe(f["bootstrap"]));fresh_lease=load(safe(f["lease"]))
    report=load(safe(f["report"]));manifest=load(safe(f["manifest"]));completion=load(safe(f["completion"]))
    assert boot["format"]=="MAIN60-XY-FRESH-CHECK-BOOTSTRAP-V1"
    assert boot["candidate_only"] is True and boot["complete_source"] is False
    assert boot["inputs"]==fresh_fixed and boot["source_records"]==original_records
    generated=union(copies,{p["run_prefix"]+"/seed/positive.jsonl":old["expected_positive"]})
    assert boot["restored_generated"]==generated and boot["original_source_inputs"]==prepared
    assert boot["original_lease"]==meta(safe(p["lease"]))
    assert boot["failed_output_and_lease_preserved"] is True and boot["worker_or_saved_selector_resumed"] is False
    assert boot["native_queries"]==boot["search_passes"]==0
    original_failure=boot["original_failure"]
    assert original_failure["original_source_run"]==49012155102
    assert original_failure["original_source_job"]==150753762903
    assert original_failure["original_source_head"]=="516834451056c011452d2bcf6402ddc59f122d4f"
    assert original_failure["original_run_failed"] is True
    assert original_failure["original_fresh_final_reconstruction_passed"] is False
    assert original_failure["original_result"]==meta(safe(p["run_result"]))
    assert original_failure["search_phases_reexecuted"]==0
    before_lease=union(fresh_fixed,prepared,original_records,generated,
                       {f["bootstrap"]:meta(safe(f["bootstrap"]))})
    assert len(before_lease)==150
    assert fresh_lease["format"]=="MAIN60-XY-RECOVERY-FRESH-CHECK-LEASE-V1"
    assert fresh_lease["candidate_only"] is True and fresh_lease["complete_source"] is False
    assert fresh_lease["inputs"]==before_lease and fresh_lease["original_failed_run"]==original_failure
    assert fresh_lease["original_lease"]==meta(safe(p["lease"]))
    assert fresh_lease["no_saved_selector_input"] is True and fresh_lease["no_search_phase"] is True
    assert fresh_lease["original_lease_authenticated_not_resumed"] is True
    fresh_inputs=union(before_lease,{f["lease"]:meta(safe(f["lease"]))})
    assert len(fresh_inputs)==151 and report["inputs"]==fresh_inputs
    assert all(inputs(spec).get(n)==pin for n,pin in fresh_inputs.items())
    recheck(fresh_inputs)
    assert report["format"]=="MAIN60-XY-RECOVERY-FRESH-CHECK-V1"
    assert report["complete_fresh_candidate_reconstruction"] is True
    assert report["candidate_only"] is True and report["complete_source"] is False
    assert report["original_source_inputs"]==prepared and report["original_failure"]==original_failure
    assert report["original_failed_result_unchanged"] is True and report["original_failed_lease_unchanged"] is True
    assert report["fresh_check_lease"]==meta(safe(f["lease"]))
    assert report["seed"]==meta(safe(p["seed"])) and report["original_lease"]==meta(safe(p["lease"]))
    assert report["census"]==meta(safe(p["census"]))
    assert report["all_new_originals_freshly_rechecked"] is True and report["saved_selectors_used"] is False
    assert report["original_candidate_gain_claim_freshly_reproduced"] is True
    assert report["native_queries"]==report["search_phases_reexecuted"]==0
    assert report["runtime_restored"] is True and report["source_or_opening_completion_claim"] is False
    assert report["rss_ceiling_kib"]==245760 and report["gc_cadence"]==64
    assert report["setup_deadline_seconds"]==600 and report["child_timeout_seconds"]==900
    assert report["live_RSS_check_after_each_accepted_row"] is True and report["final_full_gc"] is True
    for key in ("before_clear","after_clear","final_rss"):
        memory=report[key]
        assert set(memory)=={"current_rss_kib","cyclic_objects_collected"}
        assert type(memory["current_rss_kib"]) is int and 0<=memory["current_rss_kib"]<=245760
        assert type(memory["cyclic_objects_collected"]) is int and memory["cyclic_objects_collected"]>=0
    loaded=report["loaded_repository_python"]
    assert report["loaded_repository_python_inputs_bound"] is True
    assert loaded==sorted(set(loaded)) and all(name in fresh_inputs for name in loaded)
    journal_pins={name:meta(safe(p["journals"][name])) for name in ("positive.jsonl","events.jsonl")}
    assert report["journals"]==fresh_lease["journals"]==journal_pins
    names={"baseline_selector.bin","baseline_retained.json","selector.bin",
           "classification.bin","retained.json","remaining.json"}
    assert set(report["files"])==names
    assert manifest=={"format":"MAIN60-XY-RECOVERY-FRESH-CHECK-MANIFEST-V1",
        "candidate_only":True,"complete_source":False,
        "files":{**{"check/"+name:pin for name,pin in report["files"].items()},
                 "verified.json":meta(safe(f["report"]))}}
    assert report["files"]["baseline_selector.bin"]==old["expected_selector"]
    assert report["files"]["classification.bin"]==old["expected_classification"]
    assert report["baseline"]["input_originals"]==35137 and report["baseline"]["retained_originals"]==34942
    assert report["baseline"]["covered"]==7111252
    assert report["baseline"]["selector"]==old["expected_selector"]
    assert report["baseline"]["classification"]==old["expected_classification"]
    assert report["baseline"]["retained_rows"]==report["files"]["baseline_retained.json"]
    assert completion["format"]=="MAIN60-XY-RECOVERY-FRESH-CHECK-COMPLETION-V1"
    assert completion["candidate_only"] is True and completion["complete_source"] is False
    assert completion["fresh_reconstruction_passed"] is True and completion["source_or_opening_completion_claim"] is False
    assert completion["successful_check_step_required_by_workflow"] is True
    assert completion["inputs"]==fresh_fixed and completion["verified"]==meta(safe(f["report"]))
    assert completion["manifest"]==meta(safe(f["manifest"])) and completion["output"]==f["run_prefix"]
    assert str(completion["new_source_run"])==str(f["run_id"]) and str(completion["new_source_attempt"])==str(f["attempt"])
    assert completion["new_source_head"]==f["head"]
    assert completion["original_source_run"]==49012155102 and completion["original_source_job"]==150753762903
    assert completion["original_fresh_final_reconstruction_passed"] is False
    assert completion["native_queries"]==completion["search_phases_reexecuted"]==0
    remaining=load(safe(p["remaining"]))
    assert report["files"]["remaining.json"]==meta(safe(p["remaining"]))
    assert remaining["candidate_only"] is True and remaining["complete_source"] is False
    ranks=remaining["indices"]
    assert ranks==sorted(set(ranks)) and all(type(i) is int and 0<=i<g.TOTAL for i in ranks)
    assert len(ranks)==report["remaining_required"] and report["covered"]==g.TOTAL-11-len(ranks)
    assert set(remaining["intersection"])<=set(ranks)<=set(z[0] for z in census["zeros"])
    assert remaining["intersection"]==census["intersection"]
    assert report["symmetry_target_reached"]==(ranks==remaining["intersection"])
    if report["selected_donors_exhausted"]:
        assert ranks==remaining["intersection"] and remaining["selected_donors_not_resolved"]==[]
    expected=p["expected"]
    assert expected=={
        "original_records":report["input_originals"],"retained_originals":report["retained_originals"],
        "covered":report["covered"],"remaining_by_flag":report["remaining_by_flag"],
        "selector":report["files"]["selector.bin"],"classification":report["files"]["classification.bin"],
        "retained_rows":report["files"]["retained.json"],"required_zeros":len(ranks)}
    assert completion["fresh_candidate"]=={"input_originals":expected["original_records"],
        "retained_originals":expected["retained_originals"],"covered":expected["covered"],
        "remaining_by_flag":expected["remaining_by_flag"],"remaining_required":expected["required_zeros"]}
    assert expected["classification"]==old["expected_classification"]
    assert expected["original_records"]==35137+report["new_originals"]
    assert expected["retained_originals"]==34942+report["new_originals"]
    assert spec["positive_pieces"]==old["positive_pieces"]+[p["journals"]["positive.jsonl"]]
    lease_hash=meta(safe(p["lease"]))["sha256"]
    parsed={}
    for role in ("events","positive"):
        raw=safe(p["journals"][role+".jsonl"]).read_bytes()
        assert not raw or raw.endswith(b"\n")
        previous="0"*64;rows=[]
        for line in raw.splitlines(keepends=True):
            assert len(line)<=65536
            row=read(line);assert encoded(row)==line
            singular="event" if role=="events" else role
            assert row["format"]=="MAIN60-XY-"+singular.upper()+"-V1"
            assert row["candidate_only"] is True and row["lease_sha256"]==lease_hash
            assert row["sequence"]==len(rows) and type(row["sequence"]) is int
            assert row["previous_sha256"]==previous
            previous=hashlib.sha256(line).hexdigest();rows.append(row)
        parsed[role]=rows
    starts={e["sequence"]:e for e in parsed["events"] if e["kind"]=="START"}
    accepted=set()
    for row in parsed["positive"]:
        assert row["public_checked"] is True and row["frame_sha256"]==FRAME
        origin=row["origin"];assert origin["kind"]=="xy_image"
        start=starts[origin["start"]]
        assert start["donor_token"]==origin["donor_token"]
        assert start["selected_gap"]==origin["selected_gap"]
        assert start["row_sha256"]==hashlib.sha256(encoded(row["row"])).hexdigest()
        assert origin["donor_token"] not in accepted
        accepted.add(origin["donor_token"])
    assert len(parsed["positive"])==report["new_originals"]
    assert len(starts)==report["donor_proposals_started"]
    return {"source_run":p["run_prefix"],"old_inputs":len(prepared),
            "original_records":expected["original_records"],"new_xy_originals":len(parsed["positive"]),
            "covered":expected["covered"],"retained_originals":expected["retained_originals"],
            "old_selector_or_lease_reused":False,"expected":expected,
            "original_failed_status_preserved":True,"fresh_check_run":f["run_prefix"],
            "fresh_check_receipt":meta(safe(f["report"])),"fresh_check_inputs":len(fresh_inputs)}


def output_for(spec,out):
    assert out.resolve()==out and out.is_relative_to(HERE/"runs")
    relative=out.relative_to(HERE/"runs")
    assert len(relative.parts)==2 and relative.parts[0].startswith("actions-")
    run_parts=relative.parts[0].split("-")
    assert len(run_parts)==3 and all(v.isdigit() and int(v)>0 for v in run_parts[1:])
    assert relative.parts[1]=="batch-"+str(spec["_batch"]).zfill(2)

def pilot128(spec):
    """An exact excluded set; this gate issues no new claim for it."""
    p=spec["pilot128"]
    receipt=load(safe(p["receipt"]));targets=load(safe(p["targets"]))
    assert receipt["format"]=="MAIN60-FORCING-PILOT-COLD-SUBSET-V1"
    assert receipt["complete_exact_subset"] is True and receipt["root_count"]==128
    assert receipt["selected_parent_count"]==128 and receipt["unknown_indices"]==[]
    assert receipt["root_child_bindings"]==14208 and receipt["max_reply_remaining"]==2
    assert receipt["whole_main60_complete"] is False and receipt["new_opening_claimed"] is False
    assert receipt["terminal_signature_sha256"]=="37a78ed87b88cec0bd829628cdbf25e60cb6b8bc1a866ff5a59b212fa3428836"
    assert targets["format"]=="MAIN60-FORCING-PILOT-TARGETS-V1"
    tasks=targets["targets"];indices=[t["index"] for t in tasks]
    assert indices==receipt["complete_indices"]==sorted(set(indices))
    assert all(g.four_map().get(t["index"])==t for t in tasks)
    assert receipt["proof_inputs"][p["targets"]]==meta(safe(p["targets"]))
    return frozenset(indices)

def selection(spec,zeros,known45):
    plan=load(safe(spec["selection"]["plan"]))
    return g.selected_plan(zeros,known45,pilot128(spec),spec["_batch"],plan)

def validate_pool(spec):
    """Bound accepted 002 originals; saved arrays remain comparison metadata."""
    prior_spec={**spec,"pool":spec["prior_pool"],
                "positive_pieces":spec["positive_pieces"][:-1]}
    prior=validate_prior_pool(prior_spec)
    p=spec["pool"];assert p["source_checkpoint"]==PLANNING_CHECKPOINT
    xy=module(safe(p["driver"]),"main60_fanout_xy002_authority")
    old=xy.authenticate(p["authority_sha256"])
    assert xy.ROOT==ROOT and old["prefix"]==str(safe(p["authority"]).parent.relative_to(ROOT))
    fixed=xy.inputs(old);assert len(fixed)==130
    assert all(inputs(spec).get(n)==pin for n,pin in fixed.items())
    run=ROOT/p["run_prefix"]
    assert run.resolve()==run and run.is_relative_to(xy.HERE/"runs")
    prepared=xy.prepared(old,run);assert len(prepared)==175
    assert all(inputs(spec).get(n)==pin for n,pin in prepared.items())
    prep=load(safe(p["preparation"]))
    assert prep["prior_xy"]["covered"]==prior["covered"]==7151149
    assert prep["prior_xy"]["input_originals"]==prior["original_records"]==43826
    assert prep["prior_xy"]["retained_originals"]==prior["retained_originals"]==43631
    assert prep["prior_xy"]["fresh_inputs"]==prior["fresh_check_inputs"]==151
    assert prep["prior_xy"]["fresh_receipt"]==prior["fresh_check_receipt"]
    assert prep["prior_xy"]["historical_check_or_search_reexecuted"] is False
    seed=load(safe(p["seed"]))
    assert seed["format"]=="MAIN60-XY002-SEED-V1" and seed["inputs"]==prepared
    assert seed["original_records"]==43826 and seed["duplicate_originals"]==0
    assert seed["positive_seed"]=={"bytes":17002825,
        "sha256":"a5b21e8ca02d6193cdc98fae5974fd376e015c0958bcbc0d401518397286f4d4"}
    assert seed["checkpoints"]==old["positive_checkpoints"]
    assert seed["saved_selector_or_worker_lease_seeded"] is False and seed["attempts_seeded"] is False
    assert seed["successful_fresh_receipt"]==prior["fresh_check_receipt"]
    assert seed["ordered_authenticated_piece_concatenation"] is True
    assert [row["path"] for row in seed["pieces"]]==old["positive_pieces"]
    assert sum(row["records"] for row in seed["pieces"])==43826
    assert all(row["pin"]==meta(safe(row["path"])) for row in seed["pieces"])
    census=load(safe(p["census"]))
    assert census["format"]=="MAIN60-XY002-FRESH-CENSUS-V1"
    assert census["candidate_only"] is True and census["complete_source"] is False
    assert census["baseline_originals"]==43826 and census["baseline_covered"]==7151149
    assert census["baseline_retained"]==43631 and len(census["zeros"])==9085
    assert census["remaining_by_flag"]=={"0":5915,"2":3165,"3":5}
    assert census["possible_exact_gain"]==census["useful_donor_count"]==1998
    lease=load(safe(p["lease"]))
    assert lease["format"]=="MAIN60-XY002-LEASE-V1" and lease["inputs"]==prepared
    assert lease["seed"]==meta(safe(p["seed"])) and lease["positive_seed"]==seed["positive_seed"]
    assert lease["census"]==meta(safe(p["census"])) and lease["geometry"]==meta(safe(p["geometry"]))
    assert lease["limits"]==old["limits"] and lease["original_only_reconstruction"] is True
    assert lease["saved_selectors_used"] is False and lease["native_queries"]==0
    result=load(safe(p["run_result"]))
    assert result["format"]=="MAIN60-XY002-RUN-RESULT-V1"
    assert result["candidate_only"] is True and result["complete_source"] is False
    assert result["fresh_final_reconstruction_passed"] is True and result["error"] is None
    assert result["passes_finished"]==2 and result["passes_requested"]==3
    assert result["native_queries"]==0 and result["limits"]==old["limits"]
    report=load(safe(p["report"]));manifest=load(safe(p["manifest"]))
    assert report["format"]=="MAIN60-XY002-FRESH-RECONSTRUCTION-V1"
    assert report["candidate_only"] is True and report["complete_source"] is False
    assert report["inputs"]==prepared and report["runtime_restored"] is True
    assert report["seed"]==meta(safe(p["seed"])) and report["lease"]==meta(safe(p["lease"]))
    assert report["census"]==meta(safe(p["census"]))
    assert report["all_new_originals_freshly_rechecked"] is True
    assert report["saved_selectors_used"] is False and report["native_queries"]==0
    assert report["source_or_opening_completion_claim"] is False
    assert report["rss_ceiling_kib"]==245760
    assert report["baseline"]["input_originals"]==43826 and report["baseline"]["retained_originals"]==43631
    assert report["baseline"]["covered"]==7151149
    assert report["baseline"]["selector"]==old["expected_selector"]
    assert report["baseline"]["classification"]==old["expected_classification"]
    assert report["baseline"]["retained_rows"]==old["expected_retained"]
    for key in ("before_clear","after_clear","final_rss"):
        memory=report[key]
        assert set(memory)=={"current_rss_kib","cyclic_objects_collected"}
        assert type(memory["current_rss_kib"]) is int and 0<=memory["current_rss_kib"]<=245760
        assert type(memory["cyclic_objects_collected"]) is int and memory["cyclic_objects_collected"]>=0
    loaded=report["loaded_repository_files"]
    assert loaded==sorted(set(loaded)) and all(name in prepared for name in loaded)
    assert report["journals"]=={name:meta(safe(p["journals"][name]))
                              for name in ("positive.jsonl","events.jsonl")}
    assert report["new_originals"]==1859 and report["input_originals"]==45685
    assert report["retained_originals"]==45490 and report["covered"]==7153147
    assert report["new_candidate_positions"]==report["possible_exact_gain"]==1998
    assert report["donor_proposals_started"]==1999 and report["resolved_donors"]==1998
    assert report["selected_donors_exhausted"] is True and report["symmetry_target_reached"] is True
    assert set(report["files"])=={"selector.bin","classification.bin","retained.json","remaining.json"}
    assert manifest=={"candidate_only":True,"complete_source":False,
        "files":{**report["files"],"report.json":meta(safe(p["report"]))}}
    latest=load(safe(p["latest"]))
    assert latest=={"snapshot":p["run_prefix"]+"/check001","manifest":meta(safe(p["manifest"]))}
    remaining=load(safe(p["remaining"]))
    assert report["files"]["remaining.json"]==meta(safe(p["remaining"]))
    assert remaining["candidate_only"] is True and remaining["complete_source"] is False
    ranks=remaining["indices"]
    assert ranks==sorted(set(ranks)) and all(type(i) is int and 0<=i<g.TOTAL for i in ranks)
    assert ranks==remaining["intersection"]==census["intersection"]
    assert remaining["selected_donors_not_resolved"]==[]
    assert len(ranks)==report["remaining_required"]==7087
    assert report["covered"]==g.TOTAL-11-len(ranks)
    expected=p["expected"]
    assert expected=={
        "original_records":report["input_originals"],"retained_originals":report["retained_originals"],
        "covered":report["covered"],"remaining_by_flag":report["remaining_by_flag"],
        "selector":report["files"]["selector.bin"],"classification":report["files"]["classification.bin"],
        "retained_rows":report["files"]["retained.json"],"required_zeros":len(ranks)}
    assert expected["classification"]==old["expected_classification"]
    assert spec["positive_pieces"]==old["positive_pieces"]+[p["journals"]["positive.jsonl"]]
    lease_hash=meta(safe(p["lease"]))["sha256"];previous="0"*64;count=0
    with safe(p["journals"]["positive.jsonl"]).open("rb") as stream:
        for line in stream:
            assert line.endswith(b"\n") and len(line)<=65536
            row=read(line);assert encoded(row)==line
            assert row["format"]=="MAIN60-XY002-POSITIVE-V1"
            assert row["candidate_only"] is True and row["public_checked"] is True
            assert row["lease_sha256"]==lease_hash and row["frame_sha256"]==FRAME
            assert type(row["sequence"]) is int and row["sequence"]==count
            assert row["previous_sha256"]==previous
            previous=hashlib.sha256(line).hexdigest();count+=1
    assert count==1859
    known45=legacy45(spec)[2];known128=pilot128(spec)
    zeros=[g.four_map()[i] for i in ranks if i in g.four_map()]
    selected,priority=selection(spec,zeros,known45)
    assert not set(priority)&(known45|known128)
    return {"source_run":p["run_prefix"],"old_inputs":len(prepared),
            "original_records":expected["original_records"],"covered":expected["covered"],
            "retained_originals":expected["retained_originals"],"expected":expected,
            "old_selector_or_lease_reused":False,"fresh_check_receipt":meta(safe(p["report"])),
            "batch":spec["_batch"],"selected_indices":priority,
            "excluded_pilot_receipt":meta(safe(spec["pilot128"]["receipt"])),
            "excluded_pilot_validity_not_replayed_or_expanded":True}


def legacy45(spec):
    source=safe(spec["legacy45"]["source"]);receipt=safe(spec["legacy45"]["receipt"])
    data=load(source);proof=load(receipt)
    assert proof["format"]=="MAIN60-FOUR45-COLD-SUBSET-V1" and proof["complete_exact_subset"] is True
    assert proof["root_count"]==45 and proof["root_child_bindings"]==4995 and proof["unknown"]==[]
    assert proof["max_reply_remaining"]==1 and proof["fresh_every_actual_terminal"] is True
    assert proof["all_111_children_checked"] is True and proof["no_OWIN_shortcut"] is True
    assert proof["whole_main60_complete"] is False and proof["full_main60_source_gate_still_required"] is True
    assert len(proof["proof_inputs"])==21
    recheck(proof["proof_inputs"])
    assert all(inputs(spec).get(n)==pin for n,pin in proof["proof_inputs"].items())
    assert proof["proof_inputs"][str(source.relative_to(ROOT))]==meta(source)
    assert data["format"]=="MAIN60-FOUR45-CANDIDATE-V1"
    assert data["candidate_only"] is True and data["complete_source"] is False
    assert data["base_x"]==sorted(g.BASE) and data["before_o6"]==sorted(g.BEFORE)
    known=proof["root_indices"]
    assert known==sorted(set(known)) and len(known)==45 and set(data["entries"])==set(map(str,known))
    for index in known:
        t=g.four_map()[index];entry=data["entries"][str(index)]
        assert set(entry)=={"reply","node"} and entry["reply"]==t["reply"]
        x=g.cells(t["x7"]);o=g.BEFORE|{entry["reply"]}
        ready,depth,leaves,missing=g.shape_partial(entry["node"],x,o,budget=1)
        assert ready and depth==1 and leaves==111 and missing==0
    return data,proof,frozenset(known)

def copy_metadata(spec,out):
    fixed=inputs(spec)
    provenance={"format":"MAIN60-FORCING-FANOUT-PRIVATE-COPIES-V1","candidate_only":True,
                "complete_source":False,"mapping":spec["runtime_copies"],"source_inputs":fixed,
                "old_runtime_or_lease_reused":False,"native_game_queries":0,"batch":spec["_batch"]}
    copies={str((out/"runtime"/name).relative_to(ROOT)):part(spec["files"][source])
            for name,source in spec["runtime_copies"].items()}
    copies[str((out/"runtime/copied_inputs.json").relative_to(ROOT))]=meta_bytes(encoded(provenance))
    return provenance,copies

def bootstrap(spec,out):
    output_for(spec,out)
    assert not out.exists()
    old=validate_pool(spec);legacy45(spec)
    out.mkdir(parents=True)
    for name,source in spec["runtime_copies"].items():
        rel=Path(name);assert not rel.is_absolute() and ".." not in rel.parts
        exact(out/"runtime"/rel,safe(source).read_bytes())
    provenance,copies=copy_metadata(spec,out)
    exact(out/"runtime/copied_inputs.json",encoded(provenance))
    exact(out/"bootstrap.json",encoded({"format":"MAIN60-FORCING-FANOUT-BOOTSTRAP-V1",
        "candidate_only":True,"complete_source":False,"inputs":inputs(spec),
        "copies":copies,"pool":old,"native_game_queries":0,"batch":spec["_batch"]}))
    exact(out/"preserved45/source.json",safe(spec["legacy45"]["source"]).read_bytes())
    exact(out/"preserved45/verified.json",safe(spec["legacy45"]["receipt"]).read_bytes())
    recheck(inputs(spec))
    return prepared_pins(spec,out)

def prepared_pins(spec,out):
    output_for(spec,out)
    report=load(out/"bootstrap.json")
    assert report["format"]=="MAIN60-FORCING-FANOUT-BOOTSTRAP-V1"
    assert report["candidate_only"] is True and report["complete_source"] is False
    assert report["inputs"]==inputs(spec) and report["batch"]==spec["_batch"]
    _,copies=copy_metadata(spec,out);assert report["copies"]==copies
    pins={**report["inputs"],str((out/"bootstrap.json").relative_to(ROOT)):meta(out/"bootstrap.json"),**copies}
    for name in ("source.json","verified.json"):
        original=spec["legacy45"]["source" if name=="source.json" else "receipt"]
        assert meta(out/"preserved45"/name)==meta(safe(original))
        pins[str((out/"preserved45"/name).relative_to(ROOT))]=meta(out/"preserved45"/name)
    recheck(pins)
    return dict(sorted(pins.items()))

def import_runtime(spec,out,*,native=False):
    pins=prepared_pins(spec,out)
    assert all(n not in sys.modules for n in ("domains","common","marking_v2","snapshot_stream001"))
    sys.dont_write_bytecode=True
    folder=out/"runtime";sys.path.insert(0,str(folder))
    import common as r
    assert Path(r.__file__).resolve()==folder/"common.py"
    assert Path(r.d.__file__).resolve()==folder/"domains.py"
    assert r.d.BASE==g.BASE and r.d.BEFORE==g.BEFORE and r.d.TOTAL==g.TOTAL
    assert tuple(r.d.counts())==g.COUNTS and set(r.d.LINES)==set(g.LINES)
    assert r.digest(r.encoded(r.d.frame()))==FRAME
    for n,p in r.inputs().items():
        assert pins.get(n)==p,("Unbound public input",n)
    marking=stream=None
    if native:
        import marking_v2 as marking
        import snapshot_stream001 as stream
        assert Path(marking.__file__).resolve()==folder/"marking_v2.py"
        assert Path(stream.__file__).resolve()==folder/"snapshot_stream001.py"
        for n,p in marking.native_inputs().items():
            assert pins.get(n)==p,("Unbound native input",n)
    loaded_bound(pins)
    return r,marking,stream,pins

def release_duplicate_flags(cover,d):
    assert d.flags.cache_info().currsize==1
    assert type(cover.flags) is bytes and len(cover.flags)==d.TOTAL
    assert cover.flags is not d.flags() and cover.flags==d.flags()
    d.flags.cache_clear()
    assert d.flags.cache_info().currsize==0

def collect(r):
    return r.runtime.collect_and_check()

class BudgetStop(Exception):
    pass

class RequestedStop(Exception):
    pass

@contextmanager
def protected():
    old=signal.pthread_sigmask(signal.SIG_BLOCK,{signal.SIGALRM,signal.SIGTERM,signal.SIGINT})
    try:
        yield
    finally:
        signal.pthread_sigmask(signal.SIG_SETMASK,old)

@contextmanager
def deadline(seconds):
    assert 0<seconds<=900
    old=signal.getsignal(signal.SIGALRM)
    assert signal.getitimer(signal.ITIMER_REAL)==(0.0,0.0)
    def stop(*_):
        raise BudgetStop()
    signal.signal(signal.SIGALRM,stop);signal.setitimer(signal.ITIMER_REAL,seconds)
    try:
        yield
    finally:
        signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,old)

def actual_child(r,child,x,o,stats,*,maximum=1):
    """Fresh public checks, exact recursive exhaustion, no OWIN shortcut."""
    x,o=g.cells(x),g.cells(o)
    assert len(x)==len(o) and not x&o and not g.won(x)
    if r.flat(child):
        r.v.check_cert(set(x),set(o),child)
        stats["actual_terminal_checks"]+=1
        return [child[0],list(child[1])],0
    assert maximum>0 and isinstance(child,dict)
    assert set(child)=={"x","o","book","unknown"}
    assert child["x"]==sorted(x) and child["o"]==sorted(o) and child["unknown"]==[]
    assert len(x)<62 and isinstance(child["book"],dict)
    legal=g.BOARD-x-o
    assert set(child["book"])=={str(p) for p in legal}
    book={};depth=1
    for xp in sorted(legal):
        entry=child["book"][str(xp)]
        assert isinstance(entry,list) and len(entry)==2
        q,nxt=entry;assert type(q) is int and q in g.BOARD-x-o-{xp}
        xx,oo=x|{xp},o|{q}
        assert not g.won(xx)
        hs=g.holes(xx,o);assert len(hs)<=1 and (not hs or hs=={q})
        normalized,remaining=actual_child(r,nxt,xx,oo,stats,maximum=maximum-1)
        book[str(xp)]=[q,normalized];depth=max(depth,1+remaining)
    assert depth<=maximum
    return {"x":sorted(x),"o":sorted(o),"book":book,"unknown":[]},depth

