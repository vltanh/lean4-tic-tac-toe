"""Complete fresh small-source replay and actual one-response binding gate.

No native search, coverage marker, saved game result or old receipt is used.
The resulting theorem is the source only, not a complete earlier opening.
"""
if not __debug__: raise RuntimeError("Assertions are required.")
import argparse,gc,json,resource,time
from pathlib import Path
from combined_source import Family,d,proof,v,flat,pure_node
from combined_contract import reply_node

def rss_kib():
    path=Path("/proc/self/status")
    if path.is_file():
        for line in path.read_text().splitlines():
            if line.startswith("VmRSS:"):return int(line.split()[1])
    return resource.getrusage(resource.RUSAGE_SELF).ru_maxrss

def check_memory():
    if rss_kib()>240*1024:
        v.local_setup.cache_clear()
        if hasattr(v.defender,"cache_clear"):v.defender.cache_clear()
        gc.collect()
        assert rss_kib()<=240*1024,"Soft memory limit after exact-cache release."

def actual(x,before,compiled):
    o,q,cert=compiled
    assert len(x)==len(before)+1 and len(o)==len(x)
    assert x<=d.BOARD and o<=d.BOARD and not x&o and not v.won(x)
    assert o==before|{q} and q in d.BOARD-x-before and flat(cert)
    holes={next(iter(e-x)) for e in d.LINES if not e&before and len(e&x)==4}
    assert len(holes)<=1 and (not holes or holes=={q})
    v.check_cert(set(x),set(o),cert)
    return "four" if holes else "quiet"

def continued_play(family,node):
    calls=0;virtual_owins=0
    while node["mode"]!="DRAW":
        assert node["mode"]=="pure" and node["remaining"]==0
        x,o=frozenset(node["x"]),frozenset(node["o"])
        assert len(x)==len(o) and not x&o and not v.won(x)
        v.check_cert(set(x),set(o),node["certificate"])
        if v.won(o):virtual_owins+=1
        legal=d.BOARD-x-o
        assert legal
        xp=min(legal);child=family.advance(node,xp)
        assert frozenset(child["x"])==x|{xp}
        if child["mode"]=="DRAW":
            assert child["reply"]is None and frozenset(child["o"])==o
            assert len(child["x"])==63 and len(o)==62
            assert frozenset(child["x"])|o==d.BOARD and not v.won(frozenset(child["x"]))
            assert child["remaining"]==0
        else:
            q=child["reply"]
            assert q in d.BOARD-x-o-{xp}
            assert frozenset(child["o"])==o|{q}
            assert child["mode"]=="pure" and child["remaining"]==0
        calls+=1;node=child
        assert calls<=56
    return calls,virtual_owins

def reject(action):
    try:action()
    except (AssertionError,KeyError,ValueError):return
    raise AssertionError("Invalid source call was accepted.")

