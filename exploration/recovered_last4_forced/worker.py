"""Bounded recovery of the 112 primary forced H8 books.

Only freshly checked original allocations are journaled. Coverage snapshots are
candidate outputs, never trusted proof inputs. Finalize and verify separately.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
from array import array
from collections import Counter
from contextlib import contextmanager
import fcntl,hashlib,json,os,random,resource,signal,sys,time
from pathlib import Path
import domains as d

class Budget(Exception):pass
class CandidateRejected(Exception):pass
def alarm(*_):raise Budget("wall budget")
def rss():
    return next(int(s.split()[1]) for s in Path("/proc/self/status").read_text().splitlines()
                if s.startswith("VmRSS:"))
@contextmanager
def protected():
    old=signal.pthread_sigmask(signal.SIG_BLOCK,{signal.SIGALRM})
    try:yield
    finally:signal.pthread_sigmask(signal.SIG_SETMASK,old)
@contextmanager
def address_limit():
    old=resource.getrlimit(resource.RLIMIT_AS)
    finite=[v for v in old if v!=resource.RLIM_INFINITY]
    cap=min([512*1024*1024]+finite)
    resource.setrlimit(resource.RLIMIT_AS,(cap,old[1]))
    try:yield
    finally:resource.setrlimit(resource.RLIMIT_AS,old)
def append(path,value):
    raw=d.encoded(value)
    with Path(path).open("ab",buffering=0) as out:
        out.write(raw);os.fsync(out.fileno())
    return len(raw)
def journal(path,repair=False):
    path=Path(path);raw=path.read_bytes() if path.exists() else b""
    if raw and not raw.endswith(b"\n"):
        assert repair
        n=raw.rfind(b"\n")+1
        with protected(),path.open("r+b") as stream:
            stream.truncate(n);stream.flush();os.fsync(stream.fileno())
        raw=raw[:n]
    answer=[];offset=0
    for line in raw.splitlines(keepends=True):
        offset+=len(line)
        answer.append((json.loads(line,object_pairs_hook=d.unique,parse_constant=d.bad_constant),offset))
    return answer,raw
def selected_snapshot(folder):
    pointer=folder/"latest.json"
    if not pointer.exists():return None
    item=d.read(pointer);snap=(folder/item["snapshot"]).resolve()
    snap.relative_to(folder.resolve())
    assert d.meta(snap/"manifest.json")==item["manifest"]
    manifest=d.read(snap/"manifest.json")
    assert manifest["candidate_only"] is True and manifest["complete_source"] is False
    for name,pin in manifest["files"].items():
        path=(snap/name).resolve();path.relative_to(snap);assert d.meta(path)==pin
    return snap,manifest
def row_shape(row,n=None):
    if not isinstance(row,list) or len(row)!=3:return False
    oo,axis,masks=row
    return (isinstance(oo,list) and all(type(p) is int and p in d.BOARD for p in oo)
            and oo==sorted(set(oo)) and len(oo) in ((7,8) if n is None else (n,))
            and d.flat([axis,masks]))
def original_rows(value):
    rows={};visited=0
    def add(row):
        if row_shape(row):rows[d.encoded(row)]=row
    def visit(obj):
        nonlocal visited
        visited+=1
        if visited>2000000:raise ValueError("Original hint structure too large")
        if isinstance(obj,list):
            if row_shape(obj):add(obj)
            else:
                for child in obj:visit(child)
        elif isinstance(obj,dict):
            oo=obj.get("o");cert=obj.get("certificate",obj.get("cert"))
            if isinstance(oo,list) and d.flat(cert):add([sorted(oo),cert[0],list(cert[1])])
            if isinstance(oo,list) and isinstance(obj.get("book"),dict):
                for entry in obj["book"].values():
                    if isinstance(entry,list) and len(entry)==2 and type(entry[0]) is int and d.flat(entry[1]):
                        q,c=entry;add([sorted(set(oo)|{q}),c[0],list(c[1])])
            for child in obj.values():
                if isinstance(child,(dict,list)):visit(child)
    visit(value)
    return list(rows.values())

def crop(row,base):
    oo,axis,masks=row;blocked=set(oo)|set(base);out=list(masks)
    for p in blocked:
        c=(p//25,p//5%5,p%5);other=[j for j in range(3) if j!=axis]
        out[c[axis]]&=~(1<<(5*c[other[0]]+c[other[1]]))
    return [list(oo),axis,out]

def hint_variants(row,before,base):
    if not row_shape(row,8):return []
    old=frozenset(row[0]);answers=[]
    if before<=old:answers.append(old)
    missing=before-old
    if len(missing)==1:
        add,=missing
        for remove in sorted(old-before):
            changed=(old-{remove})|{add}
            if len(changed)==8 and before<=changed:answers.append(changed)
    out=[]
    for oo in sorted(set(answers),key=lambda x:tuple(sorted(x))):
        if oo&base:continue
        out.append(crop([sorted(oo),row[1],list(row[2])],base))
    return out

def quiet_inputs(path):
    if path is None:return {},[]
    path=path.resolve();data=d.read(path)
    assert data["format"]=="LAST4-FORCED-QUIET-LOOKUP-V1"
    result={};files=[path]
    for key,item in data["frames"].items():
        ghost=int(key);assert str(ghost)==key and ghost in d.GHOSTS
        table=(d.ROOT/item["table"]).resolve();coverage=(d.ROOT/item["coverage"]).resolve()
        table.relative_to(d.ROOT);coverage.relative_to(d.ROOT)
        assert d.meta(table)==item["table_pin"] and d.meta(coverage)==item["coverage_pin"]
        source=d.read(table);rows=source["supports"]
        assert all(row_shape(row,7) for row in rows)
        frame=d.frame(ghost)
        assert all(frame["before"]<frozenset(row[0]) for row in rows)
        if item["encoding"]=="little-u32":
            raw=coverage.read_bytes();assert len(raw)==246905*4
            tokens=array("I");tokens.frombytes(raw)
            if sys.byteorder!="little":tokens.byteswap()
        else:
            assert item["encoding"]=="json-u32"
            tokens=d.read(coverage);assert len(tokens)==246905
        assert all(type(t) is int and 0<=t<=len(rows) for t in tokens)
        result[ghost]=(rows,tokens);files.extend((table,coverage))
    return result,files

def main(a):
    assert 0<a.seconds<=180 and 0<a.query_seconds<=8 and 0<=a.growth<=64
    assert 1<=a.options<=2048 and 1<=a.nodes<=4000000 and 0<=a.queries<=10000
    assert 1<=a.local_calls<=4000000 and 0<=a.seed<1<<32
    assert 1<=a.replies<=125 and 1<=a.per_parent_queries<=1000
    assert 1<=a.modulus<=112 and 0<=a.residue<a.modulus
    assert a.snapshot and "/" not in a.snapshot and "\\" not in a.snapshot and a.snapshot not in (".","..")
    root=a.output.resolve();root.relative_to(d.ROOT);root.mkdir(parents=True,exist_ok=True)
    job=root/f"job_{a.ghost}_{a.residue}of{a.modulus}"
    job.mkdir(exist_ok=True)
    started=time.monotonic();end=started+a.seconds;reason="visited selected parents"
    totals=Counter();completed=[];pins={};finder=None;current=None
    with (job/"writer.lock").open("a+b") as lease:
        fcntl.flock(lease,fcntl.LOCK_EX|fcntl.LOCK_NB)
        old_handler=signal.signal(signal.SIGALRM,alarm);old_timer=signal.getitimer(signal.ITIMER_REAL)
        deadline=min(a.seconds,old_timer[0]) if old_timer[0]>0 else a.seconds
        signal.setitimer(signal.ITIMER_REAL,deadline)
        try:
            with address_limit():
                from common import engine,proof,engine_paths,proof_paths
                import marking as m
                def alive():
                    if time.monotonic()>=end:raise Budget("wall budget")
                    if rss()>240*1024:raise Budget("RSS soft ceiling")
                alive()
                assert d.geometry()==d.read(d.HERE/"geometry.json")
                frame=d.frame(a.ghost)
                selected=[i for i in frame["parents"] if i%a.modulus==a.residue]
                if a.indices:
                    requested=[int(s) for s in a.indices.split(",")]
                    assert len(set(requested))==len(requested) and set(requested)<=set(selected)
                    selected=sorted(requested)
                assert selected
                masks_value=d.read(a.masks);pool=set(masks_value["masks"] if isinstance(masks_value,dict) else masks_value)
                assert all(type(m) is int and 0<=m<1<<25 for m in pool)
                pool|={0,(1<<25)-1}
                extras=[];extra_paths=[]
                for path in a.originals:
                    path=path.resolve();path.relative_to(d.ROOT);extra_paths.append(path)
                    extras.extend(original_rows(d.read(path)))
                extras=list({d.encoded(row):row for row in extras}.values())
                pool|={v for row in extras for v in row[2]}
                quiet,quiet_paths=quiet_inputs(a.quiet_manifest)
                paths=[Path(__file__).resolve(),d.HERE/"domains.py",d.HERE/"common.py",
                       d.HERE/"marking.py",d.HERE/"geometry.json",a.masks.resolve()]
                paths+=engine_paths()+proof_paths()+extra_paths+quiet_paths
                pins={str(p.relative_to(d.ROOT)):d.meta(p) for p in sorted(set(paths))}
                pins.update(m.inputs())
                engine.build();m.build();alive()
                with proof.source_runtime():
                    finder=engine.Finder(pool,seed=a.seed,local_calls=a.local_calls,options=a.options)
                    order=list(selected);random.Random(a.seed).shuffle(order)
                    for parent_index in order:
                        alive()
                        folder=root/f"ghost{a.ghost}"/f"parent{parent_index}"
                        folder.mkdir(parents=True,exist_ok=True)
                        with (folder/"writer.lock").open("a+b") as parent_lease:
                            fcntl.flock(parent_lease,fcntl.LOCK_EX|fcntl.LOCK_NB)
                            snap=folder/"snapshots"/a.snapshot
                            assert not snap.exists()
                            base,before,children=d.reserve(a.ghost,parent_index)
                            roots=tuple(base|{xp} for xp in children)
                            previous=selected_snapshot(folder)
                            if previous:
                                old_snap,old_manifest=previous
                                table=d.read(old_snap/"table.json");values=d.read(old_snap/"coverage.json")
                                assert table["ghost"]==a.ghost and table["parent_index"]==parent_index
                                assert table["base_x"]==sorted(base) and table["before_o7"]==sorted(before)
                                assert len(values)==111 and all(type(t) is int and 0<=t<=len(table["supports"]) for t in values)
                                if all(values) and not a.recheck_complete:
                                    completed.append(parent_index);totals["already_candidate_complete"]+=1
                                    pool|={v for row in table["supports"] for v in row[2]}
                                    continue
                            records,raw=journal(folder/"positive.jsonl",repair=True)
                            attempts,_=journal(folder/"attempts.jsonl",repair=True)
                            tried=Counter(record["child_index"] for record,_ in attempts)
                            trusted=0;seed_cursor=0;lift_done=set()
                            if previous and old_manifest["inputs"]==pins and not a.recheck:
                                prefix=old_manifest["approved_journal_prefix"];trusted=prefix["bytes"]
                                assert type(trusted) is int and 0<=trusted<=len(raw) and (not trusted or raw[trusted-1]==10)
                                assert hashlib.sha256(raw[:trusted]).hexdigest()==prefix["sha256"]
                                progress=d.read(old_snap/"progress.json")
                                seed_cursor=progress["seed_cursor"];lift_done=set(progress["lift_done"])
                            approved=0;replayed=False;local_stats=Counter();initial=0
                            current={"ghost":a.ghost,"parent_index":parent_index}
                            with m.Coverage(base,before,roots) as cover:
                                try:
                                    for record,offset in records:
                                        alive()
                                        assert record["ghost"]==a.ghost and record["parent_index"]==parent_index
                                        assert record["candidate_only"] is True and record["public_checked"] is True
                                        i=record["child_index"];assert type(i) is int and 0<=i<111
                                        assert record["x"]==sorted(roots[i])
                                        row=record["row"];assert row_shape(row,8)
                                        assert hashlib.sha256(d.encoded(row)).hexdigest()==record["row_sha256"]
                                        ticket=cover.probe(row)
                                        try:
                                            if ticket["gain"]:
                                                if offset>trusted:cover.check(ticket,i);local_stats["prior_replayed"]+=1
                                                cover.commit(ticket,restored_original=offset<=trusted)
                                            else:
                                                cover.discard(ticket)
                                                if offset>trusted:engine.check_certificate(roots[i],row[0],row[1:])
                                        except BaseException:
                                            # A pending stage has no externally visible coverage effect.
                                            raise
                                        approved=offset
                                        pool.update(row[2])
                                    assert approved==len(raw)
                                    replayed=True;initial=cover.copy()[1]
                                    def admit(row,origin,index=None):
                                        nonlocal approved
                                        alive()
                                        ticket=cover.probe(row)
                                        if not ticket["gain"]:cover.discard(ticket);return False
                                        try:cover.check(ticket,index)
                                        except AssertionError as exc:
                                            cover.discard(ticket);raise CandidateRejected("fresh actual rejection") from exc
                                        except BaseException:
                                            cover.discard(ticket);raise
                                        actual=ticket["witness"] if index is None else index
                                        record={"ghost":a.ghost,"parent_index":parent_index,
                                                "child_index":actual,"x":sorted(roots[actual]),
                                                "row":ticket["row"],"row_sha256":ticket["row_sha256"],
                                                "candidate_only":True,"public_checked":True,"origin":origin}
                                        with protected():
                                            approved+=append(folder/"positive.jsonl",record)
                                            cover.commit(ticket)
                                            if index is not None:assert cover.get(index)
                                        pool.update(row[2]);local_stats["new_originals"]+=1
                                        totals["new_originals"]+=1
                                        if a.log_positives:print("FORCED112_ORIGINAL "+json.dumps(record,sort_keys=True),flush=True)
                                        return True
                                    for offset in range(seed_cursor,len(extras)):
                                        alive()
                                        for row in hint_variants(extras[offset],before,base):
                                            try:admit(row,{"kind":"original_candidate_crop","original_offset":offset})
                                            except CandidateRejected:local_stats["rejected_candidate_hints"]+=1
                                        seed_cursor=offset+1
                                        if cover.copy()[1]==111:break
                                    if a.ghost in quiet:
                                        rows,tokens=quiet[a.ghost]
                                        for i,x8 in enumerate(roots):
                                            alive()
                                            if cover.get(i) or i in lift_done:continue
                                            for erased in sorted(x8-frame["base"]):
                                                y=x8-{erased};j=d.index_of(a.ghost,y);token=tokens[j]
                                                if not token:continue
                                                oo,axis,masks=rows[token-1];o7=frozenset(oo)
                                                if x8&o7:continue
                                                cert=[axis,list(masks)]
                                                try:engine.check_certificate(y,o7,cert)
                                                except AssertionError:continue
                                                r,child=proof.response.defensive_response(x8,o7,erased,cert)
                                                if r is None or not d.flat(child):continue
                                                final=o7|{r}
                                                if len(final)!=8 or not before<final:continue
                                                q,=final-before
                                                if q in x8:continue
                                                row=[sorted(final),child[0],list(child[1])]
                                                admit(row,{"kind":"fresh_quiet_shadow_then_pure_response",
                                                           "erased":erased,"shadow_index":j,
                                                           "source_o7":sorted(o7),"virtual_response":r},i)
                                                if cover.get(i):break
                                            lift_done.add(i)
                                    bounds={q:[d.capacity(before|{q},axis) for axis in range(3)]
                                            for q in d.BOARD-base-before}
                                    preferred=[43,91,31,81,61,24,100,124,120,6,67,76]
                                    rank={q:i for i,q in enumerate(preferred)}
                                    pending=[i for i in range(111) if not cover.get(i)]
                                    random.Random(a.seed+parent_index).shuffle(pending)
                                    pending.sort(key=lambda i:tried[i])
                                    parent_queries=0
                                    for i in pending:
                                        alive()
                                        if cover.get(i):continue
                                        if parent_queries>=a.per_parent_queries:break
                                        x8=roots[i]
                                        assert not d.status(x8,before)["holes"]
                                        choices=sorted(d.BOARD-x8-before,
                                            key=lambda q:(rank.get(q,len(rank)),min(bounds[q]),q))
                                        choices=[q for q in choices if min(bounds[q])<=109]
                                        if not choices:local_stats["capacity_hint_exhausted"]+=1;continue
                                        turn=(tried[i]*a.replies)%len(choices)
                                        choices=choices[turn:]+choices[:turn]
                                        solved=False
                                        for q in choices[:a.replies]:
                                            alive()
                                            if totals["native_queries"]>=a.queries:raise Budget("query budget")
                                            if parent_queries>=a.per_parent_queries:break
                                            axes=tuple(sorted(range(3),key=lambda axis:(bounds[q][axis],axis)))
                                            cert=finder.fixed(x8,before|{q},
                                                seconds=min(a.query_seconds,max(.001,end-time.monotonic())),
                                                growth=a.growth,nodes=a.nodes,axes=axes,check=False)
                                            totals["native_queries"]+=1;parent_queries+=1
                                            if cert is None:continue
                                            row=[sorted(before|{q}),cert[0],list(cert[1])]
                                            admit(row,{"kind":"native_then_public_actual","seed":a.seed,
                                                       "growth":a.growth,"nodes":a.nodes,
                                                       "options":a.options,"local_calls":a.local_calls,
                                                       "query_seconds":a.query_seconds,
                                                       "statistics":finder.statistics},i)
                                            solved=True;break
                                        with protected():
                                            append(folder/"attempts.jsonl",
                                                {"child_index":i,"status":"POSITIVE" if solved else "UNKNOWN",
                                                 "seed":a.seed,"candidate_only":True})
                                        local_stats["UNKNOWN"]+=not solved
                                finally:
                                    # Never replace a good resume pointer with an incompletely replayed journal.
                                    with protected():
                                        if replayed:
                                            _,fresh=journal(folder/"positive.jsonl")
                                            assert approved==len(fresh)
                                            values,count=cover.copy()
                                            for name,pin in pins.items():assert d.meta(d.ROOT/name)==pin
                                            snap.mkdir(parents=True)
                                            table={"format":"LAST4-FORCED-ORIGINAL-CANDIDATE-V1",
                                                   "candidate_only":True,"complete_source":False,
                                                   "ghost":a.ghost,"parent_index":parent_index,
                                                   "base_x":sorted(base),"before_o7":sorted(before),
                                                   "children":list(children),"supports":cover.rows}
                                            progress={"candidate_only":True,"complete_source":False,
                                                      "covered":count,"required":111,"initial":initial,
                                                      "remaining":[children[i] for i,t in enumerate(values) if not t],
                                                      "seed_cursor":seed_cursor,"lift_done":sorted(lift_done),
                                                      "stats":dict(local_stats)}
                                            d.atomic(snap/"table.json",table,immutable=True)
                                            d.atomic(snap/"coverage.json",values,immutable=True)
                                            d.atomic(snap/"progress.json",progress,immutable=True)
                                            manifest={"candidate_only":True,"complete_source":False,
                                                      "inputs":pins,
                                                      "files":{n:d.meta(snap/n) for n in ("table.json","coverage.json","progress.json")},
                                                      "approved_journal_prefix":{"bytes":approved,
                                                         "sha256":hashlib.sha256(fresh).hexdigest()}}
                                            d.atomic(snap/"manifest.json",manifest,immutable=True)
                                            d.atomic(folder/"latest.json",
                                                {"snapshot":str(snap.relative_to(folder)),
                                                 "manifest":d.meta(snap/"manifest.json"),
                                                 "candidate_covered":count,"required":111})
                                            if count==111:completed.append(parent_index)
                                            print(json.dumps({"ghost":a.ghost,"parent":parent_index,
                                                              "candidate_covered":count,"required":111}),flush=True)
                            # Reinitialize periodically so new checked masks can inform later books.
                            if totals["new_originals"] and totals["new_originals"]//64>totals["pool_refreshes"]:
                                finder.close();finder=engine.Finder(pool,seed=a.seed+totals["new_originals"],
                                                                   local_calls=a.local_calls,options=a.options)
                                totals["pool_refreshes"]=totals["new_originals"]//64
                            current=None
        except Budget as exc:reason=str(exc)
        finally:
            signal.setitimer(signal.ITIMER_REAL,0)
            signal.signal(signal.SIGALRM,old_handler)
            if old_timer[0]>0:
                signal.setitimer(signal.ITIMER_REAL,max(.001,old_timer[0]-(time.monotonic()-started)),old_timer[1])
            if finder is not None:finder.close()
            report={"format":"LAST4-FORCED-RECOVERY-PASS-V1","candidate_only":True,
                    "complete_source":False,"ghost":a.ghost,"snapshot":a.snapshot,
                    "modulus":a.modulus,"residue":a.residue,
                    "candidate_complete_parents_seen":sorted(set(completed)),
                    "stats":dict(totals),"interrupted_parent":current,"stop":reason,
                    "seconds":time.monotonic()-started,
                    "peak_rss_kib":resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
                    "inputs":pins}
            output=job/"runs"/(a.snapshot+".json")
            d.atomic(output,report,immutable=True)
            print(json.dumps(report),flush=True)

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--ghost",type=int,choices=d.GHOSTS,required=True)
    p.add_argument("--output",type=Path,required=True)
    p.add_argument("--snapshot",required=True)
    p.add_argument("--masks",type=Path,required=True)
    p.add_argument("--originals",type=Path,action="append",default=[])
    p.add_argument("--quiet-manifest",type=Path)
    p.add_argument("--indices")
    p.add_argument("--modulus",type=int,default=1)
    p.add_argument("--residue",type=int,default=0)
    p.add_argument("--seconds",type=float,default=170)
    p.add_argument("--query-seconds",type=float,default=1.5)
    p.add_argument("--queries",type=int,default=200)
    p.add_argument("--per-parent-queries",type=int,default=24)
    p.add_argument("--replies",type=int,default=4)
    p.add_argument("--growth",type=int,default=8)
    p.add_argument("--nodes",type=int,default=500000)
    p.add_argument("--options",type=int,default=512)
    p.add_argument("--local-calls",type=int,default=200000)
    p.add_argument("--seed",type=int,default=1124101)
    p.add_argument("--recheck",action="store_true")
    p.add_argument("--recheck-complete",action="store_true")
    p.add_argument("--log-positives",action="store_true")
    main(p.parse_args())
