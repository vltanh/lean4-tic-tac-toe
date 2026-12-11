"""Independent finite endpoint census; no source or search answers are used."""
from collections import Counter
from itertools import combinations, product
from math import comb
from pathlib import Path
import hashlib
import json

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
BOARD = frozenset(range(125))
R = frozenset((43,81,100))
P = frozenset((1,91,120))

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(',',':'))+'\n').encode()

def meta(path):
    raw = path.read_bytes()
    return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}

def geometry():
    lines = set()
    for delta in product((-1,0,1),repeat=3):
        if next((v for v in delta if v),0) != 1:
            continue
        for start in product(range(5),repeat=3):
            if all(0 <= start[j]+4*delta[j] < 5 for j in range(3)):
                lines.add(frozenset(sum((start[j]+t*delta[j])*(25,5,1)[j]
                                       for j in range(3)) for t in range(5)))
    assert len(lines) == 109
    return tuple(sorted(lines,key=lambda e:tuple(sorted(e))))

LINES = geometry()

def status(x,o):
    assert not x&o
    live = [e for e in LINES if not e&o]
    if any(e <= x for e in live):
        return 'X_win',()
    holes = tuple(sorted({next(iter(e-x)) for e in live if len(e&x) == 4}))
    if holes:
        return ('four' if len(holes) == 1 else 'double_four'),holes
    tails = [e-x for e in live if len(e&x) == 3]
    if any(a != b and a&b for i,a in enumerate(tails) for b in tails[:i]):
        return 'fork',()
    return 'quiet',()

def colex(x,base,variables):
    ranks = {p:i for i,p in enumerate(variables)}
    a,b = sorted(ranks[p] for p in x-base)
    return a+comb(b,2)

