"""Bounded continuation to the exact remaining XY union. No Finder is instantiated.

Native propagation and actual certificate admission use the frozen Coverage
probe/check/nonce-commit interface. Saved selectors never reconstruct state.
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


@contextmanager
def setup_deadline(seconds,r):
    assert seconds==600
    previous=signal.getsignal(signal.SIGALRM)
    assert signal.getitimer(signal.ITIMER_REAL)==(0.0,0.0)
    def stop(*_):raise r.BudgetStop()
    signal.signal(signal.SIGALRM,stop)
    signal.setitimer(signal.ITIMER_REAL,seconds)
    try:yield
    finally:
        signal.setitimer(signal.ITIMER_REAL,0)
        signal.signal(signal.SIGALRM,previous)


def release_duplicate_classification(cover,d):
    # Byte-identical assertions and release from the verified private worker.
    assert d.flags.cache_info().currsize == 1
    assert type(cover.flags) is bytes and len(cover.flags) == d.TOTAL
    assert cover.flags is not d.flags() and cover.flags == d.flags()
    d.flags.cache_clear()
    assert d.flags.cache_info().currsize == 0


def journal(path,role,lease,api):
    """Keep exact torn bytes before truncating a stopped writer's final line."""
    path=Path(path)
    if not path.exists():api.exact(path,b"")
    assert path.stat().st_size<=16<<20
    raw=path.read_bytes()
    if raw and not raw.endswith(b"\n"):
        end=raw.rfind(b"\n")+1
        torn=raw[end:]
        backup=path.with_name(path.name+".torn."+hashlib.sha256(torn).hexdigest())
        if backup.exists():assert backup.read_bytes()==torn
        else:api.exact(backup,torn)
        with path.open("r+b") as stream:
            stream.truncate(end);stream.flush();os.fsync(stream.fileno())
        raw=raw[:end]
    previous="0"*64
    rows=[]
    for line in raw.splitlines(keepends=True):
        assert line.endswith(b"\n") and len(line)<=65536
        row=api.read(line)
        assert api.encoded(row)==line
        assert row["format"]=="MAIN60-XY002-"+role.upper()+"-V1"
        assert type(row["sequence"]) is int and row["sequence"]==len(rows) and row["previous_sha256"]==previous
        assert row["lease_sha256"]==lease and row["candidate_only"] is True
        previous=hashlib.sha256(line).hexdigest();rows.append(row)
    return rows,previous


def append(path,role,value,rows,previous,lease,r):
    item={"format":"MAIN60-XY002-"+role.upper()+"-V1","candidate_only":True,
          "sequence":len(rows),"previous_sha256":previous,
          "lease_sha256":lease,**value}
    r.append(path,item)
    rows.append(item)
    return item,r.digest(r.encoded(item))


def census(cover,retained,d,g,r,expected_gaps):
    """Read only this freshly rebuilt native selector under the writer lock."""
    zeros=[];intersection=[];donors={};by_flag=Counter();first={}
    for i,flag in enumerate(cover.flags):
        if i%1048576==0:r.runtime.collect_and_check()
        token=cover.get(i)
        assert 0<=token<cover.next_token
        if flag==1:
            assert token==0
            continue
        if token:continue
        j=g.mirror_index(i,d)
        assert cover.flags[j]==flag and g.mirror_index(j,d)==i
        other=cover.get(j)
        assert 0<=other<=len(retained)
        zeros.append([i,j,other]);by_flag[int(flag)]+=1
        if not other:intersection.append(i)
        else:
            donors[other]=donors.get(other,0)+1
            first.setdefault(other,i)
    ordered=[[token,donors[token],first[token]]
             for token in sorted(donors,key=lambda t:(-donors[t],first[t],t))]
    assert sum(donors.values())==len(zeros)-len(intersection)
    assert len(zeros)==9085
    assert dict(by_flag)=={int(k):v for k,v in expected_gaps.items() if int(k)!=1 and v}
    assert len(intersection)==7087 and len(zeros)-len(intersection)==1998
    assert len(ordered)<=1998 and all(1<=t<=34942 for t,_,_ in ordered)
    zero_set={z[0] for z in zeros}
    assert intersection==[i for i,j,_ in zeros if j in zero_set]
    r.runtime.collect_and_check()
    return {"format":"MAIN60-XY002-FRESH-CENSUS-V1","candidate_only":True,
        "complete_source":False,"baseline_originals":43826,
        "baseline_covered":7151149,"baseline_retained":43631,
        "zeros":zeros,"remaining_by_flag":dict(by_flag),
        "intersection":intersection,"donors":ordered,
        "possible_exact_gain":len(zeros)-len(intersection),
        "useful_donor_count":len(ordered),"native_queries":0,
        "source_or_opening_completion_claim":False}


