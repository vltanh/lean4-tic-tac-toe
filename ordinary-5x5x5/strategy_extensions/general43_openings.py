"""Two third continuations from the complete generalized43 fourth guard.

The prior large initially-owned-zero and both-corner strategies are exact
pinned premises. The generalized guard has its own complete source and actual
controller gates. This module binds those premises to the actual opening moves.
"""
if not __debug__:
    raise RuntimeError('Assertions required.')
from collections import Counter
from itertools import product
from pathlib import Path
from time import monotonic
import argparse,hashlib,json,resource,subprocess,sys

ROOT=next(p for p in Path(__file__).resolve().parents
          if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE=ROOT/'ordinary-5x5x5';EXT=CASE/'strategy_extensions'
sys.path[:0]=[str(CASE),str(EXT)]
import early81_openings as base
from general43_guard import strategy as guard

BOARD=base.BOARD;O2=base.O2;O3=base.O3;K=base.K
F=frozenset({0,1,43,91})
NEW_THIRDS=frozenset(map(frozenset,({0,1,43},{0,1,83})))
FORMAT='general43-opening-continuations-v1'
cells=base.cells;xy=base.xy;image=base.image;won=base.won;meta=base.meta

def proof_inputs():
    previous=base.proof_inputs();old=base.last.load(EXT/'early81_openings_replay.json')
    assert old['format']==base.FORMAT and old['complete'] is True
    assert old['proof_inputs']==previous and old['inventory']['thirds']==299
    result=dict(previous)
    def add(path,pin=None):
        actual=meta(path);assert pin is None or actual==pin
        name=str(path.relative_to(ROOT));assert name not in result or result[name]==actual
        result[name]=actual
    for name,pin in guard.proof_inputs().items():add(ROOT/name,pin)
    for path in (Path(__file__),EXT/'early81_openings_replay.json',CASE/'general43_guard/verified.json'):
        add(path)
    completed=base.last.load(CASE/'general43_guard/verified.json')
    assert completed['complete'] is True and completed['fifth_roots']==117
    assert completed['proof_inputs']==guard.proof_inputs()
    return dict(sorted(result.items()))

class Family(base.Family):
    def __init__(self):
        self.inputs=proof_inputs();self.guard=guard.Family()
        self._initial=self._corner=None

    def start(self,raw):
        x=cells(raw);assert x in NEW_THIRDS and not x&O2
        return {'kind':'third','reply':4,'x':sorted(x),'o':sorted(O3),'flip':83 in x}

    def advance(self,parent,xp):
        kind=parent['kind']
        if kind not in ('old_fourth','swapped_fourth'):
            return base.Family.advance(self,parent,xp)
        x,o=cells(parent['x']),cells(parent['o'])
        assert type(xp)is int and xp in BOARD-x-o and not won(x) and not won(o)
        xx=x|{xp};assert not won(xx)
        if kind=='old_fourth':
            assert o==K and len(x)==4 and any(t<=x for t in NEW_THIRDS)
            if 120 not in xx:
                assert 120 in BOARD-xx-o and won(o|{120})
                result={'kind':'OWIN','reply':120,'x':sorted(xx),'o':sorted(o|{120})}
            else:
                assert {0,1,120}<=xx
                if 124 in xx:q,inner=base.corner.start(xx,None);source='corner'
                else:q,inner=base.initial.start(xx,None);source='initial'
                result=self.adopt(source,inner,q)
        else:
            flip=parent['flip'];canonical=image(xx,flip)
            assert image(x,flip)==F and image(o,flip)==O3|{20}
            inner=self.guard.start(sorted(canonical))
            assert cells(inner['x'])==canonical
            assert cells(inner['o'])==O3|{20,inner['reply']}
            result=self.adopt('guard',inner,inner['reply'],flip)
        return base.check_step(parent,xp,result)

def census():
    c=base.current;prior=c.parent.previous.Family()
    oldroots,_,_=c.parent.entries();newroots,_,_=c.entries()
    fourths=set(prior.fourths)|{c.known.mask(x) for x in c.parent.previous_two.ROOTS}
    fourths|={c.known.mask(x) for x in oldroots}|{c.known.mask(x) for x in newroots}
    regular=set(c.frontier.third_closure(fourths))
    thirds=set(prior.thirds)|{c.known.mask(x) for x in c.parent.NEW_THIRDS}|regular
    thirds|={c.known.mask(x)for x in base.NEW_THIRDS}
    old=base.last.load(EXT/'early81_openings_replay.json')['inventory']
    assert len(fourths)==45827 and len(thirds)==299 and len(regular)==289
    assert c.known.set_digest(fourths)==old['fourth_sha256']
    assert c.known.set_digest(thirds)==old['third_sha256']
    added={c.known.mask(x)for x in NEW_THIRDS};assert not added&thirds
    thirds|=added;assert len(thirds)==301;prior.pin_check()
    return {'fourths':45827,'prior_thirds':299,'thirds':301,'fixed_O3_91_thirds':289,
        'new_third_roots':[sorted(x)for x in sorted(NEW_THIRDS,key=lambda z:sorted(z))],
        'new_reply3':4,'fourth_sha256':c.known.set_digest(fourths),
        'third_sha256':c.known.set_digest(thirds),'prior_policies_preserved':True,
        'complete_default_inventory_player_claimed':False,'new_second_move_classes':0}

def verify(reuse_completed_sources=False,report_path=None,metrics_path=None):
    started=monotonic();command=[sys.executable,'-B',str(CASE/'general43_guard/verify.py')]
    if reuse_completed_sources:command.append('--reuse-completed')
    subprocess.run(command,check=True)
    counts=Counter();digest=hashlib.sha256();traces=[];ls=set()
    for a in product(range(5),repeat=3):
        for direction in product((-1,0,1),repeat=3):
            if not any(direction):continue
            points=[tuple(a[j]+i*direction[j]for j in range(3))for i in range(5)]
            if all(0<=z<5 for p in points for z in p):ls.add(frozenset(25*x+5*y+z for x,y,z in points))
    assert len(ls)==109 and ls==set(map(frozenset,base.last.v.LINES))
    assert {image(e,True)for e in ls}==ls and all(xy(xy(p))==p for p in BOARD)
    assert image(O3,True)==O3 and image(K,True)==K and K|{120}in ls
    # The transported allocation is a permutation of the same reserved cells.
    # Check the numeric basis for every board cell and each slicing axis.
    for axis in range(3):
        for p in sorted(BOARD):
            z=base.last.v.ORIENTED[axis][p];masks=[0]*5;masks[z%5]=1<<(z//5)
            aa,mm=base.transport.image_certificate([axis,masks],base.MOTION)
            reserved={q for q in BOARD if mm[base.last.v.ORIENTED[aa][q]%5]>>(base.last.v.ORIENTED[aa][q]//5)&1}
            assert reserved=={xy(p)}
    with base.last_verify.runtime()as exact:
        inventory=census();family=Family();pins=family.inputs;prior_fifths=set();guard_fifths=set()
        def record(parent,p):
            child=family.advance(parent,p);counts['actual_calls']+=1
            digest.update(json.dumps([parent['x'],parent['o'],p,child['x'],child['o'],child['reply'],child['kind']],separators=(',',':')).encode())
            return child
        def next_move(node):
            if node['kind']=='delegate' and node['source']=='guard':
                inner=node['inner'];kind=inner['kind'];legal=BOARD-cells(inner['x'])-cells(inner['o']);p=None
                if inner['family']=='normal':
                    if kind=='counter':p=41
                    elif kind=='sixth':p=next((q for q in (41,83)if q in legal),None)
                else:
                    assert inner['family']=='special104'
                    if kind=='setup6' and 31 in legal:p=31
                    elif 31 in cells(inner['x'])and 121 in legal:p=121
                if p is not None:return xy(p)if node['flip']else p
            return min(BOARD-cells(node['x'])-cells(node['o']))
        for root in sorted(NEW_THIRDS,key=lambda z:sorted(z)):
            assert not any(root<=e for e in ls)
            third=family.start(root);assert third['reply']==4
            for a in sorted(BOARD-root-O3):
                fourth=record(third,a);counts['actual_fourth_replies']+=1
                for b in sorted(BOARD-cells(fourth['x'])-cells(fourth['o'])):
                    fifth=record(fourth,b);counts['actual_fifth_replies']+=1
                    if fifth['kind']=='OWIN':counts['immediate_O5_wins']+=1;continue
                    assert fifth['kind']=='delegate';source=fifth['source'];counts[source+'_fifth_entries']+=1
                    if source in ('initial','corner'):prior_fifths.add(tuple(fifth['x']))
                    else:
                        assert source=='guard';guard_fifths.add(tuple(fifth['inner']['x']))
                    state=fifth;history=[]
                    while state['kind']not in ('permanent','OWIN','DRAW'):
                        p=next_move(state);state=record(state,p);history.append(p)
                        assert len(state['o'])<=(8 if source=='guard'else 10)
                    traces.append({'x3':sorted(root),'x4':a,'x5':b,'source':source,'later_X':history,
                                   'kind':state['kind'],'round':len(state['o'])})
                    counts['completed_entry_traces']+=1
                    if state['kind']=='permanent':
                        p=min(BOARD-cells(state['x'])-cells(state['o']))
                        record(state,p);counts['continued_permanent_responses']+=1
                    if counts['completed_entry_traces']%64==0:
                        exact.cache_clear();base.last.v.local_setup.cache_clear();base.last_verify.lift.setup.cache_clear()
                        print('COMPLETED ENTRY TRACES',counts['completed_entry_traces'],flush=True)
            print('THIRD',sorted(root),'all119 fourth and13923 fifth replies bound.',flush=True)
        assert counts['actual_fourth_replies']==238 and counts['actual_fifth_replies']==27846
        assert counts['immediate_O5_wins']==27144
        assert counts['initial_fifth_entries']==464 and counts['corner_fifth_entries']==4
        assert counts['guard_fifth_entries']==234 and len(guard_fifths)==117
        assert counts['completed_entry_traces']==702 and len(prior_fifths)==233
        assert pins==proof_inputs()
    receipt={'format':FORMAT,'complete':True,'complete_new_thirds':2,'maximum_round':10,
        'inventory':inventory,'bindings':dict(sorted(counts.items())),'actual_trace_sha256':digest.hexdigest(),
        'traces':traces,'proof_inputs':pins,'new_sources_have_complete_pinned_gates':True,
        'line_motion_checked':True,'allocation_basis_images_checked':375,
        'prior_large_source_theorems_are_explicit_premises':True,'prior_large_archives_replayed':False,
        'new_Lean_theorem_claimed':False,'empty_board_claimed':False}
    if report_path:Path(report_path).write_text(json.dumps(receipt,indent=2,sort_keys=True)+'\n')
    metrics={'seconds':round(monotonic()-started,3),'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
        'reused_completed_new_source_gates':reuse_completed_sources}
    if metrics_path:Path(metrics_path).write_text(json.dumps(metrics,indent=2,sort_keys=True)+'\n')
    print(json.dumps({'complete':True,'inventory':inventory,'bindings':receipt['bindings'],**metrics},sort_keys=True),flush=True)
    return receipt

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--reuse-completed-sources',action='store_true')
    p.add_argument('--report',type=Path);p.add_argument('--metrics',type=Path);a=p.parse_args()
    verify(a.reuse_completed_sources,a.report,a.metrics)
