"""Independent ordinary-game replay of the complete endpoint-zero controller.

All table matchings are rebuilt by the public bulk verifier.  The controller
then checks every X5/X6/X7 history and explicitly constructs every delayed
component response used for the fifty early-four positions.
"""
from argparse import ArgumentParser
from collections import Counter
import gzip
from itertools import combinations
import json
from math import comb
from pathlib import Path
import struct
import sys

HERE=Path(__file__).resolve().parent
PUBLIC=next(p for p in (HERE.parent,HERE.parent/'ordinary-5x5x5',
                       HERE.parents[1]/'ordinary-5x5x5')
            if (p/'three_round/verify.py').is_file())
sys.path.insert(0,str(PUBLIC))
import three_round.verify as v
from three_round.lift_response import lift_response
import bulk_verify.verify as bulk
from domains import B,O3,O4,ALT_B,MAIN_O6,ALT_O6,FRAMES,BOOK_ROOTS,verify as geometry

LINES=tuple(frozenset(line) for line in v.LINES)


def load(path):
    with gzip.open(path,'rt') as source:
        return json.load(source,object_pairs_hook=v.unique_object,
                         parse_constant=bulk.reject_constant)


class Table:
    def __init__(self,label):
        self.label=label
        self.x,self.o=FRAMES[label]
        self.data=load(HERE/(label+'.json.gz'))
        d=self.data
        assert set(d)=={'base_x','base_o','degree','variables','total','covered','supports'}
        assert d['base_x']==sorted(self.x) and d['base_o']==sorted(self.o)
        self.degree=len(self.o)+1-len(self.x)
        assert type(d['degree']) is int and d['degree']==self.degree
        assert self.degree in (1,2,3)
        self.variables=sorted(v.BOARD-self.x-self.o)
        assert d['variables']==self.variables
        self.rank={p:i for i,p in enumerate(self.variables)}
        self.total=comb(len(self.variables),self.degree)
        assert type(d['total']) is int and d['total']==self.total
        assert type(d['covered']) is int and 0<=d['covered']<=self.total
        with gzip.open(HERE/(label+'.coverage.gz'),'rb') as source:
            raw=source.read()
        assert len(raw)==4*self.total
        self.coverage=[p[0] for p in struct.iter_unpack('<I',raw)]
        assert all(0<=p<=len(d['supports']) for p in self.coverage)
        assert sum(bool(p) for p in self.coverage)==d['covered']
        late_path=HERE/(label+'_late.json.gz')
        self.late=v.indexed_book(load(late_path)) if late_path.exists() else {}
        assert set(self.late)=={i for i,p in enumerate(self.coverage) if not p}
        self.rows=[]
        for final_o,axis,masks in d['supports']:
            oo=v.cells(final_o)
            assert self.o<oo and len(oo-self.o)==1
            q=next(iter(oo-self.o))
            self.rows.append([q,[axis,masks]])
        v.max_round=max(v.max_round,len(self.o)+1)

    def lookup(self,x,o):
        assert o==self.o and self.x<=x and len(x)==len(o)+1
        points=sorted(x-self.x)
        assert len(points)==self.degree and set(points)<=set(self.variables)
        code=sum(comb(self.rank[p],j) for j,p in enumerate(points,1))
        token=self.coverage[code]
        q,cert=self.rows[token-1] if token else self.late[code]
        assert q in v.BOARD-x-o
        return q,cert

    def verify_mixed(self):
        """Fresh Python replay when a table has explicit later continuations."""
        data,total=bulk.load_table(HERE/(self.label+'.json.gz'))
        assert data==self.data and total==self.total
        used=set()
        for points in combinations(self.variables,self.degree):
            x=set(self.x)|set(points)
            assert len(x)==len(self.o)+1 and not any(line<=x for line in LINES)
            code=sum(comb(self.rank[p],j) for j,p in enumerate(points,1))
            q,cert=self.lookup(x,self.o)
            assert type(q) is int and q in v.BOARD-x-self.o
            if isinstance(cert,dict):
                v.verify_node(cert,(x,self.o|{q}))
            else:
                v.check_cert(x,self.o|{q},cert)
            if not self.coverage[code]:used.add(code)
        assert used==set(self.late) and v.max_round<=9
        print('Verified mixed table',self.label,self.total,'positions;',
              len(self.late),'explicit later continuations.',flush=True)

    def frontier(self,x,o):
        """Every next X move is one of the verified full-universe entries."""
        assert o==self.o and self.x<=x and len(x)==len(o)
        points=x-self.x
        assert len(points)==self.degree-1 and points<=set(self.variables)
        assert v.BOARD-x-o==set(self.variables)-points


