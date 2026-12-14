"""Two whole fourth roots, using the complete free/owned-124 fifth policies.

The large free-124 theorem remains an explicit completed premise. The
default gate freshly verifies the small owned-124 source, then all actual
fifth and sixth bindings in these two fourth roots.
"""
if not __debug__:
    raise RuntimeError('Assertions required.')

from collections import Counter
from copy import deepcopy
from pathlib import Path
import argparse
import hashlib
import json
import resource
import subprocess
import sys
import time

ROOT=next(p for p in Path(__file__).resolve().parents
          if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE=ROOT/'ordinary-5x5x5';EXT=CASE/'strategy_extensions'
sys.path[:0]=[str(CASE),str(EXT)]
import normal_fifth_complete as free
from normal_owned124_double import strategy as owned
from endpoint0_120.proof import bounded_runtime

BOARD,LINES=free.BOARD,free.LINES
cells,won=free.cells,free.won
O3=frozenset({33,62,91});O4=O3|{0}
ROOTS=frozenset({frozenset({1,41,83,120}),frozenset({1,43,81,120})})
FORMAT='normal-double-fourth-v1'


def meta(path):
    raw=path.read_bytes()
    return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}


def proof_inputs():
    prior=EXT/'normal_fifth_complete_replay.json'
    record=json.loads(prior.read_text())
    assert record['complete_ordinary_composition'] is True
    assert record['geometry']['fifth_roots']==266916
    assert record['geometry']['maximum_handoff_round']==10
    assert record['proof_inputs']==free.proof_inputs()
    normal_record=json.loads((EXT/'general_normal_prefix_replay.json').read_text())
    assert normal_record['complete_ordinary_composition'] is True
    assert normal_record['geometry']['maximum_handoff_round']==9
    assert normal_record['proof_inputs']==free.normal.proof_inputs()
    paths={Path(__file__),prior}
    paths.update(CASE/name for name in record['proof_inputs'])
    paths.update(p for p in (CASE/'normal_owned124_double').iterdir()
                 if p.is_file() and p.suffix in {'.py','.json','.coverage'})
    for name,pin in owned.proof_inputs().items():
        path=ROOT/name
        assert meta(path)==pin
        paths.add(path)
    paths.update(CASE/name for name in ('endpoint0_120/proof.py','endpoint0_120/domains.py'))
    import endpoint0_120_reuse as old
    previous,_=old.required_inputs()
    paths.update(CASE/name for name in previous)
    paths.update(EXT/('endpoint0_120_reuse.'+suffix) for suffix in ('py','json','md'))
    return {str(p.relative_to(ROOT)):meta(p) for p in sorted(paths)}


