"""Fresh public replay of one finite H8 group; no discovery code imported."""
if not __debug__: raise RuntimeError("Assertions required.")
import argparse,json,resource,sys,time
from pathlib import Path
import domains as d
sys.path[:0]=[str(d.CASE),str(d.CASE/"strategy_extensions")]
from early81_guard import proof
from three_round import verify as v
HERE=Path(__file__).resolve().parent

def main(a):
    started=time.monotonic();old=resource.getrlimit(resource.RLIMIT_AS)
    cap=min(512<<20,old[1]) if old[1]!=resource.RLIM_INFINITY else 512<<20
    resource.setrlimit(resource.RLIMIT_AS,(cap,old[1]))
    try:
        domain,_=d.load(a.domain,a.candidate)
        g,=[g for g in domain["groups"] if g["reply"]==a.group]
        t=d.read(a.table)
        assert t["format"]=="BROAD-SMALL-H8-GROUP-CANDIDATE-V1"
        assert t["group"]==a.group and t["roots"]==g["roots"]
        assert t["before_o7"]==g["before"] and t["base_x"]==g["base"] and t["degree"]==g["degree"]
        rows,tokens=t["supports"],t["coverage"];before=frozenset(g["before"])
        assert rows and len(tokens)==len(g["roots"])
        assert all(type(z)is int and 1<=z<=len(rows) for z in tokens)
        assert set(tokens)==set(range(1,len(rows)+1))
        for row in rows:
            assert isinstance(row,list) and len(row)==3
            o,axis,ms=row
            assert isinstance(o,list) and o==sorted(set(o)) and len(o)==8
            assert all(type(p)is int and p in d.BOARD for p in o) and before<frozenset(o)
            assert type(axis)is int and axis in range(3)
            assert isinstance(ms,list) and len(ms)==5 and all(type(h)is int and 0<=h<1<<25 for h in ms)
        paths=[HERE/"domains.py",Path(__file__),a.domain,a.candidate,a.table,
               d.CASE/"early81_guard/proof.py",d.CASE/"early81_guard/__init__.py"]
        paths += [d.CASE/n for n in proof.SHARED]
        pins={str(p.resolve().relative_to(d.ROOT)):d.meta(p) for p in sorted(set(paths))}
        assert set(d.LINES)==set(map(frozenset,v.LINES))
        counts={"quiet":0,"four":0};lookup={}
        with proof.response_runtime():
            for i,values in enumerate(g["roots"]):
                x=frozenset(values);row=rows[tokens[i]-1];o=frozenset(row[0]);q,=o-before
                assert len(x)==8 and x<=d.BOARD and not x&o and not v.won(x)
                holes={next(iter(e-x)) for e in map(frozenset,v.LINES) if not e&before and len(e&x)==4}
                assert len(holes)<=1 and (not holes or holes=={q}) and q in d.BOARD-x-before
                v.check_cert(set(x),set(o),row[1:])
                counts["four" if holes else "quiet"]+=1
                lookup[tuple(values)]=q
            bindings=0
            for parent in g["parents"]:
                x=frozenset(parent["x"]);legal=d.BOARD-x-before
                assert len(x)==7 and not x&before and not v.won(x) and len(legal)==111
                for xp in legal:
                    actual=tuple(sorted(x|{xp}));q=lookup[actual]
                    assert q in d.BOARD-frozenset(actual)-before
                    bindings+=1
        assert all(counts[k]==g["counts"].get(k,0) for k in counts)
        assert bindings==111*len(g["parents"])
        for path,pin in pins.items():assert d.meta(d.ROOT/path)==pin
        report={"format":"BROAD-SMALL-H8-GROUP-VERIFIED-V1","complete_group":True,
                "complete_initial_guard":False,"group":a.group,"before_o7":g["before"],
                "h8_positions":len(g["roots"]),"original_allocations":len(rows),
                "fresh_public_checks":len(g["roots"]),"parent_bindings":bindings,
                "parent_count":len(g["parents"]),"counts":counts,
                "pure_flat_leaves_only":True,"maximum_handoff_round":8,"inputs":pins}
        d.atomic(a.output,report,immutable=True)
        print(json.dumps({"group":a.group,"verified":d.meta(a.output),
              "seconds":time.monotonic()-started,
              "peak_rss_kib":resource.getrusage(resource.RUSAGE_SELF).ru_maxrss},sort_keys=True),flush=True)
    finally:resource.setrlimit(resource.RLIMIT_AS,old)

if __name__=="__main__":
    p=argparse.ArgumentParser()
    for name in ("domain","candidate","table","output"):p.add_argument("--"+name,type=Path,required=True)
    p.add_argument("--group",type=int,required=True)
    main(p.parse_args())
