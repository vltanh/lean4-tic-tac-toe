"""Targeted new-reply proposals for the final five main60 fork children.

This is candidate discovery only. Every seed, resumed and newly installed actual
leaf is checked with the unchanged public checker; missing children areUNKNOWN.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
from collections import Counter
from contextlib import contextmanager
import argparse
import fcntl
import gc
import hashlib
import os
from pathlib import Path
import signal
import time
import boundary as b

g=b.g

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
    assert 0<seconds<=600
    previous=signal.getsignal(signal.SIGALRM)
    assert signal.getitimer(signal.ITIMER_REAL)==(0.0,0.0)
    def stop(*_):
        raise BudgetStop()
    signal.signal(signal.SIGALRM,stop);signal.setitimer(signal.ITIMER_REAL,seconds)
    try:
        yield
    finally:
        signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,previous)

def atomic(path,value):
    raw=b.encoded(value);temp=path.with_name(path.name+".next")
    assert not path.is_symlink() and not temp.is_symlink()
    with temp.open("wb") as f:
        assert f.write(raw)==len(raw);f.flush();os.fsync(f.fileno())
    os.replace(temp,path)

def records(path):
    if not path.exists():
        b.exact(path,b"")
    raw=path.read_bytes();end=raw.rfind(b"\n")+1
    if end!=len(raw):
        with protected(),path.open("r+b") as f:
            f.truncate(end);f.flush();os.fsync(f.fileno())
        raw=raw[:end]
    out=[]
    for line in raw.splitlines(keepends=True):
        item=b.read(line);assert b.encoded(item)==line
        out.append(item)
    return out

def append(path,item):
    line=b.encoded(item)
    with path.open("ab",buffering=0) as f:
        assert f.write(line)==len(line);os.fsync(f.fileno())
    return hashlib.sha256(line).hexdigest()

def run(spec,out,profile_ids):
    assert out.is_relative_to(b.HERE/"runs") and out!=b.HERE/"runs"
    out.mkdir(parents=True,exist_ok=True)
    lock=(out/"writer.lock").open("a")
    fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    pins=b.inputs(spec);b.recheck(pins)
    preflight=b.read((out/"preflight.json").read_bytes())
    assert preflight["format"]=="MAIN60-FORK-NATIVE-PREFLIGHT-V1"
    assert preflight["inputs"]==pins and preflight["fresh_actual_H8_smoke"] is True
    assert preflight["native_library_compiled"] is True and preflight["runtime_restored"] is True
    tasks,seed,groups,known=b.seed(spec)
    previous_choices=b.prior_replies(spec,groups)
    r,engine=b.runtime(spec)
    lease={"format":"MAIN60-FORK-FIVE-LEASE-V1","candidate_only":True,
           "complete_source":False,"inputs":pins,"profiles":spec["profiles"],
           "limits":spec["limits"],"seed_targets":seed["target_indices"],
           "seed_bindings":1105,"original_missing_bindings":5,
           "original_missing_actual_boards":5,"saved_selectors_used":False,
           "previous_reply_exclusions":{k:sorted(v) for k,v in previous_choices.items()}}
    lease_path=out/"inputs.json"
    if lease_path.exists():
        assert b.read(lease_path.read_bytes())==lease,"Changed native-repair lease"
    else:
        b.exact(lease_path,b.encoded(lease))
    lease_hash=hashlib.sha256(b.encoded(lease)).hexdigest()
    positive_path=out/"positive.jsonl";attempt_path=out/"attempts.jsonl"
    old_positive=records(positive_path);old_attempts=records(attempt_path)
    entries={}
    for task in tasks:
        x=g.cells(task["x7"]);o=g.BEFORE|{task["reply"]}
        entries[str(task["index"])]={"reply":task["reply"],"node":{
            "x":sorted(x),"o":sorted(o),"book":{},"unknown":sorted(g.BOARD-x-o)}}
    initial_zero={b.state_key(g.cells(seed["entries"][str(i)]["node"]["x"])|{xp},
                             seed["entries"][str(i)]["node"]["o"])
                  for i in seed["target_indices"]
                  for xp in seed["entries"][str(i)]["node"]["unknown"]}
    assert len(initial_zero)==5
    positives=0;positive_previous="0"*64;attempts=0;attempt_previous="0"*64
    tried=set();query_counts=Counter();offers={};offer_seen=set();mask_set=set()
    stats={"seed_bindings_freshly_checked":0,"resumed_actual_boards_freshly_checked":0,
           "new_actual_boards":0,"new_leaf_bindings":0,"new_native_queries":0,
           "native_positive_queries":0,"new_fresh_public_checks":0,
           "rejected_reuse_proposals":0,"reused_actual_boards":0}
    profile_reports=[];seed_ready=False;setup_stopped=False;requested=False
    old_runtime=r.runtime.state();started=time.monotonic()
    def done(key):
        return all(str(xp) in entries[str(i)]["node"]["book"] for i,xp in groups[key]["bindings"])
    def actual(key,q,cert):
        assert key in groups and type(q) is int and b.flat(cert)
        group=groups[key];xx=g.cells(group["x8"]);oo=g.cells(group["before_o7"])
        assert len(xx)==8 and len(oo)==7 and not xx&oo
        assert not g.won(xx) and not g.holes(xx,oo) and not g.tail_pairs(xx,oo)
        assert q in g.safe_replies(xx,oo)
        r.v.check_cert(set(xx),set(oo|{q}),cert)
    def add_offer(key,q,cert):
        group=groups[key];o=tuple(group["before_o7"])
        tag=(o,q,cert[0],tuple(cert[1]))
        if tag not in offer_seen:
            offer_seen.add(tag)
            offers.setdefault(o,[]).append((q,[cert[0],list(cert[1])]))
        mask_set.update(cert[1])
    def install_one(i,xp,q,cert):
        node=entries[str(i)]["node"]
        assert str(xp) not in node["book"] and xp in node["unknown"]
        node["book"][str(xp)]=[q,[cert[0],list(cert[1])]]
        node["unknown"].remove(xp)
    def install(key,q,cert):
        assert key in initial_zero and not done(key)
        assert all(str(xp) not in entries[str(i)]["node"]["book"]
                   for i,xp in groups[key]["bindings"])
        for i,xp in groups[key]["bindings"]:
            install_one(i,xp,q,cert)
        add_offer(key,q,cert)
    def admit(key,q,cert,origin,proposal=False):
        nonlocal positives,positive_previous
        assert key in initial_zero and not done(key)
        try:
            actual(key,q,cert)
        except AssertionError:
            if proposal:
                stats["rejected_reuse_proposals"]+=1
                return False
            raise
        stats["new_fresh_public_checks"]+=1
        group=groups[key]
        item={"format":"MAIN60-FORK-NATIVE-ACTUAL-V1","candidate_only":True,
              "public_checked":True,"lease_sha256":lease_hash,"sequence":positives,
              "previous_sha256":positive_previous,"actual_key":key,
              "x8":group["x8"],"before_o7":group["before_o7"],
              "bindings":group["bindings"],"reply":q,
              "certificate":[cert[0],list(cert[1])],"origin":origin}
        with protected():
            positive_previous=append(positive_path,item)
            install(key,q,cert);positives+=1
            stats["new_actual_boards"]+=1
            stats["new_leaf_bindings"]+=len(group["bindings"])
        return True
    def compatible(key,q,cert):
        group=groups[key];x=set(group["x8"]);o=set(group["before_o7"])
        if q in x|o:
            return False
        axis,masks=cert
        for p in x|o|{q}:
            u=r.v.ORIENTED[axis][p]
            if masks[u%5]&(1<<(u//5)):
                return False
        return True
    def propagate(source_key,q,cert):
        o=groups[source_key]["before_o7"]
        for key in sorted(initial_zero):
            if done(key) or groups[key]["before_o7"]!=o or not compatible(key,q,cert):
                continue
            if admit(key,q,cert,{"kind":"fresh_actual_reuse","from_actual_key":source_key},proposal=True):
                stats["reused_actual_boards"]+=1
    def choices(key,profile_id):
        group=groups[key];x=set(group["x8"]);o=tuple(group["before_o7"])
        freq=Counter(q for q,_ in offers.get(o,()))
        preferred=[q for q,_ in sorted(freq.items(),key=lambda item:(-item[1],item[0]))]
        preferred += [124,100,24,93,72,112,83,81,43,41,20,104,90]
        legal=g.safe_replies(x,o)
        preferred=list(dict.fromkeys(preferred))
        order={p:i for i,p in enumerate(preferred)}
        return sorted((q for q in legal if q not in previous_choices[key]
                       and not any(k==key and old_q==q for k,_,old_q in tried)),
                      key=lambda q:(order.get(q,len(order)),q))
    def attempt(key,pid,q,cert,finder):
        nonlocal attempts,attempt_previous
        group=groups[key]
        item={"format":"MAIN60-FORK-NATIVE-ATTEMPT-V1","candidate_only":True,
              "lease_sha256":lease_hash,"sequence":attempts,
              "previous_sha256":attempt_previous,"actual_key":key,
              "x8":group["x8"],"before_o7":group["before_o7"],
              "bindings":group["bindings"],"profile":pid,"parameters":spec["profiles"][pid],
              "reply":q,"result":"POSITIVE" if cert is not None else "UNKNOWN",
              "statistics":dict(finder.statistics)}
        with protected():
            attempt_previous=append(attempt_path,item)
            attempts+=1;tried.add((key,pid,q));query_counts[key]+=1
    def save():
        total=sum(len(e["node"]["book"]) for e in entries.values())
        unknown=sum(len(e["node"]["unknown"]) for e in entries.values())
        complete=sum(not e["node"]["unknown"] for e in entries.values())
        missing=[]
        for key,group in sorted(groups.items()):
            absent=[[i,xp] for i,xp in group["bindings"]
                    if str(xp) not in entries[str(i)]["node"]["book"]]
            if absent:
                missing.append({**group,"bindings":absent,"actual_key":key})
        assert total+unknown==1110 and sum(len(item["bindings"]) for item in missing)==unknown
        candidate={"format":"MAIN60-FORK-FINITE-CANDIDATES-V1","candidate_only":True,
                   "complete_source":False,"complete_candidate":unknown==0,
                   "base_x":sorted(g.BASE),"before_o6":sorted(g.BEFORE),
                   "target_indices":seed["target_indices"],"direct":{},"entries":entries}
        report={"format":"MAIN60-FORK-NATIVE-REPORT-V1","candidate_only":True,
                "complete_source":False,"target_roots":10,"complete_roots":complete,
                "actual_H8_leaves":total,"unknown_H8_bindings":unknown,
                "unknown_actual_boards":len(missing),"expected_H8_bindings":1110,
                "all_roots_complete_candidate":unknown==0,"reply_remaining_if_complete":1,
                "seed_fully_rechecked":seed_ready,"statistics":dict(stats),
                "profile_reports":profile_reports,"setup_stopped":setup_stopped,
                "requested_stop":requested,"runtime_restored":r.runtime.state()==old_runtime,
                "inputs":pins,"lease_sha256":lease_hash,"positive_journal":b.meta(positive_path),
                "attempt_journal":b.meta(attempt_path),"installed_positive_records":positives,
                "attempt_records":attempts,"seconds":time.monotonic()-started,
                "whole_main60_source_complete":False,
                "independent_cold_subset_and_full_source_gates_required":True}
        atomic(out/"candidate.json",candidate)
        atomic(out/"missing.json",{"format":"MAIN60-FORK-NATIVE-MISSING-V1",
               "candidate_only":True,"complete_source":False,"bindings":unknown,
               "distinct_actual_boards":len(missing),"tasks":missing})
        atomic(out/"report.json",report)
        print(b.encoded({k:report[k] for k in ("format","complete_roots","actual_H8_leaves",
              "unknown_H8_bindings","unknown_actual_boards","statistics","profile_reports",
              "seed_fully_rechecked","runtime_restored","seconds")}).decode(),end="",flush=True)
    old_handlers={sig:signal.getsignal(sig) for sig in (signal.SIGTERM,signal.SIGINT)}
    def stop(*_):
        raise RequestedStop()
    for sig in old_handlers:
        signal.signal(sig,stop)
    try:
        try:
            with r.runtime.bounded_runtime(),engine.limits(address_mib=512):
                try:
                    with deadline(spec["limits"]["setup_seconds"]):
                        for i,xp,q,cert in known:
                            node=entries[str(i)]["node"]
                            key=b.state_key(g.cells(node["x"])|{xp},node["o"])
                            actual(key,q,cert);install_one(i,xp,q,cert);add_offer(key,q,cert)
                            stats["seed_bindings_freshly_checked"]+=1
                            if stats["seed_bindings_freshly_checked"]%64==0:
                                r.runtime.collect_and_check()
                        assert stats["seed_bindings_freshly_checked"]==1105
                        seed_ready=True
                        for record in old_positive:
                            assert record["format"]=="MAIN60-FORK-NATIVE-ACTUAL-V1"
                            assert record["candidate_only"] is True and record["public_checked"] is True
                            assert record["lease_sha256"]==lease_hash and record["sequence"]==positives
                            assert record["previous_sha256"]==positive_previous
                            key,q,cert=record["actual_key"],record["reply"],record["certificate"]
                            assert key in initial_zero and all(record[k]==groups[key][k]
                                  for k in ("x8","before_o7","bindings"))
                            actual(key,q,cert);install(key,q,cert)
                            positive_previous=hashlib.sha256(b.encoded(record)).hexdigest();positives+=1
                            stats["resumed_actual_boards_freshly_checked"]+=1
                            if positives%64==0:r.runtime.collect_and_check()
                        for record in old_attempts:
                            assert record["format"]=="MAIN60-FORK-NATIVE-ATTEMPT-V1"
                            assert record["candidate_only"] is True
                            assert record["lease_sha256"]==lease_hash and record["sequence"]==attempts
                            assert record["previous_sha256"]==attempt_previous
                            key,pid,q=record["actual_key"],record["profile"],record["reply"]
                            assert key in initial_zero and type(pid) is int and pid in range(len(spec["profiles"]))
                            assert type(q) is int and q in g.safe_replies(groups[key]["x8"],groups[key]["before_o7"])
                            assert all(record[k]==groups[key][k] for k in ("x8","before_o7","bindings"))
                            assert record["parameters"]==spec["profiles"][pid]
                            assert record["result"] in ("POSITIVE","UNKNOWN")
                            assert (key,pid,q) not in tried
                            tried.add((key,pid,q));query_counts[key]+=1;attempts+=1
                            attempt_previous=hashlib.sha256(b.encoded(record)).hexdigest()
                        old_positive.clear();old_attempts.clear()
                        mask_set.update(b.mask_pool(spec,r,known))
                        engine.build();gc.collect();r.runtime.collect_and_check()
                except BudgetStop:
                    setup_stopped=True
                if not setup_stopped:
                    for pid in profile_ids:
                        profile=spec["profiles"][pid];count=positive=0;stopped=False
                        phase_started=time.monotonic()
                        try:
                            with deadline(spec["limits"]["profile_seconds"]):
                                # Reused rows are proposals and receive fresh actual checks.
                                for key in sorted(initial_zero,key=lambda key:(query_counts[key],key)):
                                    if done(key):continue
                                    o=tuple(groups[key]["before_o7"])
                                    for q,cert in tuple(offers.get(o,()))[:32]:
                                        if not compatible(key,q,cert):continue
                                        if admit(key,q,cert,{"kind":"retained_actual_leaf_proposal"},proposal=True):
                                            stats["reused_actual_boards"]+=1;break
                                with engine.Finder(sorted(mask_set),seed=profile["seed"]+attempts,
                                                   local_calls=profile["local_calls"],
                                                   options=profile["options"]) as finder:
                                    agenda=[key for _ in range(spec["limits"]["replies_per_board_per_profile"])
                                            for key in sorted(initial_zero,key=lambda key:(query_counts[key],key))]
                                    for key in agenda:
                                        if count>=spec["limits"]["queries_per_profile"]:break
                                        if done(key):continue
                                        qs=choices(key,pid)
                                        if not qs:continue
                                        q=qs[0];group=groups[key]
                                        cert=finder.fixed(group["x8"],set(group["before_o7"])|{q},
                                            seconds=profile["per_query"],growth=profile["growth"],
                                            nodes=profile["nodes"],axes=tuple(profile["axes"]),check=False)
                                        stats["new_native_queries"]+=1;count+=1
                                        if cert is not None:
                                            assert admit(key,q,cert,{"kind":"native","profile":pid,
                                                                  "parameters":profile})
                                            stats["native_positive_queries"]+=1;positive+=1
                                        attempt(key,pid,q,cert,finder)
                                        if cert is not None:
                                            propagate(key,q,cert)
                                        if count%16==0:r.runtime.collect_and_check()
                                        if count%64==0:
                                            with protected():save()
                        except BudgetStop:
                            stopped=True
                        profile_reports.append({"profile":pid,"queries":count,"native_positives":positive,
                                                "budget_stopped":stopped,"seconds":time.monotonic()-phase_started})
                        r.runtime.collect_and_check()
                        with protected():save()
        except RequestedStop:
            requested=True
        finally:
            assert r.runtime.state()==old_runtime
            b.recheck(pins)
            with protected():
                save()
    finally:
        for sig,handler in old_handlers.items():
            signal.signal(sig,handler)
        fcntl.flock(lock,fcntl.LOCK_UN);lock.close()

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--authority-sha256",required=True)
    p.add_argument("--output",type=Path,required=True)
    p.add_argument("--profiles",type=int,nargs="+",default=[0,1,2])
    a=p.parse_args();spec=b.authenticate(a.authority_sha256)
    assert a.profiles and len(set(a.profiles))==len(a.profiles)
    assert all(pid in range(len(spec["profiles"])) for pid in a.profiles)
    run(spec,a.output.resolve(),a.profiles)

if __name__=="__main__":
    main()
