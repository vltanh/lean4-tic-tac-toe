"""Fresh finite-book replay and exact ordinary routing into a published theorem.

No native discovery code is imported.  The complete published initial0_normal
source is hash-bound; this gate does not repeat its 13-million-position replay.
"""
if not __debug__:
    raise RuntimeError('Assertions are required.')
from collections import Counter
from itertools import product
from pathlib import Path
import argparse,hashlib,json,time
from seven_fifth_roots import row as s, data
from corner_normal.tables import bounded_runtime
from three_round import verify as v

HERE=Path(__file__).resolve().parent

def fresh_lines():
    result=set()
    for direction in product((-1,0,1),repeat=3):
        if not any(direction) or next(z for z in direction if z)!=1:continue
        for start in product(range(5),repeat=3):
            points=[tuple(start[j]+i*direction[j] for j in range(3)) for i in range(5)]
            if all(all(0<=c<5 for c in point) for point in points):
                result.add(frozenset(25*x+5*y+z for x,y,z in points))
    assert len(result)==109
    return result

def geometry(labels):
    lines=fresh_lines();assert lines=={frozenset(x) for x in v.LINES}
    assert set(s.G)==s.BOARD and all(s.G[s.G[p]]==p for p in s.BOARD)
    assert {s.image(line) for line in lines}==lines and s.image(s.K)==s.K
    counts=Counter();per_root={}
    for label in labels:
        physical=s.ROOTS[label];f=s.image(physical);h,=s.L-f-{100}
        before=s.K|{0}
        assert len(physical)==5 and not physical&s.K and not v.won(set(physical))
        assert not s.holes(set(physical),set(s.K))
        assert f==s.image(physical) and {19,24,120}<=f
        triples={line for line in lines if not line&before and len(line&f)==3}
        assert triples=={s.L} and s.L-f=={100,h}
        assert all(len(line&f)<=2 for line in lines if not line&before and line!=s.L)
        local=Counter()
        for a in sorted(s.BOARD-f-before):
            x6=f|{a};assert not v.won(set(x6))
            hs=s.holes(set(x6),set(before))
            assert hs==({h} if a==100 else {100} if a==h else set())
            q6=h if a==100 else 100 if a in (h,124) else 124
            o6=before|{q6};assert q6 not in x6|before
            for b in sorted(s.BOARD-x6-o6):
                x7=x6|{b};assert not v.won(set(x7))
                if a==124:
                    assert x6==f|{124} and o6==s.K|{0,100}
                    category='ordinary_h7_book'
                elif a in (100,h) and b==124:
                    category='collision_h8_book' if a==100 else 'commuted_h7_book'
                    if a==100:
                        assert x7==f|{100,124} and 112 not in x7|o6
                        assert all(len(line&x7)<=2 for line in lines if not line&(o6|{112}))
                    else:assert x7==(f|{124})|{h} and o6==s.K|{0,100}
                else:
                    assert s.normal.B<=x7 and len(x7)==7 and not x7&s.normal.C
                    if q6==124:
                        assert o6==s.normal.C;category='published_normal'
                    else:
                        assert s.holes(set(x7),set(s.normal.C))=={q6}
                        assert o6|{124}==s.normal.C|{q6}
                        assert not v.won(set(s.normal.C))
                        category='commuted_published_normal'
                local[category]+=1
        assert sum(local.values())==115*113==12995
        per_root[label]=dict(local);counts.update(local)
    return {'positions':len(labels),'prefix_histories':sum(counts.values()),'routes':dict(counts),'per_root':per_root}

def run(labels,geometry_only=False):
    started=time.monotonic();report=geometry(labels)
    if geometry_only:
        report.update(geometry_only=True,seconds=time.monotonic()-started)
        return report
    files={};adapter=Counter();future_modes=set();future_calls=0;max_round=0
    with bounded_runtime():
        family=s.Family(labels=labels)
        for label in labels:
            for name,book in (('row_'+label+'.json',family.books[label]),('row_collision_book_'+label+'.json',family.collisions[label])):
                assert book.get('unknown',[])==[]
                v.cache.clear();v.verified_nodes.clear();v.max_round=0
                v.verify_node(book,(set(book['x']),set(book['o'])))
                assert v.max_round<=8
                files[name]=data.book_hash(name[:-5])
        source=family.source();source_hashes=source.hashes
        print('BOOKS_AND_SOURCE_BOUND',labels,flush=True)
        for label in labels:
            x5=s.ROOTS[label];q5,node5=s.fifth(x5)
            assert q5==24 and s.actual_state(node5)==(x5,s.K|{24})
            for a in sorted(s.BOARD-x5-(s.K|{q5})):
                q6,node6=s.advance(node5,a,family)
                x6=x5|{a};o6=s.K|{q5,q6}
                assert q6 in s.BOARD-x6-(s.K|{q5})
                assert s.actual_state(node6)==(x6,o6)
                for b in sorted(s.BOARD-x6-o6):
                    q7,node7=s.advance(node6,b,family)
                    x7=x6|{b};o7=o6|{q7}
                    assert q7 in s.BOARD-x7-o6 and s.actual_state(node7)==(x7,o7)
                    assert not v.won(set(x7))
                    adapter[s.status(node7)]+=1
                    signature=(label,s.status(node7))
                    if signature not in future_modes and s.status(node7) not in ('handoff','OWIN'):
                        future_modes.add(signature);current=node7
                        while s.status(current) not in ('handoff','OWIN'):
                            x,o=s.actual_state(current)
                            free=s.BOARD-x-o
                            canonical=current['source'] if current['mode']=='normal' else current
                            mode=canonical['mode']
                            if mode in ('counter31','counter93'):
                                xp=s.G[int(mode[7:])]
                            elif mode in ('source31','source93','collision'):
                                xp=min(free)
                            elif mode in ('only31','only93'):
                                xp=s.G[93 if mode=='only31' else 31]
                            elif mode=='counter':xp=s.G[canonical['forced_x']]
                            elif mode=='dual':xp=s.G[min(s.BOARD-set(canonical['x'])-set(canonical['o'])-{canonical['r'],canonical['s']})]
                            else:raise AssertionError(mode)
                            q,current=s.advance(current,xp,family);future_calls+=1
                            assert q in free-{xp} and s.actual_state(current)==(x|{xp},o|{q})
                            max_round=max(max_round,len(current['o']))
                            assert len(current['o'])<=10
                if a%20==0:print('ADAPTER_PROGRESS',label,a,sum(adapter.values()),flush=True)
            print('ROOT_PASSED',label,12995,flush=True)
        assert sum(adapter.values())==report['prefix_histories']
        source.source.cache_clear()
    report.update(complete=True,maximum_round=10,new_book_reply_count=len(labels)*(113+111),actual_prefix_calls=sum(adapter.values()),adapter_modes=dict(adapter),later_interface_calls=future_calls,later_round_observed=max_round,new_proof_files=files,published_source_hashes=source_hashes,published_source_coverage_repeated=False,seconds=round(time.monotonic()-started,3))
    return report

