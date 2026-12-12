"""Finite guard domain for the proposed common left H8 source.

This enumerates line incidences only. No certificate, candidate selector,
source completion or opening completion is assumed.
"""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter, defaultdict
from itertools import combinations, product
from pathlib import Path
import hashlib
import json

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
BOARD = frozenset(range(125))
BASE = frozenset((1,93))
BEFORE_O6 = frozenset((0,31,33,62,91,124))
LEFT_BASE = BASE | {4}
LEFT_BEFORE_O7 = BEFORE_O6 | {120}


def encoded(x):
    return (json.dumps(x,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()


def meta(p):
    raw=Path(p).read_bytes()
    return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}


def lines():
    result=set()
    for a in product(range(5),repeat=3):
        for step in product((-1,0,1),repeat=3):
            if next((v for v in step if v),0)!=1:
                continue
            if all(0<=a[j]+4*step[j]<5 for j in range(3)):
                result.add(frozenset(sum((a[j]+t*step[j])*(25,5,1)[j]
                                        for j in range(3)) for t in range(5)))
    assert len(result)==109
    assert all(len(a&b)<=1 for a,b in combinations(result,2))
    return tuple(sorted(result,key=lambda x:tuple(sorted(x))))


LINES=lines()
MASKS=tuple(sum(1<<p for p in e) for e in LINES)


def bits(x):
    return sum(1<<p for p in x)


def won(x):
    return any(e<=x for e in LINES)


def holes(x,o):
    return frozenset(next(iter(e-x)) for e in LINES if not e&o and len(e&x)==4)


def is_fork(x,o):
    tails=[e-x for e in LINES if not e&o and len(e&x)==3]
    return any(a!=b and a&b for i,a in enumerate(tails) for b in tails[:i])


def next_obstructions(x,o):
    xb,ob=bits(x),bits(o)
    live=[e for e in MASKS if not e&ob]
    out=[]
    for p in sorted(BOARD-x-o):
        xx=xb|(1<<p)
        if any(e&xx==e for e in MASKS):
            out.append({'next_X':p,'kind':'Xwin'})
            continue
        hh={e&~xx for e in live if (e&xx).bit_count()==4}
        if len(hh)>1:
            out.append({'next_X':p,'kind':'double_four',
                        'holes':sorted(h.bit_length()-1 for h in hh)})
    return out


def double_fours(base,o,n):
    live=[e for e in LINES if not e&o]
    out=set()
    # Every pair of distinct current-four lines appears in this enumeration.
    for a,b in combinations(live,2):
        for ha in a-base:
            for hb in b-base:
                if ha==hb:
                    continue
                x=base|(a-{ha})|(b-{hb})
                if len(x)==n and not won(x) and len(holes(x,o))>1:
                    out.add(x)
    return out


def build():
    bad=double_fours(LEFT_BASE,LEFT_BEFORE_O7,8)
    assert len(bad)==18
    assert all(not won(LEFT_BEFORE_O7|{q})
               for x in bad for q in BOARD-x-LEFT_BEFORE_O7)
    # The ordinary normal core fixes only 1 and 93. Removing its virtual4 is
    # a distinct valid predecessor case, in addition to the five free marks.
    pred=defaultdict(list)
    for x in sorted(bad,key=lambda x:tuple(sorted(x))):
        for p in sorted(x-BASE):
            xx=x-{p}
            pred[xx].append({'left_X8':sorted(x),'inserted_X':p,
                            'insertion_kind':'virtual_endpoint4' if p==4 else 'ordinary_future_X',
                            'left_before_O7':sorted(LEFT_BEFORE_O7),
                            'left_two_holes':sorted(holes(x,LEFT_BEFORE_O7))})
    assert len(pred)==72 and sum(map(len,pred.values()))==108
    rows=[]
    for i,(x,arrivals) in enumerate(sorted(pred.items(),key=lambda t:tuple(sorted(t[0])))):
        assert len(x)==7 and BASE<=x and not x&BEFORE_O6 and not won(x)
        hs=holes(x,BEFORE_O6)
        assert len(hs)<=1
        if hs:
            h=next(iter(hs))
            assert not next_obstructions(x,BEFORE_O6|{h})
            safe=[h]
            kind='single_four'
        else:
            assert is_fork(x,BEFORE_O6)
            safe=[q for q in sorted(BOARD-x-BEFORE_O6)
                  if not next_obstructions(x,BEFORE_O6|{q})]
            assert safe
            kind='quiet_fork'
        rows.append({'index':i,'x7':sorted(x),'before_o6':sorted(BEFORE_O6),
                     'kind':kind,'current_holes':sorted(hs),
                     'forced_O7':next(iter(hs)) if hs else None,
                     'owns_endpoint4':4 in x,
                     'pure_next_move_screen_O7':safe,
                     'bad_left_source_bindings':arrivals})
    assert Counter(r['kind'] for r in rows)=={'single_four':54,'quiet_fork':18}
    assert Counter((r['owns_endpoint4'],r['kind']) for r in rows)=={
        (True,'single_four'):36,(True,'quiet_fork'):18,(False,'single_four'):18}
    assert not double_fours(BASE,BEFORE_O6,7)
    variables=set().union(*(x-LEFT_BASE for x in bad))
    assert variables=={6,8,11,12,16,20,21,26,28,51,52,76,100,101}
    second_counts={str(b):sum(b in frozenset(r['x7']) for r in rows)
                   for b in sorted(BOARD-{1})}
    actual_markers={b for b in BOARD-{1} if second_counts[str(b)]}
    assert actual_markers==variables|{4,93}
    normal_markers=BOARD-BEFORE_O6-{1}
    safe_markers=normal_markers-actual_markers
    assert len(normal_markers)==118 and len(safe_markers)==102
    return {'format':'COMMON-LEFT-NORMAL-H7-GUARD-GEOMETRY-V1',
            'geometry_only':True,'new_source_claimed':False,'new_second_claimed':False,
            'base_x':sorted(BASE),'actual_before_o6':sorted(BEFORE_O6),
            'left_virtual_base_x8':sorted(LEFT_BASE),
            'left_virtual_before_o7':sorted(LEFT_BEFORE_O7),
            'left_bad_H8':len(bad),'ordinary_H7_guards':len(rows),
            'ordinary_H7_counts':dict(Counter(r['kind'] for r in rows)),
            'owns4_guards':54,'virtual4_preview_guards':18,
            'ordered_bad_left_bindings':108,'normal_H7_double_fours':0,
            'left_bad_variable_markers':sorted(variables),
            'second_markers_in_these_guards':sorted(actual_markers),
            'normal_domain_second_markers':sorted(normal_markers),
            'normal_second_markers_avoiding_these_guards':sorted(safe_markers),
            'guard_count_by_second_marker':second_counts,'entries':rows,
            'scope_notes':[
                'All rows are actual seven-X/six-O input boards, not completed defenses.',
                'For virtual_endpoint4 the excluded H8 board is a policy preview; it is not the actual H7 board or an asserted reachable actual H8 loss.',
                'For ordinary_future_X, the displayed before-O7 set is the left-source lookup context. At a quiet fork, choosing actual O7=120 would realize that context. At a single four, actual O7 must instead be its hole; the later h/120 exchange cannot use the excluded source lookup.',
                'The O7 screen only excludes an immediate next-X win/double-four. It is a necessary tactical screen for pure continuations, not a certificate.',
                'Every single-four row has its exact mandatory O7 and no immediate post-block fork obstruction.',
                'Avoiding these72 guards does not discharge early0/33/91, both-endpoint or earlier-prefix obligations.'
            ],'proof_inputs':{str(Path(__file__).relative_to(ROOT)):meta(__file__)}}


def main():
    r=build();p=HERE/'guards.json';assert not p.exists();p.write_bytes(encoded(r))
    print(json.dumps({'path':str(p.relative_to(ROOT)),**meta(p),
                      'guards':r['ordinary_H7_guards'],'counts':r['ordinary_H7_counts'],
                      'bindings':r['ordered_bad_left_bindings']},sort_keys=True))


if __name__=='__main__':
    main()
