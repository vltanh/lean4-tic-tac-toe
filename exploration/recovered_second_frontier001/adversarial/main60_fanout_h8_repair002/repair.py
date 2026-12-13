"""Bounded direct-H8 repair of all74 exact residual boards; immutable old policies."""
if not __debug__:
    raise RuntimeError("Assertions required")
from collections import Counter
import argparse
import copy
import fcntl
import gc
import hashlib
import os
from pathlib import Path
import signal
import time
import boundary as b
import schedule as s

g=b.g

def append(path,item):
    raw=b.encoded(item)
    with path.open("ab",buffering=0) as stream:
        assert stream.write(raw)==len(raw);os.fsync(stream.fileno())
    return hashlib.sha256(raw).hexdigest()

def records(path):
    if not path.exists():b.exact(path,b"")
    raw=path.read_bytes();end=raw.rfind(b"\n")+1
    if end!=len(raw):
        # Preserve torn bytes before truncating to the replayable prefix.
        torn=path.with_name(path.name+".torn."+hashlib.sha256(raw).hexdigest()+".bin")
        with b.protected():
            if not torn.exists():b.exact(torn,raw)
            else:assert torn.read_bytes()==raw
            with path.open("r+b") as stream:
                stream.truncate(end);stream.flush();os.fsync(stream.fileno())
        raw=raw[:end]
    result=[]
    for line in raw.splitlines(keepends=True):
        value=b.read(line);assert b.encoded(value)==line
        result.append(value)
    return result

