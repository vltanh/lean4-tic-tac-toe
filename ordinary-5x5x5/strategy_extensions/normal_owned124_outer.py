"""Four owned-124 fifth roots entering completed outer and early sources.

The previous complete source theorems are explicit premises. This adapter
checks the new ordinary setup and the exact physical source boundaries.
"""
if not __debug__:
    raise RuntimeError('Assertions required.')
from collections import Counter
from copy import deepcopy
from itertools import product
from pathlib import Path
import argparse
import hashlib
import json
import resource
import sys
import time

ROOT=next(p for p in Path(__file__).resolve().parents
          if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE=ROOT/'ordinary-5x5x5';EXT=CASE/'strategy_extensions'
sys.path[:0]=[str(CASE),str(EXT)]
from alternate_corner_prefix import strategy as alternate
from initial0_prefix import strategy as initial
from corner_prefix import strategy as early
from corner_normal.strategy import image_certificate
import threat_closure_replay as replay
from endpoint0_120.proof import bounded_runtime

BOARD=early.d.BOARD;LINES=early.d.LINES
A=frozenset({0,33,62,91});O5=A|{4}
C=frozenset({1,120,124})
CANONICAL={24:C|{19,100},100:C|{19,24}}
XY=tuple(25*(p//5%5)+5*(p//25)+p%5 for p in range(125))
FORMAT='normal-owned124-outer-v1'
cells,won,holes=early.d.cells,early.d.won,early.d.holes


def image(raw,swapped):
    return frozenset(XY[p] if swapped else p for p in raw)


def roots():
    return {image(x,flip):(q,flip) for q,x in CANONICAL.items() for flip in (False,True)}


def meta(p):
    raw=p.read_bytes()
    return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}


def proof_inputs():
    paths={Path(__file__)}
    for name in ('alternate_corner_prefix','alternate_corner_normal','initial0_prefix',
                 'corner_prefix','corner_normal'):
        paths.update(p for p in (CASE/name).iterdir() if p.is_file())
    paths.update(CASE/name for name in initial.sources.PREMISES)
    paths.update(CASE/name for name in ('endpoint0_120/proof.py','endpoint0_120/domains.py',
        'strategy_extensions/threat_closure_replay.py','strategy_extensions/threat_closure_geometry.py',
        'delayed_counter/response.py','three_round/lift_response.py'))
    return {str(p.relative_to(ROOT)):meta(p) for p in sorted(paths)}


class Family:
    def __init__(self):
        self.inputs=proof_inputs()
        self.alternate=alternate.Family()
        self.initial=initial.Family()
        self.early=self.alternate.early

    def start(self,raw):
        x=cells(raw);q,flip=roots()[x]
        assert len(x)==5 and not x&A and not won(x) and not holes(x,A)
        return {'kind':'setup','reply':4,'x':sorted(x),'o':sorted(O5),
                'counter':q,'swapped':flip}

    def wrap(self,q,child,engine,flip):
        x,o=image(child['x'],flip),image(child['o'],flip)
        reply=XY[q] if flip and q is not None else q
        assert len(x)==len(o) and not x&o and not won(x)
        mode=child['mode']
        if mode=='handoff':
            cert=image_certificate(child['certificate'],XY) if flip else child['certificate']
            return dict(replay.policy_from_certificate(x,o,cert),reply=reply)
        if mode in ('OWIN','DRAW'):
            assert mode!='OWIN' or won(o)
            assert mode!='DRAW' or x|o==BOARD
            return {'kind':mode,'reply':reply,'x':sorted(x),'o':sorted(o)}
        return {'kind':'source','reply':reply,'x':sorted(x),'o':sorted(o),
                'engine':engine,'swapped':flip,'source':deepcopy(child)}

    def advance(self,node,xp):
        x,o=cells(node['x']),cells(node['o'])
        assert len(x)==len(o) and not x&o and not won(x) and not won(o)
        assert type(xp) is int and xp in BOARD-x-o
        if node['kind']=='permanent':
            q,child=replay.actual_policy_result(*replay.policy_reply(node,xp))
            return dict(child,reply=q)
        flip=node['swapped'];p=XY[xp] if flip else xp
        xx=image(x|{xp},flip);oo=image(o,flip)
        assert not won(xx)
        if node['kind']=='setup':
            q=node['counter'];assert image(x,flip)==CANONICAL[q] and oo==O5
            assert not holes(xx,oo)
            if p==q:
                q=31;mode='early124_seventh';engine='early'
                assert early.d.B<=xx and oo|{q}==early.d.E6 and not xx&{31,93}
            else:
                engine='alternate' if q==24 else 'initial';mode='outer_seventh'
                fixed=(alternate.d.B if q==24 else initial.d.B)|{124}
                before=alternate.OUTER_BEFORE if q==24 else initial.d.OUTER
                assert fixed<=xx and oo|{q}==before
            child={'mode':mode,'x':sorted(xx),'o':sorted(oo|{q})}
            return self.wrap(q,child,engine,flip)
        assert node['kind']=='source'
        source=node['source'];engine=node['engine']
        assert image(source['x'],flip)==x and image(source['o'],flip)==o
        module={'alternate':alternate,'initial':initial,'early':early}[engine]
        q,child=module.canonical_advance(source,p,getattr(self,engine))
        return self.wrap(q,child,engine,flip)


def check_step(before,xp,after):
    x,o=cells(before['x']),cells(before['o']);q=after['reply']
    assert cells(after['x'])==x|{xp} and q in BOARD-x-o-{xp}
    assert cells(after['o'])==o|{q} and not won(cells(after['x']))
    assert after['kind']!='OWIN' or won(cells(after['o']))
    if after['kind']=='permanent':replay.check_policy(after)
    return after


def verify():
    begun=time.monotonic();actual=set()
    for direction in product((-1,0,1),repeat=3):
        if next((n for n in direction if n),0)!=1:continue
        for start in product(range(5),repeat=3):
            if all(0<=a+4*b<5 for a,b in zip(start,direction)):
                actual.add(frozenset(sum((start[j]+t*direction[j])*(25,5,1)[j]
                                        for j in range(3)) for t in range(5)))
    assert len(actual)==109 and actual==set(LINES)
    assert all(XY[XY[p]]==p for p in BOARD) and {image(e,True) for e in LINES}==set(LINES)
    assert image(A,True)==A and image(C,True)==C and len(roots())==4
    for x in roots():
        assert all(line&O5 or len(line&x)<=2 for line in LINES)
    counts=Counter();traces=[]
    with bounded_runtime():
        f=Family();pins=f.inputs
        for x in sorted(roots(),key=lambda z:tuple(sorted(z))):
            first=f.start(x)
            for xp in sorted(BOARD-x-O5):
                child=check_step(first,xp,f.advance(first,xp));counts['actual_O6']+=1
                engine=child['engine'];counts[engine+'_entries']+=1
                sx,so=cells(child['source']['x']),cells(child['source']['o'])
                for next_x in sorted(BOARD-cells(child['x'])-cells(child['o'])):
                    p=XY[next_x] if child['swapped'] else next_x
                    xx=sx|{p};assert len(xx)==7 and not xx&so and not won(xx)
                    if engine=='early':
                        assert early.d.B<=xx and so==early.d.E6
                        q,next_state=early.early124_start(xx,f.early)
                        assert cells(next_state['x'])==xx and cells(next_state['o'])==so|{q}
                    else:
                        table=f.alternate.outer if engine=='alternate' else f.initial.outer.outer
                        index=table.index(xx)
                        assert table.base<=xx and so==table.before and 0<=index<len(table.tokens)
                        assert table.tokens[index]!=0xffffffff
                    counts['actual_X7_source_bindings']+=1
                state=child;path=[xp]
                while state['kind'] not in ('permanent','OWIN','DRAW'):
                    p=min(BOARD-cells(state['x'])-cells(state['o']))
                    state=check_step(state,p,f.advance(state,p));path.append(p)
                    assert len(state['o'])<=10
                traces.append({'x5':sorted(x),'moves':path,'round':len(state['o']),'result':state['kind']})
                if state['kind']=='permanent' and not won(cells(state['o'])):
                    p=min(BOARD-cells(state['x'])-cells(state['o']))
                    check_step(state,p,f.advance(state,p));counts['continued_permanent']+=1
        assert proof_inputs()==pins
    assert counts['actual_O6']==460 and counts['actual_X7_source_bindings']==51980
    assert counts['early_entries']==4 and counts['alternate_entries']==counts['initial_entries']==228
    return {'format':FORMAT,'complete_fifth_roots':4,'domain':[sorted(x) for x in roots()],
            'o4':sorted(A),'reply5':4,'maximum_round':10,'bindings':dict(counts),
            'traces':traces,'proof_inputs':pins,'completed_source_theorems_are_explicit_premises':True,
            'large_source_coverage_repeated':False,'seconds':round(time.monotonic()-begun,3),
            'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
            'new_Lean_theorem_claimed':False,'empty_board_claimed':False}


if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--report',type=Path)
    args=parser.parse_args();result=verify();text=json.dumps(result,indent=2)+'\n'
    if args.report:args.report.write_text(text)
    print(text,end='')
