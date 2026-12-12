"""Bounded actual-check import of ranked main33 allocation proposals.

All saved selector arrays are comparisons only. Every new original is admitted
on an actual current-zero main60 target and an independently checked native
witness, then replayed again in a separate fresh reconstruction process.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
from collections import Counter
from contextlib import contextmanager
from pathlib import Path
import gc
import hashlib
import os
import signal
import time

FRAME="960fe8dbe1d9d637abd6f27e9c6e95fef6d6dd7af25a18130d3e410852c05e31"
FORMAT="MAIN33-TO-MAIN60"

@contextmanager
def setup_deadline(seconds,r):
    assert seconds==600
    previous=signal.getsignal(signal.SIGALRM)
    assert signal.getitimer(signal.ITIMER_REAL)==(0.0,0.0)
    def stop(*_):raise r.BudgetStop()
    signal.signal(signal.SIGALRM,stop);signal.setitimer(signal.ITIMER_REAL,seconds)
    try:yield
    finally:
        signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,previous)

def release_duplicate_classification(cover,d):
    assert d.flags.cache_info().currsize==1
    assert type(cover.flags) is bytes and len(cover.flags)==d.TOTAL
    assert cover.flags is not d.flags() and cover.flags==d.flags()
    d.flags.cache_clear()
    assert d.flags.cache_info().currsize==0

def journal(path,role,lease,api):
    path=Path(path)
    if not path.exists():api.exact(path,b"")
    assert path.stat().st_size<=4<<20
    raw=path.read_bytes()
    if raw and not raw.endswith(b"\n"):
        end=raw.rfind(b"\n")+1;torn=raw[end:]
        backup=path.with_name(path.name+".torn."+hashlib.sha256(torn).hexdigest())
        if backup.exists():assert backup.read_bytes()==torn
        else:api.exact(backup,torn)
        with path.open("r+b") as stream:
            stream.truncate(end);stream.flush();os.fsync(stream.fileno())
        raw=raw[:end]
    previous="0"*64;rows=[]
    for line in raw.splitlines(keepends=True):
        assert line.endswith(b"\n") and len(line)<=65536
        item=api.read(line);assert api.encoded(item)==line
        assert item["format"]==FORMAT+"-"+role.upper()+"-V1"
        assert type(item["sequence"]) is int and item["sequence"]==len(rows)
        assert item["previous_sha256"]==previous and item["lease_sha256"]==lease
        assert item["candidate_only"] is True
        rows.append(item);previous=hashlib.sha256(line).hexdigest()
    return rows,previous

def append(path,role,value,rows,previous,lease,r):
    item={"format":FORMAT+"-"+role.upper()+"-V1","candidate_only":True,
        "sequence":len(rows),"previous_sha256":previous,"lease_sha256":lease,**value}
    r.append(path,item);rows.append(item)
    return item,r.digest(r.encoded(item))

def proposals(spec,api,g):
    catalog_raw=api.safe(spec["donor_catalog"]).read_bytes()
    catalog=g.Catalog(catalog_raw,api.read,api.encoded)
    del catalog_raw
    screen_raw=api.safe(spec["proposal_screen"]).read_bytes()
    ranking=g.ranking(screen_raw,api.read,api.encoded,catalog)
    del screen_raw
    gc.collect()
    return catalog,ranking

def proposal(catalog,ranking,ordinal,g,r):
    assert type(ordinal) is int and 0<=ordinal<len(ranking)//4
    mi,ri,q,frequency=tuple(ranking[4*ordinal:4*ordinal+4])
    donor=catalog.row(ri);row=g.image(donor,mi)
    assert r.normalize(row)==row and frozenset(row[0])==g.BEFORE|{q}
    assert not g.support(row)&g.mask(g.BASE)
    return mi,ri,q,frequency,donor,row

def baseline(spec,out,folder,cover,d,g,r,stream,api,pins,ranking):
    expected=spec["expected_rebuild"];seen=set();consumed=0
    def rows():
        nonlocal consumed
        with (out/"seed/positive.jsonl").open("rb") as source:
            for line in source:
                row=api.bridge(spec).original(line,r);key=r.encoded(row)
                assert key not in seen;seen.add(key);consumed+=1
                yield row
    retained=cover.reconstruct(rows(),fresh=False)
    assert consumed==expected["records"] and cover.statistics["probes"]==consumed
    assert len(retained)==expected["retained_originals"] and cover.next_token==len(retained)+1
    seen.clear();gc.collect()
    count,gaps,buffer=stream.write_selector(folder/"baseline_selector.bin",cover,expected["covered"],
        r.runtime.collect_and_check,excluded_flags=(1,))
    assert count==expected["covered"]
    assert api.meta(folder/"baseline_selector.bin")==spec["expected_selector"]
    assert api.meta_bytes(cover.flags)==spec["expected_classification"]
    assert dict(gaps)=={int(k):v for k,v in spec["expected_remaining_by_flag"].items()}
    assert gaps[1]==11
    api.exact(folder/"baseline_retained.json",r.encoded(retained))
    assert api.meta(folder/"baseline_retained.json")==spec["expected_retained"]
    prior=api.read(api.safe(spec["baseline_remaining"]).read_bytes())
    assert prior["candidate_only"] is True and prior["complete_source"] is False
    indices=prior["indices"]
    assert indices==sorted(set(indices)) and len(indices)==7160234-count
    actual=[i for i,flag in enumerate(cover.flags) if flag!=1 and not cover.get(i)]
    assert actual==indices
    targets=g.current_targets(indices,d,cover)
    census={"format":FORMAT+"-FRESH-BASELINE-CENSUS-V1","candidate_only":True,
        "complete_source":False,"indices":indices,"remaining_by_flag":dict(gaps),
        "target_records":len(targets),"source_rows":g.ROWS,"ranked_donor_proposals":len(ranking)//4,
        "donor_catalog":api.meta(api.safe(spec["donor_catalog"])),
        "proposal_screen":api.meta(api.safe(spec["proposal_screen"])),
        "ordering_only":True,"native_queries":0,"source_or_opening_completion_claim":False}
    census_path=out/"census.json"
    if census_path.exists():assert census_path.read_bytes()==r.encoded(census)
    else:api.exact(census_path,r.encoded(census))
    preflight=api.preflight_check(spec,out)
    identity={"format":FORMAT+"-LEASE-V1","candidate_only":True,"complete_source":False,
        "inputs":pins,"seed":api.meta(out/"seed.json"),
        "positive_seed":api.meta(out/"seed/positive.jsonl"),
        "census":api.meta(census_path),"preflight":api.meta(out/"preflight.json"),
        "limits":spec["limits"],"original_only_reconstruction":True,
        "saved_selectors_used":False,"screen_used_as_acceptance":False,"native_queries":0}
    lease_path=out/"work/inputs.json"
    if lease_path.exists():assert lease_path.read_bytes()==r.encoded(identity)
    else:api.exact(lease_path,r.encoded(identity))
    del prior,actual,preflight
    return retained,targets,census,api.meta(lease_path)["sha256"],{
        "input_originals":consumed,"covered":count,"retained_originals":len(retained),
        "selector":api.meta(folder/"baseline_selector.bin"),
        "retained_rows":api.meta(folder/"baseline_retained.json"),
        "classification":api.meta_bytes(cover.flags),"remaining_by_flag":dict(gaps),
        "stream":buffer,"statistics":dict(cover.statistics)}

def replay(out,cover,retained,targets,catalog,ranking,lease,d,g,a,r,api):
    positives,positive_hash=journal(out/"work/positive.jsonl","positive",lease,api)
    events,event_hash=journal(out/"work/events.jsonl","event",lease,api)
    starts={};done={};tries={};phase_counts=Counter()
    target_set={t[0] for t in targets}
    for e in events:
        if e["kind"]=="START":
            assert type(e["phase"]) is int and 1<=e["phase"]<=3 and e["native_queries"]==0
            mi,ri,q,frequency,donor,row=proposal(catalog,ranking,e["ordinal"],g,r)
            assert e["motion"]==mi and e["source_row"]==ri and e["frequency_hint"]==frequency
            assert e["row_sha256"]==r.digest(r.encoded(row))
            chosen=e["targets"]
            assert isinstance(chosen,list) and len(chosen)<=4 and len(set(chosen))==len(chosen)
            permitted=set(g.candidate_targets(row,mi,targets))
            assert all(type(i) is int and i in target_set and i in permitted for i in chosen)
            starts[e["sequence"]]=e;tries[e["sequence"]]=[];phase_counts[e["phase"]]+=1
        elif e["kind"]=="TRY":
            assert type(e["start"]) is int and e["start"] in starts and e["start"] not in done
            s=starts[e["start"]]
            assert e["row_sha256"]==s["row_sha256"] and e["target"] in s["targets"]
            assert e["target"] not in {z["target"] for z in tries[e["start"]]}
            assert e["status"] in ("UNKNOWN","ACCEPTED")
            assert not any(z["status"]=="ACCEPTED" for z in tries[e["start"]])
            tries[e["start"]].append(e)
        else:
            assert e["kind"]=="DONE" and type(e["start"]) is int and e["start"] in starts
            assert e["start"] not in done
            s=starts[e["start"]]
            assert e["row_sha256"]==s["row_sha256"]
            assert e["status"] in ("ACCEPTED","UNKNOWN","NO_CURRENT_TARGET")
            done[e["start"]]=e
    assert all(n<=128 for n in phase_counts.values()) and len(starts)<=384
    accepted={};new_gain=0;replayed=0
    for z in positives:
        assert z["frame_sha256"]==FRAME and z["public_checked"] is True
        assert type(z["candidate_gain"]) is int and z["candidate_gain"]>0
        assert type(z["witness"]) is int
        origin=z["origin"]
        assert origin["kind"]=="main33_catalog" and type(origin["start"]) is int
        s=starts[origin["start"]]
        mi,ri,q,frequency,donor,row=proposal(catalog,ranking,s["ordinal"],g,r)
        row_hash=r.digest(r.encoded(row));target=origin["actual_target"]
        assert origin["motion"]==mi and origin["source_row"]==ri
        assert origin["catalog_row_sha256"]==r.digest(r.encoded(donor))
        assert target in s["targets"] and origin["actual_target_x"]==sorted(d.decode(target))
        assert origin["actual_target_public_checked"] is True and z["row"]==row
        assert row_hash not in accepted
        ticket=a.checked_target(row,target,cover,r,proposal=False)
        assert ticket is not None and ticket["gain"]==z["candidate_gain"]
        assert ticket["witness"]==z["witness"] and z["witness_x"]==sorted(d.decode(ticket["witness"]))
        assigned=cover.commit(ticket);retained.append(row)
        a.committed_target(ticket,target,assigned,cover,retained,r)
        accepted[row_hash]=z;new_gain+=ticket["gain"];replayed+=1
        if replayed%64==0:r.runtime.collect_and_check()
    r.runtime.collect_and_check()
    resolved=set(accepted)
    for start_id,e in done.items():
        s=starts[start_id];row_hash=s["row_sha256"];trials=tries[start_id]
        if e["status"]=="ACCEPTED":
            assert row_hash in accepted and accepted[row_hash]["origin"]["start"]==start_id
            assert trials and trials[-1]["status"]=="ACCEPTED"
            assert trials[-1]["target"]==accepted[row_hash]["origin"]["actual_target"]
        else:
            assert not any(z["status"]=="ACCEPTED" for z in trials)
            assert not (row_hash in accepted and accepted[row_hash]["origin"]["start"]==start_id)
            if e["status"]=="NO_CURRENT_TARGET":assert not s["targets"] and not trials
            else:assert s["targets"] and [z["target"] for z in trials]==s["targets"]
        resolved.add(row_hash)
    for start_id,trials in tries.items():
        for e in trials:
            if e["status"]=="ACCEPTED":
                key=starts[start_id]["row_sha256"]
                assert key in accepted and accepted[key]["origin"]["start"]==start_id
                assert accepted[key]["origin"]["actual_target"]==e["target"]
    assert len(positives)==len(accepted)<=384
    return {"positives":positives,"positive_hash":positive_hash,
        "events":events,"event_hash":event_hash,"starts":starts,"done":done,
        "tries":tries,"phase_counts":phase_counts,"accepted":accepted,"resolved":resolved,
        "new_gain":new_gain,"replayed":replayed}

def run(spec,out,phase,api,g,a):
    assert type(phase) is int and 1<=phase<=3
    pins,r,m,stream=api.runtime(spec,out);d=r.d;api.seed_check(spec,out)
    assert r.digest(r.encoded(d.frame()))==FRAME
    catalog,ranking=proposals(spec,api,g)
    work=out/"work";work.mkdir(exist_ok=True)
    folder=out/("phase%03d"%phase)
    if folder.exists():
        number=1
        while (out/("phase%03d_resume%03d"%(phase,number))).exists():number+=1
        folder=out/("phase%03d_resume%03d"%(phase,number))
    folder.mkdir()
    before=r.runtime.state();started=time.monotonic()
    ready=False;synchronized=False;stopped=False;error=None
    new_this_pass=0;proposals_this_pass=0;actual_trials=0;replayed=0
    try:
        with r.runtime.bounded_runtime():
            with m.Coverage() as cover:
                before_clear=r.runtime.collect_and_check()
                release_duplicate_classification(cover,d)
                after_clear=r.runtime.collect_and_check()
                with setup_deadline(600,r):
                    retained,targets,data,lease,base=baseline(spec,out,folder,cover,d,g,r,stream,api,pins,ranking)
                    h=replay(out,cover,retained,targets,catalog,ranking,lease,d,g,a,r,api)
                    replayed=h["replayed"];after_replay=r.runtime.collect_and_check()
                    ready=synchronized=True
                with r.deadline(170):
                    for ordinal in range(len(ranking)//4):
                        mi,ri,q,frequency,donor,row=proposal(catalog,ranking,ordinal,g,r)
                        row_hash=r.digest(r.encoded(row))
                        if row_hash in h["resolved"]:continue
                        if h["phase_counts"][phase]>=128:break
                        a.live_rss(r);chosen=[]
                        for index in g.candidate_targets(row,mi,targets):
                            if cover.get(index)==0:
                                chosen.append(index)
                                if len(chosen)==4:break
                        with r.commit_section():
                            start,h["event_hash"]=append(work/"events.jsonl","event",{
                                "kind":"START","phase":phase,"ordinal":ordinal,"motion":mi,
                                "source_row":ri,"frequency_hint":frequency,"row_sha256":row_hash,
                                "targets":chosen,"native_queries":0},
                                h["events"],h["event_hash"],lease,r)
                            h["starts"][start["sequence"]]=start
                            h["tries"][start["sequence"]]=[]
                            h["phase_counts"][phase]+=1;proposals_this_pass+=1
                        status="NO_CURRENT_TARGET" if not chosen else "UNKNOWN"
                        for target in chosen:
                            ticket=None
                            try:
                                actual_trials+=1
                                ticket=a.checked_target(row,target,cover,r,proposal=True)
                                if ticket is not None:
                                    item={"frame_sha256":FRAME,"row":row,
                                        "witness":ticket["witness"],
                                        "witness_x":sorted(d.decode(ticket["witness"])),
                                        "candidate_gain":ticket["gain"],"public_checked":True,
                                        "origin":{"kind":"main33_catalog","start":start["sequence"],
                                            "motion":mi,"source_row":ri,
                                            "catalog_row_sha256":r.digest(r.encoded(donor)),
                                            "actual_target":target,"actual_target_x":sorted(d.decode(target)),
                                            "actual_target_public_checked":True}}
                                    with r.commit_section():
                                        synchronized=False
                                        positive,h["positive_hash"]=append(work/"positive.jsonl","positive",item,
                                            h["positives"],h["positive_hash"],lease,r)
                                        checked=ticket;assigned=cover.commit(ticket);ticket=None
                                        retained.append(row)
                                        a.committed_target(checked,target,assigned,cover,retained,r)
                                        h["accepted"][row_hash]=positive
                                        h["new_gain"]+=positive["candidate_gain"]
                                        new_this_pass+=1;synchronized=True
                                    status="ACCEPTED"
                                with r.commit_section():
                                    trial,h["event_hash"]=append(work/"events.jsonl","event",{
                                        "kind":"TRY","start":start["sequence"],"row_sha256":row_hash,
                                        "target":target,"status":"ACCEPTED" if status=="ACCEPTED" else "UNKNOWN"},
                                        h["events"],h["event_hash"],lease,r)
                                    h["tries"][start["sequence"]].append(trial)
                                if status=="ACCEPTED":break
                            finally:
                                if ticket is not None:cover.discard(ticket)
                            a.live_rss(r)
                        with r.commit_section():
                            end,h["event_hash"]=append(work/"events.jsonl","event",{
                                "kind":"DONE","start":start["sequence"],"row_sha256":row_hash,"status":status},
                                h["events"],h["event_hash"],lease,r)
                            h["done"][start["sequence"]]=end;h["resolved"].add(row_hash)
                        if proposals_this_pass%32==0:r.runtime.collect_and_check()
                        else:a.live_rss(r)
    except r.BudgetStop:
        stopped=True
    except BaseException as exc:
        error=type(exc).__name__+": "+str(exc)
        raise
    finally:
        assert r.runtime.state()==before
        api.recheck(pins)
        result={"format":FORMAT+"-PASS-V1","candidate_only":True,"complete_source":False,
            "phase":phase,"inputs":pins,"setup_complete":ready,
            "journal_native_commit_synchronized_at_exit":synchronized,
            "budget_stopped":stopped,"error":error,
            "donor_proposals_this_pass":proposals_this_pass,"actual_target_trials_this_pass":actual_trials,
            "new_originals_this_pass":new_this_pass,"fresh_replayed_originals":replayed,
            "native_queries":0,"proposal_cap":128,"actual_target_trial_cap":512,
            "proposal_seconds":170,"rss_ceiling_kib":245760,"runtime_restored":True,
            "seconds":time.monotonic()-started,
            "journals":{n:api.meta(work/n) for n in ("positive.jsonl","events.jsonl") if (work/n).exists()},
            "screen_is_ordering_only":True,"source_or_opening_completion_claim":False}
        if ready:
            result.update({"baseline":base,"before_clear":before_clear,"after_clear":after_clear,
                "after_replay":after_replay,"census":api.meta(out/"census.json"),
                "lease":api.meta(work/"inputs.json"),"loaded_repository_files":api.loaded(pins)})
        api.atomic(folder/"report.json",result)
        api.atomic(out/"last_pass.json",{"report":str((folder/"report.json").relative_to(api.ROOT)),
            "pin":api.meta(folder/"report.json"),"phase":phase})
        print(api.encoded({k:result[k] for k in ("format","phase","setup_complete",
            "donor_proposals_this_pass","actual_target_trials_this_pass","new_originals_this_pass",
            "budget_stopped","error","seconds","native_queries")}).decode(),end="",flush=True)
    return result

def verify(spec,out,api,g,a):
    pins,r,m,stream=api.runtime(spec,out);d=r.d;api.seed_check(spec,out)
    catalog,ranking=proposals(spec,api,g)
    number=1
    while (out/("check%03d"%number)).exists():number+=1
    folder=out/("check%03d"%number);folder.mkdir()
    old=r.runtime.state();started=time.monotonic()
    try:
        with r.runtime.bounded_runtime():
            with m.Coverage() as cover:
                before_clear=r.runtime.collect_and_check()
                release_duplicate_classification(cover,d)
                after_clear=r.runtime.collect_and_check()
                with setup_deadline(600,r):
                    retained,targets,data,lease,base=baseline(spec,out,folder,cover,d,g,r,stream,api,pins,ranking)
                    h=replay(out,cover,retained,targets,catalog,ranking,lease,d,g,a,r,api)
                    remaining=[i for i in data["indices"] if not cover.get(i)]
                    count=base["covered"]+h["new_gain"]
                    assert count==7160234-len(remaining)
                    got,gaps,buffer=stream.write_selector(folder/"selector.bin",cover,count,
                        r.runtime.collect_and_check,excluded_flags=(1,))
                    assert got==count and gaps[1]==11 and cover.next_token==len(retained)+1
                    assert len(retained)==base["retained_originals"]+len(h["positives"])
                    api.exact(folder/"classification.bin",cover.flags)
                    api.exact(folder/"retained.json",r.encoded(retained))
                    api.exact(folder/"remaining.json",r.encoded({
                        "candidate_only":True,"complete_source":False,"indices":remaining,
                        "original_required_zero_count":len(data["indices"]),
                        "ordering_resolved_rows":len(h["resolved"]),
                        "source_or_opening_completion_claim":False}))
                    statistics=dict(cover.statistics);final_rss=r.runtime.collect_and_check()
                    assert d.flags.cache_info().currsize==0
        assert r.runtime.state()==old;api.recheck(pins)
        report={"format":FORMAT+"-FRESH-RECONSTRUCTION-V1","candidate_only":True,
            "complete_source":False,"inputs":pins,"lease":api.meta(out/"work/inputs.json"),
            "census":api.meta(out/"census.json"),"preflight":api.meta(out/"preflight.json"),
            "seed":api.meta(out/"seed.json"),
            "journals":{n:api.meta(out/"work"/n) for n in ("positive.jsonl","events.jsonl")},
            "baseline":base,"input_originals":base["input_originals"]+len(h["positives"]),
            "retained_originals":len(retained),"new_originals":len(h["positives"]),
            "covered":count,"new_candidate_positions":h["new_gain"],
            "remaining_by_flag":dict(gaps),"remaining_required":len(remaining),
            "initial_required_zeros":len(data["indices"]),"source_catalog_rows":g.ROWS,
            "ranked_donor_proposals":len(ranking)//4,"ordering_resolved_rows":len(h["resolved"]),
            "donor_proposals_started":len(h["starts"]),"proposals_by_phase":dict(h["phase_counts"]),
            "actual_target_trials_recorded":sum(len(t) for t in h["tries"].values()),
            "all_new_originals_freshly_rechecked":True,"saved_selectors_used":False,
            "actual_target_and_native_witness_both_checked":True,
            "screen_used_as_acceptance":False,"native_queries":0,"statistics":statistics,
            "stream":buffer,"before_clear":before_clear,"after_clear":after_clear,"final_rss":final_rss,
            "runtime_restored":True,"rss_ceiling_kib":245760,
            "loaded_repository_files":api.loaded(pins),"seconds":time.monotonic()-started,
            "source_or_opening_completion_claim":False,
            "files":{n:api.meta(folder/n) for n in ("selector.bin","classification.bin","retained.json","remaining.json")}}
        api.exact(folder/"report.json",r.encoded(report))
        api.exact(folder/"manifest.json",r.encoded({"candidate_only":True,"complete_source":False,
            "files":{**report["files"],"report.json":api.meta(folder/"report.json")}}))
        api.atomic(out/"latest.json",{"snapshot":str(folder.relative_to(api.ROOT)),
            "manifest":api.meta(folder/"manifest.json")})
        print(api.encoded({k:report[k] for k in ("format","input_originals","retained_originals",
            "covered","new_candidate_positions","remaining_by_flag","donor_proposals_started",
            "final_rss","native_queries")}).decode(),end="",flush=True)
        return report
    finally:
        assert r.runtime.state()==old
