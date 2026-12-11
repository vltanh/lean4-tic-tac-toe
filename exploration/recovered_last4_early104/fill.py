"""Bounded original-only discovery for early104 H7 frames or forced H8 books.

All saved tables remain candidates. New originals get public actual checks
before fsync and native commit. No old coverage vector is loaded into native.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
from collections import Counter
from contextlib import contextmanager
import fcntl,hashlib,json,os,random,resource,signal,time
from pathlib import Path
import domains as d
from common import engine,proof,engine_paths,proof_paths
import marking as m

class Budget(Exception):pass
def timeout(*_):raise Budget("wall budget")
def rss():
    return next(int(s.split()[1])for s in Path("/proc/self/status").read_text().splitlines()
                if s.startswith("VmRSS:"))
@contextmanager
def protected():
    old=signal.pthread_sigmask(signal.SIG_BLOCK,{signal.SIGALRM})
    try:yield
    finally:signal.pthread_sigmask(signal.SIG_SETMASK,old)
def journal(path,repair=False):
    raw=path.read_bytes()if path.exists()else b""
    if raw and not raw.endswith(b"\n"):
        assert repair
        raw=raw[:raw.rfind(b"\n")+1]
        path.write_bytes(raw)
    rows=[];offset=0
    for line in raw.splitlines(keepends=True):
        offset+=len(line);rows.append((json.loads(line,object_pairs_hook=engine.v.unique_object),offset))
    return rows,raw
def append(path,row):
    raw=d.encoded(row)
    with path.open("ab",buffering=0)as stream:stream.write(raw);os.fsync(stream.fileno())
    return len(raw)
def trusted_prefix(folder,pins,raw):
    if not (folder/"latest.json").exists():return 0
    pointer=d.read(folder/"latest.json");snap=(folder/pointer["snapshot"]).resolve()
    snap.relative_to(folder.resolve())
    assert d.meta(snap/"manifest.json")==pointer["manifest"]
    manifest=d.read(snap/"manifest.json")
    assert manifest["candidate_only"]is True and manifest["complete_source"]is False
    assert manifest["inputs"]==pins
    for name,pin in manifest["files"].items():assert d.meta(snap/name)==pin
    prefix=manifest["approved_journal_prefix"];n=prefix["bytes"]
    assert type(n)is int and 0<=n<=len(raw) and (not n or raw[n-1]==10)
    assert hashlib.sha256(raw[:n]).hexdigest()==prefix["sha256"]
    return n
def make_job(ghost,reserve):
    f=d.frame(ghost)
    if reserve is None:
        return f["base"],f["before"],f["roots"],set(f["mandatory_book"])
    x,o,children=d.reserve(ghost,reserve)
    return x,o,tuple(x|{p}for p in children),set()

def main(a):
    assert 0<a.seconds<=180 and 0<a.query_seconds<=8 and 0<=a.growth<=32
    assert 1<=a.options<=2048 and 0<=a.queries<=5000 and 1<=a.nodes<=2000000
    folder=d.HERE/f"ghost{a.ghost}"/("main"if a.reserve is None else f"reserve{a.reserve}")
    folder.mkdir(parents=True,exist_ok=True)
    with (folder/"writer.lock").open("a+b")as lease:
        fcntl.flock(lease,fcntl.LOCK_EX|fcntl.LOCK_NB)
        snap=folder/"snapshots"/a.snapshot;assert not snap.exists()
        base,before,roots,skip=make_job(a.ghost,a.reserve)
        paths=[Path(__file__).resolve(),d.HERE/"domains.py",d.HERE/"common.py",
               d.HERE/"marking.py",a.masks.resolve()]+engine_paths()+proof_paths()
        pins={str(p.relative_to(d.ROOT)):d.meta(p)for p in sorted(set(paths))}
        pins.update(m.inputs())
        # Compile once before running two disjoint jobs in parallel.
        engine.build();m.build()
        settings={"ghost":a.ghost,"reserve":a.reserve,"inputs":pins}
        if (folder/"inputs.json").exists():assert d.read(folder/"inputs.json")==settings
        else:d.atomic(folder/"inputs.json",settings,immutable=True)
        previous,raw=journal(folder/"positive.jsonl",repair=True)
        trusted=trusted_prefix(folder,pins,raw);approved=trusted
        old_attempts,_=journal(folder/"attempts.jsonl",repair=True)
        tried=Counter(row["index"]for row,_ in old_attempts)
        source_masks=d.read(a.masks)
        masks=set(source_masks["masks"]if isinstance(source_masks,dict)else source_masks)
        masks|={0,(1<<25)-1}
        stats=Counter();retained=[];seen=set();finder=None
        started=time.monotonic();end=started+a.seconds;reason="visited planned roots"
        old_handler=signal.signal(signal.SIGALRM,timeout)
        signal.setitimer(signal.ITIMER_REAL,a.seconds)
        with engine.limits(),proof.source_runtime(),m.Coverage(base,before,roots)as cover:
            try:
                def alive():
                    if time.monotonic()>=end:raise Budget("wall budget")
                    if rss()>240*1024:raise Budget("RSS soft ceiling")
                for record,offset in previous:
                    alive()
                    assert record["ghost"]==a.ghost and record["reserve"]==a.reserve
                    assert record["public_checked"]is True and record["candidate_only"]is True
                    i=record["index"];assert type(i)is int and 0<=i<len(roots)
                    assert record["x"]==sorted(roots[i])
                    row=record["row"];key=d.encoded(row)
                    assert hashlib.sha256(key).hexdigest()==record["row_sha256"]
                    ticket=cover.probe(row)
                    if ticket["gain"]:
                        if offset>trusted:cover.check(ticket,i);stats["prior_replayed"]+=1
                        else:stats["prior_originals_only"]+=1
                        cover.commit(ticket,restored_original=offset<=trusted)
                        retained.append(ticket["row"]);seen.add(key)
                    else:
                        cover.discard(ticket)
                        if offset>trusted:engine.check_certificate(roots[i],row[0],row[1:])
                    approved=offset
                assert approved==len(raw)
                initial=cover.copy()[1]
                pool=masks|{v for row in retained for v in row[2]}
                finder=engine.Finder(pool,seed=a.seed,local_calls=a.local_calls,options=a.options)
                bounds={q:[d.capacity(before|{q},axis)for axis in range(3)]
                        for q in d.BOARD-base-before}
                preferred=([24,100,124,91,43,31,61]if a.ghost==63 else
                           [124,24,31,61,64,91,120,43,100])
                rank={q:i for i,q in enumerate(preferred)}
                pending=[i for i in range(cover.n)if not cover.get(i)and i not in skip]
                random.Random(a.seed).shuffle(pending)
                pending.sort(key=lambda i:(tried[i],not cover.flags[i]))
                for index in pending:
                    alive()
                    if cover.get(index):continue
                    x=roots[index];holes=d.status(x,before)["holes"]
                    choices=holes or sorted(d.BOARD-x-before,key=lambda q:
                        (rank.get(q,len(rank)),min(bounds[q]),q))
                    choices=[q for q in choices if min(bounds[q])<=125-2*len(x)]
                    if not choices:
                        stats["flat_capacity_excluded"]+=1
                        continue
                    offset=(tried[index]*a.replies)%len(choices)
                    choices=choices[offset:]+choices[:offset]
                    solved=False
                    for q in choices[:a.replies]:
                        alive()
                        if stats["native_queries"]>=a.queries:raise Budget("query budget")
                        axes=sorted(range(3),key=lambda axis:(bounds[q][axis],axis))
                        cert=finder.fixed(x,before|{q},seconds=min(a.query_seconds,max(.001,end-time.monotonic())),
                                          growth=a.growth,nodes=a.nodes,axes=tuple(axes),check=False)
                        stats["native_queries"]+=1
                        if cert is None:continue
                        row=[sorted(before|{q}),cert[0],list(cert[1])]
                        ticket=cover.probe(row)
                        assert ticket["gain"]>0
                        cover.check(ticket,index)
                        record={"ghost":a.ghost,"reserve":a.reserve,"index":index,
                                "x":sorted(x),"row":ticket["row"],
                                "row_sha256":ticket["row_sha256"],
                                "public_checked":True,"candidate_only":True,
                                "origin":{"kind":"native_then_public_actual","seed":a.seed,
                                          "statistics":finder.statistics}}
                        with protected():
                            approved+=append(folder/"positive.jsonl",record)
                            cover.commit(ticket)
                            retained.append(ticket["row"]);seen.add(d.encoded(ticket["row"]))
                            assert cover.get(index)
                        stats["new_originals"]+=1;solved=True
                        if a.log_positives:print("EARLY104_ORIGINAL "+json.dumps(record,sort_keys=True),flush=True)
                        break
                    with protected():
                        append(folder/"attempts.jsonl",{"index":index,"status":"POSITIVE"if solved else"UNKNOWN",
                                                      "candidate_only":True,"seed":a.seed})
                    stats["UNKNOWN"]+=not solved
                    if stats["native_queries"]%10==0:
                        print(json.dumps({"ghost":a.ghost,"reserve":a.reserve,"covered":cover.copy()[1],
                                          "queries":stats["native_queries"]}),flush=True)
            except Budget as exc:reason=str(exc)
            finally:
                signal.setitimer(signal.ITIMER_REAL,0)
                signal.signal(signal.SIGALRM,old_handler)
                if finder is not None:finder.close()
                values,count=cover.copy()
                for name,pin in pins.items():assert d.meta(d.ROOT/name)==pin
                _,raw=journal(folder/"positive.jsonl")
                assert approved==len(raw)
                snap.mkdir(parents=True)
                table={"format":"EARLY104-ORIGINAL-CANDIDATE-TABLE-V1","candidate_only":True,
                       "complete_source":False,"ghost":a.ghost,"reserve":a.reserve,
                       "base_x":sorted(base),"before_o":sorted(before),
                       "required":len(roots),"supports":retained}
                d.atomic(snap/"table.json",table,immutable=True)
                d.atomic(snap/"coverage.json",values,immutable=True)
                progress={"candidate_only":True,"complete_source":False,"covered":count,
                          "required":len(roots),"initial":locals().get("initial",0),"stats":dict(stats),
                          "remaining":[i for i,t in enumerate(values)if not t],
                          "mandatory_book_indices":sorted(skip),"stop":reason,
                          "seconds":time.monotonic()-started,
                          "peak_rss_kib":resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
                d.atomic(snap/"progress.json",progress,immutable=True)
                manifest={"candidate_only":True,"complete_source":False,"inputs":pins,
                          "files":{n:d.meta(snap/n)for n in("table.json","coverage.json","progress.json")},
                          "approved_journal_prefix":{"bytes":approved,
                                                     "sha256":hashlib.sha256(raw).hexdigest()}}
                d.atomic(snap/"manifest.json",manifest,immutable=True)
                d.atomic(folder/"latest.json",{"snapshot":str(snap.relative_to(folder)),
                                               "manifest":d.meta(snap/"manifest.json"),
                                               "candidate_covered":count,"required":len(roots)})
                print(json.dumps(progress),flush=True)

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--ghost",type=int,choices=d.GHOSTS,required=True)
    p.add_argument("--reserve",type=int)
    p.add_argument("--masks",type=Path,required=True)
    p.add_argument("--snapshot",required=True)
    p.add_argument("--seconds",type=float,default=170)
    p.add_argument("--query-seconds",type=float,default=1.5)
    p.add_argument("--queries",type=int,default=200)
    p.add_argument("--replies",type=int,default=2)
    p.add_argument("--growth",type=int,default=8)
    p.add_argument("--nodes",type=int,default=500000)
    p.add_argument("--options",type=int,default=512)
    p.add_argument("--local-calls",type=int,default=200000)
    p.add_argument("--seed",type=int,default=1046301)
    p.add_argument("--log-positives",action="store_true")
    main(p.parse_args())
