"""Bounded actual H8 repair of an exact fresh-zero main24 four subset.

Deletion selectors are proposals. Every resumed or new actual pure terminal is
freshly checked before use. Complete carrier books preserve every continuation.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import fcntl
import gc
import hashlib
import os
from pathlib import Path
import signal
import time
import boundary as b
import geometry as g

def prepared(spec,out):
    manifest=b.load(out/"preparation_manifest.json")
    assert manifest["format"]=="MAIN24-FOUR-PREPARATION-V1"
    assert manifest["candidate_only"] is True and manifest["complete_source"] is False
    assert manifest["inputs"]==b.inputs(spec,generated=True)
    names={"fresh.coverage","classification.bin","table.json","targets.json",
           "all_zero_fours.json","shadow_hints.json","reconstruction.json"}
    assert set(manifest["files"])==names
    for name,pin in manifest["files"].items():
        assert b.meta(out/name)==pin
    tasks=b.load(out/"targets.json")
    zeros=b.load(out/"all_zero_fours.json")
    assert tasks["format"]=="MAIN24-FOUR-TARGETS-V1"
    assert zeros["format"]=="MAIN24-FOUR-CANDIDATE-ZEROS-V1"
    for record in (tasks,zeros):
        assert record["candidate_only"] is True and record["complete_source"] is False
    known={t["index"]:t for t in g.four_tasks()}
    assert len(zeros["targets"])==2867
    assert len({t["index"] for t in zeros["targets"]})==2867
    assert zeros["targets"]==sorted(zeros["targets"],key=lambda t:t["index"])
    assert all(t==known[t["index"]] for t in zeros["targets"])
    known64=set(spec["completed64_indices"])
    intersection=sorted(known64&{t["index"] for t in zeros["targets"]})
    assert intersection==zeros["known64_zero_intersection"]==tasks["known64_zero_intersection"]
    eligible=[t for t in zeros["targets"] if t["index"] not in known64]
    batch=tasks["batch"]
    assert type(batch) is int and 0<=batch<23 and tasks["batch_count"]==23
    assert tasks["targets"]==eligible[batch::23] and 0<len(tasks["targets"])<=128
    assert tasks["base_x"]==sorted(g.BASE) and tasks["before_o6"]==sorted(g.BEFORE)
    assert tasks["geometry"]==g.selected_geometry(tasks["targets"])
    report=b.load(out/"reconstruction.json")
    assert report["covered"]==7075726 and report["retained_originals"]==36207
    assert report["remaining_by_flag"]==b.EXPECTED["remaining_by_flag"]
    assert report["fresh_original_only_native_reconstruction"] is True
    hints=b.load(out/"shadow_hints.json")
    assert hints["format"]=="MAIN24-FOUR-SHADOW-HINTS-V1"
    assert hints["candidate_only"] is True and hints["complete_source"] is False
    assert hints["base_x"]==sorted(g.BASE) and hints["before_o6"]==sorted(g.BEFORE)
    pins=b.inputs(spec,generated=True)
    for name,pin in manifest["files"].items():
        pins[str((out/name).relative_to(b.ROOT))]=pin
    pins[str((out/"preparation_manifest.json").relative_to(b.ROOT))]=b.meta(out/"preparation_manifest.json")
    b.recheck(pins)
    return tasks["targets"],hints,pins

def truncate_torn_tail(journal):
    with journal.open("r+b") as stream:
        stream.seek(0,os.SEEK_END);size=stream.tell()
        if not size:
            return 0
        stream.seek(size-1)
        if stream.read(1)==b"\n":
            return size
        begin=max(0,size-(1<<20))
        stream.seek(begin);raw=stream.read()
        at=raw.rfind(b"\n");assert at>=0 or begin==0,"Oversized torn record"
        end=begin+at+1
        with b.protected():
            stream.truncate(end);stream.flush();os.fsync(stream.fileno())
        return end

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--authority-sha256",required=True)
    p.add_argument("--output",type=Path,required=True)
    p.add_argument("--seconds",type=float,default=900)
    a=p.parse_args();assert 0<a.seconds<=900
    spec=b.authenticate(a.authority_sha256,generated=True)
    out=a.output.resolve()
    assert out.is_relative_to(b.HERE/"runs") and out!=b.HERE/"runs"
    work=out/"materialized";work.mkdir(exist_ok=True)
    assert not (work/"verified.json").exists(),"Completed subset outputs are frozen"
    lock=(work/"writer.lock").open("a")
    fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    tasks,hints,pins=prepared(spec,out)
    r,_=b.import_runtime(spec)
    rows=[r.normalize(row) for row in hints["supports"]]
    assert len({b.encoded(row) for row in rows})==len(rows)
    states={}
    for key,token in hints["states"].items():
        assert str(int(key))==key and type(token) is int and 1<=token<=len(rows)
        index=int(key);shadow=g.decode(index)
        assert not shadow&frozenset(rows[token-1][0])
        states[index]=token
    groups=g.groups(tasks)
    lease={"format":"MAIN24-FOUR-MATERIALIZER-LEASE-V1","candidate_only":True,"complete_source":False,
           "inputs":pins,"target_indices":[t["index"] for t in tasks],
           "actual_groups_sha256":hashlib.sha256(b.encoded(groups)).hexdigest(),
           "mandatory_parent_O7":True,"native_game_queries":0,"maximum_child_finite_depth":1}
    lease_path=work/"inputs.json"
    if lease_path.exists():
        assert b.load(lease_path)==lease,"Changed finite-repair lease"
    else:
        b.exact(lease_path,b.encoded(lease))
    lease_hash=hashlib.sha256(b.encoded(lease)).hexdigest()
    journal=work/"positive.jsonl"
    if not journal.exists():
        b.exact(journal,b"")
    assert journal.stat().st_size<=32<<20
    original_journal_bytes=truncate_torn_tail(journal)
    entries={str(t["index"]):{"reply":t["reply"],"node":{
        "x":t["x7"],"o":sorted(g.BEFORE|{t["reply"]}),"book":{},
        "unknown":sorted(g.BOARD-g.cells(t["x7"])-g.BEFORE-{t["reply"]})}} for t in tasks}
    checked_shadows=set();invalid_shadows=set();installed=set()
    stats={"fresh_shadow_checks":0,"rejected_shadow_certificates":0,"shadow_responses":0,
           "actual_terminal_checks":0,"fresh_resumed_groups":0,"new_actual_groups":0,
           "new_H8_bindings":0,"carrier_pure_groups":0,"carrier_finite_groups":0,
           "shadow_groups":0,"native_game_queries":0}
    previous="0"*64;sequence=0;replayed_bytes=0;replay_complete=False
    started=time.monotonic();last_saved=started;stopped=False;families={}
    saved=r.runtime.state()
    def actual(key,q,child):
        assert key in groups and key not in installed
        record=groups[key];x=g.cells(record["x8"]);o=g.cells(record["before_o7"])
        assert type(q) is int and q in g.BOARD-x-o and not g.won(x)
        hs=g.holes(x,o);assert len(hs)<=1 and (not hs or hs=={q})
        normalized,depth=b.actual_child(r,child,x,o|{q},stats,maximum=1)
        return normalized,depth
    def install(key,q,child):
        assert key not in installed
        for index,xp in groups[key]["bindings"]:
            node=entries[str(index)]["node"]
            assert str(xp) not in node["book"] and xp in node["unknown"]
            assert node["x"]==sorted(g.cells(groups[key]["x8"])-{xp})
            assert node["o"]==groups[key]["before_o7"]
            node["book"][str(xp)]=[q,child];node["unknown"].remove(xp)
        installed.add(key)
    def admit(key,q,child,origin):
        nonlocal previous,sequence
        assert replay_complete
        normalized,depth=actual(key,q,child)
        group=groups[key]
        record={"format":"MAIN24-FOUR-ACTUAL-CHILD-V1","candidate_only":True,
                "public_checked":True,"lease_sha256":lease_hash,
                "sequence":sequence,"previous_sha256":previous,"group_key":key,
                "x8":group["x8"],"before_o7":group["before_o7"],"bindings":group["bindings"],
                "reply":q,"child":normalized,"remaining":depth,"origin":origin}
        line=b.encoded(record);assert len(line)<=1<<20
        with b.protected():
            with journal.open("ab",buffering=0) as stream:
                assert stream.write(line)==len(line);os.fsync(stream.fileno())
            install(key,q,normalized)
            previous=hashlib.sha256(line).hexdigest();sequence+=1
            stats["new_actual_groups"]+=1;stats["new_H8_bindings"]+=len(group["bindings"])
    def save():
        done=sum(len(e["node"]["book"]) for e in entries.values())
        unknown=sum(len(e["node"]["unknown"]) for e in entries.values())
        complete=[int(k) for k,e in entries.items() if not e["node"]["unknown"]]
        assert done+unknown==111*len(tasks)
        candidate={"format":"MAIN24-FOUR-FINITE-CANDIDATES-V1","candidate_only":True,
                   "complete_source":False,"complete_candidate":unknown==0,
                   "base_x":sorted(g.BASE),"before_o6":sorted(g.BEFORE),
                   "target_indices":[t["index"] for t in tasks],"entries":entries}
        report={"format":"MAIN24-FOUR-MATERIALIZER-REPORT-V1","candidate_only":True,
                "complete_source":False,"selected_parents":len(tasks),"complete_roots":len(complete),
                "complete_indices":complete,"actual_H8_bindings":done,"unknown_H8_bindings":unknown,
                "distinct_actual_groups":len(groups),"installed_actual_groups":len(installed),
                "expected_H8_bindings":111*len(tasks),"maximum_root_remaining_bound":2,
                "statistics":dict(stats),"budget_stopped":stopped,"inputs":pins,
                "lease_sha256":lease_hash,"journal":b.meta(journal),
                "journal_original_complete_bytes":original_journal_bytes,
                "journal_replayed_bytes":replayed_bytes,"journal_replay_complete":replay_complete,
                "journal_installed_records":sequence,"seconds":time.monotonic()-started,
                "runtime_restored":r.runtime.state()==saved,
                "full_main24_complete":False,"independent_cold_subset_and_full_source_required":True}
        b.atomic(work/"candidate.json",candidate);b.atomic(work/"report.json",report)
        print(b.encoded({k:report[k] for k in ("format","selected_parents","complete_roots",
            "actual_H8_bindings","unknown_H8_bindings","installed_actual_groups",
            "budget_stopped","journal_replay_complete","seconds","complete_source")}).decode(),end="",flush=True)
    handlers={sig:signal.getsignal(sig) for sig in (signal.SIGTERM,signal.SIGINT)}
    def request(*_):
        raise b.RequestedStop()
    for sig in handlers:
        signal.signal(sig,request)
    try:
        try:
            with r.runtime.bounded_runtime(),b.deadline(a.seconds):
                families=b.import_carriers(spec,r,pins)
                with journal.open("rb") as stream:
                    for line in stream:
                        assert line.endswith(b"\n") and len(line)<=1<<20
                        record=b.read(line);assert b.encoded(record)==line
                        assert record["format"]=="MAIN24-FOUR-ACTUAL-CHILD-V1"
                        assert record["candidate_only"] is True and record["public_checked"] is True
                        assert record["lease_sha256"]==lease_hash and record["sequence"]==sequence
                        assert record["previous_sha256"]==previous
                        key,q,child=record["group_key"],record["reply"],record["child"]
                        group=groups[key]
                        assert record["x8"]==group["x8"] and record["before_o7"]==group["before_o7"]
                        assert record["bindings"]==group["bindings"]
                        normalized,depth=actual(key,q,child)
                        assert child==normalized and record["remaining"]==depth
                        install(key,q,normalized)
                        previous=hashlib.sha256(line).hexdigest();sequence+=1
                        replayed_bytes+=len(line);stats["fresh_resumed_groups"]+=1
                        if sequence%128==0:
                            b.collect(r)
                assert replayed_bytes==original_journal_bytes
                replay_complete=True
                for key,group in groups.items():
                    if key in installed:
                        continue
                    xx,o=g.cells(group["x8"]),g.cells(group["before_o7"])
                    q7,=o-g.BEFORE;hs=g.holes(xx,o)
                    assert not g.won(xx) and len(hs)<=1 and g.safe_replies(xx,o)
                    if hs:
                        h,=hs
                        if h in families and families[h].BASE<=xx:
                            family=families[h]
                            assert family.BEFORE==g.BEFORE|{h}
                            assert g.holes(xx,family.BEFORE)=={q7}
                            virtual_q,policy=family.reply(xx)
                            assert virtual_q==q7 and h in g.BOARD-xx-o
                            assert policy["x"]==sorted(xx) and policy["o"]==sorted(o|{h})
                            child=b.carrier_child(r,family,policy,xx,o|{h})
                            admit(key,h,child,{"kind":"completed_carrier_exact_O_exchange",
                                  "frame":"force"+str(h),"virtual_reply":q7,
                                  "source_remaining":policy["remaining"]})
                            stats["carrier_finite_groups" if policy["remaining"] else "carrier_pure_groups"]+=1
                    if key not in installed:
                        offers=[]
                        for erased in sorted(xx-g.BASE):
                            index=g.index_of(xx-{erased});token=states.get(index)
                            if not token:
                                continue
                            row=rows[token-1];sq,=set(row[0])-g.BEFORE
                            if sq not in xx:
                                offers.append((sq!=q7,index,token,erased,sq))
                        for _,index,token,erased,sq in sorted(offers):
                            pair=(index,token)
                            if pair in invalid_shadows:
                                continue
                            row=rows[token-1];cert=[row[1],list(row[2])]
                            if pair not in checked_shadows:
                                try:
                                    r.check_certificate(xx-{erased},row[0],cert)
                                except AssertionError:
                                    invalid_shadows.add(pair);stats["rejected_shadow_certificates"]+=1
                                    continue
                                checked_shadows.add(pair);stats["fresh_shadow_checks"]+=1
                            response,newcert=r.proof.response.defensive_response(xx,set(row[0]),erased,cert)
                            assert type(response) is int and response in g.BOARD-xx-set(row[0])
                            assert r.flat(newcert);stats["shadow_responses"]+=1
                            if sq==q7:
                                q8=response
                            elif response==q7:
                                q8=sq
                            else:
                                continue
                            assert g.BEFORE|{sq,response}==o|{q8}
                            admit(key,q8,newcert,{"kind":"deletion_shadow_exact_O_exchange",
                                  "shadow_index":index,"shadow_token":token,"erased_X":erased,
                                  "shadow_O7":sq,"response_O8":response})
                            stats["shadow_groups"]+=1
                            break
                    if stats["new_actual_groups"] and stats["new_actual_groups"]%128==0:
                        b.collect(r)
                    if time.monotonic()-last_saved>=60:
                        with b.protected():
                            save()
                        last_saved=time.monotonic()
                b.collect(r)
        except (b.BudgetStop,b.RequestedStop):
            stopped=True
        finally:
            assert r.runtime.state()==saved
            for family in families.values():
                family.pin_check()
            b.loaded_bound(pins);b.recheck(pins)
            with b.protected():
                save()
    finally:
        for sig,handler in handlers.items():
            signal.signal(sig,handler)
        fcntl.flock(lock,fcntl.LOCK_UN);lock.close()

if __name__=="__main__":
    main()