def main(a):
    started=time.monotonic();old=resource.getrlimit(resource.RLIMIT_AS)
    cap=min([512<<20]+[n for n in old if n!=resource.RLIM_INFINITY])
    resource.setrlimit(resource.RLIMIT_AS,(cap,old[1]))
    try:
        family=Family(a.root,require_receipt=False)
        pins=family.pins
        assert family.main["roots"]==d.expected_h7()
        assert set(d.LINES)==set(map(frozenset,v.LINES))
        counts={"direct_h7":0,"h8":0,"h8_four":0,"h8_quiet":0,
                "deferred_h7":0,"ordered_h8_bindings":0,
                "continued_pure_calls":0,"draw_playouts":0,
                "virtual_owin_boards_continued":0}
        fixtures=[]
        with proof.response_runtime():
            for i,x in enumerate(family.roots):
                token=family.main["coverage"][i]
                if token:
                    actual(x,d.BEFORE,family.direct[token-1])
                    counts["direct_h7"]+=1
                    if not fixtures:fixtures.append(family.start(x))
                if i%256==0:check_memory()
            assert counts["direct_h7"]==7239
            print("SMALL_DIRECT_H7_REPLAYED 7239",flush=True)
            for q,group in sorted(family.groups.items()):
                g,t=group["geometry"],group["table"]
                before=frozenset(g["before"]);gcounters={"quiet":0,"four":0}
                for i,values in enumerate(g["roots"]):
                    x=frozenset(values);compiled=group["rows"][t["coverage"][i]-1]
                    kind=actual(x,before,compiled)
                    gcounters[kind]+=1;counts["h8"]+=1
                    counts["h8_"+kind]+=1
                    if len(fixtures)<4 and i==0:
                        o,reply,cert=compiled;fixtures.append(pure_node(x,o,cert,reply))
                    if i%256==0:check_memory()
                assert all(gcounters[k]==g["counts"].get(k,0) for k in gcounters)
                print("SMALL_H8_GROUP_REPLAYED "+json.dumps(
                    {"group":q,"positions":len(g["roots"]),"counts":gcounters},
                    sort_keys=True),flush=True)
            assert counts["h8"]==47147
            assert counts["h8_four"]==59 and counts["h8_quiet"]==47088

            for index,x in enumerate(family.roots):
                node=family.start(x);q=node["reply"]
                assert frozenset(node["x"])==x
                assert q in d.BOARD-x-d.BEFORE
                assert frozenset(node["o"])==d.BEFORE|{q}
                exported_q,exported=reply_node(family,x)
                assert exported_q==q and exported["x"]==node["x"] and exported["o"]==node["o"]
                token=family.main["coverage"][index]
                if token:
                    o,expected,cert=family.direct[token-1]
                    assert node==pure_node(x,o,cert,expected) and exported==node
                    continue
                counts["deferred_h7"]+=1
                assert node==family._book(index) and node["remaining"]==1
                group=family.groups[q];before=frozenset(group["geometry"]["before"])
                assert before==d.BEFORE|{q}
                legal=d.BOARD-x-before;assert len(legal)==111
                assert exported["mode"]=="book" and exported["remaining"]==1
                book=exported["node"]
                assert set(book)=={"x","o","book","unknown"} and book["unknown"]==[]
                assert book["x"]==node["x"] and book["o"]==node["o"]
                assert set(book["book"])=={str(p) for p in legal}
                for xp in sorted(legal):
                    xx=x|{xp};i=group["lookup"][tuple(sorted(xx))]
                    oo,qq,cert=group["rows"][group["table"]["coverage"][i]-1]
                    child=family.advance(node,xp)
                    # These exact actual leaves were all freshly checked above.
                    assert child==pure_node(xx,oo,cert,qq)
                    assert book["book"][str(xp)]==[qq,cert]
                    assert before<oo and oo-before=={qq}
                    counts["ordered_h8_bindings"]+=1
            assert counts["deferred_h7"]==638
            assert counts["ordered_h8_bindings"]==70818
            for node in fixtures:
                n,w=continued_play(family,node)
                counts["continued_pure_calls"]+=n
                counts["virtual_owin_boards_continued"]+=w
                counts["draw_playouts"]+=1
            assert counts["draw_playouts"]==4
            reject(lambda:family.start(d.BASE))
            index=min(family.parents);book=family._book(index)
            reject(lambda:family.advance(book,min(frozenset(book["o"]))))
            altered=dict(book);altered["remaining"]=0
            xp=min(d.BOARD-frozenset(book["x"])-frozenset(book["o"]))
            reject(lambda:family.advance(altered,xp))
            altered=dict(book);altered["o"]=sorted(d.BEFORE)
            reject(lambda:family.advance(altered,xp))
            check_memory()
        assert family.proof_inputs()==pins,"Proof input changed during replay."
        report={"format":"BROAD-SMALL-MIXED-VERIFIED-V1",
                "complete_source":True,"complete_initial_guard":False,
                "h7_positions":7877,"direct_h7":7239,"deferred_h7":638,
                "h8_positions":47147,"ordered_h8_bindings":70818,
                "pure_semantics":True,"maximum_handoff_round":8,
                "original_h7_allocations":len(family.direct),
                "original_h8_allocations":sum(len(g["rows"]) for g in family.groups.values()),
                "fresh_public_certificate_checks":7239+47147,
                "fresh_source_replay":True,"actual_parent_binding_gate":True,
                "counts":counts,"proof_inputs":pins}
        d.atomic(family.root/"verified.json",report,immutable=True)
        print("SMALL_MIXED_VERIFIED "+json.dumps(
            {"receipt":d.meta(family.root/"verified.json"),"counts":counts,
             "seconds":time.monotonic()-started,
             "peak_rss_kib":resource.getrusage(resource.RUSAGE_SELF).ru_maxrss},
            sort_keys=True),flush=True)
    finally:
        resource.setrlimit(resource.RLIMIT_AS,old)

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--root",type=Path,required=True)
    main(p.parse_args())