def baseline(spec,out,folder,cover,d,g,r,m,stream,api,pins):
    seen=set();consumed=0;gain=0
    def rows():
        nonlocal consumed
        with (out/"seed/positive.jsonl").open("rb") as source:
            for line in source:
                row=api.bridge(spec).original(line,r);key=r.encoded(row)
                assert key not in seen;seen.add(key);consumed+=1
                yield row
    retained=cover.reconstruct(rows(),fresh=False)
    assert consumed==43826 and cover.statistics["probes"]==43826
    assert len(retained)==43631 and cover.next_token==43632
    seen.clear();gc.collect()
    count,gaps,buffer=stream.write_selector(folder/"baseline_selector.bin",cover,7151149,
        r.runtime.collect_and_check,excluded_flags=(1,))
    assert api.meta(folder/"baseline_selector.bin")==spec["expected_selector"]
    assert r.digest(cover.flags)==spec["expected_classification"]["sha256"]
    assert len(cover.flags)==spec["expected_classification"]["bytes"]
    assert dict(gaps)=={int(k):v for k,v in spec["expected_remaining_by_flag"].items()}
    assert gaps[1]==11 and sum(v for k,v in gaps.items() if k!=1)==9085
    api.exact(folder/"baseline_retained.json",r.encoded(retained))
    assert api.meta(folder/"baseline_retained.json")==spec["expected_retained"]
    observed=census(cover,retained,d,g,r,spec["expected_remaining_by_flag"])
    prior=api.read(api.safe(spec["prior_xy"]["source_census"]).read_bytes())
    assert prior["format"]=="MAIN60-XY-FRESH-CENSUS-V1"
    assert len(prior["zeros"])==48982 and len(prior["intersection"])==7087
    assert observed["intersection"]==prior["intersection"]
    del prior
    census_path=out/"census.json"
    if census_path.exists():assert census_path.read_bytes()==r.encoded(observed)
    else:api.exact(census_path,r.encoded(observed))
    geometry=g.preflight(d,r)
    if (out/"geometry.json").exists():assert (out/"geometry.json").read_bytes()==r.encoded(geometry)
    else:api.exact(out/"geometry.json",r.encoded(geometry))
    identity={"format":"MAIN60-XY002-LEASE-V1","candidate_only":True,"complete_source":False,
        "inputs":pins,"seed":api.meta(out/"seed.json"),
        "positive_seed":api.meta(out/"seed/positive.jsonl"),
        "census":api.meta(census_path),"geometry":api.meta(out/"geometry.json"),
        "limits":spec["limits"],"original_only_reconstruction":True,
        "saved_selectors_used":False,"native_queries":0}
    lease_path=out/"work/inputs.json"
    if lease_path.exists():assert lease_path.read_bytes()==r.encoded(identity)
    else:api.exact(lease_path,r.encoded(identity))
    return retained,observed,api.meta(lease_path)["sha256"],{
        "input_originals":consumed,"covered":count,"retained_originals":len(retained),
        "selector":api.meta(folder/"baseline_selector.bin"),
        "retained_rows":api.meta(folder/"baseline_retained.json"),
        "classification":api.meta_bytes(cover.flags),"remaining_by_flag":dict(gaps),
        "stream":buffer,"statistics":dict(cover.statistics)}


