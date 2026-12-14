"""Independent ordinary routing for the center-five policy.

This module alone proves only routing and early-win guards. A full theorem
must separately verify the eight continuation families in FRAMES.
Each dispatch leaves X to play, with exactly one variable move still needed
to enter the corresponding fully quantified continuation family.
"""
from collections import Counter
from itertools import combinations
from functools import lru_cache
from pathlib import Path
import sys

CASE=Path(__file__).resolve().parent.parent
sys.path.insert(0,str(CASE))
from three_round.verify import BOARD,LINES
from center_five.domains import X5,O5,FRAMES,TABLES

def mask(s):return sum(1<<p for p in s)
LINE_MASKS=tuple(map(mask,LINES))

@lru_cache(None)
def live(o):
    om=mask(o);return tuple(m for m in LINE_MASKS if not m&om)

def win(x):
    m=mask(x);return any(m&e==e for e in LINE_MASKS)

def legal_x(x,o,p):
    assert p in BOARD-x-o
    xx=x|{p};assert not win(xx)
    return xx

def legal_o(x,o,p):
    assert p in BOARD-x-o
    oo=o|{p};assert not win(oo)
    return oo

def run(accept=None):
    assert __debug__ and len(X5)==len(O5)==5 and not X5&O5
    assert not win(X5) and not win(O5)
    assert max((mask(X5)&line).bit_count() for line in live(O5))==2
    counts=Counter();first=second=0
    def dispatch(label,x,o):
        fixed,before=FRAMES[label]
        assert fixed<=x and o==before and not x&o and len(x)==len(o)
        degree=len(before)+1-len(fixed)
        assert 1<=degree<=3 and len(x-fixed)==degree-1
        assert not win(x) and not win(o)
        # The next actual X move cannot win before the table's O response.
        assert max((mask(x)&line).bit_count() for line in live(o))<=3
        # Every next legal X cell completes a degree-sized subset of the
        # table's entire variable universe.  Earlier move order is immaterial.
        variables=BOARD-fixed-before
        assert x-fixed<=variables
        assert BOARD-x-o==variables-(x-fixed)
        if accept is not None:accept(label,x,o)
        counts[label]+=1
    for a in sorted(BOARD-X5-O5):
        first+=1;x6=legal_x(X5,O5,a)
        o6=legal_o(x6,O5,38 if a==0 else 0)
        for b in sorted(BOARD-x6-o6):
            second+=1;x7=legal_x(x6,o6,b)
            if a!=0:
                q=38 if 38 not in x7 else 86 if 86 not in x7 else 110
                o7=legal_o(x7,o6,q)
                dispatch('main' if q==38 else '38' if q==86 else '86',x7,o7)
                continue
            o7=legal_o(x7,o6,93 if b==100 else 100)
            for c in sorted(BOARD-x7-o7):
                x8=legal_x(x7,o7,c)
                if b==100:
                    q=25 if c==50 else 50
                    label='10050' if c==50 else '100'
                else:
                    q=93 if 93 not in x8 else 31 if 31 not in x8 else 124
                    label='zero' if q==93 else '93' if q==31 else '31_93'
                o8=legal_o(x8,o7,q);dispatch(label,x8,o8)
    assert first==115 and second==12995
    assert counts=={'main':12656,'38':224,'86':2,'zero':12210,'93':220,
                   '31_93':2,'100':110,'10050':1}
    assert sum(counts.values())==25425
    result={'x6_choices':first,'x6_x7_histories':second,'terminal_prefixes':dict(counts),
            'total_terminal_prefixes':sum(counts.values())}
    return result


def check_helper38():
    """After each actual X8, block the remaining pair with 63, 13, or 88."""
    base,before=FRAMES['38'];counts=Counter()
    for pair in combinations(sorted(BOARD-base-before),2):
        x=base|set(pair);assert len(x)==8 and not win(x)
        q=next(p for p in (63,13,88) if p not in x)
        o=legal_o(x,before,q)
        fixed,expected,degree,*_=TABLES['38_'+str(q)]
        assert fixed<=x and o==expected and len(x)==len(o)==8
        assert len(x-fixed)==degree-1
        assert max((mask(x)&line).bit_count() for line in live(o))<=3
        variables=BOARD-fixed-expected
        assert x-fixed<=variables and BOARD-x-o==variables-(x-fixed)
        counts[q]+=1
    assert counts=={63:6105,13:110,88:1}
    return dict(counts)
