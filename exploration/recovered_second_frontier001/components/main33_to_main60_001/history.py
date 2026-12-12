"""Restore and authenticate the accepted self-XY002 candidate baseline.

Only exact original journals and historical metadata are restored. No old
selector, native table, worker lease or source-completion receipt is loaded as
an executable state. The next stage must reconstruct this pool independently.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
from pathlib import Path
import hashlib
import os

PREFIX="exploration/recovered_second_frontier001/adversarial/main60_xy_enrichment002"
RUN=PREFIX+"/runs/actions-49024954626-1"
FRAME="960fe8dbe1d9d637abd6f27e9c6e95fef6d6dd7af25a18130d3e410852c05e31"

def merge(*maps):
    result={}
    for values in maps:
        for name,pin in values.items():
            value={k:pin[k] for k in ("bytes","sha256")}
            assert name not in result or result[name]==value,name
            result[name]=value
    return dict(sorted(result.items()))

def exact_or_equal(path,raw,api):
    if path.exists():
        assert path.is_file() and not path.is_symlink() and path.read_bytes()==raw
    else:api.exact(path,raw)

def journal(path,role,lease,api):
    raw=path.read_bytes()
    assert len(raw)<=4<<20 and (not raw or raw.endswith(b"\n"))
    rows=[];previous="0"*64
    for line in raw.splitlines(keepends=True):
        assert line.endswith(b"\n") and len(line)<=65536
        row=api.read(line);assert api.encoded(row)==line
        assert row["format"]=="MAIN60-XY002-"+role.upper()+"-V1"
        assert type(row["sequence"]) is int and row["sequence"]==len(rows)
        assert row["previous_sha256"]==previous and row["lease_sha256"]==lease
        assert row["candidate_only"] is True
        rows.append(row);previous=hashlib.sha256(line).hexdigest()
    return rows,previous

def setup(spec,out,api):
    pool=spec["pool"]
    assert pool["kind"]=="accepted_self_XY002" and pool["run_root"]==RUN
    assert pool["run"]==49024954626 and pool["job"]==150795200511 and pool["attempt"]==1
    assert pool["head"]=="66acf82e78fc5e21da665c7fed861545e12162fb"
    assert pool["authority"]==PREFIX+"/authority.json" and pool["driver"]==PREFIX+"/driver.py"
    assert pool["bootstrap"]==PREFIX+"/bootstrap002.py"
    assert not out.exists()
    old=api.load(api.safe(pool["driver"]),"main33_to_main60_accepted_xy002")
    assert old.ROOT==api.ROOT and old.FRAME==FRAME
    old_spec=old.authenticate(pool["authority_sha256"])
    old_fixed=old.inputs(old_spec)
    assert len(old_fixed)==130 and all(api.inputs(spec).get(n)==p for n,p in old_fixed.items())
    helper=api.load(api.safe(pool["bootstrap"]),"main33_to_main60_history100")
    prior=helper.setup(old_spec,out,old)
    assert len(prior["history_inputs"])==151
    old_out=api.ROOT/RUN
    preparation=api.read(api.safe(pool["preparation"]).read_bytes())
    assert pool["preparation"]==RUN+"/preparation.json"
    assert preparation["inputs"]==old_fixed and preparation["history_inputs"]==prior["history_inputs"]
    historical_boot=old_out/"historical_bootstrap/bootstrap.json"
    exact_or_equal(historical_boot,(out/"bootstrap.json").read_bytes(),api)
    provenance,copies=old.copy_metadata(old_spec,old_out)
    assert preparation["copies"]==copies
    assert len(copies)==12 and preparation["history_bootstrap"]=={
        str(historical_boot.relative_to(api.ROOT)):api.meta(historical_boot)}
    for name,source in old_spec["runtime_copies"].items():
        rel=Path(name);assert not rel.is_absolute() and ".." not in rel.parts
        exact_or_equal(old_out/"runtime"/rel,api.safe(source).read_bytes(),api)
    exact_or_equal(old_out/"runtime/copied_inputs.json",api.encoded(provenance),api)
    current=old.prepared(old_spec,old_out)
    assert len(current)==175
    # The historical concatenation was not included in the small export.
    # Recreate it exactly, then let the unchanged seed checker bind it.
    seed=api.read(api.safe(pool["seed"]).read_bytes())
    assert pool["seed"]==RUN+"/seed.json" and seed["inputs"]==current
    assert seed["original_records"]==43826 and len(seed["pieces"])==14
    assert [z["path"] for z in seed["pieces"]]==old_spec["positive_pieces"]
    target=old_out/"seed/positive.jsonl"
    target.parent.mkdir(parents=True,exist_ok=True)
    temporary=target.with_name(target.name+".cross_restore")
    assert not temporary.exists()
    count=0;size=0;h=hashlib.sha256()
    with temporary.open("xb") as output:
        for piece in seed["pieces"]:
            path=api.safe(piece["path"])
            assert api.meta(path)==piece["pin"]==current[piece["path"]]
            consumed=0
            with path.open("rb") as source:
                for line in source:
                    assert line.endswith(b"\n") and 0<len(line)<=65536
                    assert output.write(line)==len(line)
                    h.update(line);count+=1;consumed+=1;size+=len(line)
            assert consumed==piece["records"]
        output.flush();os.fsync(output.fileno())
    assert count==43826 and {"bytes":size,"sha256":h.hexdigest()}==seed["positive_seed"]
    if target.exists():
        assert api.meta(target)==seed["positive_seed"];temporary.unlink()
    else:temporary.replace(target)
    checked,checked_seed=old.seed_check(old_spec,old_out)
    assert checked==current and checked_seed==seed
    roles={"latest":"latest.json","result":"run_result.json","lease":"work/inputs.json",
        "positive":"work/positive.jsonl","events":"work/events.jsonl","census":"census.json",
        "geometry":"geometry.json"}
    for name,suffix in roles.items():assert pool[name]==RUN+"/"+suffix
    latest=api.read(api.safe(pool["latest"]).read_bytes())
    folder=api.ROOT/latest["snapshot"]
    assert folder.resolve()==folder and folder.parent==old_out and folder.name.startswith("check")
    for name,suffix in (("report","report.json"),("manifest","manifest.json"),("remaining","remaining.json")):
        assert pool[name]==str((folder/suffix).relative_to(api.ROOT))
    assert api.meta(api.safe(pool["manifest"]))==latest["manifest"]
    report=api.read(api.safe(pool["report"]).read_bytes())
    assert report["format"]=="MAIN60-XY002-FRESH-RECONSTRUCTION-V1"
    assert report["candidate_only"] is True and report["complete_source"] is False
    assert report["inputs"]==current and report["seed"]==api.meta(api.safe(pool["seed"]))
    assert report["lease"]==api.meta(api.safe(pool["lease"]))
    assert report["census"]==api.meta(api.safe(pool["census"]))
    assert report["input_originals"]==45685 and report["retained_originals"]==45490
    assert report["covered"]==7153147 and report["new_originals"]==1859
    assert report["new_candidate_positions"]==1998 and report["remaining_required"]==7087
    assert report["remaining_by_flag"]=={"0":3962,"1":11,"2":3121,"3":4}
    assert report["initial_required_zeros"]==9085 and report["intersection_count"]==7087
    assert report["possible_exact_gain"]==report["useful_donor_count"]==report["resolved_donors"]==1998
    for key in ("all_new_originals_freshly_rechecked","runtime_restored",
                "selected_donors_exhausted","symmetry_target_reached"):
        assert report[key] is True,key
    assert report["saved_selectors_used"] is False and report["source_or_opening_completion_claim"] is False
    assert report["native_queries"]==0 and report["rss_ceiling_kib"]==245760
    assert set(report["final_rss"])=={"current_rss_kib","cyclic_objects_collected"}
    assert type(report["final_rss"]["current_rss_kib"]) is int
    assert 0<report["final_rss"]["current_rss_kib"]<=245760
    assert report["baseline"]["input_originals"]==43826
    assert report["baseline"]["retained_originals"]==43631 and report["baseline"]["covered"]==7151149
    assert report["files"]["selector.bin"]==spec["expected_selector"]
    assert report["files"]["classification.bin"]==spec["expected_classification"]
    assert report["files"]["retained.json"]==spec["expected_retained"]
    assert report["files"]["remaining.json"]==api.meta(api.safe(pool["remaining"]))
    assert set(report["files"])=={"selector.bin","classification.bin","retained.json","remaining.json"}
    manifest=api.read(api.safe(pool["manifest"]).read_bytes())
    assert manifest=={"candidate_only":True,"complete_source":False,
        "files":{**report["files"],"report.json":api.meta(api.safe(pool["report"]))}}
    result=api.read(api.safe(pool["result"]).read_bytes())
    assert result["format"]=="MAIN60-XY002-RUN-RESULT-V1"
    assert result["candidate_only"] is True and result["complete_source"] is False
    assert result["fresh_final_reconstruction_passed"] is True and result["error"] is None
    assert result["native_queries"]==0 and result["limits"]==old_spec["limits"]
    assert 1<=result["passes_finished"]==len(result["passes"])<=3 and result["passes_requested"]==3
    lease=api.read(api.safe(pool["lease"]).read_bytes())
    assert lease["format"]=="MAIN60-XY002-LEASE-V1"
    assert lease["inputs"]==current and lease["seed"]==api.meta(api.safe(pool["seed"]))
    assert lease["positive_seed"]==seed["positive_seed"] and lease["limits"]==old_spec["limits"]
    assert lease["census"]==api.meta(api.safe(pool["census"]))
    assert lease["geometry"]==api.meta(api.safe(pool["geometry"]))
    assert lease["original_only_reconstruction"] is True and lease["saved_selectors_used"] is False
    assert lease["native_queries"]==0
    census=api.read(api.safe(pool["census"]).read_bytes())
    assert census["format"]=="MAIN60-XY002-FRESH-CENSUS-V1"
    assert len(census["zeros"])==9085 and len(census["intersection"])==7087
    assert len(census["donors"])==1998 and census["possible_exact_gain"]==1998
    remaining=api.read(api.safe(pool["remaining"]).read_bytes())
    assert remaining["candidate_only"] is True and remaining["complete_source"] is False
    assert remaining["indices"]==remaining["intersection"]==census["intersection"]
    assert remaining["indices"]==sorted(set(remaining["indices"]))
    assert remaining["selected_donors_not_resolved"]==[]
    positives,positive_tip=journal(api.safe(pool["positive"]),"positive",report["lease"]["sha256"],api)
    events,event_tip=journal(api.safe(pool["events"]),"event",report["lease"]["sha256"],api)
    assert len(positives)==1859
    assert report["journals"]=={name:api.meta(api.safe(pool[role])) for name,role in
        (("positive.jsonl","positive"),("events.jsonl","events"))}
    starts={};done={};donors={z[0]:z for z in census["donors"]};seen=set();gain=0
    for event in events:
        token=event["donor_token"]
        assert type(token) is int and token in donors and 1<=token<=34942
        assert event["selected_gap"]==donors[token][2]
        if event["kind"]=="START":
            assert type(event["phase"]) is int and 1<=event["phase"]<=3
            assert event["native_queries"]==0
            starts[event["sequence"]]=event
        else:
            assert event["kind"]=="DONE" and event["status"] in ("ACCEPTED","ZERO_GAIN")
            assert event["start"] in starts and event["start"] not in done
            assert starts[event["start"]]["donor_token"]==token
            assert starts[event["start"]]["row_sha256"]==event["row_sha256"]
            done[event["start"]]=event
    by_token={}
    for row in positives:
        assert row["frame_sha256"]==FRAME and row["public_checked"] is True
        assert type(row["candidate_gain"]) is int and row["candidate_gain"]>0
        origin=row["origin"];assert origin["kind"]=="xy_image"
        token=origin["donor_token"];assert token in donors and token not in by_token
        start=starts[origin["start"]]
        assert start["donor_token"]==token and origin["selected_gap"]==donors[token][2]
        assert hashlib.sha256(api.encoded(row["row"])).hexdigest()==start["row_sha256"]
        key=api.encoded(row["row"]);assert key not in seen;seen.add(key)
        if origin["start"] in done:
            assert done[origin["start"]]["status"]=="ACCEPTED"
        by_token[token]=row;gain+=row["candidate_gain"]
    resolved=set(by_token)
    for start_id,event in done.items():
        token=event["donor_token"]
        if event["status"]=="ACCEPTED":
            assert token in by_token and by_token[token]["origin"]["start"]==start_id
        else:assert token not in by_token
        resolved.add(token)
    assert gain==1998 and resolved==set(donors)
    assert report["donor_proposals_started"]==len(starts)
    assert report["statistics"]["fresh_public_witnesses"]==1859
    assert report["statistics"]["committed_originals"]==45490
    assert report["statistics"]["fresh_native_witnesses"]==45490
    loaded=report["loaded_repository_files"]
    assert loaded==sorted(set(loaded)) and all(current.get(n)==api.meta(api.safe(n)) for n in loaded)
    api.recheck(current)
    return {"history_inputs":current,
        "history_bootstrap":{str((out/"bootstrap.json").relative_to(api.ROOT)):api.meta(out/"bootstrap.json")},
        "summary":{"accepted_candidate_run":pool["run"],"accepted_candidate_job":pool["job"],
            "accepted_candidate_head":pool["head"],"fresh_report":api.meta(api.safe(pool["report"])),
            "historical_inputs":175,"input_originals":45685,"retained_originals":45490,
            "covered":7153147,"remaining_required":7087,
            "remaining_by_flag":{"0":3962,"1":11,"2":3121,"3":4},
            "positive_records":1859,"positive_tip":positive_tip,"events_tip":event_tip,
            "old_outputs_modified":False,"historical_search_reexecuted":False,
            "saved_selector_or_retained_arrays_loaded":False,
            "source_or_opening_completion_claim":False}}
