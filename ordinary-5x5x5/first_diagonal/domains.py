"""Exact certificate domains for the first unused body diagonal."""
from math import comb
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent))
from three_round.verify import LINES

B = {1,57,120}
O5 = {0,4,33,62,91}
F = B|{124}


def table_domains():
    result = {}
    def add(name,x,o,degree,excluded=0):
        assert name not in result and not x&o
        assert len(x)+degree==len(o)+1
        result[name]=(set(x),set(o),degree,comb(125-len(x)-len(o),degree),excluded)
    add('body124-122-default31',F,O5|{122,31},4,12)
    add('body124-121-default31',F|{122},O5|{121,31},3)
    add('body124-123-default31',F|{122,121},O5|{123,31},2)
    for axis,q,pins in (
        (122,83,{31}),
        (122,109,{31,83,5}),
        (121,83,{31,122}),
        (121,5,{31,122,83}),
        (123,83,{31,122,121}),
    ):
        x=F|pins
        add(f'body124-collision-{axis}-{q}',x,O5|{axis,q},8-len(x))
    s=F|{31,83}
    for i,q in enumerate((24,100,104)):
        x=s|set((24,100,104)[:i])
        add(f'collision9-122-5-{q}',x,O5|{122,5,q},3-i)
    pairs=singles=0
    for raw in LINES:
        line=set(raw)
        if line&(O5|{124}):continue
        if len(line&B)==1:
            for q in sorted(line-B):
                name='tactical8-'+'-'.join(map(str,sorted(line)))+'-block-'+str(q)
                add(name,B|(line-B-{q}),O5|{124,q},2)
                pairs+=1
        else:
            assert not line&B
            for q in sorted(line):
                extra=line-{q}
                name='tactical-single8-'+'-'.join(map(str,sorted(extra)))
                add(name,B|extra,O5|{124,q},1)
                singles+=1
    assert (pairs,singles)==(36,295) and len(result)==342
    return result