def replay(out,cover,retained,data,lease,d,g,r,api):
    positive_path=out/"work/positive.jsonl";events_path=out/"work/events.jsonl"
    new_gain=0;replayed=0
    by_token={row[0]:row for row in data["donors"]}
    selected=set(by_token)
    positives,positive_hash=journal(positive_path,"positive",lease,api)
    events,event_hash=journal(events_path,"event",lease,api)
    starts={};done={};phase_counts=Counter()
    def proposal(token):
        assert type(token) is int and token in selected
        donor=retained[token-1]
        assert token<=34942
        row=g.image(donor,r)
        assert g.image(row,r)==donor
        return row
    for e in events:
        token=e["donor_token"];row=proposal(token)
        assert e["row_sha256"]==r.digest(r.encoded(row))
        assert e["selected_gap"]==by_token[token][2]
        if e["kind"]=="START":
            assert type(e["phase"]) is int and 1<=e["phase"]<=3
            assert e["native_queries"]==0
            starts[e["sequence"]]=e;phase_counts[e["phase"]]+=1
        else:
            assert e["kind"]=="DONE" and e["status"] in ("ACCEPTED","ZERO_GAIN")
            assert type(e["start"]) is int
            start=starts[e["start"]]
            assert start["donor_token"]==token and e["start"] not in done
            done[e["start"]]=e
    assert all(n<=4096 for n in phase_counts.values()) and len(starts)<=12288
    accepted={}
    for z in positives:
        assert z["frame_sha256"]==FRAME and z["public_checked"] is True
        assert type(z["witness"]) is int and type(z["candidate_gain"]) is int
        origin=z["origin"]
        assert origin["kind"]=="xy_image" and type(origin["start"]) is int
        start=starts[origin["start"]];token=start["donor_token"]
        assert origin["donor_token"]==token and token not in accepted
        row=proposal(token)
        assert z["row"]==row and origin["selected_gap"]==by_token[token][2]
        assert origin["donor_row_sha256"]==r.digest(r.encoded(retained[token-1]))
        ticket=cover.probe(row)
        assert ticket["gain"]==z["candidate_gain"]>0
        assert ticket["witness"]==z["witness"]
        assert z["witness_x"]==sorted(d.decode(ticket["witness"]))
        cover.check(ticket)
        assigned=cover.commit(ticket)
        retained.append(row)
        assert assigned==len(retained)
        new_gain+=ticket["gain"];replayed+=1
        accepted[token]=z
        rss=r.runtime.current_rss()
        assert rss<=245760,("RSS ceiling exceeded during fresh replay",rss)
        if replayed%64==0:r.runtime.collect_and_check()
    r.runtime.collect_and_check()
    resolved=set(accepted)
    for start_id,event in done.items():
        token=event["donor_token"]
        if event["status"]=="ACCEPTED":
            assert token in accepted and accepted[token]["origin"]["start"]==start_id
        else:
            assert token not in accepted
            ticket=cover.probe(proposal(token))
            assert ticket["gain"]==0
            cover.discard(ticket)
        resolved.add(token)
    assert len(positives)==len(accepted) and len(positives)<=1998
    
    return {"by_token":by_token,"selected":selected,"proposal":proposal,
        "positives":positives,"positive_hash":positive_hash,"events":events,"event_hash":event_hash,
        "starts":starts,"done":done,"phase_counts":phase_counts,"accepted":accepted,
        "resolved":resolved,"new_gain":new_gain,"replayed":replayed}


