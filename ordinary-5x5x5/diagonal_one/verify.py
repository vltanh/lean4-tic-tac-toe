"""Compose the D1 ordinary strategy from independently replayed tables.

The roots are X={19,63,120,p,a}, O={0,4,33,62,91}, with
p in {24,43,81,100} and a outside the occupied cells and {31,93,124}.
Equal X6 sets are checked once, weighted by their admissible move orders.
No discovery library, search catalogue, or native code is imported.
"""
from argparse import ArgumentParser
from collections import Counter
from itertools import combinations
from math import comb
from pathlib import Path
import array,sys

ROOT=Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT.parent))
from three_round import verify as v
from diagonal_one.storage import read_json,read_coverage
LINESETS=tuple(frozenset(line) for line in v.LINES)
from diagonal_one.verify_post8 import verify as replay_table

O5={0,4,33,62,91};O6=O5|{124};OA=O6|{31};OC=O5|{31,93}
PS=(24,43,81,100)
BASES={'A':{19,63,93,120},'B':{9,61,93,120},'C':{19,63,120,124}}

def mask(xs):return sum(1<<p for p in xs)
def tau(p):
    t=(0,3,2,1,4)
    return 25*t[p//25]+5*t[p//5%5]+t[p%5]
def physical_to_canonical(p):
    x,y,z=p//25,p//5%5,p%5
    return 25*x+5*(4-z)+(4-y)
def holes(x,o):
    return set().union(*(l-x for l in LINESETS if not l&o and len(l&x)>=4))
def key(x):return ','.join(map(str,sorted(x)))

class Table:
    def __init__(self,name,x,o,degree,replay):
        path=ROOT/'tables'/f'post8_{name}.json.gz'
        self.d=read_json(path)
        self.x=v.cells(self.d['base_x']);self.o=v.cells(self.d['base_o'])
        assert self.x==x and self.o==o and self.d['degree']==degree
        assert self.d['variables']==sorted(v.BOARD-x-o)
        if replay:
            replay_table(path)
            assert self.d['covered']==self.d['target']
        self.replayed=replay
        self.rank={p:i for i,p in enumerate(self.d['variables'])}
        self.cv=read_coverage(path)
        assert len(self.cv)==comb(len(self.rank),degree)

    def one(self,x,o):
        assert self.x<=x and self.o==o and len(x)==8 and not x&o and not v.won(x)
        vs=sorted(x-self.x);assert len(vs)==self.d['degree']
        assert set(vs)<=set(self.rank)
        if self.replayed:
            i=sum(comb(self.rank[p],j) for j,p in enumerate(vs,1));token=self.cv[i]
            assert 0<token<=len(self.d['supports']) or token==0xfffffffe

    def all_next(self,x,o):
        assert self.x<=x and self.o==o and len(x)==7 and not x&o and not v.won(x)
        assert len(x-self.x)==self.d['degree']-1 and not holes(x,o)
        assert v.BOARD-x-o<=set(self.rank)
        # The table checks every nonwinning X8. No current live four means
        # that no legal next X move can reach one of its winning exclusions.

def run(ps,replay=True):
    assert ps and set(ps)<=set(PS) and len(ps)==len(set(ps))
    for f in (tau,physical_to_canonical):
        assert {f(p) for p in v.BOARD}==v.BOARD
        assert all(f(f(p))==p for p in v.BOARD)
        assert {frozenset(f(p) for p in l) for l in LINESETS}==set(LINESETS)
    g=physical_to_canonical
    assert {g(p) for p in {4,33,62,91}}=={4,33,62,91}
    assert {g(p) for p in {1,57,120}}=={19,63,120}
    assert {g(p) for p in {0,31,93,124}}==set(PS)
    assert [g(p) for p in (24,100,43,81)]==[0,124,31,93]
    assert {tau(p) for p in O6}==O6 and tau(31)==93 and tau(93)==31
    assert {tau(p) for p in {19,63,120}}=={9,61,120}

    needed={(kind,tau(p) if kind=='B' else p) for p in ps for kind in 'ABC'}
    tables={(kind,p):Table(f'd1_{kind}_{p}',BASES[kind]|{p},OC if kind=='C' else OA,3,replay)
            for kind,p in sorted(needed)}
    pairtables={}
    for p in ps:
        base={19,63,120,p}
        assert all(len(l&base)<=2 for l in LINESETS if not l&O5)
        for l in LINESETS:
            if l&O5 or len(l&base)!=2:continue
            for q in sorted(l-base):
                x=base|(l-{q});oo=O5|{q}
                assert len(x)==6 and all(len(x&m)<=1 for m in LINESETS if not m&oo)
                pairtables[p,q]=Table(f'd1_pair_{p}_{q}',x,oo|{124},2,replay)

    singleton=read_json(ROOT/'singleton_replies.json.gz')
    collisions=read_json(ROOT/'collision_books.json.gz')
    fallbacks=read_json(ROOT/'pair_fallbacks.json.gz')
    commutations=read_json(ROOT/'commutation_books.json.gz')
    exception_rows=read_json(ROOT/'body_forced_exceptions.json.gz')
    commute_by_state={}
    for name,row in exception_rows.items():
        k=(row['kind'],row['case'],mask(row['x7']))
        assert k not in commute_by_state
        commute_by_state[k]=name
    checked=set();conditional=set();counts=Counter();roots=set();descriptions=0

    def repair(row,x,o):
        assert v.cells(row['x'])==x and v.cells(row['o'])==o and row.get('unknown',[])==[]
        q=row['reply'];assert type(q)is int and q in v.BOARD-x-o
        kk=(mask(x),mask(o),q)
        if replay and kk not in checked:
            cert=row['certificate']
            if isinstance(cert,dict):v.verify_node(cert,(x,o|{q}))
            else:v.check_cert(x,o|{q},cert)
            checked.add(kk)

    def commute(kind,p,x,o):
        name=commute_by_state[kind,p,mask(x)]
        if name not in commutations:
            assert not replay
            conditional.add(name)
        else:repair(commutations[name],x,o)

    def collision(kind,p,x,o):
        name=f'{kind}{p}';node=collisions[name]
        bx,bo=v.cells(node['x']),v.cells(node['o'])
        expected={19,63,120,p,93,124 if kind=='C' else 31}
        assert bx==expected and bo==o and bx<x and len(x-bx)==1
        assert o==(O5|{31} if kind=='C' else O6)
        kk=('collision',name)
        if replay and kk not in checked:
            v.verify_node(node,(bx,bo));checked.add(kk)
        xp,=x-bx
        assert str(xp) in node['book']

    for p in ps:
        base={19,63,120,p};available=v.BOARD-base-O5
        initial=available-{31,93,124};assert len(initial)==113
        for a in initial:
            x5=base|{a};assert len(x5)==5 and not v.won(x5)
            roots.add(mask(x5));descriptions+=1
        seen_final={};local=Counter();x6_count=orders=0
        for a,t in combinations(sorted(available),2):
            multiplicity=int(a in initial)+int(t in initial)
            if not multiplicity:continue
            x6=base|{a,t};assert len(x6)==6 and not v.won(x6)
            forced=holes(x6,O5);assert len(forced)<=1
            if forced:
                q,=forced;oo=O5|{q};mode='early'
                assert x6==pairtables[p,q].x
            elif 124 in x6:q=31;oo=O5|{31};mode='endpoint'
            else:q=124;oo=O6;mode='default'
            assert q in v.BOARD-x6-O5 and not holes(x6,oo)
            x6_count+=1;orders+=multiplicity
            for s in sorted(v.BOARD-x6-oo):
                x7=x6|{s};state=(mask(x7),q)
                if state in seen_final:
                    label=seen_final[state];local[label]+=multiplicity;continue
                assert len(x7)==7 and not v.won(x7)
                if mode=='early':
                    if s==124:
                        repair(fallbacks[key(x7)],x7,oo);label='early_four_collision'
                    else:
                        pairtables[p,q].all_next(x7,oo|{124});label='early_four_table'
                elif mode=='endpoint':
                    if s==93:
                        collision('C',p,x7,oo);label='endpoint_collision'
                    elif holes(x7,OC):
                        commute('C',p,x7,oo);label='endpoint_four'
                    else:
                        tables['C',p].all_next(x7,OC);label='endpoint_table'
                elif {31,93}<=x7:
                    collision('A',p,x7,oo);label='inner_collision'
                elif 31 in x7:
                    xx={tau(z) for z in x7};pp=tau(p)
                    if holes(xx,OA):
                        commute('B',pp,xx,O6);label='inner31_four'
                    else:
                        tables['B',pp].all_next(xx,OA);label='inner31_table'
                elif 93 in x7:
                    if holes(x7,OA):
                        commute('A',p,x7,oo);label='inner93_four'
                    else:
                        tables['A',p].all_next(x7,OA);label='inner93_table'
                elif holes(x7,OA):
                    qs=holes(x7,OA);assert len(qs)==1;block,=qs
                    pair=pairtables.get((p,block))
                    if pair is not None and pair.x<=x7:
                        pair.all_next(x7,oo|{block});label='normal_pair_four'
                    else:
                        repair(singleton[key(x7)],x7,oo);label='normal_single_four'
                else:
                    assert 31 in v.BOARD-x7-oo and 93 in v.BOARD-x7-OA
                    assert v.won(OA|{93})
                    tables['A',p].one(x7|{93},OA)
                    label='normal_forces93'
                seen_final[state]=label;local[label]+=multiplicity
        assert x6_count==6667 and orders==113*115
        assert sum(local.values())==113*115*113
        counts.update(local)
        print('D1 case',p,'routed',sum(local.values()),'ordered X5/X6/X7 histories;',dict(local),flush=True)
    assert descriptions==113*len(ps) and sum(counts.values())==descriptions*115*113
    if replay:assert not conditional and v.max_round<=10
    title='VERIFIED D1 ordinary strategy' if replay else 'CONDITIONAL ROUTING ONLY: table certificates not replayed'
    print(title,descriptions,'root descriptions;',len(roots),'distinct five-round positions;',
          sum(counts.values()),'ordered histories;',len(checked),'repair roots;',
          'maximum replayed round',v.max_round,'unbound commutations',sorted(conditional),flush=True)

def main():
    if not __debug__:raise SystemExit('Python assertions are required.')
    run(list(PS))

if __name__=='__main__':main()
