"""Freshly replay the complete conditional fork102 proof archive.

Every run checks all local games, literal later books, fresh transverse
matchings, and every actual ordinary-game route. No discovery oracle is used.
"""
from argparse import ArgumentParser
from array import array
from collections import Counter
from itertools import combinations
import json
from math import comb
from pathlib import Path
import resource
import sys
import subprocess
import tempfile
from time import monotonic

HERE=Path(__file__).resolve().parent
CASE=HERE.parent
sys.path.insert(0,str(CASE))
import three_round.verify as v
from bulk_verify.verify import (verify_many,load_table,write_normalized,
                                unique_object,reject_constant)

B=frozenset({2,22,27,42,52,62,101})
O=frozenset({0,4,21,41,61,72,81,102})
O7=O-{102}
P=frozenset({7,12,17})
FRAMES={
    'main32':(B,O|{32},3,{(7,12,17)}),
    'occupied32':(B|{32},O|{92},2,{(37,47)}),
    'collision92':(B|{32,92},O|{122},1,set()),
}
LINES=tuple(frozenset(e) for e in v.LINES)

def bounded_exact_game_cache():
    """Keep computed whole-game answers while recycling recursive search states."""
    raw=getattr(v.defender,'recursive_solver',v.defender)
    complete={};calls=0
    def exact(edges):
        nonlocal calls
        key=tuple(edges)
        if key not in complete:
            answer=raw(key)
            if len(complete)>=32768:complete.clear()
            complete[key]=answer;calls+=1
            if calls%128==0:raw.cache_clear()
        return complete[key]
    exact.cache_clear=raw.cache_clear
    exact.recursive_solver=raw
    v.defender=exact

def holes(x,o):
    return {next(iter(e-x)) for e in LINES if not e&o and len(e&x)==4}

def forks(x,o):
    triples=[e for e in LINES if not e&o and len(e&x)==3]
    return {next(iter(a&b)) for a,b in combinations(triples,2)
            if a&b and not (a&b)&(x|o)}

def reply9(pair):
    pair=frozenset(pair)
    if 32 in pair:
        a=next(iter(pair-{32}))
        if a in (37,47):return 84-a
        if a==92:return 122
        return 92
    if pair<=P:return next(iter(P-pair))
    return 32

def source_table(pair,p):
    pair=frozenset(pair)
    if 32 not in pair:
        return 'occupied32' if pair<=P and p==32 else 'main32'
    a=next(iter(pair-{32}))
    if a==92 or (a in (37,47) and p==92):return 'collision92'
    return 'occupied32'

