"""Independent complete ordinary defenses for sixteen canonical D2 roots.

All X6 and X7 choices are checked. Universal post-X8 tables are replayed
independently, and a no-four check proves that their X-win exclusions cannot
occur along the selected earlier moves. No discovery library is imported.
"""
from collections import Counter
from itertools import combinations
from math import comb
from pathlib import Path
import array,json,sys
ROOT=Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT.parent))
from three_round import verify as v
from storage import read_json,read_coverage
LINESETS=tuple(frozenset(line) for line in v.LINES)
from verify_post8 import verify as replay_table
from verify_filtered_d2_c import verify as replay_filtered,triggers_for

O5={0,4,33,62,91};O6=O5|{124};OA=O6|{31};OC=O5|{31,93}
P=[20,41,83,104];Q=[24,43,81,100]
def tau(p):
    t=[0,3,2,1,4];return 25*t[p//25]+5*t[p//5%5]+t[p%5]
def physical_to_canonical(p):
    x,y,z=p//25,p//5%5,p%5
    return 25*(4-z)+5*y+(4-x)
def four(x,o):return any(len(line&x)>=4 for line in LINESETS if not line&o)

class Table:
    def __init__(self,kind,p,q,check_tables=True):
        path=ROOT/'tables'/f'{"filtered_" if kind=="C" else ""}post8_d2_{kind}_{p}_{q}.json.gz'
        self.d=read_json(path)
        if check_tables:(replay_filtered if kind=='C' else replay_table)(path)
        self.x=v.cells(self.d['base_x']);self.o=v.cells(self.d['base_o'])
        expected={'A':{57,79,93,120},'B':{29,67,93,120},'C':{57,79,120,124}}[kind]|{p,q}
        assert self.x==expected and self.o==(OC if kind=='C' else OA)
        assert self.d['degree']==2
        if check_tables:assert self.d['covered']==self.d['target']
        self.rank={p:i for i,p in enumerate(self.d['variables'])}
        self.cv=read_coverage(path)
        self.triggers=triggers_for(self.x,self.o) if kind=='C' else set()
    def one(self,x,o):
        assert self.x<=x and o==self.o and len(x)==8 and not v.won(x)
        a,b=sorted(self.rank[p] for p in x-self.x);token=self.cv[a+comb(b,2)]
        assert 0<token<=len(self.d['supports'])
    def all_next(self,x,o):
        assert self.x<=x and o==self.o and len(x)==7 and not x&o
        assert len(x-self.x)==1 and not four(x,o)
        assert not (x-self.x)&self.triggers
        # Every legal next X belongs to the table variable domain. As there
        # is no current live four, none can be one of the winning sentinels.
        assert (v.BOARD-x-o)<=set(self.rank)

def check_reply(row,x,o):
    assert v.cells(row['x'])==x and v.cells(row['o'])==o and row.get('unknown',[])==[]
    q=row['reply'];assert type(q)is int and q in v.BOARD-x-o
    cert=row['certificate'];oo=o|{q}
    if isinstance(cert,dict):v.verify_node(cert,(x,oo))
    else:v.check_cert(x,oo,cert)

def run(check_tables=True):
    h=physical_to_canonical
    assert {h(p) for p in v.BOARD}==v.BOARD and all(h(h(p))==p for p in v.BOARD)
    assert {frozenset(h(p) for p in l) for l in LINESETS}==set(LINESETS)
    assert {h(p) for p in {4,33,62,91}}=={4,33,62,91}
    assert {h(p) for p in {1,57,120}}=={57,79,120}
    assert {h(p) for p in {0,31,93,124}}==set(P)
    assert {h(p) for p in {24,43,81,100}}==set(Q)
    assert [h(p) for p in [104,20,83,41]]==[0,124,31,93]
    assert {tau(p) for p in v.BOARD}==v.BOARD
    assert {frozenset(tau(p) for p in l) for l in LINESETS}==set(LINESETS)
    assert {tau(p) for p in O6}==O6 and tau(31)==93 and tau(93)==31
    tables={(k,p,q):Table(k,p,q,check_tables) for k in 'ABC' for p in P for q in Q}
    guards=read_json(ROOT/'guard_replies.json.gz')
    collisions=read_json(ROOT/'collision_replies.json.gz')
    preemptions=read_json(ROOT/'preemption_replies.json.gz')
    preempt_keys={','.join(map(str,sorted(tables['C',p,q].x|{s}))) for p in P for q in Q for s in tables['C',p,q].triggers}
    assert len(preempt_keys)==174 and set(preemptions)==preempt_keys
    checked=set();counts=Counter();roots=0
    def repair(row,x,o):
        key=(tuple(sorted(x)),tuple(sorted(o)))
        if key not in checked:check_reply(row,x,o);checked.add(key)
    for p in P:
        for q in Q:
            x5={57,79,120,p,q};assert len(x5)==5 and not x5&O5 and not v.won(x5)
            assert all(len(x5&l)<=2 for l in LINESETS if not l&O5)
            roots+=1
            for t in sorted(v.BOARD-x5-O5):
                x6=x5|{t};assert not v.won(x6)
                o6=O5|{31 if t==124 else 124};assert not x6&o6
                for s in sorted(v.BOARD-x6-o6):
                    x7=x6|{s};assert not v.won(x7)
                    if t==124:
                        if s==93:
                            repair(collisions[f'C_{p}_{q}'],x7,o6);counts['endpoint_collision']+=1
                        elif s in tables['C',p,q].triggers:
                            key=','.join(map(str,sorted(x7)))
                            repair(preemptions[key],x7,o6);counts['endpoint_preemption']+=1
                        else:
                            tables['C',p,q].all_next(x7,OC);counts['endpoint_post8']+=1
                    elif {31,93}<=x7:
                        repair(collisions[f'A_{p}_{q}'],x7,o6);counts['inner_collision']+=1
                    elif 31 in x7:
                        xx={tau(a) for a in x7};pp,qq=tau(p),tau(q)
                        if four(xx,O6):
                            z=next(iter(xx-{29,67,93,120,pp,qq}))
                            assert pp==41 and z in {15,119}
                            repair(collisions[f'B_{qq}_{z}'],xx,O6);counts['inner31_four']+=1
                        else:
                            tables['B',pp,qq].all_next(xx,OA);counts['inner31_post8']+=1
                    elif 93 in x7:
                        tables['A',p,q].all_next(x7,OA);counts['inner93_post8']+=1
                    elif four(x7,OA):
                        key=','.join(map(str,sorted(x7)))
                        repair(guards[key],x7,o6);counts['normal_forced_block']+=1
                    else:
                        assert 31 not in x7|o6 and 93 not in x7|OA
                        assert v.won(OA|{93}) and not four(x7,OA)
                        tables['A',p,q].one(x7|{93},OA)
                        counts['normal_force93']+=1
    assert roots==16 and sum(counts.values())==16*115*113
    assert counts['endpoint_collision']==16 and counts['inner_collision']==32
    assert counts['inner31_four']==16 and counts['normal_forced_block']==144
    assert counts['endpoint_preemption']==174 and counts['endpoint_post8']==1618
    assert v.max_round<=8
    print('VERIFIED D2 ordinary strategy:' if check_tables else 'ROUTING CHECK ONLY (tables not certified):',roots,'five-round roots,',sum(counts.values()),
          'X6/X7 histories, handoff by round8',dict(counts),'distinct repair states',len(checked),flush=True)

if __name__=='__main__':
    if not __debug__:raise SystemExit('Assertions must be enabled')
    run()
