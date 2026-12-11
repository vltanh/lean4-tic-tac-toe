"""Exact remaining row-counter source domains; no source completeness claim."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
from itertools import combinations, product
from math import comb
from pathlib import Path
import argparse
import hashlib
import importlib.util
import json

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
BOARD = frozenset(range(125))
P = frozenset((1,91,120))
O3 = frozenset((31,33,62))


def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()


def meta(path):
    raw = Path(path).read_bytes()
    return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}


def lines():
    found = set()
    for start in product(range(5),repeat=3):
        for direction in product((-1,0,1),repeat=3):
            if next((v for v in direction if v),0) != 1:
                continue
            pts = [tuple(start[i]+j*direction[i] for i in range(3)) for j in range(5)]
            if all(0<=p<5 for xyz in pts for p in xyz):
                found.add(frozenset(25*x+5*y+z for x,y,z in pts))
    assert len(found)==109
    return tuple(sorted(found,key=lambda e:tuple(sorted(e))))


LINES = lines()


def classify(x,o):
    assert not x&o
    holes=set();tails=[]
    for line in LINES:
        if line&o:
            continue
        n=len(line&x)
        if n==5:
            return 'X_win',[]
        if n==4:
            holes.add(next(iter(line-x)))
        elif n==3:
            tails.append(line-x)
    if holes:
        return ('four' if len(holes)==1 else 'double_four'),sorted(holes)
    if any(a!=b and a&b for i,a in enumerate(tails) for b in tails[:i]):
        return 'fork',[]
    return 'quiet',[]


def run():
    result={};pins={str(Path(__file__).relative_to(ROOT)):meta(Path(__file__))}
    bound_path=ROOT/'exploration/recovered_last4_early104/diagnosis/bounds.py'
    spec=importlib.util.spec_from_file_location('counter_frame_capacity_bounds',bound_path)
    bounds=importlib.util.module_from_spec(spec);spec.loader.exec_module(bounds)
    bounds.values()
    pins.update(bounds.inputs())
    receipt=bound_path.parent/'verified_bounds.json'
    pins[str(receipt.relative_to(ROOT))]=meta(receipt)
    assert set(bounds.lines())==set(LINES)
    for branch,base4,before4,prep,pair in (
        ('owned124',P|{124},O3|{0},32,(30,34)),
        ('early0',P|{0},O3|{124},30,(32,34)),
    ):
        assert len(base4)==len(before4)==4 and not base4&before4
        fifths=sorted(BOARD-base4-before4)
        assert len(fifths)==117 and prep in fifths and not set(pair)&(base4|before4|{prep})
        before5=before4|{prep}
        assert any(set(pair)<line<=before5|set(pair) for line in LINES)
        initial=Counter();arrivals=Counter()
        for a in fifths:
            x5=base4|{a}
            assert classify(x5,before4)[0]=='quiet'
            if a==prep:
                initial['interception']+=1
                continue
            initial['counter_setup']+=1
            for p in BOARD-x5-before5:
                xx=x5|{p}
                kind,_=classify(xx,before5)
                assert kind not in ('X_win','double_four')
                if set(pair)<=xx:
                    assert kind=='quiet'
                    arrivals['both_endpoints_owned']+=1
                elif set(pair)&xx:
                    arrivals['one_endpoint_owned']+=1
                else:
                    arrivals['both_endpoints_free']+=1
        assert initial=={'counter_setup':116,'interception':1}
        assert sum(arrivals.values())==116*115 and arrivals['both_endpoints_owned']==2
        frames=[]
        for ghost in pair:
            mate=next(p for p in pair if p!=ghost)
            base=base4|{ghost};before=before5|{mate}
            variables=tuple(sorted(BOARD-base-before))
            assert len(base)==5 and len(before)==6 and len(variables)==114
            counts=Counter();forced=[];quiet_forks=[];binding=hashlib.sha256()
            for j in range(1,114):
                for i in range(j):
                    index=i+comb(j,2);x=base|{variables[i],variables[j]}
                    kind,hs=classify(x,before);counts[kind]+=1
                    binding.update(encoded([index,sorted(x),kind,hs]))
                    if hs:forced.append({'index':index,'x7':sorted(x),'holes':hs})
                    if kind=='fork':quiet_forks.append({'index':index,'x7':sorted(x)})
            assert sum(counts.values())==6441 and not counts['X_win'] and not counts['double_four']
            ranked=bounds.rank(base,before)
            allowed=[r for r in ranked if r['axes']]
            frames.append({'name':f'{branch}_ghost{ghost}','base_x':sorted(base),
                'before_o6':sorted(before),'degree':2,'variables':list(variables),
                'positions':6441,'classification_counts':dict(counts),'forced':forced,
                'quiet_forks':quiet_forks,'classification_binding_sha256':binding.hexdigest(),
                'capacity_screen':{'free_after_O7':111,'lower_bound_uses_fixed_base_only':True,
                    'admissible_reply_count':len(allowed),'minimum':min(min(r['lower']) for r in ranked),
                    'best_replies':ranked[:12]},'complete_source':False})
        both=base4|set(pair)
        assert classify(both,before5)==('quiet',[])
        ranked=bounds.rank(both,before5)
        result[branch]={'fixed_x4':sorted(base4),'before_o4':sorted(before4),
            'proposed_O5':prep,'counter_endpoints':list(pair),'initial_partition':dict(initial),
            'actual_X6_histories':dict(arrivals),'source_frames':frames,
            'one_both_endpoint_H6_guard':{'x6':sorted(both),'before_o5':sorted(before5),
                'best_O6_capacity_replies':ranked[:12],'complete_source':False},
            'one_interception_fifth':{'x5':sorted(base4|{prep}),'before_o4':sorted(before4),
                'complete_source':False}}
    assert all(meta(ROOT/n)==pin for n,pin in pins.items())
    return {'format':'THIRD31-REMAINING-ROW-COUNTER-DOMAINS-V1',
        'source_completeness_claim':False,'ordinary_loss_claim':False,'native_queries':0,
        'conditional_reduction':'Two exact finite pure virtual H6 policies provide the ordinary two-endpoint counter; both-owned H6 and O5 interception fifth remain separate.',
        'branches':result,'proof_inputs':pins}


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--report',type=Path,default=HERE/'geometry.json')
    a=p.parse_args();data=run();raw=encoded(data)
    if a.report.exists():assert a.report.read_bytes()==raw
    else:a.report.write_bytes(raw)
    print(json.dumps({'path':str(a.report),'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest(),
        'frames':{f['name']:{'counts':f['classification_counts'],'capacity':f['capacity_screen']}
          for b in data['branches'].values() for f in b['source_frames']}},sort_keys=True),flush=True)