def run(spec,out,phase,api,g):
    assert type(phase) is int and 1<=phase<=3
    pins,r,m,stream=api.runtime(spec,out)
    d=r.d;api.seed_check(spec,out)
    assert r.digest(r.encoded(d.frame()))==FRAME
    work=out/"work";work.mkdir(exist_ok=True)
    folder=out/("phase%03d"%phase)
    if folder.exists():
        number=1
        while (out/("phase%03d_resume%03d"%(phase,number))).exists():number+=1
        folder=out/("phase%03d_resume%03d"%(phase,number))
    folder.mkdir()
    before_state=r.runtime.state();started=time.monotonic()
    ready=False;synchronized=False;stopped=False;error=None
    new_this_pass=0;proposals_this_pass=0;replayed=0;new_gain=0
    positives=[];events=[];positive_hash=event_hash="0"*64
    cover=None;complete=False;result=None
    positive_path=work/"positive.jsonl";events_path=work/"events.jsonl"
    try:
        with r.runtime.bounded_runtime():
            with m.Coverage() as cover:
                before_clear=r.runtime.collect_and_check()
                release_duplicate_classification(cover,d)
                after_clear=r.runtime.collect_and_check()
                with setup_deadline(600,r):
                    retained,data,lease,base=baseline(spec,out,folder,cover,d,g,r,m,stream,api,pins)
                    base_count=len(retained)
                    history=replay(out,cover,retained,data,lease,d,g,r,api)
                    by_token=history["by_token"];selected=history["selected"];proposal=history["proposal"]
                    positives=history["positives"];positive_hash=history["positive_hash"]
                    events=history["events"];event_hash=history["event_hash"]
                    starts=history["starts"];done=history["done"];phase_counts=history["phase_counts"]
                    accepted=history["accepted"];resolved=history["resolved"]
                    new_gain=history["new_gain"];replayed=history["replayed"]
                    after_replay=r.runtime.collect_and_check()
                    ready=synchronized=True
                # This budget is for donor proposals, not native Finder queries.
                with r.deadline(170):
                    for token,frequency,target in data["donors"]:
                        if token in resolved:continue
                        if phase_counts[phase]>=4096:break
                        assert r.runtime.current_rss()<=245760
                        row=proposal(token);row_hash=r.digest(r.encoded(row))
                        with r.commit_section():
                            start,event_hash=append(events_path,"event",{
                                "kind":"START","phase":phase,"donor_token":token,
                                "row_sha256":row_hash,"selected_gap":target,"native_queries":0},
                                events,event_hash,lease,r)
                            starts[start["sequence"]]=start
                            phase_counts[phase]+=1;proposals_this_pass+=1
                        ticket=None
                        try:
                            ticket=cover.probe(row)
                            status="ZERO_GAIN"
                            if ticket["gain"]:
                                # Same actual witness/check/fsync/nonce-commit sequence
                                # as the frozen worker's admit(). No mirrored bitmap
                                # or historical validity result bypasses this check.
                                cover.check(ticket)
                                assert r.runtime.current_rss()<=245760
                                item={"frame_sha256":FRAME,"row":row,
                                    "witness":ticket["witness"],
                                    "witness_x":sorted(d.decode(ticket["witness"])),
                                    "candidate_gain":ticket["gain"],"public_checked":True,
                                    "origin":{"kind":"xy_image","start":start["sequence"],
                                        "donor_token":token,"selected_gap":target,
                                        "donor_row_sha256":r.digest(r.encoded(retained[token-1]))}}
                                with r.commit_section():
                                    synchronized=False
                                    admitted,positive_hash=append(positive_path,"positive",item,
                                        positives,positive_hash,lease,r)
                                    assigned=cover.commit(ticket);ticket=None
                                    new_gain+=admitted["candidate_gain"]
                                    retained.append(row);assert assigned==len(retained)
                                    accepted[token]=admitted
                                    new_this_pass+=1;synchronized=True
                                status="ACCEPTED"
                            else:
                                cover.discard(ticket);ticket=None
                            with r.commit_section():
                                end,event_hash=append(events_path,"event",{
                                    "kind":"DONE","start":start["sequence"],"donor_token":token,
                                    "row_sha256":row_hash,"selected_gap":target,"status":status},
                                    events,event_hash,lease,r)
                                done[start["sequence"]]=end;resolved.add(token)
                        finally:
                            if ticket is not None:cover.discard(ticket)
                        if proposals_this_pass%32==0:r.runtime.collect_and_check()
                        else:assert r.runtime.current_rss()<=245760
                    complete=resolved==selected
    except r.BudgetStop:
        stopped=True
    except BaseException as exc:
        error=type(exc).__name__+": "+str(exc)
        raise
    finally:
        assert r.runtime.state()==before_state
        # Coverage is closed by its context. The stopped journal is authoritative;
        # a separate fresh snapshot subprocess rebuilds it before reporting gains.
        api.recheck(pins)
        result={"format":"MAIN60-XY002-PASS-V1","candidate_only":True,"complete_source":False,
            "phase":phase,"inputs":pins,"setup_complete":ready,
            "journal_native_commit_synchronized_at_exit":synchronized,
            "budget_stopped":stopped,"error":error,
            "donor_proposals_this_pass":proposals_this_pass,
            "new_originals_this_pass":new_this_pass,"fresh_replayed_originals":replayed,
            "native_queries":0,"proposal_cap":4096,"proposal_seconds":170,
            "rss_ceiling_kib":245760,"runtime_restored":True,
            "selected_donors_exhausted_before_snapshot":complete,
            "seconds":time.monotonic()-started,
            "journals":{n:api.meta(work/n) for n in ("positive.jsonl","events.jsonl")
                        if (work/n).exists()},
            "source_or_opening_completion_claim":False}
        if ready:
            result.update({"baseline":base,"before_clear":before_clear,
                "after_clear":after_clear,"after_replay":after_replay,
                "census":api.meta(out/"census.json"),"lease":api.meta(work/"inputs.json"),
                "loaded_repository_files":api.loaded(pins)})
        api.atomic(folder/"report.json",result)
        api.atomic(out/"last_pass.json",{"report":str((folder/"report.json").relative_to(api.ROOT)),
            "pin":api.meta(folder/"report.json"),"phase":phase})
        print(api.encoded({k:result[k] for k in ("format","phase","setup_complete",
            "donor_proposals_this_pass","new_originals_this_pass","budget_stopped","error",
            "seconds","native_queries")}).decode(),end="",flush=True)
    return result