def run(spec,out,pid):
    assert out.is_relative_to(b.HERE/"runs") and out!=b.HERE/"runs"
    assert out.is_dir() and (out/"preflight.json").is_file()
    lock=(out/"writer.lock").open("a")
    fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    pins=b.inputs(spec,out);b.recheck(pins)
    pre=b.load(out/"preflight.json")
    assert pre["format"]=="MAIN60-ALL-RESIDUAL-H8-PREFLIGHT-V1" and pre["inputs"]==pins
    assert pre["actual_selected_flat_samples_checked"] is True
    assert pre["native_compiled"] is True and pre["runtime_restored"] is True
    seed,groups,known=b.seed(spec,out)
    hints=b.hint_rows(spec,groups);hints_by_number={row['number']:row for row in hints}
    assert (out/"seed.json").read_bytes()==b.encoded(seed)
    r,engine=b.runtime(spec);v=r.proof.v
    lease={"format":"MAIN60-ALL-RESIDUAL-H8-LEASE-V1","candidate_only":True,"complete_source":False,
           "inputs":pins,"seed":b.meta(out/"seed.json"),"targets":b.meta(out/"targets.json"),
           "profiles":spec["profiles"],"limits":spec["limits"],"original_bindings":10526,
           "original_missing_bindings":130,"original_missing_boards":74,
           "repair_parent_indices":list(b.REPAIR_PARENTS),"selected_old_siblings":10526,
           "no_H9_expansion":True,"saved_selectors_or_old_validity_used":False}
    lease_path=out/"inputs.json"
    if lease_path.exists():assert b.load(lease_path)==lease,"Changed repair lease"
    else:b.exact(lease_path,b.encoded(lease))
    lease_hash=hashlib.sha256(b.encoded(lease)).hexdigest()
    paths={name:out/(name+".jsonl") for name in ("positive","attempts","results")}
    logs={name:records(path) for name,path in paths.items()}
    current=copy.deepcopy(seed)
    entries=current["entries"]
    chains={name:"0"*64 for name in paths};counts=Counter({"positive":0,"attempts":0,"results":0})
    tried=set();attempt_map={};result_attempts=set();per_profile=Counter();query_counts=Counter()
    masks=set();frequencies=Counter();seed_ready=False;setup_stopped=False;search_stopped=False;requested=False
    stats={"seed_H8_bindings_checked":0,"actual_terminal_checks":0,"finite_callbacks":0,
           "resumed_actual_boards_checked":0,"new_actual_boards":0,"new_bindings":0,
           "native_queries_started":0,"native_queries_returned":0,"new_native_positives":0,
           "fresh_propagation_positives":0,"fresh_seed_hint_positives":0,"rejected_actual_proposals":0}
    started=time.monotonic();phase_started=None
    saved=r.state();profile=spec["profiles"][pid]
    def done(key):
        return all(str(xp) in entries[str(i)]["node"]["book"] for i,xp in groups[key]["bindings"])
    def actual(key,q,cert):
        assert key in groups and type(q) is int and b.flat(cert)
        group=groups[key];x,o=g.cells(group["x8"]),g.cells(group["before_o7"])
        assert len(x)==8 and len(o)==7 and q in g.safe_replies(x,o)
        v.check_cert(set(x),set(o|{q}),cert)
    def install(key,q,cert):
        assert key in groups and not done(key)
        for i,xp in groups[key]["bindings"]:
            node=entries[str(i)]["node"]
            assert xp in node["unknown"] and str(xp) not in node["book"]
            node["book"][str(xp)]=[q,[cert[0],list(cert[1])]]
            node["unknown"].remove(xp)
        masks.update(cert[1]);frequencies[q]+=len(groups[key]["bindings"])
    def record(kind,fields):
        value={"format":"MAIN60-ALL-RESIDUAL-H8-"+kind.upper()+"-V1","candidate_only":True,
               "lease_sha256":lease_hash,"sequence":counts[kind],
               "previous_sha256":chains[kind],**fields}
        chains[kind]=append(paths[kind],value);counts[kind]+=1
        return value
    def admit(key,q,cert,origin,*,proposal=False):
        assert not done(key)
        try:actual(key,q,cert)
        except AssertionError:
            if proposal:
                stats["rejected_actual_proposals"]+=1;return False
            raise
        stats["actual_terminal_checks"]+=1
        with b.protected():
            record("positive",{**groups[key],"reply":q,"certificate":cert,
                               "public_checked":True,"origin":origin})
            install(key,q,cert)
            stats["new_actual_boards"]+=1
            stats["new_bindings"]+=len(groups[key]["bindings"])
        return True
    def compatible(key,q,cert):
        group=groups[key];x=set(group["x8"]);o=set(group["before_o7"])
        if q not in g.safe_replies(x,o):return False
        axis,mm=cert
        for p in x|o|{q}:
            u=v.ORIENTED[axis][p]
            if mm[u%5]&(1<<(u//5)):return False
        return True
    def propagate(key,q,cert):
        oo=groups[key]["before_o7"]
        for other in sorted(groups):
            if done(other) or groups[other]["before_o7"]!=oo or not compatible(other,q,cert):continue
            if admit(other,q,cert,{"kind":"actual_checked_proposal","from_key":key},proposal=True):
                stats["fresh_propagation_positives"]+=1
    def save():
        current["complete_candidate"]=all(not e["node"]["unknown"] for e in entries.values())
        b.retained(seed,current)
        missing=[groups[key] for key in sorted(groups) if not done(key)]
        known_count=sum(len(e["node"]["book"]) for e in entries.values())
        unknown=sum(len(e["node"]["unknown"]) for e in entries.values())
        complete=[int(i) for i,e in entries.items() if not e["node"]["unknown"]]
        complete.sort()
        added_bindings=sum(len(groups[key]["bindings"]) for key in groups if done(key))
        assert known_count+unknown==96*111 and known_count==10526+added_bindings
        assert unknown==130-added_bindings and len(missing)==74-counts["positive"]
        new_complete=[i for i in b.REPAIR_PARENTS if i in complete]
        report={"format":"MAIN60-ALL-RESIDUAL-H8-REPORT-V1","candidate_only":True,"complete_source":False,
                "inputs":pins,"lease_sha256":lease_hash,"profile":pid,"parameters":profile,
                "seed_fully_rechecked":seed_ready,"prior_payloads_unchanged":True,
                "original_known_bindings":10526,"retained_finite_H8_children":0,
                "selected_old_siblings":10526,"fresh_seed_scope":"all96 selected partial parents only",
                "complete_indices":complete,"new_complete_indices":new_complete,
                "new_complete_parents":len(new_complete),
                "known_H8_bindings":known_count,"unknown_H8_bindings":unknown,
                "unknown_actual_boards":len(missing),"max_new_child_remaining":0,
                "no_H9_expansion":True,"journal_records":dict(counts),
                "queries_by_profile":dict(sorted(per_profile.items())),
                "journal_files":{name:b.meta(path) for name,path in paths.items()},
                "statistics":dict(stats),"setup_budget_stopped":setup_stopped,
                "search_budget_stopped":search_stopped,"requested_stop":requested,
                "runtime_restored":r.state()==saved,"seconds":time.monotonic()-started,
                "independent_cold_subset_required":True,"whole_main60_complete":False}
        b.atomic(out/"candidate.json",current)
        b.atomic(out/"missing.json",{"format":"MAIN60-ALL-RESIDUAL-H8-MISSING-V1",
                  "candidate_only":True,"complete_source":False,"bindings":unknown,"tasks":missing})
        b.atomic(out/"report.json",report)
        print(b.encoded({k:report[k] for k in ("format","profile","new_complete_parents",
              "known_H8_bindings","unknown_H8_bindings","journal_records","queries_by_profile",
              "statistics","seed_fully_rechecked","runtime_restored","seconds")}).decode(),end="",flush=True)
    old_handlers={sig:signal.getsignal(sig) for sig in (signal.SIGTERM,signal.SIGINT)}
    def stop(*_):raise b.RequestedStop()
    for sig in old_handlers:signal.signal(sig,stop)
    try:
        try:
            with r.bounded_runtime(),engine.limits(address_mib=512):
                try:
                    with b.deadline(spec["limits"]["setup_seconds"]):
                        # All original masks are untrusted search hints. Only the
                        #10526 siblings in all96 selected repair parents are replayed here.
                        for i,xp,q,child in known:
                            assert b.flat(child)
                            masks.update(child[1]);frequencies[q]+=1
                        for i,xp,q,child in known:
                            if i not in b.REPAIR_PARENTS:continue
                            node=seed["entries"][str(i)]["node"]
                            x=g.cells(node["x"])|{xp};o=g.cells(node["o"])|{q}
                            b.actual_child(v,child,x,o,stats,budget=0)
                            stats["seed_H8_bindings_checked"]+=1
                            if stats["seed_H8_bindings_checked"]%64==0:r.collect_and_check()
                        assert stats["seed_H8_bindings_checked"]==10526
                        assert stats["actual_terminal_checks"]==10526 and stats["finite_callbacks"]==0
                        seed_ready=True
                        # Starts are durable before the native query. An interrupted start
                        # remains tried and consumes its profile's exact query allowance.
                        for item in logs["attempts"]:
                            assert item["format"]=="MAIN60-ALL-RESIDUAL-H8-ATTEMPTS-V1"
                            assert item["candidate_only"] is True and item["lease_sha256"]==lease_hash
                            assert item["sequence"]==counts["attempts"] and item["previous_sha256"]==chains["attempts"]
                            key,oldpid,q=item["key"],item["profile"],item["reply"]
                            assert key in groups and type(oldpid) is int and oldpid in range(3)
                            assert type(q) is int and q in g.safe_replies(groups[key]["x8"],groups[key]["before_o7"])
                            assert all(item[k]==groups[key][k] for k in groups[key])
                            assert item["parameters"]==spec["profiles"][oldpid] and item["status"]=="STARTED"
                            assert (key,oldpid,q) not in tried
                            if not g.holes(groups[key]["x8"],groups[key]["before_o7"]):
                                assert not any(k==key and oldq==q for k,_,oldq in tried)
                            tried.add((key,oldpid,q));query_counts[key]+=1;per_profile[oldpid]+=1
                            assert per_profile[oldpid]<=128
                            assert sum(k==key and p==oldpid for k,p,q in tried)<=8
                            attempt_map[counts["attempts"]]=item
                            chains["attempts"]=hashlib.sha256(b.encoded(item)).hexdigest();counts["attempts"]+=1
                        replayed_positives={}
                        for item in logs["positive"]:
                            assert item["format"]=="MAIN60-ALL-RESIDUAL-H8-POSITIVE-V1"
                            assert item["candidate_only"] is True and item["public_checked"] is True
                            assert item["lease_sha256"]==lease_hash and item["sequence"]==counts["positive"]
                            assert item["previous_sha256"]==chains["positive"]
                            key,q,cert=item["key"],item["reply"],item["certificate"]
                            assert key in groups and all(item[k]==groups[key][k] for k in groups[key])
                            origin=item["origin"];assert origin["kind"] in ("native","actual_checked_proposal","fresh_seed_hint")
                            if origin["kind"]=="native":
                                query=attempt_map[origin["attempt"]]
                                assert query["key"]==key and query["reply"]==q and query["profile"]==origin["profile"]
                            elif origin["kind"]=="fresh_seed_hint":
                                hint=hints_by_number[origin["number"]]
                                assert hint["key"]==key and hint["reply"]==q and hint["certificate"]==cert
                                assert origin["source_sha256"]==hint["source_sha256"]
                            else:
                                assert origin["from_key"] in replayed_positives
                                assert replayed_positives[origin["from_key"]]==[q,cert]
                                assert groups[origin["from_key"]]["before_o7"]==groups[key]["before_o7"]
                            actual(key,q,cert);install(key,q,cert)
                            replayed_positives[key]=[q,cert]
                            stats["resumed_actual_boards_checked"]+=1
                            chains["positive"]=hashlib.sha256(b.encoded(item)).hexdigest();counts["positive"]+=1
                        for item in logs["results"]:
                            assert item["format"]=="MAIN60-ALL-RESIDUAL-H8-RESULTS-V1"
                            assert item["candidate_only"] is True and item["lease_sha256"]==lease_hash
                            assert item["sequence"]==counts["results"] and item["previous_sha256"]==chains["results"]
                            number=item["attempt"];assert type(number) is int and number in attempt_map
                            assert number not in result_attempts and item["status"] in ("POSITIVE","UNKNOWN")
                            result_attempts.add(number)
                            if item["status"]=="UNKNOWN":
                                assert not any(v["origin"].get("kind")=="native" and v["origin"].get("attempt")==number for v in logs["positive"])
                            if item["status"]=="POSITIVE":
                                assert any(v["origin"].get("kind")=="native" and v["origin"].get("attempt")==number for v in logs["positive"])
                                q=attempt_map[number]
                                assert done(q["key"])
                                for i,xp in groups[q["key"]]["bindings"]:
                                    assert entries[str(i)]["node"]["book"][str(xp)][0]==q["reply"]
                            chains["results"]=hashlib.sha256(b.encoded(item)).hexdigest();counts["results"]+=1
                        for hint in hints:
                            key,q,cert=hint["key"],hint["reply"],hint["certificate"]
                            if done(key):continue
                            assert admit(key,q,cert,{"kind":"fresh_seed_hint","number":hint["number"],
                                "source_sha256":hint["source_sha256"]})
                            stats["fresh_seed_hint_positives"]+=1
                            propagate(key,q,cert)
                        logs.clear();known.clear();gc.collect()
                        engine.build();r.collect_and_check()
                except b.BudgetStop:setup_stopped=True
                if not setup_stopped:
                    phase_started=time.monotonic()
                    try:
                        with b.deadline(spec["limits"]["search_seconds"]):
                            with engine.Finder(sorted(masks),seed=profile["seed"]+counts["attempts"],
                                               local_calls=profile["local_calls"],options=profile["options"]) as finder:
                                agenda=[key for _ in range(8) for key in sorted(groups,key=lambda k:(query_counts[k],k))]
                                for key in agenda:
                                    if per_profile[pid]>=128:break
                                    if done(key):continue
                                    qs=s.replies(groups[key],pid,tried,frequencies)
                                    if not qs:continue
                                    q=qs[0]
                                    with b.protected():
                                        number=counts["attempts"]
                                        item=record("attempts",{**groups[key],"profile":pid,"parameters":profile,
                                                               "reply":q,"status":"STARTED"})
                                        attempt_map[number]=item;tried.add((key,pid,q))
                                        query_counts[key]+=1;per_profile[pid]+=1
                                        stats["native_queries_started"]+=1
                                    group=groups[key]
                                    cert=finder.fixed(group["x8"],set(group["before_o7"])|{q},
                                        seconds=profile["per_query"],growth=profile["growth"],
                                        nodes=profile["nodes"],axes=tuple(profile["axes"]),check=False)
                                    stats["native_queries_returned"]+=1
                                    if cert is not None:
                                        assert admit(key,q,cert,{"kind":"native","profile":pid,"attempt":number})
                                        stats["new_native_positives"]+=1
                                    with b.protected():
                                        record("results",{"attempt":number,"status":"POSITIVE" if cert is not None else "UNKNOWN",
                                                          "statistics":dict(finder.statistics)})
                                        result_attempts.add(number)
                                    if cert is not None:propagate(key,q,cert)
                                    if stats["native_queries_started"]%16==0:r.collect_and_check()
                                    if stats["native_queries_started"]%32==0:
                                        with b.protected():save()
                    except b.BudgetStop:search_stopped=True
                r.collect_and_check()
        except b.RequestedStop:requested=True
        finally:
            assert r.state()==saved
            b.loaded_bound(pins);b.recheck(pins)
            with b.protected():save()
    finally:
        for sig,handler in old_handlers.items():signal.signal(sig,handler)
        fcntl.flock(lock,fcntl.LOCK_UN);lock.close()

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--authority-sha256",required=True)
    p.add_argument("--output",type=Path,required=True)
    p.add_argument("--profile",type=int,choices=range(3),required=True)
    a=p.parse_args();spec=b.authenticate(a.authority_sha256)
    run(spec,a.output.resolve(),a.profile)

if __name__=="__main__":main()
