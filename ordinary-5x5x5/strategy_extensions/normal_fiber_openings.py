"""Ten fourth positions and five third positions from compact fifth fibers.

The old large source and opening theorems are explicit completed premises.
The new fifth source is freshly replayed by the default composition gate.
"""
if not __debug__:
    raise RuntimeError('Assertions required.')

from collections import Counter
from copy import deepcopy
from functools import lru_cache
from pathlib import Path
import argparse,hashlib,json,resource,subprocess,sys,time

ROOT=next(p for p in Path(__file__).resolve().parents
          if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE=ROOT/'ordinary-5x5x5';EXT=CASE/'strategy_extensions'
sys.path[:0]=[str(CASE),str(EXT)]
import normal_fifth_complete as free
import normal_double_fourth as previous_two
import endpoint0_120_reuse as previous
import opening_frontier_union as frontier
import opening_known_sources as known
from normal_owned124_fibers import strategy as owned
from normal_owned124_fibers.fiber_proof import bounded_runtime
from corner_normal.strategy import image_certificate

BOARD,LINES=free.BOARD,free.LINES
cells,won=free.cells,free.won
O2=frozenset({33,62});O3=O2|{91};O4=O3|{0}
PAIRS=((90,94),(92,94),(52,79),(90,92),(30,90),(24,115))
CANONICAL=frozenset(frozenset({1,120,*pair}) for pair in PAIRS)
NEW_THIRDS=frozenset(frozenset(x) for x in (
    (1,30,90),(1,95,104),(1,24,115),(1,95,124),(1,115,124)))
FORMAT='normal-fiber-openings-v1'


def meta(p):
    data=p.read_bytes()
    return {'bytes':len(data),'sha256':hashlib.sha256(data).hexdigest()}


def image(points,m):
    return frozenset(m[p] for p in points)


@lru_cache(maxsize=1)
def entries():
    lines,motions,inverses,stabilizer=known.geometry()
    assert {frozenset(known.cells(line)) for line in lines}==set(LINES)
    result={}
    for x in sorted(CANONICAL,key=lambda z:tuple(sorted(z))):
        assert all(line&O4 or len(line&x)<=2 for line in LINES)
        for i in stabilizer:
            m=motions[i];actual=image(x,m)
            assert image(O3,m)==O3
            if 1 not in actual:continue
            result.setdefault(actual,(x,i))
    assert len(result)==10
    return result,motions,inverses


def proof_inputs():
    record=EXT/'normal_double_fourth_replay.json'
    d=json.loads(record.read_text())
    assert d['complete_fourth_roots']==2 and d['maximum_round']==9
    assert d['opening_inventory']['fourth_roots']==45809
    assert d['opening_inventory']['third_roots']==284
    paths={Path(__file__),record,CASE/'normal_owned124_fibers/verified.json'}
    for name,pin in d['proof_inputs'].items():
        p=ROOT/name;assert meta(p)==pin;paths.add(p)
    for name,pin in owned.proof_inputs().items():
        p=ROOT/name;assert meta(p)==pin;paths.add(p)
    normal=json.loads((EXT/'general_normal_prefix_replay.json').read_text())
    assert normal['complete_ordinary_composition'] is True
    assert normal['geometry']['maximum_handoff_round']==9
    assert normal['proof_inputs']==free.normal.proof_inputs()
    assert set(map(tuple,owned.d.PAIRS))==set(PAIRS)
    paths.update(CASE/('corner_normal/'+name) for name in
                 ('strategy.py','domains.py','tables.py'))
    return {str(p.relative_to(ROOT)):meta(p) for p in sorted(paths)}


def actual_permanent(child,m):
    """Transport every residual target and its disjoint component."""
    assert child['kind']=='permanent'
    state={'kind':'permanent','x':sorted(image(child['x'],m)),
           'o':sorted(image(child['o'],m)),
           'components':[[sorted(image(edge,m)) for edge in group]
                         for group in child['components']]}
    free.replay.check_policy(state)
    return state


class Family:
    def __init__(self):
        self.inputs=proof_inputs()
        self.roots,self.motions,self.inverses=entries()
        self.free=free.Family();self.owned=owned.Family();self._prior=None

    def prior(self):
        if self._prior is None:self._prior=previous.Family()
        return self._prior

    def start(self,raw):
        x=cells(raw,4);canonical,i=self.roots[x];m=self.motions[i]
        assert x==image(canonical,m) and not x&O3 and m[0] in BOARD-x-O3
        return {'kind':'fifth','reply':m[0],'x':sorted(x),'o':sorted(image(O4,m)),
                'motion':i,'canonical_x4':sorted(canonical)}

    def start_third(self,raw):
        x=cells(raw,3);assert x in NEW_THIRDS and not x&O3
        return {'kind':'new_third','reply':91,'x':sorted(x),'o':sorted(O3)}

    def adopt(self,child,engine,i):
        m=self.motions[i];x,o=image(child['x'],m),image(child['o'],m)
        q=child['reply'];q=m[q] if q is not None else None
        assert not x&o and not won(x)
        if child['kind']=='permanent':
            return dict(actual_permanent(child,m),reply=q)
        if child['kind']=='handoff':
            cert=image_certificate(child['certificate'],m)
            return dict(free.replay.policy_from_certificate(x,o,cert),reply=q)
        if child['kind'] in ('OWIN','DRAW'):
            assert child['kind']!='OWIN' or won(o)
            assert child['kind']!='DRAW' or (q is None and x|o==BOARD)
            return {'kind':child['kind'],'reply':q,'x':sorted(x),'o':sorted(o)}
        assert len(x)==len(o)
        return {'kind':'source','reply':q,'x':sorted(x),'o':sorted(o),
                'motion':i,'engine':engine,'delegate':deepcopy(child)}

    def adopt_prior(self,q,child):
        x,o=cells(child['x']),cells(child['o'])
        assert not x&o and not won(x)
        if won(o):return {'kind':'OWIN','reply':q,'x':sorted(x),'o':sorted(o)}
        if q is None:
            assert x|o==BOARD
            return {'kind':'DRAW','reply':None,'x':sorted(x),'o':sorted(o)}
        return {'kind':'prior','reply':q,'x':sorted(x),'o':sorted(o),
                'delegate':deepcopy(child)}

    def advance(self,state,xp,**prior_options):
        x,o=cells(state['x']),cells(state['o'])
        assert len(x)==len(o) and not x&o and not won(x) and not won(o)
        assert type(xp) is int and xp in BOARD-x-o
        xx=x|{xp};assert not won(xx)
        if state['kind']=='permanent':
            q,child=free.replay.actual_policy_result(*free.replay.policy_reply(state,xp))
            return dict(child,reply=q)
        if state['kind']=='new_third':
            assert state==self.start_third(x) and o==O3
            if xx in self.roots:return self.start(xx)
            q,child=self.prior().fourth_entry(xx)
            return self.adopt_prior(q,child)
        if state['kind']=='prior':
            child=state['delegate']
            assert cells(child['x'])==x and cells(child['o'])==o
            q,child=previous.advance(child,xp,self.prior(),**prior_options)
            return self.adopt_prior(q,child)
        i=state['motion'];m=self.motions[i];back=self.inverses[i];cp=back[xp]
        if state['kind']=='fifth':
            assert state==self.start(x)
            cx=cells(state['canonical_x4'],4);assert x==image(cx,m) and o==image(O4,m)
            engine='owned' if cp==124 else 'free'
            child=getattr(self,engine).start(cx|{cp})
            assert cells(child['x'])==cx|{cp}
            assert cells(child['o'])==O4|{child['reply']}
            if engine=='free':
                assert not free.holes(cx|{cp},O4)
                assert child['kind']=='normal' and child['reply']==124
            return self.adopt(child,engine,i)
        assert state['kind']=='source'
        engine=state['engine'];assert engine in ('free','owned')
        child=state['delegate']
        assert image(child['x'],m)==x and image(child['o'],m)==o
        return self.adopt(getattr(self,engine).advance(child,cp),engine,i)


def check_step(before,xp,after):
    x,o=cells(before['x']),cells(before['o']);q=after['reply']
    assert xp in BOARD-x-o and cells(after['x'])==x|{xp}
    assert not won(cells(after['x']))
    if q is None:
        assert after['kind']=='DRAW' and cells(after['o'])==o and x|{xp}|o==BOARD
    else:
        assert type(q) is int and q in BOARD-x-o-{xp}
        assert cells(after['o'])==o|{q}
        assert after['kind']!='OWIN' or won(o|{q})
    if after['kind']=='permanent':free.replay.check_policy(after)
    return after


def opening_census():
    prior=previous.Family();roots,_,_=entries()
    baseline=set(prior.fourths)|{known.mask(x) for x in previous_two.ROOTS}
    assert len(baseline)==45809 and len(prior.thirds)==284
    added={known.mask(x) for x in roots};assert len(added)==10 and not added&baseline
    fourths=baseline|added
    regular=set(frontier.third_closure(fourths));thirds=set(prior.thirds)|regular
    assert len(fourths)==45819 and len(thirds)==289 and len(regular)==281
    assert thirds-set(prior.thirds)=={known.mask(x) for x in NEW_THIRDS}
    prior.pin_check()
    return {'prior_fourths':45809,'fourths':45819,'prior_thirds':284,'thirds':289,
            'fixed_O3_91_thirds':281,
            'new_fourth_roots':[known.cells(x) for x in sorted(added)],
            'new_third_roots':[sorted(x) for x in sorted(NEW_THIRDS,key=lambda z:tuple(sorted(z)))],
            'fourth_sha256':known.set_digest(fourths),'third_sha256':known.set_digest(thirds),
            'prior_policies_preserved':True,'old_source_theorems_are_explicit_premises':True,
            'complete_default_inventory_player_claimed':False}


def verify():
    begun=time.monotonic()
    subprocess.run([sys.executable,'-B',str(CASE/'normal_owned124_fibers/verify.py')],
                   check=True)
    print('Fresh compact fifth-source gate passed.',flush=True)
    counts=Counter();traces=[]
    with bounded_runtime():
        inventory=opening_census();f=Family();pins=f.inputs
        replies=Counter()
        for x in sorted(f.roots,key=lambda z:tuple(sorted(z))):
            first=f.start(x);replies[first['reply']]+=1
            for xp in sorted(BOARD-x-cells(first['o'])):
                child=check_step(first,xp,f.advance(first,xp));counts['actual_O5']+=1
                cp=f.inverses[first['motion']][xp]
                counts['owned_X5' if cp==124 else 'free_X5']+=1
                for next_x in sorted(BOARD-cells(child['x'])-cells(child['o'])):
                    check_step(child,next_x,f.advance(child,next_x));counts['actual_O6']+=1
                state=child;path=[xp]
                while state['kind'] not in ('permanent','OWIN','DRAW'):
                    p=min(BOARD-cells(state['x'])-cells(state['o']))
                    state=check_step(state,p,f.advance(state,p));path.append(p)
                    assert len(state['o'])<=9
                traces.append({'x4':sorted(x),'moves':path,'round':len(state['o']),
                               'result':state['kind']})
                if state['kind']=='permanent' and not won(cells(state['o'])):
                    p=min(BOARD-cells(state['x'])-cells(state['o']))
                    check_step(state,p,f.advance(state,p));counts['continued_permanent']+=1
            # Exercise a real permanent handoff under every full-board
            # motion, including the two entries whose O4 is 20 or 100.
            m=f.motions[first['motion']]
            canonical=cells(first['canonical_x4'],4)
            pair=tuple(sorted(canonical-{1,120}))
            state=check_step(first,m[124],f.advance(first,m[124]))
            for cp in (41,min(owned.d.variables(pair))):
                state=check_step(state,m[cp],f.advance(state,m[cp]))
            assert state['kind']=='permanent' and len(state['o'])==7
            p=min(BOARD-cells(state['x'])-cells(state['o']))
            check_step(state,p,f.advance(state,p));counts['transported_owned_handoffs']+=1
            print('FOURTH',sorted(x),'actual O4',first['reply'],flush=True)
        assert replies=={0:8,20:1,100:1}
        for x in sorted(NEW_THIRDS,key=lambda z:tuple(sorted(z))):
            first=f.start_third(x);assert first['reply']==91
            for xp in sorted(BOARD-x-O3):
                child=check_step(first,xp,f.advance(first,xp));counts['new_third_actual_O4']+=1
                if child['kind']=='fifth':counts['new_fourth_entries']+=1
                else:
                    assert child['kind']=='prior'
                    assert known.mask(x|{xp}) in f.prior().fourths
                    counts['old_fourth_entries']+=1
        assert proof_inputs()==pins
    assert counts['actual_O5']==1170 and counts['actual_O6']==134550
    assert counts['free_X5']==1160 and counts['owned_X5']==10
    assert counts['new_third_actual_O4']==595 and counts['new_fourth_entries']==5
    assert counts['old_fourth_entries']==590
    assert counts['transported_owned_handoffs']==10
    return {'format':FORMAT,'complete_new_fourths':10,'complete_new_thirds':5,
            'new_fourth_maximum_round':9,'new_third_maximum_round':10,
            'inventory':inventory,'bindings':dict(counts),'actual_O4_replies':dict(replies),
            'traces':traces,'proof_inputs':pins,'fresh_compact_source_gate':True,
            'old_large_coverage_repeated':False,'old_continuing_policies_are_explicit_premises':True,
            'seconds':round(time.monotonic()-begun,3),
            'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
            'new_Lean_theorem_claimed':False,'empty_board_claimed':False}


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--report',type=Path);a=p.parse_args()
    report=verify();text=json.dumps(report,indent=2)+'\n'
    if a.report:a.report.write_text(text)
    print(text,end='')
