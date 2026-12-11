"""Independent geometry for the owned124 early104 source obligation.

No certificate or candidate table supplies a premise. This is a finite domain
and move-order census, not a completed defense.
"""
if not __debug__:
    raise RuntimeError('Assertions required')

from collections import Counter
from itertools import combinations, product
from pathlib import Path
import hashlib
import json
import time

HERE = Path(__file__).resolve().parent
PARENT = HERE.parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
BOARD = frozenset(range(125))
BASE = frozenset((1,104,120,124))
BEFORE = frozenset((0,4,20,33,62,91))
O5 = BEFORE-{4}
VARIABLES = tuple(sorted(BOARD-BASE-BEFORE))
RANK = {p:i for i,p in enumerate(VARIABLES)}


def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(',',':'))+'\n').encode()


def meta(path):
    raw = path.read_bytes()
    return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}


def bits(points):
    return sum(1<<p for p in points)


def lines():
    answer = set()
    for step in product((-1,0,1),repeat=3):
        if next((v for v in step if v),0) != 1:
            continue
        for start in product(range(5),repeat=3):
            if all(0 <= a+4*b < 5 for a,b in zip(start,step)):
                answer.add(frozenset(sum((start[j]+i*step[j])*(25,5,1)[j]
                                         for j in range(3)) for i in range(5)))
    assert len(answer) == 109
    return tuple(sorted(answer,key=lambda e:tuple(sorted(e))))


LINES = lines()
MASKS = tuple(map(bits,LINES))
LIVE = tuple(e for e in MASKS if not e & bits(BEFORE))
LIVE5 = tuple(e for e in MASKS if not e & bits(O5))


def classify(mask, live):
    holes = set()
    tails = []
    for edge in live:
        n = (edge & mask).bit_count()
        if n == 5:
            return 'win', ()
        if n == 4:
            holes.add((edge & ~mask).bit_length()-1)
        elif n == 3:
            tails.append(edge & ~mask)
    if holes:
        return ('four' if len(holes)==1 else 'double_four'), tuple(sorted(holes))
    if any(a != b and a & b for i,a in enumerate(tails) for b in tails[:i]):
        return 'fork', ()
    return 'quiet', ()


def index(points):
    assert BASE <= points and len(points)==7 and not points & BEFORE
    i,j,k = sorted(RANK[p] for p in points-BASE)
    return i+j*(j-1)//2+k*(k-1)*(k-2)//6


