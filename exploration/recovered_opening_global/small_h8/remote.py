"""Bounded H8 candidates; saved tokens are never proof or replay inputs."""
if not __debug__: raise RuntimeError("Assertions are required.")
import argparse, fcntl, hashlib, json, os, random, resource, signal, sys, time
from collections import Counter
from contextlib import contextmanager
from pathlib import Path
import domains as d
import marking as m
import engine
from early81_guard import proof
HERE=Path(__file__).resolve().parent

class BudgetStop(Exception): pass

@contextmanager
def deadline(seconds):
    old=signal.getsignal(signal.SIGALRM)
    assert signal.getitimer(signal.ITIMER_REAL)==(0.0,0.0)
    def stop(_s,_f):raise BudgetStop()
    signal.signal(signal.SIGALRM,stop);signal.setitimer(signal.ITIMER_REAL,seconds)
    try:yield
    finally:
        signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,old)

@contextmanager
def transaction():
    old=signal.pthread_sigmask(signal.SIG_BLOCK,{signal.SIGALRM})
    try:yield
    finally:signal.pthread_sigmask(signal.SIG_SETMASK,old)

def append(path,obj):
    with path.open("ab",buffering=0) as f:
        raw=d.encoded(obj);assert f.write(raw)==len(raw);os.fsync(f.fileno())

def journal(path,repair=False):
    if not path.exists():return [],b""
    raw=path.read_bytes();assert len(raw)<=32<<20
    if raw and not raw.endswith(b"\n"):
        raw=raw[:raw.rfind(b"\n")+1]
        if repair:
            with path.open("r+b") as f:f.truncate(len(raw));f.flush();os.fsync(f.fileno())
    out=[];offset=0
    for line in raw.splitlines(keepends=True):
        offset+=len(line)
        out.append((json.loads(line,object_pairs_hook=d.unique),offset))
    return out,raw

def relative(path):return str(Path(path).resolve().relative_to(d.ROOT))

def rss():
    try:
        for line in Path("/proc/self/status").read_text().splitlines():
            if line.startswith("VmRSS:"):return int(line.split()[1])
    except OSError:pass
    return resource.getrusage(resource.RUSAGE_SELF).ru_maxrss

def input_pins(args):
    paths=[HERE/n for n in ("domains.py","marking.py","coverage.cpp","remote.py","catalog.py")]
    paths += [args.domain,args.candidate,args.catalog,
              engine.HERE/"engine.py",engine.HERE/"native_finder.cpp",
              d.CASE/"early81_guard/proof.py",d.CASE/"early81_guard/__init__.py"]
    paths += [d.CASE/n for n in proof.SHARED]
    paths += [d.CASE/"bulk_verify/check.cpp",d.CASE/"matching_reduction/hall_components.hpp"]
    return {relative(p):engine.meta(p) for p in sorted(set(paths))}

def assert_pins(pins):
    for path,pin in pins.items():assert engine.meta(d.ROOT/path)==pin,("Input changed",path)

def trusted_prefix(folder,pins,raw):
    latest=folder/"latest.json"
    if not latest.exists():return 0
    index=d.read(latest);snap=(folder/index["snapshot"]).resolve()
    snap.relative_to(folder.resolve())
    assert engine.meta(snap/"manifest.json")==index["manifest"]
    manifest=d.read(snap/"manifest.json")
    assert manifest["inputs"]==pins and manifest["candidate_only"]is True
    for name,pin in manifest["files"].items():
        assert name in ("candidates.json","pass.json") and engine.meta(snap/name)==pin
    old=manifest["journal_prefix"];n=old["bytes"]
    assert type(n)is int and 0<=n<=len(raw) and (not n or raw[n-1]==10)
    assert hashlib.sha256(raw[:n]).hexdigest()==old["sha256"]
    return n

def record_check(record,group):
    assert record["candidate_only"]is True and record["public_checked"]is True
    assert record["group"]==group["reply"]
    i=record["witness"]
    assert type(i)is int and 0<=i<len(group["roots"]) and record["x"]==group["roots"][i]
    row=m.normalize(record["row"],group["before"])
    assert record["row_sha256"]==hashlib.sha256(d.encoded(row)).hexdigest()
    q,=frozenset(row[0])-frozenset(group["before"])
    assert q in d.BOARD-frozenset(record["x"])-frozenset(group["before"])
    return row

def choice_order(x,before,preferred):
    kind,holes=d.classify(x,before);assert kind in ("quiet","four")
    if holes:return list(holes)
    rank={q:i for i,q in enumerate(preferred)}
    live=[e for e in d.LINES if not e&before]
    return sorted(d.BOARD-x-before,key=lambda q:(
        -sum(q in e for e in live if len(e&x)==3),rank.get(q,len(rank)+q)))

