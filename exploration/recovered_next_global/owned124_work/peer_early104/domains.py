"""Discovery domain for every nonwinning owned124 early104 H7 state."""
if not __debug__:
    raise RuntimeError('Assertions required')
from bisect import bisect_right
from math import comb
from pathlib import Path
import geometry_assessment as g

ROOT,CASE=g.ROOT,g.ROOT/'ordinary-5x5x5'
BOARD,BASE,BEFORE,VARIABLES,RANK,LINES=g.BOARD,g.BASE,g.BEFORE,g.VARIABLES,g.RANK,g.LINES
TOTAL=246905
NONWINNING=246902
REQUIRED=246901
EXCLUDED_WINS=frozenset((209612,227481,246904))
OPTIONAL_KNOWN=109649
CHOOSE={k:tuple(comb(i,k) for i in range(116)) for k in (2,3)}


def decode(index):
    assert type(index)is int and 0<=index<TOTAL
    k=bisect_right(CHOOSE[3],index)-1
    remaining=index-CHOOSE[3][k]
    j=bisect_right(CHOOSE[2],remaining,0,k)-1
    i=remaining-CHOOSE[2][j]
    assert 0<=i<j<k<115
    return BASE|{VARIABLES[a] for a in (i,j,k)}


def index_of(x):return g.index(frozenset(x))


def status(x,o=BEFORE):
    x,o=frozenset(x),frozenset(o)
    assert not x&o
    live=tuple(e for e in g.MASKS if not e&g.bits(o))
    kind,holes=g.classify(g.bits(x),live)
    assert kind!='double_four'
    return {'kind':'X_win' if kind=='win' else kind,'holes':list(holes)}


def frame():
    return {'base_x':sorted(BASE),'before_o6':sorted(BEFORE),
            'variables':list(VARIABLES),'degree':3,'raw_positions':TOTAL,
            'nonwinning_positions':NONWINNING,'required_positions':REQUIRED,
            'optional_already_completed_index':OPTIONAL_KNOWN}


def replies(x,preferred=()):
    geometry=status(x)
    assert geometry['kind']!='X_win'
    if geometry['holes']:
        assert len(geometry['holes'])==1
        return geometry['holes']
    x=frozenset(x)
    live=[e for e in LINES if not e&BEFORE]
    tails=[e-x for e in live if len(e&x)==3]
    conflicts=[a|b for i,a in enumerate(tails) for b in tails[:i] if a!=b and a&b]
    rank={q:i for i,q in enumerate(dict.fromkeys(preferred))}
    def key(q):
        return (sum(q not in cells for cells in conflicts),rank.get(q,len(rank)),
                -sum((len(e&x)+1)**3 for e in live if q in e),q)
    return sorted(BOARD-x-BEFORE,key=key)
