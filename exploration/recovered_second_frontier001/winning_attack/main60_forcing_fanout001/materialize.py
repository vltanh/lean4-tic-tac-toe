"""Seed-only actual H8/H9 materialization for a bounded main60 four subset.

All selectors are proposals. Every newly installed or resumed flat endpoint
is freshly checked on its actual board. Partial finite obligations are never
silently discarded or labeled complete.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import fcntl
import gc
import hashlib
from itertools import combinations
import os
from pathlib import Path
import signal
import time
import boundary as b
import geometry as g
import shadow_exchange as exchange

def prepared(spec,out):
    pins=b.prepared_pins(spec,out)
    pins[str((out/"preflight.json").relative_to(b.ROOT))]=b.meta(out/"preflight.json")
    manifest=b.load(out/"preparation_manifest.json")
    assert manifest["format"]=="MAIN60-FORCING-FANOUT-PREPARATION-V1"
    assert manifest["candidate_only"] is True and manifest["complete_source"] is False
    assert manifest["inputs"]==pins
    names={"fresh.coverage","classification.bin","retained.json","targets.json",
           "all_zero_fours.json","shadow_hints.json","obligations.json","reconstruction.json"}
    assert set(manifest["files"])==names
    for name,pin in manifest["files"].items():
        assert b.meta(out/name)==pin
        pins[str((out/name).relative_to(b.ROOT))]=pin
    pins[str((out/"preparation_manifest.json").relative_to(b.ROOT))]=b.meta(out/"preparation_manifest.json")
    targets=b.load(out/"targets.json");zeros=b.load(out/"all_zero_fours.json")
    assert targets["format"]=="MAIN60-FORCING-FANOUT-TARGETS-V1"
    assert zeros["format"]=="MAIN60-FORCING-FANOUT-ZEROS-V1"
    assert all(v["candidate_only"] is True and v["complete_source"] is False for v in (targets,zeros))
    _,_,known=b.legacy45(spec)
    selected,priority=b.selection(spec,zeros["targets"],known)
    assert targets["batch"]==zeros["batch"]==spec["_batch"]
    assert targets["known128_zero_intersection"]==zeros["known128_zero_intersection"]==sorted(b.pilot128(spec)&{t["index"] for t in zeros["targets"]})
    assert targets["targets"]==selected and targets["priority_order"]==priority
    assert targets["maximum_parents"]==128
    intersection=sorted(known&{t["index"] for t in zeros["targets"]})
    assert targets["known45_zero_intersection"]==zeros["known45_zero_intersection"]==intersection
    assert targets["base_x"]==sorted(g.BASE) and targets["before_o6"]==sorted(g.BEFORE)
    structure=b.load(out/"obligations.json")
    assert structure==g.structure(selected) and targets["geometry"]==structure["summary"]
    assert structure["posts"]=={} and structure["h9"]=={}
    assert structure["summary"]["forced_H8_bindings"]==0
    report=b.load(out/"reconstruction.json");expected=spec["pool"]["expected"]
    assert report["covered"]==expected["covered"] and report["retained_originals"]==expected["retained_originals"]
    assert report["remaining_by_flag"]==expected["remaining_by_flag"]
    assert report["fresh_original_only_native_reconstruction"] is True
    assert report["all_selector_flags_and_retained_rows_equal_XY_report"] is True
    assert report["runtime_restored"] is True and report["native_game_queries"]==0
    hints=b.load(out/"shadow_hints.json")
    assert hints["format"]=="MAIN60-FORCING-FANOUT-SHADOW-HINTS-V1"
    assert hints["candidate_only"] is True and hints["complete_source"] is False
    assert hints["base_x"]==sorted(g.BASE) and hints["before_o6"]==sorted(g.BEFORE)
    b.recheck(pins)
    return targets,structure,hints,pins

def preserve_torn_tail(journal):
    with journal.open("r+b") as stream:
        stream.seek(0,os.SEEK_END);size=stream.tell()
        if not size:
            return 0
        stream.seek(size-1)
        if stream.read(1)==b"\n":
            return size
        begin=max(0,size-(1<<20));stream.seek(begin);raw=stream.read()
        at=raw.rfind(b"\n");assert at>=0 or begin==0,"Oversized torn record"
        end=begin+at+1;torn=raw[at+1:]
        backup=journal.with_name(journal.name+".torn."+hashlib.sha256(torn).hexdigest())
        with b.protected():
            if backup.exists():
                assert backup.read_bytes()==torn
            else:
                b.exact(backup,torn)
            stream.truncate(end);stream.flush();os.fsync(stream.fileno())
        return end

def initial_entries(tasks,structure):
    posts={pk:{"x":row["x8"],"o":row["o8"],"book":{},
               "unknown":sorted(g.BOARD-g.cells(row["x8"])-g.cells(row["o8"]))}
           for pk,row in structure["posts"].items()}
    entries={str(t["index"]):{"reply":t["reply"],"node":{
        "x":t["x7"],"o":sorted(g.BEFORE|{t["reply"]}),"book":{},
        "unknown":sorted(g.BOARD-g.cells(t["x7"])-g.BEFORE-{t["reply"]})}} for t in tasks}
    group_to_post={}
    for pk,row in structure["posts"].items():
        for origin in row["origins"]:
            key=origin["group_key"];assert key not in group_to_post
            group_to_post[key]=pk
            for index,xp in origin["bindings"]:
                node=entries[str(index)]["node"]
                assert xp in node["unknown"] and str(xp) not in node["book"]
                node["book"][str(xp)]=[origin["reply"],posts[pk]]
                node["unknown"].remove(xp)
    return entries,posts,group_to_post

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--authority-sha256",required=True)
    p.add_argument("--batch",type=int,required=True)
    p.add_argument("--output",type=Path,required=True)
    p.add_argument("--seconds",type=float,default=900)
    a=p.parse_args();assert 0<a.seconds<=900
    spec=b.authenticate(a.authority_sha256,a.batch);out=a.output.resolve()
    b.output_for(spec,out)
    targets,structure,hints,pins=prepared(spec,out);tasks=targets["targets"]
    r,_,_,got=b.import_runtime(spec,out)
    assert all(pins.get(n)==v for n,v in got.items())
    rows=[r.normalize(row) for row in hints["supports"]]
    assert len({b.encoded(row) for row in rows})==len(rows)
    states={}
    for key,token in hints["states"].items():
        assert str(int(key))==key and type(token) is int and 1<=token<=len(rows)
        index=int(key);shadow=g.decode(index)
        assert not shadow&frozenset(rows[token-1][0])
        states[index]=token
    legacy,_,known=b.legacy45(spec)
    legacy_by_x={}
    for index in sorted(known):
        node=legacy["entries"][str(index)]["node"]
        x,o=g.cells(node["x"]),g.cells(node["o"])
        for xp_text,value in node["book"].items():
            xp=int(xp_text);q,cert=value;xx,oo=x|{xp},o|{q}
            key=tuple(sorted(xx))
            legacy_by_x.setdefault(key,[]).append((xx,oo,cert,index,xp))
    for values in legacy_by_x.values():
        values.sort(key=lambda z:(z[3],z[4]))
    work=out/"materialized";work.mkdir(exist_ok=True)
    assert not (work/"verified.json").exists(),"Completed subset outputs are frozen"
    lock=(work/"writer.lock").open("a");fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    lease={"format":"MAIN60-FORCING-FANOUT-MATERIALIZER-LEASE-V1","candidate_only":True,
           "complete_source":False,"inputs":pins,"target_indices":[t["index"] for t in tasks],"batch":spec["_batch"],
           "priority_order":targets["priority_order"],
           "obligations_sha256":hashlib.sha256(b.encoded(structure)).hexdigest(),
           "mandatory_parent_O7":True,"mandatory_forced_O8":True,
           "maximum_root_remaining":2,"native_game_queries":0}
    lease_path=work/"inputs.json"
    if lease_path.exists():
        assert b.load(lease_path)==lease,"Changed materializer lease"
    else:
        b.exact(lease_path,b.encoded(lease))
    lease_hash=hashlib.sha256(b.encoded(lease)).hexdigest()
    journal=work/"positive.jsonl"
    if not journal.exists():
        b.exact(journal,b"")
    assert journal.stat().st_size<=32<<20
    original_bytes=preserve_torn_tail(journal)
    entries,posts,group_to_post=initial_entries(tasks,structure)
    installed8=set();installed9=set();cache=exchange.new_cache()
    stats={"actual_terminal_checks":0,"fresh_resumed_terminals":0,"new_H8_groups":0,
           "new_H9_groups":0,"native_game_queries":0,"H8_shadow_offers":0,
           "H9_H7_shadow_offers":0,"H9_legacy45_shadow_offers":0}
    previous="0"*64;sequence=0;replayed=0;replay_complete=False
    started=time.monotonic();last_saved=started;stopped=False;error=None;saved=r.runtime.state()
    h8,h9=structure["h8"],structure["h9"]
    priority={v:i for i,v in enumerate(targets["priority_order"])}
    def active_post(pk):
        return any(origin["group_key"] not in installed8 for origin in structure["posts"][pk]["origins"])
    def actual(level,key,q,cert):
        assert level in (8,9)
        record=(h8 if level==8 else h9)[key]
        assert key not in (installed8 if level==8 else installed9)
        x=g.cells(record["x8" if level==8 else "x9"])
        o=g.cells(record["before_o7" if level==8 else "before_o8"])
        assert type(q) is int and q in g.BOARD-x-o and not g.won(x) and r.flat(cert)
        hs=g.holes(x,o);assert len(hs)<=1 and (not hs or hs=={q})
        normalized,remaining=b.actual_child(r,cert,x,o|{q},stats,maximum=0)
        assert remaining==0
        return normalized,record,x,o
    def install(level,key,q,cert):
        if level==8:
            assert key not in installed8
            if key in group_to_post:
                assert posts[group_to_post[key]]["book"]=={},"Do not erase any known H9 child"
            for index,xp in h8[key]["bindings"]:
                node=entries[str(index)]["node"]
                if str(xp) in node["book"]:
                    assert key in group_to_post and isinstance(node["book"][str(xp)][1],dict)
                    assert node["book"][str(xp)][0]==q
                else:
                    assert xp in node["unknown"];node["unknown"].remove(xp)
                node["book"][str(xp)]=[q,cert]
            installed8.add(key)
        else:
            record=h9[key];pk=record["post_key"];xp=record["arrival"];node=posts[pk]
            assert key not in installed9 and active_post(pk)
            assert xp in node["unknown"] and str(xp) not in node["book"]
            node["book"][str(xp)]=[q,cert];node["unknown"].remove(xp)
            installed9.add(key)
    def admit(level,key,q,cert,origin):
        nonlocal previous,sequence
        assert replay_complete
        normalized,record,x,o=actual(level,key,q,cert)
        origin={**origin,"actual_final_certificate_checked_by_caller":True}
        value={"format":"MAIN60-FORCING-FANOUT-ACTUAL-TERMINAL-V1","candidate_only":True,
               "public_checked":True,"lease_sha256":lease_hash,
               "sequence":sequence,"previous_sha256":previous,"level":level,"group_key":key,
               "actual_x":sorted(x),"actual_before_o":sorted(o),"bindings":record["bindings"],
               "reply":q,"certificate":normalized,"remaining":0,"origin":origin}
        line=b.encoded(value);assert len(line)<=65536
        with b.protected():
            with journal.open("ab",buffering=0) as stream:
                assert stream.write(line)==len(line);os.fsync(stream.fileno())
            install(level,key,q,normalized)
            previous=hashlib.sha256(line).hexdigest();sequence+=1
            stats["new_H8_groups" if level==8 else "new_H9_groups"]+=1
    def save():
        complete=[];depths={};terminals=missing=0
        for index,entry in entries.items():
            node=entry["node"]
            ready,depth,leaves,gaps=g.shape_partial(node,g.cells(node["x"]),g.cells(node["o"]))
            if ready:
                complete.append(int(index));depths[index]=depth
            terminals+=leaves;missing+=gaps
        complete.sort()
        complete8=unknown8=0
        unresolved8=[]
        for key,record in h8.items():
            pk=group_to_post.get(key)
            ready=key in installed8 or (pk is not None and not posts[pk]["unknown"])
            if ready:
                complete8+=len(record["bindings"])
            else:
                unknown8+=len(record["bindings"]);unresolved8.append(key)
        assert complete8+unknown8==111*len(tasks)
        pending9=[key for key,record in h9.items()
                  if active_post(record["post_key"]) and key not in installed9]
        candidate={"format":"MAIN60-FORCING-FANOUT-CANDIDATES-V1","candidate_only":True,
                   "complete_source":False,"complete_candidate":len(complete)==len(tasks),
                   "base_x":sorted(g.BASE),"before_o6":sorted(g.BEFORE),
                   "target_indices":[t["index"] for t in tasks],"entries":entries}
        report={"format":"MAIN60-FORCING-FANOUT-MATERIALIZER-REPORT-V1","candidate_only":True,
                "complete_source":False,"selected_parents":len(tasks),"complete_indices":complete,
                "complete_roots":len(complete),"remaining_by_complete_root":depths,
                "expected_H8_bindings":111*len(tasks),"complete_H8_bindings":complete8,
                "unresolved_H8_bindings":unknown8,"distinct_unresolved_H8":len(unresolved8),
                "distinct_active_unknown_H9":len(pending9),
                "known_terminal_occurrences":terminals,"recursive_unknown_occurrences":missing,
                "flat_H8_groups":len(installed8),"flat_H9_groups":len(installed9),
                "potential_H9_groups":len(h9),"maximum_root_remaining_bound":2,
                "statistics":dict(stats),"inputs":pins,"lease_sha256":lease_hash,
                "journal":b.meta(journal),"journal_original_complete_bytes":original_bytes,
                "journal_replayed_bytes":replayed,"journal_replay_complete":replay_complete,
                "journal_installed_records":sequence,"budget_stopped":stopped,"error":error,
                "seconds":time.monotonic()-started,"runtime_restored":r.runtime.state()==saved,
                "legacy45_payloads_unchanged":True,"native_game_queries":0,
                "whole_main60_complete":False,"independent_cold_subset_and_full_source_required":True}
        residual={"format":"MAIN60-FORCING-FANOUT-UNKNOWN-V1","candidate_only":True,
                  "complete_source":False,"unresolved_H8_groups":unresolved8,"unknown_H9_groups":pending9,
                  "unresolved_H8_bindings":unknown8,"all_partial_nodes_retained":True}
        b.atomic(work/"candidate.json",candidate);b.atomic(work/"report.json",report)
        b.atomic(work/"missing.json",residual)
        print(b.encoded({k:report[k] for k in ("format","selected_parents","complete_roots",
            "complete_H8_bindings","unresolved_H8_bindings","distinct_active_unknown_H9",
            "budget_stopped","journal_replay_complete","seconds","native_game_queries")}).decode(),end="",flush=True)
    def periodic():
        nonlocal last_saved
        stats["actual_groups_scanned"]=stats.get("actual_groups_scanned",0)+1
        if stats["actual_groups_scanned"]%64==0:
            b.collect(r)
        else:
            assert r.runtime.current_rss()<=245760
        if time.monotonic()-last_saved>=60:
            with b.protected():save()
            last_saved=time.monotonic()
    def h7_offers(x):
        size=len(x)-7
        offers=[]
        for erased in combinations(sorted(x-g.BASE),size):
            shadow=x-frozenset(erased);index=g.index_of(shadow);token=states.get(index)
            if not token:
                continue
            row=rows[token-1];q,=frozenset(row[0])-g.BEFORE
            if q in x:
                continue
            offers.append((index,token,tuple(erased),q))
        return offers
    def process_H8(key):
        if key in installed8:
            return
        pk=group_to_post.get(key)
        if pk is not None and posts[pk]["book"]:
            return
        row=h8[key];x,o=g.cells(row["x8"]),g.cells(row["before_o7"])
        offers=sorted(h7_offers(x),key=lambda v:(v[3] not in o,v[0],v[1],v[2]))
        for index,token,erased,_ in offers:
            donor=rows[token-1];stats["H8_shadow_offers"]+=1
            proposal=exchange.propose(r,g,x-frozenset(erased),donor[0],donor[1:],
                erased,x,o,cache,stats)
            if proposal is None:
                continue
            q,cert,origin=proposal
            admit(8,key,q,cert,{**origin,"donor_kind":"fresh_H7_selector_hint",
                               "shadow_index":index,"shadow_token":token})
            break
        periodic()
    def process_H9(key):
        row=h9[key];pk=row["post_key"]
        if key in installed9 or not active_post(pk):
            return
        x,o=g.cells(row["x9"]),g.cells(row["before_o8"])
        found=False
        for erased in sorted(x-g.BASE):
            for sx,so,cert,index,xp in legacy_by_x.get(tuple(sorted(x-{erased})),()):
                stats["H9_legacy45_shadow_offers"]+=1
                proposal=exchange.propose(r,g,sx,so,cert,[erased],x,o,cache,stats)
                if proposal is None:
                    continue
                q,newcert,origin=proposal
                admit(9,key,q,newcert,{**origin,"donor_kind":"preserved45_H8_leaf",
                                      "legacy_root":index,"legacy_X8":xp})
                found=True;break
            if found:break
        if not found:
            offers=sorted(h7_offers(x),key=lambda v:(v[3] not in o,v[0],v[1],v[2]))
            for index,token,erased,_ in offers:
                donor=rows[token-1]
                for order in (erased,tuple(reversed(erased))):
                    stats["H9_H7_shadow_offers"]+=1
                    proposal=exchange.propose(r,g,x-frozenset(erased),donor[0],donor[1:],
                        order,x,o,cache,stats)
                    if proposal is None:
                        continue
                    q,cert,origin=proposal
                    admit(9,key,q,cert,{**origin,"donor_kind":"fresh_H7_two_deletion_hint",
                                       "shadow_index":index,"shadow_token":token})
                    found=True;break
                if found:break
        periodic()
    handlers={s:signal.getsignal(s) for s in (signal.SIGTERM,signal.SIGINT)}
    def request(*_):raise b.RequestedStop()
    for s in handlers:signal.signal(s,request)
    try:
        try:
            with r.runtime.bounded_runtime(),b.deadline(a.seconds):
                with journal.open("rb") as stream:
                    for line in stream:
                        assert line.endswith(b"\n") and len(line)<=65536
                        record=b.read(line);assert b.encoded(record)==line
                        assert record["format"]=="MAIN60-FORCING-FANOUT-ACTUAL-TERMINAL-V1"
                        assert record["candidate_only"] is True and record["public_checked"] is True
                        assert record["lease_sha256"]==lease_hash and type(record["sequence"]) is int
                        assert record["sequence"]==sequence and record["previous_sha256"]==previous
                        level,key,q=record["level"],record["group_key"],record["reply"]
                        assert type(level) is int
                        normalized,group,x,o=actual(level,key,q,record["certificate"])
                        assert record["actual_x"]==sorted(x) and record["actual_before_o"]==sorted(o)
                        assert record["bindings"]==group["bindings"] and record["remaining"]==0
                        assert record["certificate"]==normalized
                        assert record["origin"]["actual_final_certificate_checked_by_caller"] is True
                        install(level,key,q,normalized)
                        previous=hashlib.sha256(line).hexdigest();sequence+=1;replayed+=len(line)
                        stats["fresh_resumed_terminals"]+=1
                        if sequence%64==0:b.collect(r)
                assert replayed==original_bytes;replay_complete=True
                ordered8=sorted(h8,key=lambda key:(key not in group_to_post,
                    min(priority[i] for i,_ in h8[key]["bindings"]),key))
                ordered9=sorted(h9,key=lambda key:(min(priority[i] for i,_,_ in h9[key]["bindings"]),key))
                # Resolve the tactical H8/H9 obligations before quiet siblings.
                for key in ordered8:
                    if key in group_to_post:process_H8(key)
                for key in ordered9:process_H9(key)
                for key in ordered8:
                    if key not in group_to_post:process_H8(key)
                b.collect(r)
        except (b.BudgetStop,b.RequestedStop):
            stopped=True
        except BaseException as exc:
            error=type(exc).__name__+": "+str(exc)
            raise
        finally:
            assert r.runtime.state()==saved
            b.loaded_bound(pins);b.recheck(pins)
            for name in ("source.json","verified.json"):
                original=spec["legacy45"]["source" if name=="source.json" else "receipt"]
                assert b.meta(out/"preserved45"/name)==b.meta(b.safe(original))
            with b.protected():save()
    finally:
        for s,handler in handlers.items():signal.signal(s,handler)
        fcntl.flock(lock,fcntl.LOCK_UN);lock.close()

if __name__=="__main__":
    main()
