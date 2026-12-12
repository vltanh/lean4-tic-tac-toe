#!/usr/bin/env python3
"""Bounded actual-board repair for a freshly reconstructed quiet midpoint tail."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
from collections import Counter
from contextlib import contextmanager
import fcntl
import hashlib
import os
from pathlib import Path
import signal
import sys
import time
import boundary as b
import geometry as g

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
    assert 0<seconds<=1800
    old=signal.getsignal(signal.SIGALRM)
    assert signal.getitimer(signal.ITIMER_REAL)==(0.0,0.0)
    def stop(*_):
        raise BudgetStop()
    signal.signal(signal.SIGALRM,stop)
    signal.setitimer(signal.ITIMER_REAL,seconds)
    try:
        yield
    finally:
        signal.setitimer(signal.ITIMER_REAL,0)
        signal.signal(signal.SIGALRM,old)

def append(path,value):
    raw=b.encoded(value)
    with protected():
        with Path(path).open("ab",buffering=0) as stream:
            assert stream.write(raw)==len(raw)
            os.fsync(stream.fileno())

def complete_lines(path):
    """Keep every torn byte as a separate immutable recovery artifact."""
    path=Path(path)
    if not path.exists():
        return []
    raw=path.read_bytes()
    assert len(raw)<=64<<20
    stop=raw.rfind(b"\n")+1
    if stop<len(raw):
        name="torn_"+path.name+"_"+hashlib.sha256(raw).hexdigest()+".bin"
        with protected():
            b.exact_write(path.with_name(name),raw)
            temporary=path.with_name(path.name+".prefix")
            with temporary.open("wb") as stream:
                assert stream.write(raw[:stop])==stop
                stream.flush()
                os.fsync(stream.fileno())
            os.replace(temporary,path)
    return raw[:stop].splitlines()

def run(args):
    output=Path(args.output).resolve()
    assert output.is_relative_to(b.HERE/"runs") and output!=b.HERE/"runs"
    output.mkdir(parents=True,exist_ok=True)
    lock=(output/"writer.lock").open("a+b")
    fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    prepared=b.read(b.HERE/"prepared.json")
    assert prepared["format"]=="SHARED33-MIDPOINT-QUIET-PREPARED-V1"
    assert prepared["candidate_only"] is True and prepared["complete_source"] is False
    b.check_pins(prepared["inputs"],loaded=False)
    tasks_value=b.read(b.HERE/"tasks.json")
    tasks=g.validate_tasks(tasks_value)
    assert prepared["quiet_targets"]==len(tasks)
    rows=b.read(b.HERE/"originals.json")["supports"]
    assert len(rows)==12353
    inputs=dict(prepared["inputs"])
    inputs.update(b.pins((Path(__file__),b.HERE/"prepared.json")))
    inputs=dict(sorted(inputs.items()))
    b.check_pins(inputs)
    lease={"format":"SHARED33-MIDPOINT-QUIET-LEASE-V1","candidate_only":True,
           "complete_source":False,"inputs":inputs,"target_indices":sorted(tasks),
           "original_only_reconstruction":True,"old_validity_or_selectors_adopted":False}
    lease_raw=b.encoded(lease)
    lease_sha=hashlib.sha256(lease_raw).hexdigest()
    b.exact_write(output/"inputs.json",lease_raw)

    # No candidate code is imported before exact source/public authentication.
    sys.path.insert(0,str(b.HERE/"candidate"))
    import marking as m
    from engine import engine
    assert m.d.BASE==g.BASE and m.d.BEFORE==g.BEFORE and m.d.TOTAL==g.TOTAL
    runtime,v,response=b.public()
    b.check_pins(inputs)
    before=runtime.state()
    started=time.monotonic()
    direct={}
    offers={i:{} for i in tasks}
    records=[]
    attempted=set()
    journal=output/"positive.jsonl"
    attempt_path=output/"attempts.jsonl"
    chain=lease_sha
    frequency=Counter(next(iter(frozenset(row[0])-g.BEFORE)) for row in rows)
    stats={"fresh_direct_checks":0,"fresh_shadow_checks":0,"fresh_response_checks":0,
           "fresh_actual_H8_checks":0,"replayed_records":0,"new_records":0,
           "rejected_shadow_proposals":0,"rejected_native_proposals":0,
           "native_queries":0,"native_positive_queries":0,"native_unknown_queries":0,
           "retained_candidate_rows":0,"fresh_candidate_coverage":None,
           "journal_replay_finished":False,"shadow_scan_finished":False}
    status,failure="running",None

    def actual_check(x,o,cert):
        b.flat(cert)
        assert len(x)==len(o) and not x&o and not g.won(x)
        v.check_cert(set(x),set(o),cert)

    def validate_record(record,*,fresh):
        assert record["format"]=="SHARED33-MIDPOINT-QUIET-POSITIVE-V1"
        assert record["input_lease_sha256"]==lease_sha
        assert record["candidate_only"] is True and record["fresh_public_checked"] is True
        index=record["index"]
        assert type(index) is int and index in tasks
        x7=tasks[index]
        cert=record["certificate"]
        b.flat(cert)
        if record["kind"]=="direct_H7":
            q=record["reply"]
            assert type(q) is int and q in g.BOARD-x7-g.BEFORE
            x,o=x7,g.BEFORE|{q}
            assert record["x"]==sorted(x) and record["o"]==sorted(o)
            if fresh:
                actual_check(x,o,cert)
                stats["fresh_direct_checks"]+=1
        else:
            assert record["kind"]=="flat_H8_offer"
            xp=record["xp"]
            assert type(xp) is int and xp in g.BOARD-x7-g.BEFORE
            x=x7|{xp}
            replies=record["replies"]
            assert isinstance(replies,list) and len(replies)==2
            assert all(type(q) is int for q in replies)
            assert replies==sorted(set(replies))
            assert set(replies)<=g.BOARD-x-g.BEFORE
            o=g.BEFORE|set(replies)
            assert record["x"]==sorted(x) and record["o"]==sorted(o)
            # A checked equal-turn pure certificate supports either legal O order.
            for first,second in (replies,replies[::-1]):
                hs=g.holes(x,g.BEFORE|{first})
                assert not hs or hs=={second}
            if fresh:
                actual_check(x,o,cert)
                stats["fresh_actual_H8_checks"]+=1
        return index

    def install(record):
        nonlocal chain
        assert record["sequence"]==len(records)
        assert record["previous_sha256"]==chain
        index=record["index"]
        cert=record["certificate"]
        if record["kind"]=="direct_H7":
            value=[record["reply"],cert]
            assert index not in direct or direct[index]==value
            direct[index]=value
        else:
            a,c=record["replies"]
            xp=record["xp"]
            offers[index].setdefault(a,{}).setdefault(xp,[c,cert])
            offers[index].setdefault(c,{}).setdefault(xp,[a,cert])
        records.append(record)
        chain=hashlib.sha256(b.encoded(record)).hexdigest()

    def admit(record):
        # The actual public check precedes durable append and in-memory installation.
        record={"format":"SHARED33-MIDPOINT-QUIET-POSITIVE-V1",
                "input_lease_sha256":lease_sha,"candidate_only":True,
                "fresh_public_checked":True,**record}
        validate_record(record,fresh=True)
        record.update(sequence=len(records),previous_sha256=chain)
        with protected():
            append(journal,record)
            install(record)
            stats["new_records"]+=1

    def rank_replies(x,before):
        hs=g.holes(x,before)
        if len(hs)>1:
            return []
        legal=g.BOARD-x-before
        if hs:
            return sorted(hs&legal)
        return sorted(legal,key=lambda q:(-frequency[q],q))

    def choices(index):
        x=tasks[index]
        legal=g.BOARD-x-g.BEFORE
        return sorted(legal,key=lambda q:(-len(offers[index].get(q,{})),-frequency[q],q))

    def complete(index):
        return index in direct or any(len(book)==111 for book in offers[index].values())

    def save():
        entries={}
        unknown=[]
        directs={str(i):direct[i] for i in sorted(direct)}
        finite_complete=[]
        selected_leaves=0
        for index,x in tasks.items():
            if index in direct:
                continue
            q=choices(index)[0]
            o=g.BEFORE|{q}
            legal=g.BOARD-x-o
            book=offers[index].get(q,{})
            assert len(legal)==111 and set(book)<=legal
            missing=sorted(legal-set(book))
            node={"x":sorted(x),"o":sorted(o),
                  "book":{str(p):book[p] for p in sorted(book)},"unknown":missing}
            entries[str(index)]={"reply":q,"node":node}
            selected_leaves+=len(book)
            if not missing:
                finite_complete.append(index)
            for xp in missing:
                unknown.append({"index":index,"reply":q,"xp":xp,
                                "x8":sorted(x|{xp}),"before_o7":sorted(o)})
        completed=len(direct)+len(finite_complete)
        candidate={"format":"SHARED33-MIDPOINT-QUIET-CANDIDATES-V1",
                   "candidate_only":True,"complete_source":False,
                   "complete_candidate":completed==len(tasks),
                   "base_x":sorted(g.BASE),"before_o6":sorted(g.BEFORE),
                   "tasks_sha256":b.meta(b.HERE/"tasks.json")["sha256"],
                   "target_indices":sorted(tasks),"direct":directs,"entries":entries}
        report={"format":"SHARED33-MIDPOINT-QUIET-REPORT-V1",
                "candidate_only":True,"complete_source":False,"status":status,"failure":failure,
                "target_roots":len(tasks),"complete_candidate_roots":completed,
                "direct_H7_roots":len(direct),"complete_finite_H7_roots":len(finite_complete),
                "finite_root_indices":finite_complete,"selected_flat_H8_leaves":selected_leaves,
                "unknown_H8_bindings":len(unknown),"input_lease_sha256":lease_sha,
                "actual_positive_records":len(records),"positive_chain_sha256":chain,
                "every_saved_actual_certificate_checked_in_this_process":True,
                "statistics":dict(stats),"profile":{"seed":args.seed,"growth":args.growth,
                  "axes":list(args.axes),"options":args.options,"local_calls":args.local_calls,
                  "nodes":args.nodes,"query_seconds":args.query_seconds},
                "elapsed_seconds":round(time.monotonic()-started,6)}
        with protected():
            b.atomic(output/"candidate.json",candidate)
            b.atomic(output/"missing.json",unknown)
            b.atomic(output/"offers.json",{str(i):{str(q):{str(xp):value for xp,value in sorted(book.items())}
                         for q,book in sorted(offers[i].items())} for i in sorted(tasks)})
            b.atomic(output/"direct_rows.json",[[sorted(g.BEFORE|{value[0]}),*value[1]]
                                               for _,value in sorted(direct.items())])
            b.atomic(output/"report.json",report)
        return report

    def query(finder,index,x,o,kind,reply,xp=None):
        if stats["native_queries"]>=args.queries:
            return None
        key_value={"index":index,"kind":kind,"reply":reply,"xp":xp,"x":sorted(x),"o":sorted(o),
                   "seed":args.seed,"growth":args.growth,"axes":list(args.axes),"options":args.options,
                   "local_calls":args.local_calls,"nodes":args.nodes,"seconds":args.query_seconds}
        key=hashlib.sha256(b.encoded(key_value)).hexdigest()
        if key in attempted:
            return None
        stats["native_queries"]+=1
        cert=finder.fixed(x,o,seconds=args.query_seconds,growth=args.growth,nodes=args.nodes,
                          axes=args.axes,check=False)
        result="UNKNOWN"
        if cert is not None:
            # Catch candidate rejection only; never swallow a persistence/install error.
            try:
                actual_check(x,o,cert)
            except AssertionError:
                stats["rejected_native_proposals"]+=1
                result="actual_rejected"
            else:
                if kind=="direct_H7":
                    admit({"kind":kind,"index":index,"reply":reply,"certificate":cert,
                           "x":sorted(x),"o":sorted(o),"origin":{"kind":"actual_native","query":key_value}})
                else:
                    replies=sorted(o-g.BEFORE)
                    assert len(replies)==2
                    admit({"kind":"flat_H8_offer","index":index,"xp":xp,"replies":replies,
                           "certificate":cert,"x":sorted(x),"o":sorted(o),
                           "origin":{"kind":"actual_native","query":key_value}})
                stats["native_positive_queries"]+=1
                result="actual_checked_positive"
        else:
            stats["native_unknown_queries"]+=1
        with protected():
            append(attempt_path,{"input_lease_sha256":lease_sha,"key":key,"query":key_value,
                                 "result":result,"candidate_only":True})
            attempted.add(key)
        return cert if result=="actual_checked_positive" else None

    old_signals={s:signal.getsignal(s) for s in (signal.SIGTERM,signal.SIGINT)}
    def requested(*_):
        raise RequestedStop()
    for sig in old_signals:
        signal.signal(sig,requested)
    try:
        with runtime.bounded_runtime():
            # Compilation is outside the search timer, and the outer driver bounds it too.
            with m.Coverage() as coverage:
                expected=g.full_flags()
                assert coverage.flags==expected
                engine.build()
                with deadline(args.seconds):
                    supports=coverage.reconstruct(rows,fresh=False)
                    stats["retained_candidate_rows"]=len(supports)
                    assert coverage.next_token==len(supports)+1
                    quiet_zeros=[]
                    covered=0
                    for index,flag in enumerate(expected):
                        token=coverage.get(index)
                        assert 0<=token<coverage.next_token
                        if token:
                            covered+=1
                        elif flag==0:
                            quiet_zeros.append(index)
                    assert quiet_zeros==sorted(tasks)
                    stats["fresh_candidate_coverage"]=covered
                    print(b.encoded({"phase":"fresh_reconstruction","coverage":covered,
                                     "quiet_targets":len(tasks)}).decode(),flush=True)
                    # No new append is allowed until the entire valid old prefix is replayed.
                    for line in complete_lines(journal):
                        record=b.parse(line)
                        validate_record(record,fresh=True)
                        install(record)
                        stats["replayed_records"]+=1
                    stats["journal_replay_finished"]=True
                    for line in complete_lines(attempt_path):
                        record=b.parse(line)
                        assert record["input_lease_sha256"]==lease_sha and record["candidate_only"] is True
                        assert record["key"]==hashlib.sha256(b.encoded(record["query"])).hexdigest()
                        assert record["result"] in ("UNKNOWN","actual_checked_positive","actual_rejected")
                        attempted.add(record["key"])
                    save()
                    masks={h for row in rows for h in row[2]}
                    for record in records:
                        masks.update(record["certificate"][1])
                    # Prefer inexpensive actual H7 certificates before a finite policy.
                    for index,x7 in tasks.items():
                        if complete(index) or stats["native_queries"]>=args.queries:
                            continue
                        with engine.Finder(masks,seed=args.seed+index,local_calls=args.local_calls,
                                           options=args.options) as finder:
                            for q in rank_replies(x7,g.BEFORE)[:args.direct_trials]:
                                if query(finder,index,x7,g.BEFORE|{q},"direct_H7",q) is not None:
                                    break
                        runtime.collect_and_check()
                        save()
                    # A checked final O pair offers either order; choose O7 only after scoring.
                    for index,x7 in tasks.items():
                        if complete(index):
                            continue
                        for xp in sorted(g.BOARD-x7-g.BEFORE):
                            x8=x7|{xp}
                            for erased in sorted(x7-g.BASE):
                                shadow=x8-{erased}
                                si=g.index_of(shadow)
                                token=coverage.get(si)
                                if not token:
                                    continue
                                row=supports[token-1]
                                source_o=g.cells(row[0])
                                q,=source_o-g.BEFORE
                                if q in x8:
                                    continue
                                try:
                                    actual_check(shadow,source_o,row[1:])
                                except AssertionError:
                                    stats["rejected_shadow_proposals"]+=1
                                    continue
                                stats["fresh_shadow_checks"]+=1
                                other,child=response.defensive_response(x8,source_o,erased,row[1:])
                                stats["fresh_response_checks"]+=1
                                b.flat(child)
                                assert type(other) is int and other in g.BOARD-x8-source_o
                                replies=sorted((q,other))
                                final_o=g.BEFORE|set(replies)
                                assert final_o==source_o|{other}
                                if all(xp in offers[index].get(r,{}) for r in replies):
                                    continue
                                admit({"kind":"flat_H8_offer","index":index,"xp":xp,"replies":replies,
                                       "certificate":child,"x":sorted(x8),"o":sorted(final_o),
                                       "origin":{"kind":"checked_deletion_exchange","shadow_index":si,
                                                 "erased":erased,"shadow_reply":q,"response":other,
                                                 "candidate_token":token}})
                        runtime.collect_and_check()
                        report=save()
                        print(b.encoded({"phase":"shadow_parent","index":index,
                            "complete":report["complete_candidate_roots"],
                            "unknown":report["unknown_H8_bindings"]}).decode(),flush=True)
                    stats["shadow_scan_finished"]=True
                    for record in records:
                        masks.update(record["certificate"][1])
                    # Finite parents remain exact all-X8 policies; native misses stay UNKNOWN.
                    for index,x7 in tasks.items():
                        if complete(index) or stats["native_queries"]>=args.queries:
                            continue
                        selected=choices(index)[:args.reply_choices]
                        with engine.Finder(masks,seed=args.seed+index+125,local_calls=args.local_calls,
                                           options=args.options) as finder:
                            for q7 in selected:
                                if complete(index):
                                    break
                                o7=g.BEFORE|{q7}
                                for xp in sorted(g.BOARD-x7-o7):
                                    if xp in offers[index].get(q7,{}):
                                        continue
                                    x8=x7|{xp}
                                    assert not g.won(x8)
                                    for q8 in rank_replies(x8,o7)[:args.leaf_trials]:
                                        if stats["native_queries"]>=args.queries:
                                            break
                                        if query(finder,index,x8,o7|{q8},"flat_H8",q8,xp=xp) is not None:
                                            break
                                    if stats["native_queries"]>=args.queries:
                                        break
                                if stats["native_queries"]>=args.queries:
                                    break
                        runtime.collect_and_check()
                        report=save()
                        print(b.encoded({"phase":"native_parent","index":index,
                            "complete":report["complete_candidate_roots"],
                            "unknown":report["unknown_H8_bindings"],
                            "queries":stats["native_queries"]}).decode(),flush=True)
                    status="bounded_pass_finished"
    except BudgetStop:
        status="budget_exhausted"
    except RequestedStop:
        status="termination_requested"
    except BaseException as error:
        status,failure="failed",{"type":type(error).__name__,"message":str(error)}
        raise
    finally:
        with protected():
            for sig,handler in old_signals.items():
                signal.signal(sig,handler)
            assert runtime.state()==before
            b.check_pins(inputs)
            report=save()
            print(b.encoded({"phase":"stopped",**report}).decode(),flush=True)
        fcntl.flock(lock,fcntl.LOCK_UN)
        lock.close()
    return report

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--output",required=True)
    parser.add_argument("--seconds",type=float,default=900)
    parser.add_argument("--queries",type=int,default=512)
    parser.add_argument("--query-seconds",type=float,default=0.5)
    parser.add_argument("--direct-trials",type=int,default=12)
    parser.add_argument("--leaf-trials",type=int,default=12)
    parser.add_argument("--reply-choices",type=int,default=3)
    parser.add_argument("--seed",type=int,default=33015)
    parser.add_argument("--growth",type=int,default=0)
    parser.add_argument("--axes",type=int,nargs="+",default=[0,2,1])
    parser.add_argument("--options",type=int,default=256)
    parser.add_argument("--local-calls",type=int,default=500000)
    parser.add_argument("--nodes",type=int,default=1000000)
    args=parser.parse_args()
    assert 0<args.seconds<=1800 and 0<=args.queries<=4096 and 0<args.query_seconds<=4
    assert 0<=args.direct_trials<=112 and 1<=args.leaf_trials<=110 and 1<=args.reply_choices<=8
    assert args.growth in (0,1,4,8,16,32) and args.options in (128,256,512)
    assert args.axes and len(set(args.axes))==len(args.axes) and all(a in range(3) for a in args.axes)
    assert 1<=args.local_calls<=1000000 and 1<=args.nodes<=4000000
    run(args)

if __name__=="__main__":
    main()
