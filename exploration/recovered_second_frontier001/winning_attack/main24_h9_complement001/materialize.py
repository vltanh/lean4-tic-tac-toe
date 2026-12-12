"""Bounded actual H9 complement with immutable prior children and pure leaves."""
if not __debug__:raise RuntimeError("Assertions required")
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
import geometry as g
import schedule as s
import shadow_exchange as exchange

def read_records(path):
    if not path.exists():b.exact(path,b"")
    raw=path.read_bytes();assert len(raw)<=32<<20
    end=raw.rfind(b"\n")+1
    if end<len(raw):
        backup=path.with_name(path.name+".torn."+hashlib.sha256(raw).hexdigest()+".bin")
        with b.protected():
            if backup.exists():assert backup.read_bytes()==raw
            else:b.exact(backup,raw)
            with path.open("r+b") as stream:
                stream.truncate(end);stream.flush();os.fsync(stream.fileno())
        raw=raw[:end]
    records=[]
    for line in raw.splitlines(keepends=True):
        assert len(line)<=65536
        item=b.read(line);assert b.encoded(item)==line;records.append(item)
    return records

def prepared(spec,out):
    pins=b.inputs(spec)
    for name in ("seed.json","obligations.json","preflight.json","shadow_hints.json",
                 "reconstruction.json","preparation_manifest.json"):
        pins[str((out/name).relative_to(b.ROOT))]=b.meta(out/name)
    pre=b.load(out/"preflight.json")
    assert pre["format"]=="MAIN24-H9-COMPLEMENT-PREFLIGHT-V1" and pre["inputs"]==b.inputs(spec)
    assert pre["expected"]==b.EXPECTED and pre["actual_known_payloads_checked"]==3612
    assert pre["actual_flat_grafts_checked"]==3 and pre["native_compiled"] is True
    assert pre["runtime_restored"] is True and pre["nested_exception_restoration"] is True
    manifest=b.load(out/"preparation_manifest.json")
    assert manifest["format"]=="MAIN24-H9-COMPLEMENT-PREPARATION-V1"
    assert manifest["candidate_only"] is True and manifest["complete_source"] is False
    expected=b.inputs(spec,generated=True)
    for name in ("preflight.json","seed.json","obligations.json"):
        expected[str((out/name).relative_to(b.ROOT))]=b.meta(out/name)
    assert manifest["inputs"]==expected
    assert manifest["files"]=={n:b.meta(out/n) for n in ("shadow_hints.json","reconstruction.json")}
    report=b.load(out/"reconstruction.json")
    assert report["format"]=="MAIN24-H9-COMPLEMENT-RECONSTRUCTION-V1"
    assert report["inputs"]==expected and report["covered"]==7075726 and report["retained_originals"]==36207
    assert report["remaining_by_flag"]=={"0":62486,"1":123,"2":2867,"3":59,"4":18984}
    assert report["native_game_queries"]==0 and report["saved_selectors_used"] is False
    assert report["fresh_original_only_reconstruction"] is True and report["runtime_restored"] is True
    seed,structure=b.seed(spec)
    assert (out/"seed.json").read_bytes()==b.safe(spec["seed_path"]).read_bytes()
    assert b.load(out/"obligations.json")==structure
    hints=b.load(out/"shadow_hints.json")
    assert hints["format"]=="MAIN24-H9-COMPLEMENT-SHADOW-HINTS-V1"
    assert hints["candidate_only"] is True and hints["complete_source"] is False
    assert hints["base_x"]==sorted(g.BASE) and hints["before_o6"]==sorted(g.BEFORE)
    b.recheck(pins)
    return seed,structure,hints,pins

def initial(seed,structure):
    entries=copy.deepcopy(seed["entries"])
    posts={key:{"x":row["x8"],"o":row["o8"],"book":{},
                "unknown":sorted(g.BOARD-g.cells(row["x8"])-g.cells(row["o8"]))}
           for key,row in structure["posts"].items() if row["mode"]=="finite"}
    for key,node in posts.items():
        for alias in structure["posts"][key]["bindings"]:
            parent=entries[str(alias["parent"])]["node"];xp=alias["arrival"]
            assert xp in parent["unknown"] and str(xp) not in parent["book"]
            parent["book"][str(xp)]=[alias["reply"],node];parent["unknown"].remove(xp)
    return entries,posts

