"""Eight fourth and eight third continuations from the two pair24 sources.

The completed earlier source theorems are explicit premises. The new
compact fifth source is freshly replayed by this default composition gate.
"""
if not __debug__:
    raise RuntimeError('Assertions required.')

from collections import Counter
from functools import lru_cache
from pathlib import Path
import argparse,hashlib,json,resource,subprocess,sys,time

ROOT=next(p for p in Path(__file__).resolve().parents
          if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE=ROOT/'ordinary-5x5x5';EXT=CASE/'strategy_extensions'
sys.path[:0]=[str(CASE),str(EXT)]
import normal_fiber_openings as parent
from normal_owned124_pair24 import strategy as owned
from normal_owned124_pair24.pair24_proof import bounded_runtime

BOARD,LINES=parent.BOARD,parent.LINES
O2,O3,O4=parent.O2,parent.O3,parent.O4
cells,won,image=parent.cells,parent.won,parent.image
known,frontier,free=parent.known,parent.frontier,parent.free
check_step,meta=parent.check_step,parent.meta
PAIRS=((24,95),(24,105))
NEW_THIRDS=frozenset(frozenset(x) for x in (
    (1,24,95),(1,95,100),(1,45,104),(1,24,105),
    (1,20,115),(1,104,115),(1,45,124),(1,105,124)))
FORMAT='normal-pair24-openings-v1'


@lru_cache(maxsize=1)
def entries():
    lines,motions,inverses,stabilizer=known.geometry()
    assert {frozenset(known.cells(line)) for line in lines}==set(LINES)
    result={}
    for pair in PAIRS:
        x=frozenset({1,120,*pair})
        assert all(line&O4 or len(line&x)<=2 for line in LINES)
        for i in stabilizer:
            m=motions[i];actual=image(x,m)
            assert image(O3,m)==O3
            if 1 in actual:result.setdefault(actual,(x,i))
    assert len(result)==8
    return result,motions,inverses


def proof_inputs():
    record=EXT/'normal_fiber_openings_replay.json'
    d=json.loads(record.read_text())
    assert d['complete_new_fourths']==10 and d['complete_new_thirds']==5
    assert d['inventory']['fourths']==45819 and d['inventory']['thirds']==289
    assert d['fresh_compact_source_gate'] is True
    assert d['proof_inputs']==parent.proof_inputs()
    paths={Path(__file__),record,CASE/'normal_owned124_pair24/verified.json'}
    for name,pin in d['proof_inputs'].items():
        p=ROOT/name;assert meta(p)==pin;paths.add(p)
    for name,pin in owned.proof_inputs().items():
        p=ROOT/name;assert meta(p)==pin;paths.add(p)
    assert set(map(tuple,owned.d.PAIRS))==set(PAIRS)
    return {str(p.relative_to(ROOT)):meta(p) for p in sorted(paths)}


class Family(parent.Family):
    """Use the checked transport adapter with the new exact source domain."""
    def __init__(self):
        self.inputs=proof_inputs()
        self.roots,self.motions,self.inverses=entries()
        self.free=free.Family();self.owned=owned.Family();self._prior=None

    def start_third(self,raw):
        x=cells(raw,3);assert x in NEW_THIRDS and not x&O3
        return {'kind':'new_third','reply':91,'x':sorted(x),'o':sorted(O3)}


def opening_census():
    prior=parent.previous.Family();roots,_,_=entries()
    oldroots,_,_=parent.entries()
    baseline=set(prior.fourths)|{known.mask(x) for x in parent.previous_two.ROOTS}
    baseline|={known.mask(x) for x in oldroots}
    oldthirds=set(prior.thirds)|{known.mask(x) for x in parent.NEW_THIRDS}
    assert len(baseline)==45819 and len(oldthirds)==289
    added={known.mask(x) for x in roots};assert len(added)==8 and not added&baseline
    fourths=baseline|added;regular=set(frontier.third_closure(fourths))
    thirds=oldthirds|regular
    assert len(fourths)==45827 and len(thirds)==297 and len(regular)==289
    assert thirds-oldthirds=={known.mask(x) for x in NEW_THIRDS}
    prior.pin_check()
    return {'prior_fourths':45819,'fourths':45827,'prior_thirds':289,'thirds':297,
            'fixed_O3_91_thirds':289,
            'new_fourth_roots':[known.cells(x) for x in sorted(added)],
            'new_third_roots':[known.cells(x) for x in sorted(thirds-oldthirds)],
            'fourth_sha256':known.set_digest(fourths),'third_sha256':known.set_digest(thirds),
            'prior_policies_preserved':True,'old_source_theorems_are_explicit_premises':True,
            'complete_default_inventory_player_claimed':False}


def verify():
    begun=time.monotonic()
    subprocess.run([sys.executable,'-B',str(CASE/'normal_owned124_pair24/verify.py')],check=True)
    print('Fresh two-pair fifth-source gate passed.',flush=True)
    counts=Counter();traces=[]
    with bounded_runtime():
        inventory=opening_census();f=Family();pins=f.inputs;replies=Counter()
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
            m=f.motions[first['motion']];canonical=cells(first['canonical_x4'],4)
            pair=tuple(sorted(canonical-{1,120}))
            state=check_step(first,m[124],f.advance(first,m[124]))
            for cp in (41,min(owned.d.variables(pair))):
                state=check_step(state,m[cp],f.advance(state,m[cp]))
            assert state['kind']=='permanent' and len(state['o'])==7
            p=min(BOARD-cells(state['x'])-cells(state['o']))
            check_step(state,p,f.advance(state,p));counts['transported_owned_handoffs']+=1
            print('FOURTH',sorted(x),'actual O4',first['reply'],flush=True)
        assert replies=={0:4,20:2,100:2}
        for x in sorted(NEW_THIRDS,key=lambda z:tuple(sorted(z))):
            first=f.start_third(x);assert first['reply']==91
            for xp in sorted(BOARD-x-O3):
                child=check_step(first,xp,f.advance(first,xp));counts['new_third_actual_O4']+=1
                if child['kind']=='fifth':counts['new_fourth_entries']+=1
                else:
                    assert child['kind']=='prior' and known.mask(x|{xp}) in f.prior().fourths
                    counts['old_fourth_entries']+=1
        assert proof_inputs()==pins
    assert counts['actual_O5']==936 and counts['actual_O6']==107640
    assert counts['free_X5']==928 and counts['owned_X5']==8
    assert counts['new_third_actual_O4']==952 and counts['new_fourth_entries']==8
    assert counts['old_fourth_entries']==944 and counts['transported_owned_handoffs']==8
    return {'format':FORMAT,'complete_new_fourths':8,'complete_new_thirds':8,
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