def main():
    started = time.monotonic()
    files = (Path(__file__),PARENT/'geometry.json',PARENT/'forced_contract.json')
    pins = {str(p.relative_to(ROOT)):meta(p) for p in files}
    original = json.loads((PARENT/'geometry.json').read_text())
    contract = json.loads((PARENT/'forced_contract.json').read_text())
    required_exclusions = {109649,209612,227481,246904}
    assert contract['early104_excluded_H7'] == sorted(required_exclusions)
    prefixes = tuple(frozenset(x) for x in original['early104_X6'])
    assert len(prefixes) == len(set(prefixes)) == 6531 and len(VARIABLES) == 115

    arrivals = Counter()
    for x in prefixes:
        assert len(x)==6 and BASE <= x and not x & BEFORE
        assert classify(bits(x),LIVE5)[0] == 'quiet'
        assert 4 in BOARD-x-O5
        choices = BOARD-x-BEFORE
        assert len(choices)==113
        for p in choices:
            xx = x|{p}
            assert classify(bits(xx),LIVE)[0] != 'win'
            arrivals[index(xx)] += 1
    assert sum(arrivals.values()) == 6531*113
    assert set(arrivals) == set(range(246905))-required_exclusions

    raw_counts = Counter()
    required_counts = Counter()
    holes = Counter()
    forced_rows = []
    fork_rows = []
    exclusions = []
    digest = hashlib.sha256()
    count = 0
    for k in range(2,len(VARIABLES)):
        for j in range(1,k):
            for i in range(j):
                x = BASE|{VARIABLES[i],VARIABLES[j],VARIABLES[k]}
                assert index(x) == count
                kind,hs = classify(bits(x),LIVE)
                raw_counts[kind] += 1
                digest.update(encoded([count,kind,list(hs)]))
                if count in required_exclusions:
                    exclusions.append({'index':count,'x7':sorted(x),'kind':kind,'holes':list(hs)})
                else:
                    required_counts[kind] += 1
                    assert kind not in ('win','double_four')
                    if kind == 'four':
                        forced_rows.append({'index':count,'x7':sorted(x),'reply':hs[0]})
                        holes[hs[0]] += 1
                    elif kind == 'fork':
                        safe_replies = []
                        for q in sorted(BOARD-x-BEFORE):
                            if all(not any(edge <= x|{p} for edge in LINES if not edge & (BEFORE|{q}))
                                   for p in BOARD-x-BEFORE-{q}):
                                # Immediate-X-win safety only, not a defense.
                                safe_replies.append(q)
                        fork_rows.append({'index':count,'x7':sorted(x),'no_immediate_X_win_replies':safe_replies})
                count += 1
    assert count == 246905 and raw_counts['win']==3
    assert [e['index'] for e in exclusions if e['kind']!='win'] == [109649]

    retimings = []
    for entry in original['forced_X6']:
        x = frozenset(entry['x6']); h = entry['reply']
        if h in (41,83,104):
            continue
        for p in sorted(BOARD-x-(O5|{h})):
            xx = x|{p}
            if 4 in xx or 104 not in xx:
                continue
            idx = index(xx)
            assert idx in arrivals
            if h != 4:
                assert classify(bits(xx),LIVE) == ('four',(h,))
            assert (O5|{h})|{4} == BEFORE|{h}
            retimings.append([sorted(x),p,h,idx])
    assert len(retimings)==1033==contract['counts']['forced_O6_early104_retime']
    result = {
        'format':'OWNED124-EARLY104-INDEPENDENT-GEOMETRY-V1',
        'complete_source':False,'certificate_replay':False,
        'base_x':sorted(BASE),'before_o6':sorted(BEFORE),'variables':list(VARIABLES),
        'raw_positions':count,'required_positions':len(arrivals),
        'nonwinning_positions':count-raw_counts['win'],
        'raw_classification':dict(raw_counts),'required_classification':dict(required_counts),
        'classification_sha256':digest.hexdigest(),'excluded':exclusions,
        'initial_X6_prefixes':len(prefixes),'all_initial_O6_4_legal':True,
        'ordered_initial_X6_X7_bindings':sum(arrivals.values()),
        'initial_X7_multiplicity_counts':dict(Counter(arrivals.values())),
        'forced_O6_retimings':len(retimings),
        'forced_O6_retimings_sha256':hashlib.sha256(encoded(retimings)).hexdigest(),
        'extra_retiming_source_obligations':0,
        'forced_hole_counts':dict(sorted(holes.items())),
        'forced_roots':forced_rows,'quiet_forks':fork_rows,
        'proof_inputs':pins,
    }
    assert all(meta(ROOT/name)==pin for name,pin in pins.items())
    target = HERE/'geometry_assessment.json'
    data = encoded(result)
    if target.exists():
        assert target.read_bytes()==data
    else:
        target.write_bytes(data)
    print(json.dumps({k:result[k] for k in ('raw_positions','required_positions','nonwinning_positions',
        'raw_classification','required_classification','initial_X6_prefixes',
        'ordered_initial_X6_X7_bindings','initial_X7_multiplicity_counts',
        'forced_O6_retimings','extra_retiming_source_obligations')},sort_keys=True),flush=True)
    print(json.dumps({'report':str(target.relative_to(ROOT)),**meta(target),
                      'seconds':time.monotonic()-started},sort_keys=True),flush=True)


if __name__ == '__main__':
    main()