def run(spec,out,phase,pid):
    assert out.is_relative_to(b.HERE/"runs") and out!=b.HERE/"runs" and out.is_dir()
    assert phase in ("shadow","native") and (pid is None if phase=="shadow" else pid in range(3))
    assert not (out/"verified.json").exists(),"Cold-completed output is frozen"
    lock=(out/"writer.lock").open("a");fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    seed,structure,hints,pins=prepared(spec,out);r,engine=b.runtime(spec,native=phase=="native")
    rt=r.runtime;v=r.v;children=structure["children"];post_rows=structure["posts"]
    rows=hints["h7"]["supports"];states=hints["h7"]["states"]
    for row in rows:
        assert isinstance(row,list) and len(row)==3 and b.flat(row[1:])
        o=g.cells(row[0]);assert len(o)==7 and g.BEFORE<o
    for index,token in states.items():
        assert str(int(index))==index and type(token) is int and 1<=token<=len(rows)
        assert not g.decode(int(index))&g.cells(rows[token-1][0])
    h8_by_x={}
    for hint in hints["h8"]:
        x,o=g.cells(hint["x"]),g.cells(hint["o"])
        assert len(x)==len(o)==8 and not x&o and g.BASE<=x and g.BEFORE<=o
        assert b.flat(hint["certificate"])
        h8_by_x.setdefault(tuple(sorted(x)),[]).append(hint)
    lease={"format":"MAIN24-H9-COMPLEMENT-LEASE-V1","candidate_only":True,"complete_source":False,
           "inputs":pins,"seed":b.meta(out/"seed.json"),"obligations":b.meta(out/"obligations.json"),
           "hints":b.meta(out/"shadow_hints.json"),"expected":b.EXPECTED,
           "profiles":spec["profiles"],"limits":spec["limits"],
           "preserve_every_existing_payload":True,"new_H10_expansion":False,
           "all_51_forced_aliases":True,"only_actual_flat_admissions":True}
    if (out/"inputs.json").exists():assert b.load(out/"inputs.json")==lease
    else:b.exact(out/"inputs.json",b.encoded(lease))
    lease_hash=hashlib.sha256(b.encoded(lease)).hexdigest()
    paths={n:out/(n+".jsonl") for n in ("positive","attempts","results")}
    logs={n:read_records(path) for n,path in paths.items()}
    entries,posts=initial(seed,structure);grafted=set();installed=set();cache=exchange.new_cache()
    chains={n:"0"*64 for n in paths};counts=Counter({"positive":0,"attempts":0,"results":0})
    attempts={};finished=set();tried=set();per_profile=Counter();per_key=Counter()
    frequencies=Counter();mask_frequency=Counter()
    stats={"fresh_seed_checks":0,"fresh_resumed_checks":0,"new_actual_H8_grafts":0,
           "new_actual_H9_boards":0,"native_started":0,"native_returned":0,
           "native_positive":0,"fresh_propagation_positive":0,"rejected_proposals":0,
           "H7_shadow_offers":0,"H8_shadow_offers":0}
    seed_ready=replay_ready=False;setup_stopped=search_stopped=requested=False;error=None
    saved=rt.state();started=time.monotonic();last_saved=started
    def record(kind,fields):
        item={"format":"MAIN24-H9-COMPLEMENT-"+kind.upper()+"-V1","candidate_only":True,
              "lease_sha256":lease_hash,"sequence":counts[kind],"previous_sha256":chains[kind],**fields}
        raw=b.encoded(item);assert len(raw)<=65536
        with paths[kind].open("ab",buffering=0) as stream:
            assert stream.write(raw)==len(raw);os.fsync(stream.fileno())
        chains[kind]=hashlib.sha256(raw).hexdigest();counts[kind]+=1
        return item
    def actual(level,key,q,cert):
        assert level in (8,9)
        if level==8:
            row=post_rows[key];assert row["mode"]=="flat_graft" and key not in grafted and q is None
            x,o=g.cells(row["x8"]),g.cells(row["o8"]);aliases=row["bindings"]
        else:
            row=children[key];assert key not in installed
            x,before=g.cells(row["x9"]),g.cells(row["before_o8"])
            assert type(q) is int and q in g.safe_replies(x,before)
            o=before|{q};aliases=row["bindings"]
        normalized=b.actual_flat(r,cert,x,o)
        return normalized,x,o,aliases
    def install(level,key,q,cert):
        if level==8:
            assert key not in grafted and post_rows[key]["mode"]=="flat_graft"
            for alias in post_rows[key]["bindings"]:
                node=entries[str(alias["parent"])]["node"];xp=alias["arrival"]
                assert xp in node["unknown"] and str(xp) not in node["book"]
                node["book"][str(xp)]=[alias["reply"],cert];node["unknown"].remove(xp)
            grafted.add(key)
        else:
            assert key not in installed
            row=children[key];node=posts[row["post_key"]];xp=row["arrival"]
            assert xp in node["unknown"] and str(xp) not in node["book"]
            node["book"][str(xp)]=[q,cert];node["unknown"].remove(xp);installed.add(key)
            frequencies[q]+=1
        mask_frequency.update(cert[1])
    def admit(level,key,q,cert,origin,*,proposal=False):
        assert seed_ready and replay_ready
        try:normalized,x,o,aliases=actual(level,key,q,cert)
        except AssertionError:
            if proposal:stats["rejected_proposals"]+=1;return False
            raise
        if origin["kind"] in ("checked_H8_shadow","checked_H7_two_deletion_shadow"):
            origin={**origin,"actual_final_certificate_checked_by_caller":True}
        with b.protected():
            record("positive",{"level":level,"key":key,"reply":q,"certificate":normalized,
                              "actual_x":sorted(x),"actual_o":sorted(o),"aliases":aliases,
                              "public_checked":True,"origin":origin})
            install(level,key,q,normalized)
            stats["new_actual_H8_grafts" if level==8 else "new_actual_H9_boards"]+=1
        return True
    def save():
        complete=[];remaining={};leaves=missing=0
        for index,entry in entries.items():
            node=entry["node"];ready,depth,n,u=b.shape_partial(node,g.cells(node["x"]),g.cells(node["o"]),2)
            if ready:complete.append(int(index));remaining[index]=depth
            leaves+=n;missing+=u
        complete.sort()
        current={"format":"MAIN24-H9-COMPLEMENT-CANDIDATES-V1","candidate_only":True,
                 "complete_source":False,"complete_candidate":len(complete)==33,
                 "base_x":sorted(g.BASE),"before_o6":sorted(g.BEFORE),
                 "target_indices":seed["target_indices"],"entries":entries,"complete_indices":complete}
        b.retained(seed,current)
        ready_posts=sorted(grafted|{key for key,node in posts.items() if not node["unknown"]})
        unknown_posts=sorted(set(post_rows)-set(ready_posts))
        unknown_bindings=sum(len(post_rows[key]["bindings"]) for key in unknown_posts)
        unresolved=[children[key] for key in sorted(children) if key not in installed]
        report={"format":"MAIN24-H9-COMPLEMENT-REPORT-V1","candidate_only":True,
                "complete_source":False,"inputs":pins,"lease_sha256":lease_hash,
                "phase":phase,"profile":pid,"seed_fully_checked":seed_ready,
                "journal_replay_complete":replay_ready,"prior_payloads_unchanged":True,
                "original_known_H8_bindings":3612,"original_missing_H8_bindings":51,
                "complete_indices":complete,"remaining_by_complete_root":remaining,
                "complete_poststates":ready_posts,"unknown_poststates":unknown_posts,
                "remaining_H8_bindings":unknown_bindings,"remaining_H9_physical_children":len(unresolved),
                "known_terminal_occurrences":leaves,"recursive_unknown_occurrences":missing,
                "H8_flat_grafts":len(grafted),"H9_flat_admissions":len(installed),
                "journal_records":dict(counts),"queries_by_profile":dict(sorted(per_profile.items())),
                "journal_files":{n:b.meta(p) for n,p in paths.items()},
                "statistics":dict(stats),"setup_budget_stopped":setup_stopped,
                "search_budget_stopped":search_stopped,"requested_stop":requested,"error":error,
                "runtime_restored":rt.state()==saved,"seconds":time.monotonic()-started,
                "maximum_new_root_remaining":2,"new_H10_expansion":False,
                "independent_cold_completed_subset_required":True,"whole_main24_complete":False}
        b.atomic(out/"candidate.json",current)
        b.atomic(out/"missing.json",{"format":"MAIN24-H9-COMPLEMENT-MISSING-V1",
             "candidate_only":True,"complete_source":False,"poststates":unknown_posts,
             "remaining_H8_bindings":unknown_bindings,"H9_tasks":unresolved,
             "all_partial_nodes_retained":True})
        b.atomic(out/"report.json",report)
        print(b.encoded({k:report[k] for k in ("format","phase","profile","complete_indices",
             "remaining_H8_bindings","remaining_H9_physical_children","journal_records",
             "queries_by_profile","seed_fully_checked","journal_replay_complete","runtime_restored",
             "setup_budget_stopped","search_budget_stopped","seconds")}).decode(),end="",flush=True)
    def periodic(n):
        nonlocal last_saved
        if n%64==0:rt.collect_and_check()
        else:assert rt.current_rss()<=245760
        if time.monotonic()-last_saved>=60:
            with b.protected():save()
            last_saved=time.monotonic()

    def compatible(key,q,cert):
        row=children[key];x=g.cells(row["x9"]);o=g.cells(row["before_o8"])
        if q not in g.safe_replies(x,o):return False
        axis,masks=cert
        for p in x|o|{q}:
            u=v.ORIENTED[axis][p]
            if masks[u%5]&(1<<(u//5)):return False
        return True
    def propagate(key,q,cert):
        before=children[key]["before_o8"]
        for other in sorted(children):
            if other in installed or children[other]["before_o8"]!=before or not compatible(other,q,cert):
                continue
            if admit(9,other,q,cert,{"kind":"actual_checked_proposal","from_key":key},proposal=True):
                stats["fresh_propagation_positive"]+=1
    def shadow(key):
        if key in installed:return
        row=children[key];x,o=g.cells(row["x9"]),g.cells(row["before_o8"])
        for erased in sorted(x-g.BASE):
            for hint in h8_by_x.get(tuple(sorted(x-{erased})),()):
                stats["H8_shadow_offers"]+=1
                offer=exchange.propose(r,g,hint["x"],hint["o"],hint["certificate"],
                                       [erased],x,o,cache,stats)
                if offer is None:continue
                q,cert,origin=offer
                assert admit(9,key,q,cert,{**origin,"kind":"checked_H8_shadow",
                                         "source":hint["source"]})
                propagate(key,q,cert);return
        from itertools import combinations
        offers=[]
        for erased in combinations(sorted(x-g.BASE),2):
            shadow_x=x-frozenset(erased);index=g.index_of(shadow_x);token=states.get(str(index))
            if token is None:continue
            donor=rows[token-1];q,=g.cells(donor[0])-g.BEFORE
            if q in x:continue
            offers.append((q not in o,index,token,erased))
        for _,index,token,erased in sorted(offers):
            donor=rows[token-1]
            for order in (erased,tuple(reversed(erased))):
                stats["H7_shadow_offers"]+=1
                offer=exchange.propose(r,g,x-frozenset(erased),donor[0],donor[1:],
                                       order,x,o,cache,stats)
                if offer is None:continue
                q,cert,origin=offer
                assert admit(9,key,q,cert,{**origin,"kind":"checked_H7_two_deletion_shadow",
                                         "shadow_index":index,"shadow_token":token})
                propagate(key,q,cert);return

    handlers={sig:signal.getsignal(sig) for sig in (signal.SIGTERM,signal.SIGINT)}
    def stop(*_):raise b.RequestedStop()
    for sig in handlers:signal.signal(sig,stop)
    try:
        try:
            from contextlib import nullcontext
            with rt.bounded_runtime(),(engine.limits(address_mib=512) if engine else nullcontext()):
                try:
                    with b.deadline(spec["limits"]["setup_seconds"]):
                        for index in seed["target_indices"]:
                            node=seed["entries"][str(index)]["node"]
                            x,o=g.cells(node["x"]),g.cells(node["o"])
                            for xp_text,value in sorted(node["book"].items(),key=lambda t:int(t[0])):
                                xp=int(xp_text);q,cert=value
                                assert b.flat(cert)
                                assert b.actual_flat(r,cert,x|{xp},o|{q})==cert
                                mask_frequency.update(cert[1]);frequencies[q]+=1
                                stats["fresh_seed_checks"]+=1
                                if stats["fresh_seed_checks"]%64==0:rt.collect_and_check()
                        assert stats["fresh_seed_checks"]==3612;seed_ready=True
                        for item in logs["attempts"]:
                            assert item["format"]=="MAIN24-H9-COMPLEMENT-ATTEMPTS-V1"
                            assert item["candidate_only"] is True and item["lease_sha256"]==lease_hash
                            assert type(item["sequence"]) is int and item["sequence"]==counts["attempts"]
                            assert item["previous_sha256"]==chains["attempts"]
                            key,oldpid,q=item["key"],item["profile"],item["reply"]
                            assert key in children and type(oldpid) is int and oldpid in range(3)
                            row=children[key]
                            assert item["actual_x"]==row["x9"] and item["actual_before_o"]==row["before_o8"]
                            assert item["parameters"]==spec["profiles"][oldpid] and item["status"]=="STARTED"
                            assert type(q) is int and q in g.safe_replies(row["x9"],row["before_o8"])
                            assert not any(k==key and qq==q for k,_,qq in tried)
                            tried.add((key,oldpid,q));per_profile[oldpid]+=1;per_key[key]+=1
                            assert per_profile[oldpid]<=128
                            assert sum(k==key and p==oldpid for k,p,_ in tried)<=8
                            attempts[counts["attempts"]]=item
                            chains["attempts"]=hashlib.sha256(b.encoded(item)).hexdigest();counts["attempts"]+=1
                        assert counts["attempts"]<=384
                        for item in logs["positive"]:
                            assert item["format"]=="MAIN24-H9-COMPLEMENT-POSITIVE-V1"
                            assert item["candidate_only"] is True and item["public_checked"] is True
                            assert item["lease_sha256"]==lease_hash
                            assert type(item["sequence"]) is int and item["sequence"]==counts["positive"]
                            assert item["previous_sha256"]==chains["positive"]
                            level,key,q=item["level"],item["key"],item["reply"];assert type(level) is int
                            cert,x,o,aliases=actual(level,key,q,item["certificate"])
                            assert item["actual_x"]==sorted(x) and item["actual_o"]==sorted(o)
                            assert item["aliases"]==aliases and item["certificate"]==cert
                            origin=item["origin"]
                            if level==8:
                                assert origin=={"kind":"exact_post_O8_flat_graft","donor":seed["flat_donors"][key]}
                                assert cert==seed["flat_donors"][key]["payload"][1]
                            elif origin["kind"]=="native":
                                query=attempts[origin["attempt"]]
                                assert query["key"]==key and query["reply"]==q and query["profile"]==origin["profile"]
                            elif origin["kind"]=="actual_checked_proposal":
                                assert origin["from_key"] in installed
                                oldrow=children[origin["from_key"]]
                                assert posts[oldrow["post_key"]]["book"][str(oldrow["arrival"])]==[q,cert]
                            else:
                                assert origin["kind"] in ("checked_H8_shadow","checked_H7_two_deletion_shadow")
                                assert origin["actual_final_certificate_checked_by_caller"] is True
                            install(level,key,q,cert);stats["fresh_resumed_checks"]+=1
                            chains["positive"]=hashlib.sha256(b.encoded(item)).hexdigest();counts["positive"]+=1
                            if stats["fresh_resumed_checks"]%64==0:rt.collect_and_check()
                        for item in logs["results"]:
                            assert item["format"]=="MAIN24-H9-COMPLEMENT-RESULTS-V1"
                            assert item["candidate_only"] is True and item["lease_sha256"]==lease_hash
                            assert type(item["sequence"]) is int and item["sequence"]==counts["results"]
                            assert item["previous_sha256"]==chains["results"]
                            number=item["attempt"]
                            assert type(number) is int and number in attempts and number not in finished
                            assert item["status"] in ("POSITIVE","UNKNOWN");finished.add(number)
                            if item["status"]=="POSITIVE":
                                query=attempts[number];row=children[query["key"]]
                                assert query["key"] in installed
                                assert posts[row["post_key"]]["book"][str(row["arrival"])][0]==query["reply"]
                            chains["results"]=hashlib.sha256(b.encoded(item)).hexdigest();counts["results"]+=1
                        replay_ready=True
                        logs.clear();gc.collect()
                        if engine:engine.build()
                        rt.collect_and_check()
                except b.BudgetStop:
                    setup_stopped=True
                if not setup_stopped:
                    try:
                        seconds=spec["limits"]["shadow_seconds" if phase=="shadow" else "search_seconds"]
                        with b.deadline(seconds):
                            for key in sorted(seed["flat_donors"]):
                                if key not in grafted:
                                    donor=seed["flat_donors"][key]
                                    assert admit(8,key,None,donor["payload"][1],
                                                 {"kind":"exact_post_O8_flat_graft","donor":donor})
                            if phase=="shadow":
                                for n,key in enumerate(sorted(children),1):
                                    shadow(key);periodic(n)
                            else:
                                profile=spec["profiles"][pid]
                                for row in rows:mask_frequency.update(row[2])
                                for hint in hints["h8"]:mask_frequency.update(hint["certificate"][1])
                                # A proposal-only mask cap keeps the native pilot small.
                                masks=[m for m,_ in sorted(mask_frequency.items(),key=lambda v:(-v[1],v[0]))[:8192]]
                                with engine.Finder(masks,seed=profile["seed"]+counts["attempts"],
                                                   local_calls=profile["local_calls"],options=profile["options"]) as finder:
                                    agenda=[key for _ in range(8) for key in sorted(children,key=lambda k:(per_key[k],k))]
                                    for key in agenda:
                                        if per_profile[pid]>=128:break
                                        if key in installed:continue
                                        qs=s.replies(children[key],pid,tried,frequencies)
                                        if not qs:continue
                                        q=qs[0];row=children[key]
                                        with b.protected():
                                            number=counts["attempts"]
                                            item=record("attempts",{"key":key,"actual_x":row["x9"],
                                                "actual_before_o":row["before_o8"],"profile":pid,
                                                "parameters":profile,"reply":q,"status":"STARTED"})
                                            attempts[number]=item;tried.add((key,pid,q));per_key[key]+=1
                                            per_profile[pid]+=1;stats["native_started"]+=1
                                        cert=finder.fixed(row["x9"],set(row["before_o8"])|{q},
                                            seconds=profile["per_query"],growth=profile["growth"],
                                            nodes=profile["nodes"],axes=tuple(profile["axes"]),check=False)
                                        stats["native_returned"]+=1
                                        if cert is not None:
                                            assert admit(9,key,q,cert,{"kind":"native","profile":pid,"attempt":number})
                                            stats["native_positive"]+=1
                                        with b.protected():
                                            record("results",{"attempt":number,
                                                "status":"POSITIVE" if cert is not None else "UNKNOWN",
                                                "statistics":dict(finder.statistics)})
                                            finished.add(number)
                                        if cert is not None:propagate(key,q,cert)
                                        periodic(stats["native_started"])
                    except b.BudgetStop:
                        search_stopped=True
                rt.collect_and_check()
        except b.RequestedStop:
            requested=True
        except BaseException as exc:
            error=type(exc).__name__+": "+str(exc)
            raise
        finally:
            assert rt.state()==saved
            b.loaded_bound(pins);b.recheck(pins)
            with b.protected():save()
    finally:
        for sig,handler in handlers.items():signal.signal(sig,handler)
        fcntl.flock(lock,fcntl.LOCK_UN);lock.close()

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--authority-sha256",required=True)
    p.add_argument("--output",type=Path,required=True)
    p.add_argument("--phase",choices=("shadow","native"),required=True)
    p.add_argument("--profile",type=int,choices=range(3))
    a=p.parse_args();spec=b.authenticate(a.authority_sha256)
    run(spec,a.output.resolve(),a.phase,a.profile)

if __name__=="__main__":main()