def replay(geometry_only=False,mixed=False):
    if not __debug__:raise RuntimeError('Run the independent checker with assertions enabled.')
    replay_started=monotonic()
    resource.setrlimit(resource.RLIMIT_AS,(512<<20,512<<20))
    resource.setrlimit(resource.RLIMIT_CORE,(0,0))
    bounded_exact_game_cache()
    assert not (geometry_only and mixed)
    assert len(LINES)==109 and all(len(a&b)<=1 for a,b in combinations(LINES,2))
    frames={};tables={};late={}
    for label,(b,o,degree,wins) in FRAMES.items():
        assert not b&o and len(b)+degree==len(o)+1==10
        variables=sorted(v.BOARD-b-o);rank={p:i for i,p in enumerate(variables)}
        total=comb(len(variables),degree)
        assert {tuple(sorted(e-b)) for e in LINES if not e&o and len(e-b)<=degree}==wins
        win_indices={sum(comb(rank[p],j) for j,p in enumerate(q,1)) for q in wins}
        frames[label]=(b,o,degree,variables,rank,total,win_indices)
        if not geometry_only:
            path=HERE/('center_fork102_h10_'+label+'.json')
            data=v.load_json(path)
            assert data['base_x']==sorted(b) and data['base_o']==sorted(o)
            assert data['degree']==degree and data['variables']==variables and data['total']==total
            coverage=array('I');coverage.frombytes(path.with_suffix('.coverage').read_bytes())
            if sys.byteorder!='little':coverage.byteswap()
            assert coverage.itemsize==4 and len(coverage)==total
            assert all(value in (0,0xffffffff) or 1<=value<=len(data['supports'])
                       for value in coverage)
            assert sum(value!=0xffffffff for value in coverage)==total-len(wins)
            tables[label]=(data,coverage)

    if not geometry_only and not mixed:
        verify_many([(HERE/('center_fork102_h10_'+label+'.json'),None) for label in FRAMES],
                    fresh_matchings=True)
    elif mixed:
        with tempfile.TemporaryDirectory(prefix='center-fork102-check-') as temporary:
            directory=Path(temporary);executable=directory/'check'
            subprocess.run(['c++','-O3','-std=c++20','-DFIVECUBE_BULK_ALLOW_DEFERRED',
                str(CASE/'bulk_verify/check.cpp'),'-o',str(executable)],check=True)
            for label in FRAMES:
                v.cache.clear();v.verified_nodes.clear();v.local_setup.cache_clear()
                v.defender.cache_clear()
                data,coverage=tables[label]
                source=HERE/('center_fork102_h10_'+label+'.json')
                checked,total=load_table(source);assert checked==data
                v.defender.cache_clear()
                b,o,degree,variables,rank,total,win_indices=frames[label]
                path=HERE/('center_fork102_h10_'+label+'-late.json')
                records=json.loads(path.read_text(),object_pairs_hook=unique_object,
                                   parse_constant=reject_constant)
                missing={str(i) for i,value in enumerate(coverage) if not value}
                assert set(records)==missing
                assert {i for i,value in enumerate(coverage) if value==0xffffffff}==win_indices
                assert data['covered']==total-len(win_indices)-len(records)
                normalized=directory/'table.txt';binary=directory/'coverage.bin'
                write_normalized(data,normalized)
                mixed_coverage=array('I',coverage)
                for key,row in records.items():
                    index=int(key);assert str(index)==key
                    upper=len(variables)-1;remaining=index;extra=[]
                    for k in range(degree,0,-1):
                        while comb(upper,k)>remaining:upper-=1
                        extra.append(variables[upper]);remaining-=comb(upper,k);upper-=1
                    assert remaining==0
                    x=b|frozenset(extra)
                    assert set(row)=={'x','o','reply','certificate','unknown'}
                    assert row['x']==sorted(x) and row['o']==sorted(o) and row['unknown']==[]
                    q=row['reply'];assert type(q)is int and q in v.BOARD-x-o
                    assert isinstance(row['certificate'],dict)
                    v.verify_node(row['certificate'],(x,o|{q}))
                    assert v.max_round<=12
                    late[label,index]=row
                    mixed_coverage[index]=0xfffffffe
                    if len(late)%25==0:
                        v.cache.clear();v.verified_nodes.clear();v.local_setup.cache_clear()
                if sys.byteorder!='little':mixed_coverage.byteswap()
                binary.write_bytes(mixed_coverage.tobytes())
                subprocess.run([str(executable),str(normalized),str(binary),'--fresh-matchings'],check=True)
                print('MIXED TABLE VERIFIED',label,total,'positions',len(records),'complete later books',flush=True)

    # Every genuine X8 fork parent, followed by every legal X9, lands in
    # exactly the declared pair domain. Both possible move orders are covered.
    eighth=sorted(v.BOARD-B-O7-{77,82,102})
    assert len(eighth)==108
    parents=set();histories=0
    for z in eighth:
        x8=B|{z}
        assert len(x8)==8 and not v.won(x8) and not holes(x8,O7)
        assert forks(x8,O7)=={102}
        assert 102 not in x8|O7
        assert not holes(x8,O) and not forks(x8,O)
        for w in v.BOARD-x8-O:
            parents.add(tuple(sorted((z,w))));histories+=1
    universe=v.BOARD-B-O
    expected=set(combinations(sorted(universe),2))-{(77,82)}
    assert parents==expected and len(parents)==5994 and histories==11772

    used={label:set() for label in FRAMES}
    counts=Counter();retimed=0;continued=0;later_routes=0;twelfth_routes=0
    start=monotonic()
    for pair in sorted(parents):
        x9=B|frozenset(pair);q=reply9(pair)
        assert len(x9)==9 and not v.won(x9) and q in v.BOARD-x9-O
        actual_o9=O|{q}
        assert not holes(x9,actual_o9) and not v.won(actual_o9)
        moves=v.BOARD-x9-actual_o9
        assert len(moves)==107
        for p in moves:
            x10=x9|{p};label=source_table(pair,p)
            b,virtual_o9,degree,variables,rank,total,win_indices=frames[label]
            assert b<=x10 and not x10&virtual_o9
            extra=tuple(sorted(x10-b))
            assert len(extra)==degree and set(extra)<=set(variables)
            index=sum(comb(rank[t],j) for j,t in enumerate(extra,1))
            assert index not in win_indices
            used[label].add(index);counts[label]+=1;continued+=1
            virtual_q=next(iter(virtual_o9-O))
            if actual_o9!=virtual_o9:
                retimed+=1
                assert holes(x10,virtual_o9)=={q}
                assert virtual_q in v.BOARD-x10-actual_o9
            if not geometry_only:
                data,coverage=tables[label];token=coverage[index]
                if token==0:
                    assert mixed and (label,index) in late
                    record=late[label,index]
                    assert record['x']==sorted(x10) and record['o']==sorted(virtual_o9)
                    virtual_reply=record['reply'];final_o=virtual_o9|{virtual_reply}
                    assert record['certificate']['x']==sorted(x10)
                    assert record['certificate']['o']==sorted(final_o)
                    later_routes+=1
                    twelfth_routes+=sum(len(c['book']) for _,c in record['certificate']['book'].values()
                                        if isinstance(c,dict))
                else:
                    assert 1<=token<=len(data['supports'])
                    final_o,axis,masks=data['supports'][token-1]
                    final_o=frozenset(final_o)
                    virtual_reply=next(iter(final_o-virtual_o9))
                if actual_o9==virtual_o9:
                    actual_reply=virtual_reply
                else:
                    assert virtual_reply==q
                    actual_reply=virtual_q
                assert actual_reply in v.BOARD-x10-actual_o9
                assert actual_o9|{actual_reply}==final_o
    assert continued==5994*107==641358
    for label,(_,_,_,_,_,total,wins) in frames.items():
        assert used[label]==set(range(total))-wins
    result={'scope':'Conditional post-X8 fork102 family only; no earlier opening controller.',
            'x8_fixed_core':sorted(B),'o7':sorted(O7),'x8_fillers':108,
            'o8_reply':102,'x8_x9_histories':histories,'distinct_x9_parents':len(parents),
            'all_x10_continuations':continued,'retimed_continuations':retimed,
            'routes':dict(counts),'required_table_entries':{k:len(s) for k,s in used.items()},
            'maximum_round':max(10,v.max_round) if late else 10,'table_proofs_checked':not geometry_only,
            'later_books':len(late),'actual_routes_using_later_books':later_routes,
            'additional_x11_continuations':105*later_routes,
            'additional_x12_continuations':twelfth_routes,
            'routing_seconds':round(monotonic()-start,3),
            'replay_seconds':round(monotonic()-replay_started,3)}
    output=HERE/('center-fork102-routing.json' if geometry_only else 'center-fork102-verified.json')
    output.write_text(json.dumps(result,indent=2)+'\n')
    print('GEOMETRY ROUTING VERIFIED' if geometry_only else 'FULL GUARDED FAMILY VERIFIED',
          json.dumps(result,separators=(',',':')),flush=True)
    return result


