"""Three initially forced owned-124 fifth roots in the O4=0 frame.

The complete published row and uniform-exception theorems remain explicit
premises. The finite gate checks the new ordinary exchanges and interfaces.
"""
if not __debug__:
    raise RuntimeError('Assertions must remain enabled.')

from collections import Counter
from copy import deepcopy
from itertools import combinations, product
from pathlib import Path
import argparse
import hashlib
import json
import resource
import sys
import time

ROOT = next(p for p in Path(__file__).resolve().parents
            if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE = ROOT/'ordinary-5x5x5'
EXT = CASE/'strategy_extensions'
sys.path[:0] = [str(CASE), str(EXT)]
from forced_fifth121 import strategy as row121
from forced_fifth_neighbors import strategy as neighbors
import uniform_endpoint_exception as uniform
import threat_closure_replay as replay
from endpoint0_120.proof import bounded_runtime

BOARD = frozenset(range(125))
LINES = tuple(map(frozenset, row121.v.LINES))
C = frozenset({1,120,124})
A = frozenset({0,33,62,91})
ROW = frozenset({120,121,122,123,124})
HOLES = (121,122,123)
FORMAT = 'normal-owned124-forced-v1'


def cells(raw, size=None):
    values = list(raw)
    assert all(type(p) is int and p in BOARD for p in values)
    assert len(values) == len(set(values)) and (size is None or len(values) == size)
    return frozenset(values)


def won(x):
    return any(line <= x for line in LINES)


def holes(x,o):
    return {next(iter(line-x)) for line in LINES if not line&o and len(line&x)==4}


def root_x(h):
    assert h in HOLES
    return C | (ROW-{h})


def meta(path):
    data = path.read_bytes()
    return {'bytes':len(data),'sha256':hashlib.sha256(data).hexdigest()}


def proof_inputs():
    paths = {Path(__file__)}
    for name in ('forced_fifth121','forced_fifth_neighbors'):
        paths.update(p for p in (CASE/name).iterdir() if p.is_file())
    prior = EXT/'uniform_endpoint_exception_replay.json'
    record = json.loads(prior.read_text(), object_pairs_hook=row121.v.unique_object)
    assert record['complete_exceptional_fifth_roots'] == 117
    assert record['latest_ordinary_handoff_or_actual_win'] == 10
    for name,digest in record['proof_inputs'].items():
        p = CASE/name
        assert hashlib.sha256(p.read_bytes()).hexdigest() == digest
        paths.add(p)
    paths.add(prior)
    paths.update(CASE/name for name in ('bulk_verify/verify.py','bulk_verify/check.cpp',
        'three_round/verify.py','four_round/verify.py','endpoint0_120/proof.py',
        'endpoint0_120/domains.py'))
    return {str(p.relative_to(ROOT)):meta(p) for p in sorted(paths)}


def row_initial(h):
    return row121.initial() if h == 121 else neighbors.initial(h)


class Family:
    def __init__(self):
        self.inputs = proof_inputs()
        self.uniform = uniform.Family()
        self.rows = {}

    def row(self,h):
        if h not in self.rows:
            self.rows[h] = row121.Family() if h == 121 else neighbors.Family(h)
        return self.rows[h]

    def start(self,raw):
        x = cells(raw,5)
        h, = [h for h in HOLES if x == root_x(h)]
        assert not x&A and holes(x,A) == {h} and not won(x)
        return {'kind':'first_block','reply':h,'hole':h,'x':sorted(x),'o':sorted(A|{h})}

    def adopt(self,child,engine,h,q):
        x,o = cells(child['x']),cells(child['o'])
        assert len(x)==len(o) and not x&o and not won(x) and q in o
        kind = child.get('kind', child.get('mode'))
        if kind in ('OWIN','DRAW'):
            assert kind != 'OWIN' or won(o)
            assert kind != 'DRAW' or x|o == BOARD
            return {'kind':kind,'reply':q,'x':sorted(x),'o':sorted(o)}
        if kind == 'handoff':
            return dict(replay.policy_from_certificate(x,o,child['certificate']),reply=q)
        if kind == 'permanent':
            return dict(deepcopy(child),reply=q)
        return {'kind':engine,'reply':q,'hole':h,'x':sorted(x),'o':sorted(o),
                'source':deepcopy(child)}

    def advance(self,node,xp):
        x,o = cells(node['x']),cells(node['o'])
        assert len(x)==len(o) and not x&o and not won(x) and not won(o)
        assert type(xp) is int and xp in BOARD-x-o
        xx=x|{xp};assert not won(xx)
        kind=node['kind']
        if kind=='permanent':
            q,child=replay.actual_policy_result(*replay.policy_reply(node,xp))
            return dict(child,reply=q)
        h=node['hole']
        if kind=='first_block':
            assert node==self.start(x) and not holes(xx,o)
            if xp!=4:
                q5,old=row_initial(h)
                assert q5==h and cells(old['x'])==x
                q,child=row121.advance(old,xp,None) if h==121 else neighbors.advance(old,xp)
                assert q==0 and cells(child['x'])==xx and cells(child['o'])==o|{4}
                return self.adopt(child,'row',h,4)
            a,b=sorted(x-C)
            old=uniform.initial(a)
            assert cells(old['x'])==uniform.BASE|{a} and old['reply']==20
            child=uniform.advance(old,b,self.uniform)
            assert child['reply']==h and cells(child['x'])==xx and cells(child['o'])==o|{20}
            return self.adopt(child,'uniform',h,20)
        assert kind in ('row','uniform')
        old=node['source']
        assert cells(old['x'])==x and cells(old['o'])==o
        if kind=='uniform':
            child=uniform.advance(old,xp,self.uniform)
            return self.adopt(child,'uniform',h,child['reply'])
        f=None if old['mode']=='prefix' else self.row(h)
        q,child=row121.advance(old,xp,f) if h==121 else neighbors.advance(old,xp,f)
        return self.adopt(child,'row',h,q)


def check_step(before,xp,after):
    x,o=cells(before['x']),cells(before['o'])
    q=after['reply'];xx,oo=cells(after['x']),cells(after['o'])
    assert xx==x|{xp} and q in BOARD-xx-o and oo==o|{q}
    assert not won(xx)
    assert after['kind']!='OWIN' or won(oo)
    if after['kind']=='permanent':
        replay.check_policy(after)
    return after


def verify():
    begun=time.monotonic()
    actual=set()
    for direction in product((-1,0,1),repeat=3):
        if next((n for n in direction if n),0)!=1:
            continue
        for start in product(range(5),repeat=3):
            if all(0<=a+4*b<5 for a,b in zip(start,direction)):
                actual.add(frozenset(sum((start[j]+t*direction[j])*(25,5,1)[j]
                                        for j in range(3)) for t in range(5)))
    assert len(actual)==109 and actual==set(LINES)
    roots={C|set(extra) for extra in combinations(sorted(BOARD-C-A),2)
           if holes(C|set(extra),A)}
    assert roots=={root_x(h) for h in HOLES}
    counts=Counter();traces=[]
    with bounded_runtime():
        f=Family();pins=f.inputs
        for x in sorted(roots,key=lambda z:tuple(sorted(z))):
            first=f.start(x);h=first['hole']
            assert all(line&cells(first['o']) or len(line&x)<=1 for line in LINES)
            for xp in sorted(BOARD-x-cells(first['o'])):
                child=check_step(first,xp,f.advance(first,xp))
                counts['actual_O6']+=1;counts[child['kind']+'_exchanges']+=1
                for next_x in sorted(BOARD-cells(child['x'])-cells(child['o'])):
                    check_step(child,next_x,f.advance(child,next_x))
                    counts['actual_O7']+=1
                state=child;path=[xp]
                while state['kind'] not in ('permanent','OWIN','DRAW'):
                    p=min(BOARD-cells(state['x'])-cells(state['o']))
                    state=check_step(state,p,f.advance(state,p));path.append(p)
                    assert len(state['o'])<=10
                traces.append({'hole':h,'moves':path,'result':state['kind'],'round':len(state['o'])})
                if state['kind']=='permanent' and not won(cells(state['o'])):
                    p=min(BOARD-cells(state['x'])-cells(state['o']))
                    check_step(state,p,f.advance(state,p));counts['continued_permanent']+=1
        assert f.inputs==proof_inputs()==pins
    assert counts['actual_O6']==345 and counts['row_exchanges']==342
    assert counts['uniform_exchanges']==3 and counts['actual_O7']==38985
    return {'format':FORMAT,'complete_fifth_roots':3,'domain':[sorted(root_x(h)) for h in HOLES],
            'o4':sorted(A),'maximum_round':10,'bindings':dict(counts),
            'traces':traces,'proof_inputs':pins,
            'completed_source_theorems_are_explicit_premises':True,
            'large_source_coverage_repeated':False,'seconds':round(time.monotonic()-begun,3),
            'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
            'new_Lean_theorem_claimed':False,'empty_board_claimed':False}


if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--report',type=Path)
    args=parser.parse_args();result=verify();text=json.dumps(result,indent=2)+'\n'
    if args.report:
        args.report.write_text(text)
    print(text,end='')