class Family:
    def __init__(self):
        self.inputs=proof_inputs()
        self.free=free.Family()
        self.owned=owned.Family()

    def start(self,raw):
        x=cells(raw,4)
        assert x in ROOTS and not x&O3 and 0 in BOARD-x-O3
        assert all(line&O4 or len(line&x)<=1 for line in LINES)
        return {'kind':'fifth','reply':0,'x':sorted(x),'o':sorted(O4)}

    def adopt(self,child,engine):
        x,o=cells(child['x']),cells(child['o'])
        assert not x&o and not won(x)
        if child['kind']=='handoff':
            return dict(free.replay.policy_from_certificate(x,o,child['certificate']),
                        reply=child['reply'])
        if child['kind'] in ('permanent','OWIN','DRAW'):
            assert child['kind']!='OWIN' or won(o)
            assert child['kind']!='DRAW' or x|o==BOARD
            return deepcopy(child)
        return {'kind':'source','reply':child['reply'],'x':sorted(x),'o':sorted(o),
                'engine':engine,'source':deepcopy(child)}

    def advance(self,state,xp):
        x,o=cells(state['x']),cells(state['o'])
        assert len(x)==len(o) and not x&o and not won(x) and not won(o)
        assert type(xp) is int and xp in BOARD-x-o
        xx=x|{xp};assert not won(xx)
        if state['kind']=='permanent':
            q,child=free.replay.actual_policy_result(*free.replay.policy_reply(state,xp))
            return dict(child,reply=q)
        if state['kind']=='fifth':
            assert state==self.start(x) and o==O4
            engine='owned' if xp==124 else 'free'
            child=getattr(self,engine).start(xx)
            assert cells(child['x'])==xx and cells(child['o'])==o|{child['reply']}
            if engine=='free':
                assert not free.holes(xx,O4)
                assert child['kind']=='normal' and child['reply']==124
            return self.adopt(child,engine)
        assert state['kind']=='source'
        engine=state['engine'];assert engine in ('free','owned')
        child=state['source']
        assert cells(child['x'])==x and cells(child['o'])==o
        return self.adopt(getattr(self,engine).advance(child,xp),engine)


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
    import endpoint0_120_reuse as old
    import opening_frontier_union as frontier
    import opening_known_sources as known
    prior=old.Family()
    assert len(prior.fourths)==45807 and len(prior.thirds)==284
    added={known.mask(x) for x in ROOTS}
    assert not added&prior.fourths
    combined=set(prior.fourths)|added
    thirds=set(prior.thirds)|set(frontier.third_closure(combined))
    assert len(combined)==45809 and thirds==set(prior.thirds)
    lines,motions,inverse,stabilizer=known.geometry()
    orbit={known.image(x,motions[i]) for x in added for i in stabilizer}
    assert {x for x in orbit if x&known.BIT[1]}==added
    prior.pin_check()
    return {'prior_fourth_roots':45807,'fourth_roots':45809,'third_roots':284,
            'new_fourth_roots':[known.cells(x) for x in sorted(added)],
            'new_third_roots':[],'prior_policies_preserved':True,
            'fourth_sha256':known.set_digest(combined),
            'third_sha256':known.set_digest(thirds),
            'earlier_source_theorems_are_explicit_premises':True,
            'complete_default_inventory_player_claimed':False}


def verify():
    begun=time.monotonic()
    subprocess.run([sys.executable,'-B',str(CASE/'normal_owned124_double/verify.py')],
                   check=True,capture_output=True,text=True)
    print('Fresh owned-124 source gate passed.',flush=True)
    counts=Counter();traces=[]
    with bounded_runtime():
        inventory=opening_census()
        family=Family();pins=family.inputs
        for x in sorted(ROOTS,key=lambda z:tuple(sorted(z))):
            first=family.start(x)
            assert first['reply']==0 and cells(first['o'])==O4
            for xp in sorted(BOARD-x-O4):
                child=check_step(first,xp,family.advance(first,xp))
                counts['actual_O5']+=1
                counts['owned_X5' if xp==124 else 'free_X5']+=1
                for next_x in sorted(BOARD-cells(child['x'])-cells(child['o'])):
                    check_step(child,next_x,family.advance(child,next_x))
                    counts['actual_O6']+=1
                state=child;path=[xp]
                while state['kind'] not in ('permanent','OWIN','DRAW'):
                    p=min(BOARD-cells(state['x'])-cells(state['o']))
                    state=check_step(state,p,family.advance(state,p));path.append(p)
                    assert len(state['o'])<=9
                traces.append({'x4':sorted(x),'moves':path,'round':len(state['o']),
                               'result':state['kind']})
                if state['kind']=='permanent' and not won(cells(state['o'])):
                    p=min(BOARD-cells(state['x'])-cells(state['o']))
                    check_step(state,p,family.advance(state,p));counts['continued_permanent']+=1
        assert proof_inputs()==pins
    assert counts['actual_O5']==234 and counts['actual_O6']==26910
    assert counts['free_X5']==232 and counts['owned_X5']==2
    return {'format':FORMAT,'complete_fourth_roots':2,'roots':[sorted(x) for x in ROOTS],
            'o3':sorted(O3),'reply4':0,'maximum_round':9,'bindings':dict(counts),
            'traces':traces,'proof_inputs':pins,'fresh_owned_source_gate':True,
            'opening_inventory':inventory,
            'free_124_source_theorem_is_explicit_premise':True,
            'all_free_124_fifths_use_quiet_O9_normal_theorem':True,
            'large_free_source_coverage_repeated':False,
            'seconds':round(time.monotonic()-begun,3),
            'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
            'new_Lean_theorem_claimed':False,'empty_board_claimed':False}


if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--report',type=Path)
    args=parser.parse_args();report=verify();text=json.dumps(report,indent=2)+'\n'
    if args.report:args.report.write_text(text)
    print(text,end='')
