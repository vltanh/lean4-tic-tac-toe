"""Fresh complete forced-source replay. No discovery module or coverage is imported."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse,json,resource,sys,time
from contextlib import contextmanager
from pathlib import Path
import domains as d
sys.path[:0]=[str(d.CASE),str(d.CASE/"strategy_extensions")]
from early81_guard import proof

def rss():
    return next(int(s.split()[1]) for s in Path("/proc/self/status").read_text().splitlines()
                if s.startswith("VmRSS:"))
@contextmanager
def address_limit():
    old=resource.getrlimit(resource.RLIMIT_AS)
    finite=[v for v in old if v!=resource.RLIM_INFINITY]
    resource.setrlimit(resource.RLIMIT_AS,(min([512*1024*1024]+finite),old[1]))
    try:yield
    finally:resource.setrlimit(resource.RLIMIT_AS,old)
def proof_inputs(path):
    paths=[Path(__file__).resolve(),d.HERE/"domains.py",path.resolve(),
           d.CASE/"early81_guard/proof.py"]+[d.CASE/name for name in proof.SHARED]
    return {str(p.relative_to(d.ROOT)):d.meta(p) for p in sorted(set(paths))}

def run(path):
    path=Path(path).resolve();path.relative_to(d.ROOT)
    pins=proof_inputs(path);started=time.monotonic()
    parents=leaves=0;frame_counts={}
    with address_limit(),proof.source_runtime():
        data=d.read(path,max_bytes=8*1024*1024)
        assert set(data)=={"format","books"}
        assert data["format"]=="LAST4-FORCED-H8-BOOKS-V1"
        assert isinstance(data["books"],dict) and set(data["books"])=={"41","83"}
        assert set(d.LINES)==set(map(frozenset,proof.v.LINES))
        for ghost in d.GHOSTS:
            f=d.frame(ghost);books=data["books"][str(ghost)]
            assert isinstance(books,dict) and set(books)==set(map(str,f["parents"]))
            count=0
            for index,x7 in f["parents"].items():
                item=books[str(index)]
                assert isinstance(item,dict) and set(item)=={"reply","node"}
                q=item["reply"]
                assert type(q) is int and q==f["forced"][index]
                assert d.status(x7,f["before"])["holes"]==[q]
                assert q in d.BOARD-x7-f["before"]
                o7=f["before"]|{q};node=item["node"]
                assert isinstance(node,dict) and set(node)=={"x","o","book","unknown"}
                assert node["x"]==sorted(x7) and node["o"]==sorted(o7) and node["unknown"]==[]
                children=tuple(sorted(d.BOARD-x7-o7))
                assert len(children)==111 and isinstance(node["book"],dict)
                assert set(node["book"])==set(map(str,children))
                for xp in children:
                    entry=node["book"][str(xp)]
                    assert isinstance(entry,list) and len(entry)==2
                    r,cert=entry
                    assert type(r) is int and r in d.BOARD-x7-o7-{xp}
                    assert d.flat(cert)
                    x8=x7|{xp};o8=o7|{r}
                    assert len(x8)==len(o8)==8 and not x8&o8
                    state=d.status(x8,o7)
                    assert not state["win"] and not state["holes"] and not state["fork"]
                    assert not proof.v.won(set(x8))
                    # Direct actual replay is mandatory even if virtual/actual O has
                    # already completed a line: no OWIN shortcut proves a pure book.
                    proof.v.check_cert(set(x8),set(o8),cert)
                    leaves+=1;count+=1
                parents+=1
                assert rss()<=240*1024
                if parents%8==0:
                    print(json.dumps({"fresh_parents":parents,"fresh_flat_H8":leaves}),flush=True)
            assert count==6216
            frame_counts[str(ghost)]={"forced_parents":56,"flat_H8_leaves":count}
        assert parents==112 and leaves==12432
        assert rss()<=240*1024
    assert pins==proof_inputs(path)
    report={"format":"LAST4-FORCED-H8-SOURCE-VERIFIED-V1",
            "complete_forced_source":True,"complete_primary_quiet_source":False,
            "complete_earlier_opening":False,"forced_parents":112,
            "flat_H8_leaves":12432,"maximum_source_handoff_round":8,
            "frames":frame_counts,"pins":pins}
    return report,{"seconds":time.monotonic()-started,
                   "peak_rss_kib":resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--source",type=Path,required=True)
    p.add_argument("--report",type=Path)
    a=p.parse_args();report,performance=run(a.source)
    if a.report:d.atomic(a.report,report,immutable=True)
    print(json.dumps({"receipt":report,"performance":performance}),flush=True)
