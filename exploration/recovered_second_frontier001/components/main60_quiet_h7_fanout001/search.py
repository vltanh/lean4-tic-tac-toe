"""At most sixty-four actual quiet H7 targets with durable per-board/profile START bounds."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
from collections import Counter
import fcntl
import hashlib
import signal
import time
import boundary as b
g=b.g

def journal(path):
    if not path.exists():b.exact(path,b"")
    assert path.stat().st_size<=4<<20
    raw=path.read_bytes();end=raw.rfind(b"\n")+1
    if end!=len(raw):
        tail=raw[end:];name=path.name+".torn-"+hashlib.sha256(tail).hexdigest()+".bin"
        with b.protected():
            evidence=path.with_name(name)
            if evidence.exists():assert evidence.read_bytes()==tail
            else:b.exact(evidence,tail)
            with path.open("r+b") as f:f.truncate(end);f.flush();b.os.fsync(f.fileno())
        raw=raw[:end]
    result=[]
    for line in raw.splitlines(keepends=True):
        value=b.read(line);assert b.encoded(value)==line
        result.append((value,hashlib.sha256(line).hexdigest()))
    return result

def append(path,item):
    line=b.encoded(item);assert len(line)<=65536
    with path.open("ab",buffering=0) as f:assert f.write(line)==len(line);b.os.fsync(f.fileno())
    return hashlib.sha256(line).hexdigest()

def run(spec,out,pid):
    pins=b.prepared_inputs(spec,out);pre=b.load(out/"preflight.json");hint=b.load(out/"mask_hints.json")
    target=b.load(out/"targets.json");selected=b.target_selection(spec)
    assert target["format"]=="MAIN60-QUIET-H7-FANOUT-TARGETS-V1"
    assert target["candidate_only"] is True and target["complete_source"] is False
    assert target["batch"]==pre["batch"]==hint["batch"]==spec["active_batch"]
    assert target["inputs"]==pins and target["selection"]==selected
    assert target["targets"]==pre["targets"]==g.make_tasks(selected,hint["source"]["reply_frequencies"])
    assert target["reply_frequencies"]==hint["source"]["reply_frequencies"]
    assert pre["target_file"]==b.meta(out/"targets.json")
    assert pre["hint_source"]==b.meta(out/"hint_source.json")
    assert pre["format"]=="MAIN60-QUIET-H7-FANOUT-PREFLIGHT-V1" and pre["complete_preflight"] is True
    assert pre["inputs"]==hint["inputs"]==pins and pre["runtime_restored"] is True
    assert pre["mask_hints"]==b.meta(out/"mask_hints.json")
    assert hint["format"]=="MAIN60-QUIET-H7-FANOUT-MASK-HINTS-V1"
    assert hint["candidate_only"] is True and hint["complete_source"] is False and hint["validity_adopted"] is False
    masks=hint["masks"];assert masks==sorted(set(masks))
    assert all(type(m) is int and 0<=m<1<<25 for m in masks) and masks
    pins={**pins,str((out/"preflight.json").relative_to(b.ROOT)):b.meta(out/"preflight.json"),
          str((out/"mask_hints.json").relative_to(b.ROOT)):b.meta(out/"mask_hints.json"),
          str((out/"targets.json").relative_to(b.ROOT)):b.meta(out/"targets.json")}
    b.recheck(pins);assert not (out/"verified.json").exists()
    tasks=g.task_map(pre["targets"]);entries={};state_before=None
    lease={"format":"MAIN60-QUIET-H7-FANOUT-LEASE-V1","candidate_only":True,"complete_source":False,
           "inputs":dict(sorted(pins.items())),"batch":spec["active_batch"],"targets":g.tasks(pre["targets"]),"profiles":spec["profiles"],
           "limits":spec["limits"],"saved_selector_used":False,"historical_validity_adopted":False}
    lease_path=out/"inputs.json"
    if lease_path.exists():assert b.load(lease_path)==lease
    else:b.exact(lease_path,b.encoded(lease))
    lease_hash=hashlib.sha256(b.encoded(lease)).hexdigest()
    attempts_path=out/"attempts.jsonl";positive_path=out/"positive.jsonl"
    old_attempts=journal(attempts_path);old_positives=journal(positive_path)
    starts={};done={};positive_starts=set();tried=set();profile_counts=Counter();root_counts=Counter()
    attempt_sequence=0;attempt_previous="0"*64
    positive_sequence=0;positive_previous="0"*64
    stats={"new_native_queries":0,"new_native_positives":0,"resumed_actual_checks":0,
           "new_actual_checks":0,"total_saved_starts":0,"saved_pending_queries":0}
    resume_complete=False;budget_stopped=False;error=None;requested=False
    started=time.monotonic();memory=None;r=engine=None
    phase_queries=phase_positives=0;loaded=[]
    def actual(index,q,cert):
        assert type(index) is int and index in tasks and type(q) is int and g.flat(cert)
        x=g.cells(tasks[index]["x7"]);assert q in g.safe_replies(x,g.BEFORE)
        r.v.check_cert(set(x),set(g.BEFORE|{q}),cert)
        assert r.runtime.current_rss()<=245760
        return [cert[0],list(cert[1])]
    def event(kind,index,q,profile,**extra):
        nonlocal attempt_sequence,attempt_previous
        item={"format":"MAIN60-QUIET-H7-FANOUT-QUERY-V1","candidate_only":True,"kind":kind,
              "lease_sha256":lease_hash,"sequence":attempt_sequence,"previous_sha256":attempt_previous,
              "index":index,"x7":tasks[index]["x7"],"before_o6":sorted(g.BEFORE),
              "reply":q,"profile":profile,"parameters":spec["profiles"][profile],**extra}
        digest=append(attempts_path,item)
        attempt_sequence+=1;attempt_previous=digest
        return item,digest
    def admit(index,q,cert,start_id,start_hash):
        nonlocal positive_sequence,positive_previous
        assert resume_complete and index not in entries and start_id in starts
        value=actual(index,q,cert);stats["new_actual_checks"]+=1
        item={"format":"MAIN60-QUIET-H7-FANOUT-ACTUAL-V1","candidate_only":True,"public_checked":True,
              "lease_sha256":lease_hash,"sequence":positive_sequence,"previous_sha256":positive_previous,
              "index":index,"x7":tasks[index]["x7"],"before_o6":sorted(g.BEFORE),"reply":q,
              "certificate":value,"query_start_sequence":start_id,"query_start_sha256":start_hash}
        with b.protected():
            positive_previous=append(positive_path,item)
            entries[index]={"reply":q,"policy":value}
            positive_starts.add(start_id)
            positive_sequence+=1
    def save():
        unknown=sorted(set(tasks)-set(entries))
        candidate={"format":"MAIN60-QUIET-H7-FANOUT-CANDIDATE-V1","candidate_only":True,"complete_source":False,
                   "base_x":sorted(g.BASE),"before_o6":sorted(g.BEFORE),"batch":spec["active_batch"],"target_indices":sorted(tasks),
                   "entries":{str(i):entries[i] for i in sorted(entries)},"unknown_indices":unknown,
                   "complete_candidate":not unknown}
        stats["total_saved_starts"]=len(starts);stats["saved_pending_queries"]=len(set(starts)-set(done))
        report={"format":"MAIN60-QUIET-H7-FANOUT-SEARCH-REPORT-V1","candidate_only":True,"complete_source":False,
                "inputs":dict(sorted(pins.items())),"lease_sha256":lease_hash,"batch":spec["active_batch"],"profile":pid,
                "targets":len(tasks),"complete_roots":len(entries),"complete_indices":sorted(entries),
                "unknown_indices":unknown,"resume_complete":resume_complete,"budget_stopped":budget_stopped,
                "requested_stop":requested,"error":error,"statistics":dict(stats),
                "profile_started_counts":{str(k):v for k,v in sorted(profile_counts.items())},
                "new_profile_queries":phase_queries,"new_profile_positives":phase_positives,
                "attempt_records":attempt_sequence,"positive_records":positive_sequence,
                "native_query_budget_charged_at_durable_START":True,
                "attempts":b.meta(attempts_path),"positive":b.meta(positive_path),
                "runtime_restored":r is not None and r.runtime.state()==state_before,
                "loaded_repository_python":loaded,"memory":memory,"seconds":time.monotonic()-started,
                "whole_main60_complete":False,"independent_cold_subset_required":True}
        b.atomic(out/"candidate.json",candidate);b.atomic(out/"report.json",report)
        b.atomic(out/("phase"+str(pid)+".json"),report)
        print(b.encoded({k:report[k] for k in ("format","profile","complete_roots","unknown_indices",
                    "resume_complete","budget_stopped","error","statistics","seconds")}).decode(),end="",flush=True)
    old_handlers={sig:signal.getsignal(sig) for sig in (signal.SIGTERM,signal.SIGINT)}
    def stop(*_):raise b.RequestedStop()
    for sig in old_handlers:signal.signal(sig,stop)
    try:
        r,engine=b.runtime(spec,native=True);state_before=r.runtime.state()
        with r.runtime.bounded_runtime(),engine.limits(address_mib=512):
            with b.deadline(170):
                for item,digest in old_attempts:
                    assert item["format"]=="MAIN60-QUIET-H7-FANOUT-QUERY-V1" and item["candidate_only"] is True
                    assert item["lease_sha256"]==lease_hash and item["sequence"]==attempt_sequence
                    assert item["previous_sha256"]==attempt_previous
                    i,q,p=item["index"],item["reply"],item["profile"]
                    assert type(i) is int and i in tasks and type(p) is int and p in range(3)
                    assert type(q) is int and q in tasks[i]["reply_order"]
                    assert item["x7"]==tasks[i]["x7"] and item["before_o6"]==sorted(g.BEFORE)
                    assert item["parameters"]==spec["profiles"][p]
                    if item["kind"]=="START":
                        tag=(i,p,q);assert tag not in tried and set(item)=={
                            "format","candidate_only","kind","lease_sha256","sequence","previous_sha256",
                            "index","x7","before_o6","reply","profile","parameters"}
                        tried.add(tag);profile_counts[p]+=1;root_counts[i,p]+=1
                        assert profile_counts[p]<=512 and root_counts[i,p]<=8 and len(starts)<1536
                        starts[attempt_sequence]=(item,digest)
                    else:
                        assert item["kind"]=="DONE"
                        sid=item["start_sequence"];assert type(sid) is int and sid in starts and sid not in done
                        source,source_hash=starts[sid]
                        assert (i,p,q)==(source["index"],source["profile"],source["reply"])
                        assert item["start_sha256"]==source_hash and item["result"] in ("POSITIVE","UNKNOWN")
                        assert isinstance(item["native_statistics"],dict)
                        done[sid]=item["result"]
                    attempt_sequence+=1;attempt_previous=digest
                for item,digest in old_positives:
                    assert item["format"]=="MAIN60-QUIET-H7-FANOUT-ACTUAL-V1"
                    assert item["candidate_only"] is True and item["public_checked"] is True
                    assert item["lease_sha256"]==lease_hash and item["sequence"]==positive_sequence
                    assert item["previous_sha256"]==positive_previous
                    i,q,cert=item["index"],item["reply"],item["certificate"]
                    assert i not in entries and type(i) is int and i in tasks
                    assert item["x7"]==tasks[i]["x7"] and item["before_o6"]==sorted(g.BEFORE)
                    sid=item["query_start_sequence"];assert type(sid) is int and sid in starts
                    source,digest0=starts[sid]
                    assert (source["index"],source["reply"])==(i,q) and item["query_start_sha256"]==digest0
                    assert sid not in done or done[sid]=="POSITIVE"
                    assert sid not in positive_starts
                    entries[i]={"reply":q,"policy":actual(i,q,cert)}
                    positive_starts.add(sid)
                    positive_sequence+=1;positive_previous=digest;stats["resumed_actual_checks"]+=1
                for sid,status in done.items():
                    source,_=starts[sid]
                    if status=="POSITIVE":assert sid in positive_starts and source["index"] in entries and entries[source["index"]]["reply"]==source["reply"]
                resume_complete=True
                old_attempts.clear();old_positives.clear()
                memory=r.runtime.collect_and_check()
            profile=spec["profiles"][pid]
            try:
                with b.deadline(170),engine.Finder(masks,seed=profile["seed"],local_calls=profile["local_calls"],
                                                 options=profile["options"]) as finder:
                    for slot in range(8):
                        for index in sorted(tasks):
                            if len(entries)==len(tasks) or profile_counts[pid]>=512:break
                            if index in entries or root_counts[index,pid]>=8:continue
                            q=tasks[index]["reply_order"][slot];tag=(index,pid,q)
                            if tag in tried:continue
                            r.runtime.collect_and_check()
                            with b.protected():
                                start_item,start_hash=event("START",index,q,pid)
                                sid=start_item["sequence"];starts[sid]=(start_item,start_hash)
                                tried.add(tag);profile_counts[pid]+=1;root_counts[index,pid]+=1
                                stats["new_native_queries"]+=1;phase_queries+=1
                            cert=finder.fixed(tasks[index]["x7"],g.BEFORE|{q},seconds=profile["per_query"],
                                              growth=profile["growth"],nodes=profile["nodes"],
                                              axes=tuple(profile["axes"]),check=False)
                            assert r.runtime.current_rss()<=245760
                            if cert is not None:
                                admit(index,q,cert,sid,start_hash)
                                stats["new_native_positives"]+=1;phase_positives+=1
                            with b.protected():
                                event("DONE",index,q,pid,start_sequence=sid,start_sha256=start_hash,
                                      result="POSITIVE" if cert is not None else "UNKNOWN",
                                      native_statistics=dict(finder.statistics))
                                done[sid]="POSITIVE" if cert is not None else "UNKNOWN"
                            if phase_queries%4==0:
                                with b.protected():save()
                        if len(entries)==len(tasks) or profile_counts[pid]>=512:break
                    memory=r.runtime.collect_and_check()
            except b.BudgetStop:budget_stopped=True
        assert r.runtime.state()==state_before
        loaded=b.loaded(pins);b.recheck(pins)
    except b.BudgetStop:budget_stopped=True
    except b.RequestedStop:requested=True
    except BaseException as exc:
        error={"type":type(exc).__name__,"message":str(exc)}
        raise
    finally:
        try:
            if r is not None:assert r.runtime.state()==state_before
            b.recheck(pins)
            with b.protected():save()
        finally:
            for sig,handler in old_handlers.items():signal.signal(sig,handler)

def main():
    p=argparse.ArgumentParser();p.add_argument("--authority-sha256",required=True)
    p.add_argument("--output",type=b.Path,required=True);p.add_argument("--batch",type=int,required=True);p.add_argument("--profile",type=int,required=True)
    a=p.parse_args();assert type(a.profile) is int and a.profile in range(3)
    spec=g.bind_batch(b.authenticate(a.authority_sha256),a.batch);out=b.output(a.output.resolve(),a.batch);assert out.is_dir()
    lock=(out/"writer.lock").open("a");fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    try:run(spec,out,a.profile)
    finally:fcntl.flock(lock,fcntl.LOCK_UN);lock.close()

if __name__=="__main__":main()