def verify_archive():
    import gzip
    from hashlib import sha256
    global HERE
    if not __debug__:raise RuntimeError('Run this checker with assertions enabled.')
    if len(sys.argv)!=1:raise SystemExit('This verifier accepts no arguments.')
    resource.setrlimit(resource.RLIMIT_AS,(512<<20,512<<20))
    resource.setrlimit(resource.RLIMIT_CORE,(0,0))
    package=HERE
    archive=package/'strategy.json.gz'
    with gzip.open(archive,'rb') as incoming:
        raw=incoming.read((64<<20)+1)
    assert len(raw)<=64<<20,'Proof archive exceeds the explicit size bound'
    proof=json.loads(raw,object_pairs_hook=unique_object,parse_constant=reject_constant)
    assert isinstance(proof,dict) and set(proof)=={'format','tables','late'}
    assert proof['format']=='ordinary-fork102-v1'
    assert isinstance(proof['tables'],dict) and set(proof['tables'])==set(FRAMES)
    assert isinstance(proof['late'],dict) and set(proof['late'])==set(FRAMES)
    with tempfile.TemporaryDirectory(prefix='fork102-proof-') as temporary:
        HERE=Path(temporary)
        for label,(b,o,degree,_) in FRAMES.items():
            total=comb(125-len(b)-len(o),degree)
            with gzip.open(package/(label+'.coverage.gz'),'rb') as incoming:
                coverage=incoming.read(4*total+1)
            assert len(coverage)==4*total
            stem=HERE/('center_fork102_h10_'+label)
            stem.with_suffix('.json').write_text(json.dumps(proof['tables'][label],separators=(',',':'))+'\n')
            stem.with_suffix('.coverage').write_bytes(coverage)
            (HERE/(stem.name+'-late.json')).write_text(json.dumps(proof['late'][label],separators=(',',':'))+'\n')
        result=replay(mixed=True)
        assert result['table_proofs_checked'] and result['distinct_x9_parents']==5994
        assert result['maximum_round']<=12
    print('PACKAGE VERIFIED strategy.json.gz SHA256',sha256(archive.read_bytes()).hexdigest(),flush=True)

if __name__=='__main__':verify_archive()
