"""Exact ordinary positions and complete table domains for the center-five defense."""
from math import comb
from pathlib import Path
import sys

CASE=Path(__file__).resolve().parent.parent
sys.path.insert(0,str(CASE))
from three_round.verify import BOARD,LINES,won

X5=frozenset({14,29,62,98,113})
O5=frozenset({4,41,72,81,112})
FRAMES={
    'main':(X5,O5|{0,38}),
    '38':(X5|{38},O5|{0,86}),
    '86':(X5|{38,86},O5|{0,110}),
    'zero':(X5|{0},O5|{38,100,93}),
    '93':(X5|{0,93},O5|{38,100,31}),
    '31_93':(X5|{0,31,93},O5|{38,100,124}),
    '100':(X5|{0,100},O5|{38,93,50}),
    '10050':(X5|{0,50,100},O5|{38,93,25}),
}

# fixed X, O before the table reply, degree, total, direct entries, late books,
# latest ordinary terminal round. All entries are nonwinning for X.
TABLES={
    'main':(*FRAMES['main'],3,234136,234101,35,9),
    'zero':(*FRAMES['zero'],3,221815,221788,27,10),
    '93':(*FRAMES['93'],2,5995,5992,3,10),
    '86':(*FRAMES['86'],1,111,108,3,9),
    '38_63':(X5|{38},O5|{0,86,63},3,221815,221809,6,10),
    '38_13':(X5|{38,63},O5|{0,86,13},2,5995,4425,1570,10),
    '38_88':(X5|{13,38,63},O5|{0,86,88},1,109,106,3,10),
    '100':(*FRAMES['100'],2,5995,5995,0,9),
    '10050':(*FRAMES['10050'],1,109,109,0,9),
}


def check_domains():
    assert len(TABLES)==9 and len(FRAMES)==8
    assert sum(t[3] for t in TABLES.values())==696080
    assert sum(t[4] for t in TABLES.values())==694433
    assert sum(t[5] for t in TABLES.values())==1647
    for name,(x,o,degree,total,direct,late,bound) in TABLES.items():
        assert not x&o and not won(x) and not won(o)
        assert len(x)+degree==len(o)+1 and 1<=degree<=3
        assert comb(125-len(x)-len(o),degree)==total==direct+late
        assert len(o)+1<=bound<=10
        assert max(len(set(l)&x) for l in LINES if not set(l)&o)+degree<5
        if name in FRAMES:assert (x,o)==FRAMES[name]
