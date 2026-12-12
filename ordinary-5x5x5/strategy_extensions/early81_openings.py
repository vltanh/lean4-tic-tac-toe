"""Two complete third positions from an exact reversal of O4 and O5.

The large published initially-owned-zero and both-corner continuations are
explicit pinned premises. The new guard packages have independent full gates.
"""
if not __debug__:
    raise RuntimeError('Assertions are required.')

from collections import Counter
from itertools import product
from pathlib import Path
from time import monotonic
import argparse, hashlib, json, resource, subprocess, sys

ROOT=next(p for p in Path(__file__).resolve().parents
          if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE=ROOT/'ordinary-5x5x5';EXT=CASE/'strategy_extensions'
sys.path[:0]=[str(CASE),str(EXT)]
from initial0_prefix import strategy as initial, verify as initial_verify
from corner_prefix import strategy as corner, verify as corner_verify
from corner_normal import strategy as transport
from early81_guard import strategy as guard
from early81_swapped43 import guard43_strategy as last, guard43_verify as last_verify
import normal_pair24_openings as current

BOARD=last.BOARD;O2=frozenset({33,62});O3=O2|{4};K=O3|{91}
F=frozenset({0,1,81,91});NEW_THIRDS=frozenset(map(frozenset,({0,1,81},{0,1,41})))
FORMAT='early81-opening-continuations-v1'
meta=last.meta;won=last.v.won


def cells(raw):
    assert isinstance(raw,(list,tuple,set,frozenset))
    return frozenset(last.v.cells(list(raw)))


def xy(p):return 25*(p//5%5)+5*(p//25)+p%5
MOTION=tuple(xy(p) for p in range(125))
def image(x,flip):return frozenset(xy(p) if flip else p for p in x)


def proof_inputs():
    result={str(Path(__file__).relative_to(ROOT)):meta(Path(__file__))}
    def add(path,pin=None):
        actual=meta(path);assert pin is None or actual==pin
        rel=str(path.relative_to(ROOT));assert rel not in result or result[rel]==actual
        result[rel]=actual
    for bindings in (initial_verify.snapshot(),corner_verify.snapshot()):
        for name,digest in bindings.items():
            path=CASE/name;assert meta(path)['sha256']==digest;add(path)
    for bindings in (current.proof_inputs(),guard.proof_inputs(),last.proof_inputs()):
        for rel,pin in bindings.items():add(ROOT/rel,pin)
    for name in ('normal_pair24_openings.py','normal_pair24_openings_replay.json'):
        add(EXT/name)
    for path in (CASE/'early81_guard/verified.json',CASE/'early81_swapped43/guard43_verified.json'):
        report=last.load(path);assert report['complete'] is True;add(path)
    return dict(sorted(result.items()))


def check_step(parent,xp,child):
    x,o=cells(parent['x']),cells(parent['o']);xx,oo=cells(child['x']),cells(child['o']);q=child['reply']
    assert type(xp)is int and xp in BOARD-x-o and xx==x|{xp} and not won(xx)
    if q is None:
        assert child['kind']=='DRAW' and xx|oo==BOARD and oo==o
    else:
        assert type(q)is int and q in BOARD-xx-o and oo==o|{q}
        assert len(xx)==len(oo) and not xx&oo
        if parent['kind']!='permanent':assert len(oo)<=10
    if child['kind']=='OWIN':assert won(oo)
    if child['kind']=='permanent':last.v.check_cert(set(xx),set(oo),child['certificate'])
    return child


class Family:
    def __init__(self):
        self.inputs=proof_inputs();self.guard=guard.Family();self.last=last.Family()
        self._initial=self._corner=None

    def start(self,raw):
        x=cells(raw);assert x in NEW_THIRDS and not x&O2
        return {'kind':'third','reply':4,'x':sorted(x),'o':sorted(O3),'flip':41 in x}

    def adopt(self,source,inner,q,flip=False):
        x,o=image(cells(inner['x']),flip),image(cells(inner['o']),flip)
        kind=inner.get('kind',inner.get('mode'))
        reply=xy(q) if flip and q is not None else q
        if kind in ('handoff','permanent'):
            cert=transport.image_certificate(inner['certificate'],MOTION) if flip else inner['certificate']
            last.v.check_cert(set(x),set(o),cert)
            return {'kind':'permanent','reply':reply,'x':sorted(x),'o':sorted(o),'certificate':cert}
        if kind in ('OWIN','DRAW'):
            assert won(o) if kind=='OWIN' else x|o==BOARD
            return {'kind':kind,'reply':reply,'x':sorted(x),'o':sorted(o)}
        assert source in ('guard','last','initial','corner')
        return {'kind':'delegate','reply':reply,'x':sorted(x),'o':sorted(o),
                'source':source,'flip':flip,'inner':inner}

    def advance(self,parent,xp):
        x,o=cells(parent['x']),cells(parent['o']);kind=parent['kind']
        assert type(xp)is int and xp in BOARD-x-o and not won(x) and not won(o)
        xx=x|{xp};assert not won(xx)
        if kind=='third':
            assert parent==self.start(x)
            flip=parent['flip']
            if xp==91:
                q=xy(20) if flip else 20
                result={'kind':'swapped_fourth','reply':q,'x':sorted(xx),'o':sorted(o|{q}),'flip':flip}
            else:
                result={'kind':'old_fourth','reply':91,'x':sorted(xx),'o':sorted(K)}
        elif kind=='old_fourth':
            assert o==K and len(x)==4 and any(t<=x for t in NEW_THIRDS)
            if 120 not in xx:
                assert 120 in BOARD-xx-o and won(o|{120})
                result={'kind':'OWIN','reply':120,'x':sorted(xx),'o':sorted(o|{120})}
            else:
                assert {0,1,120}<=xx
                if 124 in xx:q,inner=corner.start(xx,None);source='corner'
                else:q,inner=initial.start(xx,None);source='initial'
                result=self.adopt(source,inner,q)
        elif kind=='swapped_fourth':
            flip=parent['flip'];cx=image(xx,flip)
            assert image(x,flip)==F and image(o,flip)==O3|{20}
            p,=cx-F
            if p==43:
                inner=self.last.start(sorted(cx));result=self.adopt('last',inner,inner['reply'],flip)
            else:
                inner=self.guard.start(sorted(cx))
                assert cells(inner['x'])==cx and cells(inner['o'])==last.O4|{43}
                assert inner['reply']==20
                # Preserve the exact inner start node; only the actual outer
                # reply is changed by reversing the two preceding O moves.
                result=self.adopt('guard',inner,43,flip)
        elif kind=='delegate':
            source,flip,inner=parent['source'],parent['flip'],parent['inner']
            assert image(cells(inner['x']),flip)==x and image(cells(inner['o']),flip)==o
            p=xy(xp) if flip else xp
            if source in ('guard','last'):
                child=(self.guard if source=='guard' else self.last).advance(inner,p);q=child['reply']
            elif source=='initial':
                assert not flip
                if self._initial is None:self._initial=initial.Family()
                q,child=initial.advance(inner,p,self._initial)
            else:
                assert source=='corner' and not flip
                if self._corner is None:self._corner=corner.Family()
                q,child=corner.advance(inner,p,self._corner)
            result=self.adopt(source,child,q,flip)
        else:
            assert kind=='permanent'
            q,cert=last.response.defensive_response(xx,o,xp,parent['certificate'])
            if q is None:
                assert cert=='DRAW' and xx|o==BOARD
                result={'kind':'DRAW','reply':None,'x':sorted(xx),'o':sorted(o)}
            else:
                oo=o|{q};result={'kind':'OWIN' if won(oo) else 'permanent',
                    'reply':q,'x':sorted(xx),'o':sorted(oo)}
                if result['kind']=='permanent':result['certificate']=cert
        return check_step(parent,xp,result)


def census():
    prior=current.parent.previous.Family();oldroots,_,_=current.parent.entries();newroots,_,_=current.entries()
    fourths=set(prior.fourths)|{current.known.mask(x) for x in current.parent.previous_two.ROOTS}
    fourths|={current.known.mask(x) for x in oldroots}|{current.known.mask(x) for x in newroots}
    regular=set(current.frontier.third_closure(fourths))
    thirds=set(prior.thirds)|{current.known.mask(x) for x in current.parent.NEW_THIRDS}|regular
    added={current.known.mask(x) for x in NEW_THIRDS}
    assert len(fourths)==45827 and len(thirds)==297 and len(regular)==289 and not added&thirds
    thirds|=added;assert len(thirds)==299;prior.pin_check()
    return {'fourths':45827,'prior_thirds':297,'thirds':299,'fixed_O3_91_thirds':289,
        'new_third_roots':[sorted(x) for x in sorted(NEW_THIRDS,key=lambda z:sorted(z))],
        'new_reply3':4,'fourth_sha256':current.known.set_digest(fourths),
        'third_sha256':current.known.set_digest(thirds),'prior_policies_preserved':True,
        'complete_default_inventory_player_claimed':False,'new_second_move_classes':0}


def verify(reuse_completed_sources=False,report_path=None,metrics_path=None):
    started=monotonic()
    command=[sys.executable,'-B',str(CASE/'early81_guard/verify.py')]
    if reuse_completed_sources:command.append('--reuse-completed')
    subprocess.run(command,check=True)
    if reuse_completed_sources:last.Family()
    else:subprocess.run([sys.executable,'-B',str(CASE/'early81_swapped43/guard43_verify.py')],check=True)
    counts=Counter();digest=hashlib.sha256();traces=[];ls=set()
    for a in product(range(5),repeat=3):
        for direction in product((-1,0,1),repeat=3):
            if not any(direction):continue
            points=[tuple(a[j]+i*direction[j] for j in range(3)) for i in range(5)]
            if all(0<=z<5 for p in points for z in p):ls.add(frozenset(25*x+5*y+z for x,y,z in points))
    assert len(ls)==109 and ls==set(map(frozenset,last.v.LINES))
    assert {image(e,True) for e in ls}==ls and all(xy(xy(p))==p for p in BOARD)
    assert image(O3,True)==O3 and image(K,True)==K and K|{120} in ls
    with last_verify.runtime() as exact:
        inventory=census();family=Family();pins=family.inputs;prior_fifths=set()
        def record(parent,p):
            child=family.advance(parent,p);counts['actual_calls']+=1
            digest.update(json.dumps([parent['x'],parent['o'],p,child['x'],child['o'],child['reply'],child['kind']],separators=(',',':')).encode())
            return child
        def next_move(node):
            if node['kind']=='delegate' and node['source']=='guard':
                inner=node['inner'];kind=inner['kind'];p=None
                if kind=='finite_dual':p=inner['endpoints'][0]
                elif kind=='dual':p=inner['policy']['r']
                elif kind=='counter':p=inner['policy']['forced_x']
                if p is not None:return xy(p) if node['flip'] else p
            return min(BOARD-cells(node['x'])-cells(node['o']))
        for root in sorted(NEW_THIRDS,key=lambda z:sorted(z)):
            assert not any(root<=e for e in ls)
            third=family.start(root);assert third['reply']==4
            for a in sorted(BOARD-root-O3):
                fourth=record(third,a);counts['actual_fourth_replies']+=1
                for b in sorted(BOARD-cells(fourth['x'])-cells(fourth['o'])):
                    fifth=record(fourth,b);counts['actual_fifth_replies']+=1
                    if fifth['kind']=='OWIN':counts['immediate_O5_wins']+=1;continue
                    assert fifth['kind']=='delegate'
                    source=fifth['source'];counts[source+'_fifth_entries']+=1
                    if source in ('initial','corner'):prior_fifths.add(tuple(fifth['x']))
                    state=fifth;history=[]
                    while state['kind'] not in ('permanent','OWIN','DRAW'):
                        p=next_move(state);state=record(state,p);history.append(p)
                        assert len(state['o'])<=10
                    traces.append({'x3':sorted(root),'x4':a,'x5':b,'source':source,'later_X':history,
                                   'kind':state['kind'],'round':len(state['o'])})
                    counts['completed_entry_traces']+=1
                    if state['kind']=='permanent':
                        p=min(BOARD-cells(state['x'])-cells(state['o']))
                        record(state,p);counts['continued_permanent_responses']+=1
                    if counts['completed_entry_traces']%64==0:
                        exact.cache_clear();last.v.local_setup.cache_clear();last_verify.lift.setup.cache_clear()
                        print('COMPLETED ENTRY TRACES',counts['completed_entry_traces'],flush=True)
            print('THIRD',sorted(root),'all119 fourth and13923 fifth replies bound.',flush=True)
        assert counts['actual_fourth_replies']==238 and counts['actual_fifth_replies']==27846
        assert counts['immediate_O5_wins']==27144
        assert counts['initial_fifth_entries']==464 and counts['corner_fifth_entries']==4
        assert counts['guard_fifth_entries']==232 and counts['last_fifth_entries']==2
        assert counts['completed_entry_traces']==702 and len(prior_fifths)==233
        assert pins==proof_inputs()
    receipt={'format':FORMAT,'complete':True,'complete_new_thirds':2,'maximum_round':10,
        'inventory':inventory,'bindings':dict(sorted(counts.items())),'actual_trace_sha256':digest.hexdigest(),
        'traces':traces,'proof_inputs':pins,'new_sources_have_complete_pinned_gates':True,
        'prior_large_source_theorems_are_explicit_premises':True,'prior_large_archives_replayed':False,
        'new_Lean_theorem_claimed':False,'empty_board_claimed':False}
    if report_path:Path(report_path).write_text(json.dumps(receipt,indent=2,sort_keys=True)+'\n')
    metrics={'seconds':round(monotonic()-started,3),'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
        'reused_completed_new_source_gates':reuse_completed_sources}
    if metrics_path:Path(metrics_path).write_text(json.dumps(metrics,indent=2)+'\n')
    print(json.dumps({'complete':True,'inventory':inventory,'bindings':receipt['bindings'],**metrics},sort_keys=True),flush=True)
    return receipt


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--reuse-completed-sources',action='store_true')
    p.add_argument('--report',type=Path);p.add_argument('--metrics',type=Path);a=p.parse_args()
    verify(a.reuse_completed_sources,a.report,a.metrics)