def books():
    result={}
    for label,(x,before) in BOOK_ROOTS.items():
        node=load(HERE/(label+'.json.gz'))
        assert set(node)=={'x','o','book','unknown'} and node['unknown']==[]
        xx,oo=v.cells(node['x']),v.cells(node['o'])
        assert xx==x and before<oo and len(oo-before)==1 and len(oo)==6
        assert len(xx)==6 and not xx&oo
        v.verify_node(node,(xx,oo))
        result[label]=(xx,oo,v.indexed_book(node['book']))
        print('Verified compact book',label,len(node['book']),'X7 replies.',flush=True)
    return result


def guards(tables,main,alt):
    """Replay the exact ordinary responses after each unavoidable early four."""
    counts=Counter()
    roots={}
    for mode,base,o6,inner,forced,normal_label,swapped_label,entries in (
        ('main',B,MAIN_O6,43,81,'main81','main43',main),
        ('alt',ALT_B,ALT_O6,41,83,'alt24_force83','alt24_force41',alt)):
        body=frozenset({24,43,62,81,100} if mode=='main' else {20,41,62,83,104})
        assert body in LINES
        for points,y in entries.items():
            x7=set(base)|set(points);o7=set(o6)|{y}
            assert len(x7)==len(o7)==7 and not x7&o7
            assert all(line&o7 or len(line&x7)<=2 for line in LINES)
            assert not v.won(x7) and not v.won(o7)
            virtual_x=x7|{forced};virtual_o=set(o6)|{inner}
            q,normal=tables[normal_label].lookup(virtual_x,virtual_o)
            assert q==y
            q,swapped=tables[swapped_label].lookup(x7|{inner},set(o6)|{forced})
            assert q==y
            for a in sorted(v.BOARD-x7-o7):
                x8=x7|{a}
                assert not any(line<=x8 for line in LINES)
                if a in (inner,forced):
                    q8=forced if a==inner else inner
                    cert=swapped if a==inner else normal
                    assert q8 in v.BOARD-x8-o7
                    o8=o7|{q8}
                    # O7=y and O8=q8 reach precisely the virtual handoff.
                    assert o8==(set(o6)|{inner,forced,y})-{a}
                    if isinstance(cert,dict):
                        v.verify_node(cert,(x8,o8))
                    else:
                        v.check_cert(x8,o8,cert)
                    counts['retimed continuations']+=1
                    continue
                q8=inner
                assert q8 in v.BOARD-x8-o7
                o8=o7|{q8}
                assert not v.won(o8) and body-o8=={forced} and not body&x8
                # The next move at `forced` equals a virtual table handoff
                # followed by the extra X mark a; construct its actual O9.
                x9=x8|{forced}
                if isinstance(normal,dict):
                    assert v.cells(normal['x'])==virtual_x and v.cells(normal['o'])==o8
                    q9,cert=v.indexed_book(normal['book'])[a]
                    assert not isinstance(cert,dict)
                    counts['transposed H9 book replies']+=1
                else:
                    q9,cert=lift_response(x9,o8,a,normal)
                    counts['lifted H8 replies']+=1
                assert q9 in v.BOARD-x9-o8
                assert not any(line<=x9 for line in LINES)
                v.check_cert(x9,o8|{q9},cert)
                counts['actual O9 responses']+=1
                # Every other legal X9 permits an actual O win. The incidence
                # bound above excludes an earlier X win for every such move.
                for b in sorted(v.BOARD-x8-o8-{forced}):
                    xx=x8|{b}
                    assert forced in v.BOARD-xx-o8
                    assert not any(line<=xx for line in LINES)
                    assert body<=o8|{forced}
                    counts['O9 wins']+=1
            roots[(mode,frozenset(x7))]=frozenset(o7)
            counts[mode+' guards']+=1
    assert counts['main guards']==44 and counts['alt guards']==6
    assert counts['retimed continuations']==100 and counts['actual O9 responses']==5450
    assert counts['lifted H8 replies']+counts['transposed H9 book replies']==5450
    assert counts['O9 wins']==588600
    v.max_round=max(v.max_round,9)
    print('Verified delayed-counter guards:',dict(counts),flush=True)
    return roots