def crop(row,base):
    oo,axis,old=row;ms=list(old)
    for p in frozenset(oo)|frozenset(base):
        t=engine.v.ORIENTED[axis][p];ms[t%5]&=~(1<<(t//5))
    return [list(oo),axis,ms]

def snapshot(folder,group,cover,retained,pins,stats,started,approved):
    with transaction():
        assert_pins(pins)
        records,raw=journal(folder/"positive.jsonl",repair=True)
        for record,_ in records:record_check(record,group)
        values,count=cover.copy();assert max(values,default=0)<=len(retained)
        top=folder/"snapshots";top.mkdir(exist_ok=True);seq=1
        while (top/f"pass{seq:03d}").exists():seq+=1
        snap=top/f"pass{seq:03d}";snap.mkdir()
        candidate={"format":"BROAD-SMALL-H8-GROUP-CANDIDATE-V1",
            "candidate_only":True,"complete_source":False,"group":group["reply"],
            "before_o7":group["before"],"base_x":group["base"],"degree":group["degree"],
            "roots":group["roots"],"supports":retained,"coverage":values,
            "candidate_covered":count,"required":cover.n,"candidate_complete":count==cover.n,
            "inputs":pins,"prior_bitmap_used":False}
        d.atomic(snap/"candidates.json",candidate,immutable=True)
        d.atomic(snap/"pass.json",{**stats,"native":cover.stats,
             "seconds":time.monotonic()-started,"rss_kib":rss(),
             "peak_rss_kib":resource.getrusage(resource.RUSAGE_SELF).ru_maxrss},immutable=True)
        n=approved[0];assert 0<=n<=len(raw) and (not n or raw[n-1]==10)
        manifest={"format":"BROAD-SMALL-H8-CANDIDATE-SNAPSHOT-V1",
            "candidate_only":True,"complete_source":False,"inputs":pins,
            "files":{n:engine.meta(snap/n) for n in ("candidates.json","pass.json")},
            "journal_prefix":{"bytes":n,"sha256":hashlib.sha256(raw[:n]).hexdigest()}}
        d.atomic(snap/"manifest.json",manifest,immutable=True)
        d.atomic(folder/"latest.json",{"snapshot":str(snap.relative_to(folder)),
                                     "manifest":engine.meta(snap/"manifest.json"),
                                     "candidate_covered":count,"required":cover.n})
        report={"group":group["reply"],"covered":count,"required":cover.n,
                "originals":len(retained),"snapshot":relative(snap),
                "candidate_only":True,"complete_source":False}
        print("H8_GROUP_STATUS "+json.dumps(report,sort_keys=True),flush=True)
        return report

def fill_group(args,group,catalog,pins,finish,pure):
    folder=args.destination/f"q{group['reply']:03d}"
    folder.mkdir(parents=True,exist_ok=True)
    started=time.monotonic();group_finish=min(finish,started+args.group_seconds)
    retained=[];seen=set();stats=Counter();finder=None
    records,raw=journal(folder/"positive.jsonl",repair=True)
    trusted=trusted_prefix(folder,pins,raw);approved=[trusted]
    attempts,_=journal(folder/"attempts.jsonl",repair=True);tried=Counter()
    for record,_ in attempts:
        assert type(record["index"])is int and 0<=record["index"]<len(group["roots"])
        assert record["status"]in ("CANDIDATE","UNKNOWN")
        tried[record["index"]]+=1
    def check_time():
        if time.monotonic()>=group_finish or rss()>240*1024:raise BudgetStop()
    with m.Coverage(group) as cover:
        try:
            # Original-only reconstruction. A previously frozen, hash-bound
            # prefix may skip local replay; an interrupted suffix may not.
            for record,end in records:
                check_time();row=record_check(record,group)
                key=d.encoded(row);ticket=cover.probe(row)
                must_check=args.replay_prior or end>trusted
                if ticket["gain"]:
                    if must_check:
                        cover.check(ticket,record["witness"]);stats["prior_replayed"]+=1
                    else:stats["prior_originals_only"]+=1
                    with transaction():
                        token=cover.commit(ticket,prior_original=not must_check)
                        retained.append(row);seen.add(key);assert token==len(retained)
                else:
                    cover.discard(ticket)
                    if must_check:
                        engine.check_certificate(frozenset(record["x"]),frozenset(row[0]),row[1:])
                        stats["prior_replayed"]+=1
                approved[0]=max(approved[0],end)
            assert approved[0]==len(raw)
            def retain(row,origin,index=None,seed_candidate=False):
                key=d.encoded(row)
                if key in seen:
                    if index is not None:assert cover.get(index),"Duplicate row missed its query."
                    return False
                ticket=cover.probe(row)
                if not ticket["gain"]:
                    cover.discard(ticket)
                    assert index is None,"Fresh result absent from propagation."
                    return False
                try:cover.check(ticket,index)
                except AssertionError:
                    cover.discard(ticket)
                    if seed_candidate:return False
                    raise
                record={"group":group["reply"],"witness":ticket["witness"],
                    "x":group["roots"][ticket["witness"]],"row":ticket["row"],
                    "row_sha256":ticket["row_sha256"],"origin":origin,
                    "public_checked":True,"candidate_only":True}
                # Persistence precedes mutation. A killed append/commit is
                # recovered from the checked original, never from old tokens.
                with transaction():
                    append(folder/"positive.jsonl",record)
                    token=cover.commit(ticket)
                    retained.append(ticket["row"]);seen.add(key)
                    assert token==len(retained)
                    if index is not None:assert cover.get(index)
                    approved[0]+=len(d.encoded(record))
                    stats["new_originals"]+=1
                return True
            before=frozenset(group["before"])
            seeds=[row for row in catalog["h8_rows"] if before<frozenset(row[0])
                   and not (frozenset(row[0])&frozenset(group["base"]))]
            seed_limit=min(group_finish,time.monotonic()+args.seed_seconds)
            rng=random.Random(args.seed+group["reply"]+len(records));rng.shuffle(seeds)
            for row in seeds:
                if time.monotonic()>=seed_limit:break
                check_time();stats["seed_trials"]+=1
                retain(crop(row,group["base"]),"exact_final_O8_original",seed_candidate=True)
            shadows=[row for row in catalog["h7_rows"] if frozenset(row[0])==before]
            preferred=[q for q,_ in Counter(
                next(iter(frozenset(row[0])-before)) for row in seeds).most_common()]
            preferred=list(dict.fromkeys(args.preferred+preferred+
                       [31,81,93,61,87,95,121,120,124,24,78,116,16,66,79,26,52]))
            pending=[i for i in range(cover.n) if not cover.get(i)]
            rng.shuffle(pending);pending.sort(key=lambda i:(tried[i],not cover.flags[i]))
            for index in pending:
                check_time()
                if cover.get(index):continue
                x=cover.roots[index];done=False
                offset=(tried[index]*args.shadow_trials)%max(1,len(shadows))
                for z in range(min(len(shadows),args.shadow_trials)):
                    check_time()
                    row=shadows[(offset+z)%len(shadows)];cert=row[1:]
                    stats["shadow_rows"]+=1
                    for erased in cover.shadow_candidates(index,cert):
                        check_time();smaller=x-{erased}
                        # Full actual shadow acceptance is mandatory even if
                        # the erased X cell is a fixed mark 0, 1, or 91.
                        try:engine.check_certificate(smaller,before,cert)
                        except AssertionError:continue
                        q,child=pure.defensive_response(x,before,erased,cert)
                        assert type(q)is int and q in d.BOARD-x-before and m.flat(child)
                        retain([sorted(before|{q}),*child],"checked_H7_shadow_response",index)
                        stats["shadow_positives"]+=1;done=True;break
                    if done:break
                if not done and stats["native_queries"]<args.queries:
                    if finder is None:
                        pool=set(catalog["masks"])
                        if len(pool)>args.mask_cap:pool=set(rng.sample(sorted(pool),args.mask_cap))
                        for row in shadows+seeds+retained:pool.update(row[2])
                        finder=engine.Finder(pool,seed=args.seed+group["reply"],
                                             local_calls=200000,options=args.options)
                    for q in choice_order(x,before,preferred)[:args.max_replies]:
                        check_time()
                        if stats["native_queries"]>=args.queries:break
                        seconds=min(args.query_seconds,max(0.001,group_finish-time.monotonic()))
                        cert=finder.fixed(x,before|{q},seconds=seconds,growth=args.growth,
                                          nodes=args.nodes,axes=tuple(args.axes),check=False)
                        stats["native_queries"]+=1
                        if cert is not None:
                            retain([sorted(before|{q}),*cert],"native_actual_checked",index)
                            stats["native_positives"]+=1;done=True;break
                with transaction():
                    append(folder/"attempts.jsonl",{"index":index,
                        "status":"CANDIDATE" if done else "UNKNOWN","seed":args.seed})
                if not done:stats["UNKNOWN"]+=1
                if stats["native_queries"]>=args.queries:break
        except BudgetStop:stats["budget_stopped"]+=1
        finally:
            if finder is not None:finder.close()
            report=snapshot(folder,group,cover,retained,pins,stats,started,approved)
        return report

def main(args):
    assert 1<=args.seconds<=180 and 1<=args.group_seconds<=180
    assert 0<=args.seed_seconds<=60 and 0<=args.queries<=5000
    assert 0<args.query_seconds<=8 and 0<=args.growth<=32 and 1<=args.nodes<=1000000
    assert 0<=args.shadow_trials<=4096 and 1<=args.max_replies<=125
    assert 1000<=args.mask_cap<=500000 and 1<=args.options<=1024
    assert args.axes and all(a in (0,1,2) for a in args.axes)
    args.destination=args.destination.resolve();args.destination.relative_to(d.ROOT)
    args.destination.mkdir(parents=True,exist_ok=True)
    for key in ("domain","candidate","catalog"):
        path=getattr(args,key).resolve();path.relative_to(d.ROOT);setattr(args,key,path)
    with (args.destination/"writer.lock").open("a+") as lock:
        fcntl.flock(lock.fileno(),fcntl.LOCK_EX|fcntl.LOCK_NB)
        started=time.monotonic();finish=started+args.seconds
        with engine.limits(),deadline(args.seconds):
            domain,_=d.load(args.domain,args.candidate);catalog=d.read(args.catalog)
            assert catalog["format"]=="BROAD-SMALL-H8-ORIGINAL-HINTS-V1"
            assert catalog["candidate_only"]is True and catalog["complete_source"]is False
            assert catalog["domain"]==engine.meta(args.domain) and catalog["candidate"]==d.SOURCE
            assert all(type(h)is int and 0<=h<1<<25 for h in catalog["masks"])
            pins=input_pins(args)
            d.atomic(args.destination/"inputs.json",
                     {"format":"BROAD-SMALL-H8-RUN-INPUTS-V1","inputs":pins,
                      "candidate_only":True,"complete_source":False},immutable=True)
            groups=domain["groups"]
            if args.groups:
                assert len(args.groups)==len(set(args.groups))
                assert set(args.groups)<=set(g["reply"] for g in groups)
                groups=[g for q in args.groups for g in groups if g["reply"]==q]
            else:
                def priority(group):
                    folder=args.destination/f"q{group['reply']:03d}"
                    latest=folder/"latest.json"
                    hint=d.read(latest) if latest.exists() else {}
                    # Counts affect scheduling only, never native reconstruction.
                    full=hint.get("candidate_covered")==len(group["roots"])
                    passes=len(list((folder/"snapshots").glob("pass*"))) if folder.exists() else 0
                    return full,passes,len(group["roots"]),group["reply"]
                groups=sorted(groups,key=priority)
            reports=[]
            with proof.response_runtime() as pure:
                assert set(d.LINES)==set(map(frozenset,engine.v.LINES))
                for group in groups:
                    if time.monotonic()>=finish:break
                    reports.append(fill_group(args,group,catalog,pins,finish,pure))
            assert_pins(pins)
            d.atomic(args.destination/"last_run.json",
                     {"candidate_only":True,"complete_source":False,"groups":reports,"inputs":pins})
            print("H8_RUN_STATUS "+json.dumps({"groups":reports,"source_complete":False}),flush=True)

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--domain",type=Path,required=True)
    p.add_argument("--candidate",type=Path,required=True)
    p.add_argument("--catalog",type=Path,required=True)
    p.add_argument("--destination",type=Path,required=True)
    p.add_argument("--groups",type=int,nargs="*",default=[])
    p.add_argument("--seconds",type=float,default=170)
    p.add_argument("--group-seconds",type=float,default=35)
    p.add_argument("--seed-seconds",type=float,default=8)
    p.add_argument("--queries",type=int,default=256)
    p.add_argument("--query-seconds",type=float,default=0.5)
    p.add_argument("--growth",type=int,default=2)
    p.add_argument("--nodes",type=int,default=100000)
    p.add_argument("--seed",type=int,default=88101)
    p.add_argument("--shadow-trials",type=int,default=64)
    p.add_argument("--max-replies",type=int,default=8)
    p.add_argument("--mask-cap",type=int,default=100000)
    p.add_argument("--options",type=int,default=256)
    p.add_argument("--axes",type=int,nargs="+",default=[0,1,2])
    p.add_argument("--preferred",type=int,nargs="*",default=[])
    p.add_argument("--replay-prior",action="store_true")
    try:main(p.parse_args())
    except BudgetStop:
        print("H8_BUDGET_STOP: journals/snapshots only; source remains unproved.",flush=True)