def run():
    pivot_path = ROOT/'exploration/recovered_third_1_91_120/counter_frames/pivot24.json'
    pivot = json.loads(pivot_path.read_text())
    report = {}
    for case,k in (('owned124',124),('early0',0)):
        fixed = P|{k}
        D = frozenset((31,33,62,24,124-k))
        variables = tuple(sorted(BOARD-fixed-D-R))
        assert len(variables) == 113
        declared = {int(row['name'].split('ghost')[-1]):row for row in pivot['frames'][case]}
        guard_roots = {frozenset(e['x6']):e['holes'][0]
                       for e in pivot['setup'][case]['distinct_forced_or_fork_H6']}
        counts = Counter()
        forced = {}
        both = {}
        digest = hashlib.sha256()
        for r in sorted(R):
            q6 = max(R-{r})
            mate, = R-{r,q6}
            o6 = D|{q6}
            for a in variables:
                x6 = fixed|{r,a}
                assert status(x6,D)[0] == 'quiet'
                counts['quiet_owned_endpoint_X6'] += 1
                for xp in sorted(BOARD-x6-o6):
                    x7 = x6|{xp}
                    kind,hs = status(x7,o6)
                    assert kind in ('quiet','four')
                    counts['ordered_X6_X7'] += 1
                    if xp == mate:
                        assert kind == 'quiet'
                        key = (tuple(sorted(x7)),tuple(sorted(o6)))
                        both[key] = {'x7':sorted(x7),'before_o6':sorted(o6)}
                        counts['both_endpoint_bindings'] += 1
                        route = 'both_endpoint'
                    elif kind == 'four':
                        h, = hs
                        assert h != mate and h not in R
                        assert status(x7,D|(R-{r}))[0] == 'four'
                        key = (r,tuple(sorted(x7)),h)
                        forced.setdefault(key,{'marker':r,'q6':q6,'mate':mate,
                            'x7':sorted(x7),'before_o6':sorted(o6),'forced_o7':h,
                            'ordered_arrivals':0})['ordered_arrivals'] += 1
                        counts['forced_H7_bindings'] += 1
                        route = 'forced_H7'
                    else:
                        assert status(x7,D|(R-{r}))[0] == 'quiet'
                        base = fixed|{r}
                        assert set(x7)-base <= set(variables)
                        counts['quiet_primary_adoptions'] += 1
                        route = 'primary'
                    digest.update(encoded([r,a,xp,route]))
        assert counts['quiet_owned_endpoint_X6'] == 339
        assert counts['ordered_X6_X7'] == 38307
        assert counts['both_endpoint_bindings'] == 339 and len(both) == 226
        source_unsafe = { (r,tuple(e['x7']),e['holes'][0])
                         for r,row in declared.items() for e in row['unsafe'] }
        assert set(forced) == source_unsafe
        assert all(v['ordered_arrivals'] == 2 for v in forced.values())

        # A forced H7 inherited from one of the nine original forced H6 roots
        # swaps O6=q6/O7=h with guard O6=h/X7=r/O7=q6, at identical sets.
        post = Counter();unresolved=[];post_digest=hashlib.sha256()
        for key,row in sorted(forced.items()):
            r,h,q6,mate = row['marker'],row['forced_o7'],row['q6'],row['mate']
            x7 = frozenset(row['x7']);o7 = D|{q6,h}
            original = x7-{r}
            if original in guard_roots:
                assert guard_roots[original] == h and max(R-{r}) == q6
                assert (D|{h})|{q6} == o7
                row['conditional_reuse'] = 'initial_forced_H6_guard_at_interception_r'
                row['guard_x6'] = sorted(original)
                post['initial_H6_guard_retimes'] += 1
                continue
            row['conditional_reuse'] = 'same_ghost_pure_shadow_then_forced_h'
            post['endpoint_created_forced_H7'] += 1
            extras = x7-(fixed|{r})
            assert len(extras) == 2
            for xp in sorted(BOARD-x7-o7):
                x8 = x7|{xp}
                assert status(x8,o7)[0] != 'X_win'
                available=[]
                source_o = D|(R-{r})
                for erased in sorted(extras):
                    shadow = x8-{erased}
                    if shadow&source_o or status(shadow,source_o)[0] != 'quiet':
                        continue
                    assert status(x8,source_o) == ('four',(h,))
                    assert source_o|{h} == o7|{mate}
                    available.append({'erased':erased,'shadow_index':colex(shadow,fixed|{r},variables)})
                if available:
                    assert xp != mate
                    post['pure_shadow_H8_bindings'] += 1
                    post_digest.update(encoded([r,sorted(x7),xp,available[0]]))
                else:
                    post['unresolved_H8_bindings'] += 1
                    unresolved.append({'marker':r,'x7':sorted(x7),'x8':sorted(x8),
                        'before_o7':sorted(o7),'xp8':xp,'mate':mate,
                        'reason':'both_endpoint_interception' if xp==mate else 'no_quiet_deletion_shadow'})

        # Default setup100 needs ghost100 only when one of ghosts43/81 is unsafe.
        main_counts=Counter();needed100=[]
        for a,b in combinations(variables,2):
            x6 = fixed|{a,b}
            kind,hs = status(x6,D)
            if kind != 'quiet':
                assert kind == 'four' and x6 in guard_roots
                main_counts['initial_forced_H6'] += 1
                continue
            bad=[r for r in (43,81) if status(x6|{r},D|(R-{r}))[0] != 'quiet']
            assert len(bad) <= 1
            if bad:
                setup, = bad
                assert status(x6|{100},D|{43,81})[0] == 'quiet'
                needed100.append({'x6':sorted(x6),'setup_o6':setup,
                    'ghost100_x7':sorted(x6|{100}),'fixed_o7':sorted(D|{43,81}),
                    'source_index':colex(x6|{100},fixed|{100},variables)})
                main_counts['switch_to_unsafe_endpoint'] += 1
            else:
                main_counts['default_setup100'] += 1
        assert len(needed100) == 6

        adaptive_vars = tuple(sorted(BOARD-(fixed|{100})-(D|{81})))
        adaptive_counts=Counter();adaptive_unsafe=[];multiplicity=Counter()
        for a,b in combinations(adaptive_vars,2):
            xx=fixed|{100,a,b};kind,holes=status(xx,D|{81});adaptive_counts[kind]+=1
            if kind!='quiet':adaptive_unsafe.append({'x7':sorted(xx),'kind':kind,'holes':list(holes)})
            multiplicity[int(a in variables)+int(b in variables)] += 1
        assert len(adaptive_vars)==114 and sum(adaptive_counts.values())==6441
        assert sum(k*v for k,v in multiplicity.items())==12769
        report[case]={'counts':dict(counts),'distinct_forced_H7':len(forced),
            'distinct_both_endpoint_H7':len(both),'binding_sha256':digest.hexdigest(),
            'forced_H7':list(forced.values()),'postblock_counts':dict(post),
            'postblock_binding_sha256':post_digest.hexdigest(),'unresolved_H8':unresolved,
            'both_endpoint_frames':[
                {'base_x6':sorted(fixed|pair),'before_o6':sorted(D|{q}),
                 'variables':sorted(BOARD-(fixed|pair)-(D|{q})),'positions':113}
                for pair,q in (({43,81},100),({43,100},81))],
            'no_endpoint_main_counts':dict(main_counts),'only_six_virtual_ghost100_entries':needed100,
            'adaptive_own100_H7_frame':{'base_x5':sorted(fixed|{100}),'before_o6':sorted(D|{81}),
                'degree':2,'variables':list(adaptive_vars),'raw_positions':6441,
                'counts':dict(adaptive_counts),'unsafe':adaptive_unsafe,
                'ordered_arrival_multiplicity':dict(sorted(multiplicity.items()))}}
    return {'format':'PIVOT24-OWNED-ENDPOINT-CONDITIONAL-CENSUS-V1',
            'complete_source':False,'complete_controller':False,'source_queries':0,
            'source_and_guard_contracts_are_required_not_proved_here':True,
            'proof_inputs':{str(p.relative_to(ROOT)):meta(p) for p in (Path(__file__),pivot_path)},
            'cases':report}

if __name__ == '__main__':
    out=HERE/'pivot24_owned_endpoints.json';result=run();raw=encoded(result)
    if out.exists():assert out.read_bytes()==raw
    else:out.write_bytes(raw)
    print(json.dumps({'path':str(out),'sha256':hashlib.sha256(raw).hexdigest(),
        'cases':{case:{k:v for k,v in row.items() if k in ('counts','distinct_forced_H7',
            'distinct_both_endpoint_H7','postblock_counts','no_endpoint_main_counts')}
            for case,row in result['cases'].items()}},sort_keys=True))
