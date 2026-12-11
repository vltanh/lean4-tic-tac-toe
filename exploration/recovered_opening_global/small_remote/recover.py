"""Bounded reconstruction of the 7,877-position interception candidate.
A missed query means UNKNOWN. No source or opening is claimed complete.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
from pathlib import Path
from itertools import combinations
import argparse, base64, ctypes as C, gzip, json, random, resource, subprocess, sys, tarfile, time
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
CASE=ROOT/"ordinary-5x5x5"
sys.path[:0]=[str(ROOT),str(ROOT/"exploration/recovered_source_tools")]
from exploration.recovered_broad import domains as d
from engine import Finder, atomic_json, limits, meta, source_runtime, v
F=frozenset((0,1,91))
BEFORE=frozenset((4,20,33,43,62,104))
BOARD=frozenset(range(125))

def domain():
    shared=F|{41,83}
    roots={tuple(sorted(shared|set(pair))) for pair in combinations(sorted(BOARD-shared-BEFORE),2)}
    assert len(roots)==6441
    for ghost,expected in ((41,724),(83,712)):
        flags,_=d.classify(ghost)
        literal=[tuple(sorted(d.decode(ghost,i))) for i,reason in enumerate(flags) if reason in (2,3)]
        assert len(literal)==expected
        roots.update(literal)
    result=sorted(roots)
    assert len(result)==7877 and all(len(x)==7 and not set(x)&BEFORE and not v.won(set(x)) for x in result)
    return [list(x) for x in result]

def holes(x,o=BEFORE):
    return {next(iter(line-x)) for line in d.LINES if not line&o and len(line&x)==4}

def flat(value):
    return isinstance(value,list) and len(value)==2 and type(value[0])is int and value[0]in range(3) and isinstance(value[1],list) and len(value[1])==5 and all(type(m)is int and 0<=m<1<<25 for m in value[1])

def points(value):
    return isinstance(value,list) and all(type(p)is int and p in BOARD for p in value) and len(set(value))==len(value)

def catalog():
    rows=set();masks=set()
    def retain(o,cert):
        if not flat(cert):return
        masks.update(cert[1])
        if points(o) and len(o)==7 and BEFORE<frozenset(o) and not F&frozenset(o):
            rows.add((tuple(sorted(o)),cert[0],tuple(cert[1])))
    def walk(value,context=None):
        if flat(value):
            retain(context,value);return
        if isinstance(value,list):
            if len(value)==3 and points(value[0]) and flat(value[1:]):
                retain(value[0],value[1:]);return
            for item in value:walk(item)
        elif isinstance(value,dict):
            o=value.get("fixed_o",value.get("o",context))
            if "certificate" in value:retain(o,value["certificate"])
            for key,item in value.items():
                if key in ("supports","pure_supports") and isinstance(item,list):
                    for row in item:
                        if flat(row):retain(o,row)
                        elif isinstance(row,list) and len(row)==3 and type(row[0])is int and points(o):
                            retain(list(o)+[row[0]],row[1:])
                        else:walk(row,o)
                elif key=="book" and isinstance(item,dict) and points(o):
                    for entry in item.values():
                        if isinstance(entry,list) and len(entry)==2 and type(entry[0])is int and flat(entry[1]):
                            retain(list(o)+[entry[0]],entry[1])
                        else:walk(entry)
                elif key not in ("supports","pure_supports","certificate"):walk(item,o)
    def scan(raw):
        if len(raw)>8<<20:return
        try:walk(json.loads(raw))
        except (ValueError,UnicodeError):return
    folders=[CASE/n for n in ("early81_guard","marker114_guard","general43_guard")]
    folders += [ROOT/"exploration/recovered_broad",ROOT/"exploration/recovered_opening_global/owns31"]
    for folder in folders:
        for path in sorted(folder.rglob("*")):
            if not path.is_file():continue
            if path.name.endswith(".json") and path.stat().st_size<=8<<20:scan(path.read_bytes())
            elif path.name.endswith(".json.gz"):
                with gzip.open(path,"rb") as stream:scan(stream.read((8<<20)+1))
            elif path.name.endswith(".tar.gz"):
                with tarfile.open(path,"r|gz") as archive:
                    for item in archive:
                        if item.isfile() and item.name.endswith(".json") and item.size<=8<<20:
                            scan(archive.extractfile(item).read())
    for ghost in (41,83):
        data=json.loads((ROOT/f"exploration/recovered_broad/ghost{ghost}/masks.json").read_text())
        masks.update(data["masks"])
    return [[list(o),axis,list(ms)] for o,axis,ms in sorted(rows)],masks

class Coverage:
    def __init__(self,roots):
        library=HERE/"coverage.so"
        subprocess.run(["g++","-std=c++20","-O3","-DNDEBUG","-shared","-fPIC",str(HERE/"coverage.cpp"),"-o",str(library)],check=True)
        self.lib=C.CDLL(str(library));self.n=len(roots)
        self.lib.small_init.argtypes=[C.POINTER(C.c_int),C.c_int]
        self.lib.small_probe.argtypes=[C.c_int,C.c_int,C.POINTER(C.c_uint32),C.POINTER(C.c_int)]
        self.lib.small_commit.argtypes=[C.c_uint32]
        self.lib.small_copy.argtypes=[C.POINTER(C.c_uint32)]
        self.lib.small_get.argtypes=[C.c_int];self.lib.small_get.restype=C.c_uint32
        arr=(C.c_int*(7*self.n))(*(p for x in roots for p in x))
        assert self.lib.small_init(arr,self.n)==self.n
    def probe(self,row):
        oo,axis,ms=row;q,=frozenset(oo)-BEFORE
        witness=C.c_int(-1);a=(C.c_uint32*5)(*ms)
        gain=self.lib.small_probe(q,axis,a,C.byref(witness));assert gain>=0
        return gain,witness.value
    def commit(self,token,gain):
        assert self.lib.small_commit(token)==gain
    def get(self,index):return self.lib.small_get(index)
    def values(self):
        a=(C.c_uint32*self.n)();self.lib.small_copy(a);return list(a)

def main(args):
    started=time.monotonic()
    roots=domain();output=HERE/"candidates.json"
    data=json.loads(output.read_text()) if output.exists() else {
        "format":"BROAD-SMALL-REMOTE-CANDIDATE-V1","candidate_only":True,"complete_source":False,
        "base_x":sorted(F),"before_o6":sorted(BEFORE),"roots":roots,"supports":[],"seed_cursor":0}
    assert data["roots"]==roots and data["complete_source"] is False
    coverage=Coverage(roots)
    original_rows=data["supports"];data["supports"]=[];seen=set()
    for row in original_rows:
        gain,w=coverage.probe(row)
        if gain:
            data["supports"].append(row);seen.add(json.dumps(row,separators=(",",":")))
            coverage.commit(len(data["supports"]),gain)
    rows,pool=catalog()
    for row in data["supports"]:pool.update(row[2])
    before=sum(bool(t) for t in coverage.values());queries=0;positive=0;unknown=0
    search_started=time.monotonic()
    def save():
        values=coverage.values()
        data.update(candidate_covered=sum(bool(t) for t in values),required=len(roots),
                    coverage=values,candidate_complete=all(values),
                    source_inputs={n:meta(HERE/n) for n in ("recover.py","coverage.cpp")})
        atomic_json(output,data)
    def retain(row,index=None):
        nonlocal positive
        key=json.dumps(row,separators=(",",":"))
        if key in seen:return False
        gain,w=coverage.probe(row)
        if not gain:return False
        assert 0<=w<len(roots)
        try:v.check_cert(set(roots[w]),frozenset(row[0]),row[1:])
        except AssertionError:return False
        if index is not None:v.check_cert(set(roots[index]),frozenset(row[0]),row[1:])
        data["supports"].append(row);seen.add(key)
        coverage.commit(len(data["supports"]),gain);positive+=1
        if positive%16==0:save()
        return True
    try:
        with source_runtime(),Finder(pool,seed=args.seed,local_calls=200000,options=256) as finder:
            for i in range(data.get("seed_cursor",0),len(rows)):
                if time.monotonic()-search_started>=args.seconds/3:break
                oo,axis,old=rows[i];ms=list(old)
                for p in F|frozenset(oo):
                    z=v.ORIENTED[axis][p];ms[z%5]&=~(1<<(z//5))
                retain([oo,axis,ms]);data["seed_cursor"]=i+1
            save()
            print(json.dumps({"phase":"seed","covered":data["candidate_covered"],
                              "originals":len(data["supports"]),"catalog_rows":len(rows)},sort_keys=True),flush=True)
            missing=[i for i,x in enumerate(roots) if not coverage.get(i)]
            random.Random(args.seed).shuffle(missing)
            missing.sort(key=lambda i:bool(holes(frozenset(roots[i]))))
            for index in missing:
                if coverage.get(index):continue
                if time.monotonic()-search_started>=args.seconds or queries>=args.queries:break
                x=frozenset(roots[index]);forced=holes(x)
                preferred=[31,81,93,61,87,95,121,120,124,24,78,116,16,66,79,26,52]
                choices=sorted(forced) if forced else sorted(BOARD-x-BEFORE,key=lambda p:(
                    -sum(p in line for line in d.LINES if not line&BEFORE and len(line&x)==3),
                    preferred.index(p) if p in preferred else len(preferred)+p))[:8]
                for q in choices:
                    remaining=args.seconds-(time.monotonic()-search_started)
                    if remaining<0.05 or queries>=args.queries:break
                    cert=finder.fixed(x,BEFORE|{q},seconds=min(0.3,remaining),growth=2,nodes=100000)
                    queries+=1
                    if cert is not None:
                        retain([sorted(BEFORE|{q}),*cert],index)
                        assert coverage.get(index)
                        break
                else:unknown+=1
                if queries%100==0:
                    save();print(json.dumps({"phase":"search","covered":data["candidate_covered"],
                        "originals":len(data["supports"]),"queries":queries,
                        "seconds":time.monotonic()-search_started},sort_keys=True),flush=True)
                if resource.getrusage(resource.RUSAGE_SELF).ru_maxrss>240*1024:break
    finally:
        save()
        report={"candidate_only":True,"complete_source":False,"before":before,
                "covered":data["candidate_covered"],"required":len(roots),
                "originals":len(data["supports"]),"queries":queries,"unknown_queries_or_roots":unknown,
                "new_originals":positive,"seconds":time.monotonic()-started,
                "peak_rss_kib":resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
                "candidate":meta(output),"mask_count":len(pool),"catalog_rows":len(rows)}
        atomic_json(HERE/"progress.json",report)
        print("SMALL_CANDIDATE_STATUS "+json.dumps(report,sort_keys=True),flush=True)
        payload=gzip.compress(output.read_bytes(),mtime=0)
        print("SMALL_CANDIDATE_GZIP_B64 "+base64.b64encode(payload).decode(),flush=True)

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--seconds",type=float,default=600)
    p.add_argument("--queries",type=int,default=5000)
    p.add_argument("--seed",type=int,default=83101)
    args=p.parse_args()
    with limits():main(args)