def verify(spec,out,api,g):
    """Freshly reconstruct both journals; emit no source-completion receipt."""
    pins,r,m,stream=api.runtime(spec,out)
    d=r.d;api.seed_check(spec,out)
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
                    retained,data,lease,base=baseline(spec,out,folder,cover,d,g,r,m,stream,api,pins)
                    history=replay(out,cover,retained,data,lease,d,g,r,api)
                    remaining=[i for i,j,token in data["zeros"] if not cover.get(i)]
                    intersect=set(data["intersection"]);present=set(remaining)
                    assert intersect<=present
                    assert len(remaining)<=len(data["zeros"])
                    exhausted=history["resolved"]==history["selected"]
                    if exhausted:assert remaining==data["intersection"]
                    count=7151149+history["new_gain"]
                    assert count==7160234-len(remaining)
                    assert history["new_gain"]<=1998 and count<=7153147
                    assert 7087<=len(remaining)<=9085
                    if exhausted:assert count==7153147 and len(remaining)==7087
                    got,gaps,buffer=stream.write_selector(folder/"selector.bin",cover,count,
                        r.runtime.collect_and_check,excluded_flags=(1,))
                    assert got==count and gaps[1]==11 and cover.next_token==len(retained)+1
                    assert len(retained)==43631+len(history["positives"])
                    api.exact(folder/"classification.bin",cover.flags)
                    api.exact(folder/"retained.json",r.encoded(retained))
                    api.exact(folder/"remaining.json",r.encoded({
                        "candidate_only":True,"complete_source":False,
                        "indices":remaining,"intersection":data["intersection"],
                        "selected_donors_not_resolved":sorted(history["selected"]-history["resolved"])}))
                    statistics=dict(cover.statistics);final_rss=r.runtime.collect_and_check()
                    assert d.flags.cache_info().currsize==0
        assert r.runtime.state()==old;api.recheck(pins)
        report={"format":"MAIN60-XY002-FRESH-RECONSTRUCTION-V1","candidate_only":True,
            "complete_source":False,"inputs":pins,"lease":api.meta(out/"work/inputs.json"),
            "census":api.meta(out/"census.json"),"seed":api.meta(out/"seed.json"),
            "journals":{n:api.meta(out/"work"/n) for n in ("positive.jsonl","events.jsonl")},
            "baseline":base,"input_originals":43826+len(history["positives"]),
            "retained_originals":len(retained),"new_originals":len(history["positives"]),
            "covered":count,"new_candidate_positions":count-7151149,
            "remaining_by_flag":dict(gaps),"remaining_required":len(remaining),
            "initial_required_zeros":len(data["zeros"]),"possible_exact_gain":data["possible_exact_gain"],
            "intersection_count":len(data["intersection"]),
            "useful_donor_count":len(history["selected"]),
            "resolved_donors":len(history["resolved"]),
            "donor_proposals_started":len(history["starts"]),
            "proposals_by_phase":dict(history["phase_counts"]),
            "selected_donors_exhausted":exhausted,
            "symmetry_target_reached":remaining==data["intersection"],
            "all_new_originals_freshly_rechecked":True,"saved_selectors_used":False,
            "native_queries":0,"statistics":statistics,"stream":buffer,
            "before_clear":before_clear,"after_clear":after_clear,"final_rss":final_rss,
            "runtime_restored":True,"rss_ceiling_kib":245760,
            "loaded_repository_files":api.loaded(pins),"seconds":time.monotonic()-started,
            "source_or_opening_completion_claim":False,
            "files":{n:api.meta(folder/n) for n in
                     ("selector.bin","classification.bin","retained.json","remaining.json")}}
        api.exact(folder/"report.json",r.encoded(report))
        api.exact(folder/"manifest.json",r.encoded({
            "candidate_only":True,"complete_source":False,
            "files":{**report["files"],"report.json":api.meta(folder/"report.json")}}))
        api.atomic(out/"latest.json",{"snapshot":str(folder.relative_to(api.ROOT)),
            "manifest":api.meta(folder/"manifest.json")})
        print(api.encoded({k:report[k] for k in ("format","input_originals","retained_originals",
            "covered","new_candidate_positions","remaining_by_flag","donor_proposals_started",
            "selected_donors_exhausted","symmetry_target_reached","final_rss","native_queries")}).decode(),end="",flush=True)
        return report
    finally:
        assert r.runtime.state()==old
