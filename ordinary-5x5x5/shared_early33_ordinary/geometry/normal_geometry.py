"""Finite ordinary-normal guard census; no source completion is assumed."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
from itertools import combinations, product
from math import comb
from pathlib import Path
import hashlib
import json

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
BOARD = frozenset(range(125))
BASE = frozenset((1,93))
BEFORE_O5 = frozenset((0,31,33,62,124))
BEFORE_O6 = BEFORE_O5 | {91}
ENDPOINTS = frozenset((4,120))
DOUBLE_BASE = BASE | ENDPOINTS


def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()


def meta(path):
    raw=Path(path).read_bytes()
    return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}


def lines():
    out=set()
    for direction in product((-1,0,1),repeat=3):
        if next((v for v in direction if v),0)!=1: continue
        for start in product(range(5),repeat=3):
            if all(0<=start[j]+4*direction[j]<5 for j in range(3)):
                out.add(frozenset(sum((start[j]+t*direction[j])*(25,5,1)[j]
                                      for j in range(3)) for t in range(5)))
    assert len(out)==109 and all(len(a&b)<=1 for a,b in combinations(out,2))
    return tuple(sorted(out,key=lambda e:tuple(sorted(e))))


LINES=lines()


def won(x): return any(e<=x for e in LINES)


def holes(x,o):
    return frozenset(next(iter(e-x)) for e in LINES if not e&o and len(e&x)==4)


def fork(x,o):
    tails=[e-x for e in LINES if not e&o and len(e&x)==3]
    return any(a!=b and a&b for i,a in enumerate(tails) for b in tails[:i])


def four_roots(base,o,n,avoid=()):
    free=BOARD-base-o-frozenset(avoid); result={}
    for e in LINES:
        if e&o: continue
        for h in sorted(e-base):
            need=(e-{h})-base
            if not need<=free or len(base|need)>n: continue
            for more in combinations(sorted(free-need-{h}),n-len(base|need)):
                x=base|need|frozenset(more)
                if not won(x): result.setdefault(x,set()).add(h)
    assert all(holes(x,o)==hs and len(hs)==1 for x,hs in result.items())
    return result


def build():
    prior=HERE/'guards.json'
    guards=json.loads(prior.read_bytes())
    bad72={frozenset(row['x7']) for row in guards['entries']}
    assert len(bad72)==72 and guards['actual_before_o6']==sorted(BEFORE_O6)
    # A source at both actual endpoints covers the entire degree-three frame.
    double_four=four_roots(DOUBLE_BASE,BEFORE_O6,7)
    assert len(double_four)==56
    assert max(len(e&DOUBLE_BASE) for e in LINES if not e&BEFORE_O6)==1
    first=four_roots(BASE,BEFORE_O5,6,(91,))
    assert len(first)==3140
    first_counts=Counter(); first_digest=hashlib.sha256(); first_total=0
    for x,hh in sorted(first.items(),key=lambda row:tuple(sorted(row[0]))):
        h=next(iter(hh))
        if h==91: continue
        xx=x|{91}; actual=BEFORE_O5|{h}
        assert not won(xx) and not holes(xx,actual) and not fork(xx,actual)
        q=24 if 24 not in xx else 104 if 104 not in xx else 20
        assert q in BOARD-xx-BEFORE_O5
        if q!=h: assert holes(xx,BEFORE_O5|{q})=={h}
        first_counts[f'{q}:'+('same' if q==h else 'swap')]+=1
        first_digest.update(encoded([sorted(x),h,sorted(xx),q]))
        first_total+=1
    assert first_total==3022
    assert dict(first_counts)=={'24:swap':2978,'24:same':4,'104:swap':36,'104:same':1,'20:swap':3}
    # All occupied-endpoint forced arrivals are checked before quotienting.
    unique={}; ordered=0; skipped72=0; endpoint_hole=0
    for r,mate in ((4,120),(120,4)):
        for x,hh in sorted(four_roots(BASE|{r},BEFORE_O6,7,(mate,)).items(),key=lambda row:tuple(sorted(row[0]))):
            h=next(iter(hh))
            if h==mate:
                # Actual O7=mate blocks the four and enters the r source.
                endpoint_hole+=1
                continue
            assert h not in ENDPOINTS
            if x in bad72:
                skipped72+=1
                continue
            xx=x|{mate}; actual=BEFORE_O6|{h}
            assert not won(xx) and not holes(xx,actual) and not fork(xx,actual)
            unique.setdefault((xx,actual),[]).append({'x7':sorted(x),'owned_endpoint':r,'arrival':mate,'forced_O7':h})
            ordered+=1
    assert (ordered,skipped72,endpoint_hole,len(unique))==(9384,36,8,6468)
    entries=[]; bindings=hashlib.sha256(); reused=0; reuse_bindings=0
    for (x,o),parents in sorted(unique.items(),key=lambda row:(tuple(sorted(row[0][0])),tuple(sorted(row[0][1])))):
        h=next(iter(o-BEFORE_O6))
        erased=[p for p in sorted(x-DOUBLE_BASE) if holes(x-{p},BEFORE_O6)=={h}]
        if erased:
            p=erased[0]; shadow=x-{p}
            assert shadow in double_four and double_four[shadow]=={h}
            assert p in BOARD-shadow-o and not won(x)
            # The shadow source must play h; its next actual response has
            # exactly the requested X8/before-O8 occupancy.
            bindings.update(encoded([sorted(x),sorted(o),p,sorted(shadow),h]))
            reused+=1; reuse_bindings+=len(parents)
            continue
        carrier=[e for e in LINES if not e&BEFORE_O6 and not e&DOUBLE_BASE
                 and x==DOUBLE_BASE|(e-{h}) and h in e]
        assert len(carrier)==1 and len(parents)==2
        entries.append({'index':len(entries),'x8':sorted(x),'before_o7':sorted(o),
                        'blocked_hole':h,'blocked_carrier':sorted(carrier[0]),
                        'kind':'quiet','ordered_predecessors':parents})
    assert len(entries)==270 and reused==6198 and reuse_bindings==8844
    disjoint=[e for e in LINES if not e&(BEFORE_O6|DOUBLE_BASE)]
    assert len(disjoint)==54
    assert {tuple(row['blocked_carrier']) for row in entries}=={tuple(sorted(e)) for e in disjoint}
    return {'format':'GENERIC-NORMAL-FINITE-GUARD-DOMAIN-V1','geometry_only':True,
            'complete_source_claimed':False,'complete_first_claimed':False,
            'base_x':sorted(BASE),'before_o5':sorted(BEFORE_O5),'before_o6':sorted(BEFORE_O6),
            'double_source':{'base_x':sorted(DOUBLE_BASE),'before_o6':sorted(BEFORE_O6),
                             'raw_H7':comb(115,3),'single_fours':56,'wins':0,'double_fours':0,'quiet_forks':0},
            'initial_H6_single_fours':3140,'initial_hole91':118,
            'first_block_X7_91':3022,'first91_selector_counts':dict(sorted(first_counts.items())),
            'first91_bindings_sha256':first_digest.hexdigest(),
            'first91_premise':'Requires a complete shared early91 H7 main24/corner source; no existing per-second source is silently enlarged.',
            'owned_endpoint_mate_hole_H7':8,'guard72_owned_four_bindings':36,
            'occupied_mate_orderings_after_guard72':9384,'occupied_mate_distinct_after_guard72':6468,
            'double_source_step_targets':6198,'double_source_step_orderings':8844,
            'double_source_step_bindings_sha256':bindings.hexdigest(),
            'remaining_H8_guard_carriers':54,'remaining_H8_guards':270,'remaining_H8_guard_orderings':540,
            'entries':entries,
            'proof_inputs':{str(p.relative_to(ROOT)):meta(p) for p in (Path(__file__),prior)},
            'notes':['Entries are actual eight-X/seven-O inputs. Their O8 is adaptive; blocked_hole was already played at O7.',
                     'All270 targets are quiet after their actual O7. They are not completed certificates.',
                     'The6198 reductions retain the exact pure/finite child returned by the completed both-endpoint source.',
                     'The3022 first91 reductions are only conditional source inclusions until the shared early91 contract completes.']}


if __name__=='__main__':
    report=build();target=HERE/'normal_guards270.json'
    assert not target.exists();target.write_bytes(encoded(report))
    print(json.dumps({'path':str(target.relative_to(ROOT)),**meta(target),
                      'H8_guards':270,'both_source_reuses':6198,'first91_delegations':3022},sort_keys=True))