def compose(tables,small,guard_roots,main_guards,alt_guards):
    assert set(tables)==set(FRAMES) and set(small)==set(BOOK_ROOTS)
    assert len(B)==4 and len(O3)==3 and 3 in v.BOARD-B-O3
    assert len(O4)==4 and O4==O3|{3}
    assert all(line&O4 or len(line&B)<=1 for line in LINES)
    assert all(line&(O4|{104}) or len(line&ALT_B)<=2 for line in LINES)
    counts=Counter()
    histories=[0,0,0]

    def body(x7,o6,mode):
        if mode=='main':
            base,inner,forced=B,43,81
            normal,swapped='main81','main43'
            entries=main_guards
            line=frozenset({24,43,62,81,100})
        else:
            base,inner,forced=ALT_B,41,83
            normal,swapped='alt24_force83','alt24_force41'
            entries=alt_guards
            line=frozenset({20,41,62,83,104})
        assert len(x7)==7 and len(o6)==6 and base<=x7 and not x7&o6
        points=tuple(sorted(x7-base))
        if inner in x7 and forced in x7:
            if mode=='alt':
                q7,label=120,'alt24_innercollision'
            elif 120 in x7:
                q7,label=124,'innercollision120'
            else:
                q7,label=120,'innercollision'
            assert q7 in v.BOARD-x7-o6
            tables[label].frontier(x7,o6|{q7})
            counts[label]+=1
        elif inner in x7 or forced in x7:
            q7,label=(forced,swapped) if inner in x7 else (inner,normal)
            assert q7 in v.BOARD-x7-o6
            tables[label].frontier(x7,o6|{q7})
            counts[mode+' inner preemption']+=1
        elif points in entries:
            q7=entries[points]
            assert q7 in v.BOARD-x7-o6
            assert guard_roots[(mode,frozenset(x7))]==o6|{q7}
            counts[mode+' early four']+=1
        else:
            # Exhaustiveness of the early-four enumeration proves there is
            # no X win on X8.  All non-forced X8 moves lose to O8=forced.
            q7=inner
            assert q7 in v.BOARD-x7-o6 and forced in v.BOARD-x7-o6-{q7}
            o7=o6|{q7}
            assert line-o7=={forced} and not line&x7
            tables[normal].lookup(x7|{forced},o7)
            counts[mode+' forced counter']+=1

    for a in sorted(v.BOARD-B-O4):
        histories[0]+=1
        x5=set(B)|{a};q5=104 if a==24 else 24
        assert q5 in v.BOARD-x5-O4
        o5=set(O4)|{q5}
        assert not v.won(x5) and not v.won(o5)
        for b in sorted(v.BOARD-x5-o5):
            histories[1]+=1
            x6=x5|{b}
            assert not v.won(x6)
            label=None;mode=None
            if a==24:
                if b==20:
                    label='alt24_outer20'
                else:
                    q6,mode=20,'alt'
            elif 100 in x6:
                if 120 in x6:
                    label='collision100120'
                else:
                    q6,mode=120,'early100'
            else:
                q6,mode=100,'main'
            if label is not None:
                bx,bo,book=small[label]
                assert bx==x6 and o5<bo and len(bo-o5)==1
                q6=next(iter(bo-o5))
            assert q6 in v.BOARD-x6-o5
            o6=o5|{q6}
            assert not v.won(o6)
            for c in sorted(v.BOARD-x6-o6):
                histories[2]+=1
                x7=x6|{c}
                if label is not None:
                    q7,_=book[c]
                    assert q7 in v.BOARD-x7-o6
                    counts[label]+=1
                elif mode=='early100':
                    tables['early100'].lookup(x7,o6)
                    counts['early100']+=1
                else:
                    body(x7,o6,mode)
    assert histories==[117,13455,1520415]
    assert sum(counts.values())==histories[2]
    assert counts['alt24_outer20']==113 and counts['collision100120']==226
    assert counts['main early four']==264 and counts['alt early four']==12
    assert v.max_round<=9
    print('Verified all ordinary histories:',histories,'routes',dict(counts),flush=True)
    print('Complete defense from X4={0,1,4,57}, O3={33,62,91}, O to move;',
          'choose O4=3; maximum handoff round',v.max_round,flush=True)


def run(selected=None):
    if not __debug__:
        raise SystemExit('Python assertions must be enabled')
    labels=selected or list(FRAMES)
    assert len(labels)==len(set(labels)) and set(labels)<=set(FRAMES)
    tables={label:Table(label) for label in labels}
    paths=[(HERE/(label+'.json.gz'),HERE/(label+'.coverage.gz'))
           for label,table in tables.items() if not table.late]
    if paths:bulk.verify_many(paths)
    for table in tables.values():
        if table.late:table.verify_mixed()
    if selected:
        print('Requested tables verified; the full controller was not requested.',flush=True)
        return
    main,alt=geometry()
    small=books()
    roots=guards(tables,main,alt)
    compose(tables,small,roots,main,alt)


if __name__=='__main__':
    p=ArgumentParser();p.add_argument('--tables',nargs='+',choices=list(FRAMES));a=p.parse_args()
    run(a.tables)
