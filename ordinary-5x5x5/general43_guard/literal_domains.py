"""Exact small interception domains for the generalized swapped43 controller."""
if not __debug__:
    raise RuntimeError('Assertions required.')
from pathlib import Path
import sys

HERE=Path(__file__).resolve().parent
from .h7_ghost41 import domains41 as geometry

BOARD=geometry.BOARD;LINES=geometry.LINES
BASE=frozenset({0,1,43,91});O4=frozenset({4,20,33,62});O5=O4|{104}
FORCED=((19,67,115),(19,115,67),(31,61,121),
        (31,121,61),(61,121,31),(67,115,19))

def cases():
    result={}
    for a,b,h in FORCED:
        x=BASE|{a,b};o=O5|{h}
        assert geometry.holes(x,O5)=={h}
        result[f'forced_{h}']=(x,o)
    result['both41_83']=(BASE|{41,83},O5|{31})
    for name,(x,o) in result.items():
        assert len(x)==len(o) and not x&o
        assert not geometry.won(x) and not geometry.won(o)
        assert max(len(e&x) for e in LINES if not e&o)<=2
        for p in BOARD-x-o:
            assert not geometry.won(x|{p}) and not geometry.holes(x|{p},o)
    return result

CASES=cases()
