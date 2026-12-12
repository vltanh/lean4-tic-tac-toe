"""Bounded pure finite-book proposals for exact uncovered main60 forks.

Every shadow and every new or resumed actual leaf is freshly checked. No game
query, saved-selector premise, ordinary OWIN shortcut or completed claim.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
from contextlib import contextmanager
import argparse
import fcntl
import gc
import hashlib
import os
from pathlib import Path
import signal
import time
import geometry as g
import reconstruct as b

class BudgetStop(Exception):
    pass

class RequestedStop(Exception):
    pass

@contextmanager
def protected():
    sigs={signal.SIGALRM,signal.SIGTERM,signal.SIGINT}
    old=signal.pthread_sigmask(signal.SIG_BLOCK,sigs)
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

def atomic(path,value):
    raw=b.encoded(value);temporary=path.with_name(path.name+".next")
    with temporary.open("wb") as f:
        assert f.write(raw)==len(raw);f.flush();os.fsync(f.fileno())
    os.replace(temporary,path)

def prepared(spec,out):
    manifest=b.read((out/"preparation_manifest.json").read_bytes())
    assert manifest["format"]=="MAIN60-FORK-PREPARATION-V1"
    assert manifest["candidate_only"] is True and manifest["complete_source"] is False
    assert manifest["inputs"]==b.inputs(spec)
    assert set(manifest["files"])=={"geometry.json","targets.json","shadow_hints.json","reconstruction.json"}
    for n,pin in manifest["files"].items():
        assert b.meta(out/n)==pin
    tasks=b.read((out/"targets.json").read_bytes())
    assert tasks["format"]=="MAIN60-FORK-TARGETS-V1"
    assert tasks["candidate_only"] is True and tasks["complete_source"] is False
    assert tasks["base_x"]==sorted(g.BASE) and tasks["before_o6"]==sorted(g.BEFORE)
    known={t["index"]:t for t in g.fork_tasks()}
    assert len(tasks["targets"])==10
    assert all(t==known[t["index"]] for t in tasks["targets"])
    assert len({t["index"] for t in tasks["targets"]})==10
    hints=b.read((out/"shadow_hints.json").read_bytes())
    assert hints["format"]=="MAIN60-FORK-SHADOW-HINTS-V1"
    assert hints["candidate_only"] is True and hints["complete_source"] is False
    assert hints["base_x"]==sorted(g.BASE) and hints["before_o6"]==sorted(g.BEFORE)
    pins=b.inputs(spec)
    pins.update({str((out/n).relative_to(b.ROOT)):pin for n,pin in manifest["files"].items()})
    pins[str((out/"preparation_manifest.json").relative_to(b.ROOT))]=b.meta(out/"preparation_manifest.json")
    b.recheck(pins)
    return tasks["targets"],hints,pins

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--authority-sha256",required=True)
    p.add_argument("--output",type=Path,required=True)
    p.add_argument("--seconds",type=float,default=600)
    a=p.parse_args();assert 0<a.seconds<=900
    spec=b.authenticate(a.authority_sha256);out=a.output.resolve()
    assert out.is_relative_to(b.HERE/"runs") and out!=b.HERE/"runs"
    work=out/"materialized";work.mkdir(exist_ok=True)
    lock=(work/"writer.lock").open("a")
    fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    tasks,hints,pins=prepared(spec,out)
    r,_,_=b.import_runtime(spec)
    rows=[r.normalize(row) for row in hints["supports"]]
    assert len({b.encoded(row) for row in rows})==len(rows)
    states={}
    for key,token in hints["states"].items():
        assert str(int(key))==key and type(token) is int and 1<=token<=len(rows)
        index=int(key);x=g.decode(index);row=rows[token-1]
        assert not x&frozenset(row[0])
        states[index]=token
    lease={"format":"MAIN60-FORK-MATERIALIZER-LEASE-V1","candidate_only":True,"complete_source":False,
           "inputs":pins,"selected_reply":"unique common tail cell","native_game_queries":0}
    lease_path=work/"inputs.json"
    if lease_path.exists():
        assert b.read(lease_path.read_bytes())==lease
    else:
        b.exact(lease_path,b.encoded(lease))
    lease_hash=hashlib.sha256(b.encoded(lease)).hexdigest()
    journal=work/"positive.jsonl"
    if not journal.exists():
        b.exact(journal,b"")
    raw=journal.read_bytes();end=raw.rfind(b"\n")+1
    if end!=len(raw):
        # Only an incomplete final append is discarded under the exclusive lease.
        with protected(),journal.open("r+b") as f:
            f.truncate(end);f.flush();os.fsync(f.fileno())
        raw=raw[:end]
    old_records=[]
    for line in raw.splitlines(keepends=True):
        record=b.read(line)
        assert b.encoded(record)==line,"Noncanonical original journal record"
        old_records.append(record)
    entries={}
    targets={t["index"]:t for t in tasks}
    for t in tasks:
        x=g.cells(t["x7"]);o=g.BEFORE|{t["reply"]}
        assert t["reply"] in g.safe_replies(x,g.BEFORE)
        entries[str(t["index"])]={"reply":t["reply"],"node":{
            "x":sorted(x),"o":sorted(o),"book":{},"unknown":sorted(g.BOARD-x-o)}}
    stats={"fresh_shadow_checks":0,"fresh_actual_checks":0,"fresh_resumed_checks":0,
           "rejected_shadow_certificates":0,"shadow_responses":0,"new_leaves":0,
           "native_game_queries":0}
    checked_shadows=set();invalid_shadows=set();previous="0"*64;sequence=0
    saved=r.runtime.state();started=time.monotonic();stopped=False
    def actual(index,xp,q,cert):
        assert type(index) is int and index in targets
        assert type(xp) is int and type(q) is int and r.flat(cert)
        entry=entries[str(index)];x=g.cells(entry["node"]["x"]);o=g.cells(entry["node"]["o"])
        assert xp in g.BOARD-x-o and q in g.BOARD-x-o-{xp}
        xx=x|{xp};assert not g.won(xx)
        hs=g.holes(xx,o);assert len(hs)<=1 and (not hs or hs=={q})
        r.v.check_cert(set(xx),set(o|{q}),cert)
        return sorted(xx),sorted(o)
    def install(index,xp,q,cert):
        node=entries[str(index)]["node"]
        assert str(xp) not in node["book"]
        node["book"][str(xp)]=[q,[cert[0],list(cert[1])]]
        node["unknown"].remove(xp)
    def admit(index,xp,q,cert,origin):
        nonlocal previous,sequence
        xx,o=actual(index,xp,q,cert)
        stats["fresh_actual_checks"]+=1
        record={"format":"MAIN60-FORK-ACTUAL-LEAF-V1","candidate_only":True,"public_checked":True,
                "lease_sha256":lease_hash,"sequence":sequence,"previous_sha256":previous,
                "index":index,"xp":xp,"x8":xx,"before_o7":o,"reply":q,
                "certificate":[cert[0],list(cert[1])],"origin":origin}
        line=b.encoded(record)
        with protected():
            with journal.open("ab",buffering=0) as f:
                assert f.write(line)==len(line);os.fsync(f.fileno())
            install(index,xp,q,cert)
            previous=hashlib.sha256(line).hexdigest();sequence+=1
            stats["new_leaves"]+=1
    def save():
        total=sum(len(e["node"]["book"]) for e in entries.values())
        unknown=sum(len(e["node"]["unknown"]) for e in entries.values())
        complete=sum(not e["node"]["unknown"] for e in entries.values())
        candidate={"format":"MAIN60-FORK-FINITE-CANDIDATES-V1","candidate_only":True,
                   "complete_source":False,"complete_candidate":unknown==0,
                   "base_x":sorted(g.BASE),"before_o6":sorted(g.BEFORE),
                   "target_indices":sorted(targets),"direct":{},"entries":entries}
        report={"format":"MAIN60-FORK-MATERIALIZER-REPORT-V1","candidate_only":True,
                "complete_source":False,"target_roots":len(targets),"complete_roots":complete,
                "actual_H8_leaves":total,"unknown_H8_bindings":unknown,
                "expected_H8_bindings":111*len(targets),"all_roots_complete_candidate":unknown==0,
                "reply_remaining_if_complete":1,"statistics":dict(stats),"budget_stopped":stopped,
                "runtime_restored":r.runtime.state()==saved,"inputs":pins,
                "lease_sha256":lease_hash,"journal":b.meta(journal),
                "journal_replayed_records":len(old_records),"journal_installed_records":sequence,
                "seconds":time.monotonic()-started,"whole_main60_source_complete":False,
                "independent_cold_subset_and_full_source_gates_required":True}
        assert total+unknown==111*len(targets)
        atomic(work/"candidate.json",candidate);atomic(work/"report.json",report)
        print(b.encoded(report).decode(),end="",flush=True)
    handlers={sig:signal.getsignal(sig) for sig in (signal.SIGTERM,signal.SIGINT)}
    def request(*_):
        raise RequestedStop()
    for sig in handlers:
        signal.signal(sig,request)
    try:
        try:
            with r.runtime.bounded_runtime(),deadline(a.seconds):
                for record in old_records:
                    assert record["format"]=="MAIN60-FORK-ACTUAL-LEAF-V1"
                    assert record["candidate_only"] is True and record["public_checked"] is True
                    assert record["lease_sha256"]==lease_hash and record["sequence"]==sequence
                    assert record["previous_sha256"]==previous
                    i,xp,q,cert=record["index"],record["xp"],record["reply"],record["certificate"]
                    xx,o=actual(i,xp,q,cert)
                    assert record["x8"]==xx and record["before_o7"]==o
                    install(i,xp,q,cert);stats["fresh_resumed_checks"]+=1
                    previous=hashlib.sha256(b.encoded(record)).hexdigest();sequence+=1
                for t in tasks:
                    index=t["index"];entry=entries[str(index)]
                    x=g.cells(t["x7"]);q7=t["reply"];o=g.BEFORE|{q7}
                    for xp in sorted(g.BOARD-x-o):
                        if str(xp) in entry["node"]["book"]:
                            continue
                        xx=x|{xp};offers=[]
                        for erased in sorted(xx-g.BASE):
                            shadow=xx-{erased};i=g.index_of(shadow);token=states.get(i)
                            if not token:
                                continue
                            row=rows[token-1];sq,=set(row[0])-g.BEFORE
                            if sq in xx:
                                continue
                            offers.append((sq!=q7,i,token,erased,sq))
                        for _,i,token,erased,sq in sorted(offers):
                            row=rows[token-1];key=(i,token)
                            if key in invalid_shadows:
                                continue
                            shadow=xx-{erased};cert=[row[1],list(row[2])]
                            if key not in checked_shadows:
                                try:
                                    r.check_certificate(shadow,row[0],cert)
                                except AssertionError:
                                    invalid_shadows.add(key);stats["rejected_shadow_certificates"]+=1
                                    continue
                                checked_shadows.add(key);stats["fresh_shadow_checks"]+=1
                            response,newcert=r.proof.response.defensive_response(
                                xx,set(row[0]),erased,cert)
                            stats["shadow_responses"]+=1
                            assert type(response) is int and response in g.BOARD-xx-set(row[0])
                            assert r.flat(newcert)
                            if q7==sq:
                                q8=response
                            elif q7==response:
                                q8=sq
                            else:
                                continue
                            assert g.BEFORE|{sq,response}==o|{q8}
                            admit(index,xp,q8,newcert,{"kind":"deletion_shadow_O_exchange",
                                  "shadow_index":i,"shadow_token":token,"erased_X":erased,
                                  "shadow_O7":sq,"response_O8":response})
                            break
                        if stats["new_leaves"] and stats["new_leaves"]%64==0:
                            gc.collect();r.runtime.collect_and_check()
                    with protected():
                        save()
        except (BudgetStop,RequestedStop):
            stopped=True
        finally:
            assert r.runtime.state()==saved
            b.recheck(pins)
            with protected():
                save()
    finally:
        for sig,handler in handlers.items():
            signal.signal(sig,handler)
        fcntl.flock(lock,fcntl.LOCK_UN);lock.close()

if __name__=="__main__":
    main()
