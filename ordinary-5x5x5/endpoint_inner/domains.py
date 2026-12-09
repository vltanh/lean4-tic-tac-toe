"""Exact table domains for X's early occupation of cell31."""
from math import comb

X = {1,4,31,57}
O5 = {0,33,62,91,124}
BLOCKS = [83,5,109]
PREFERENCES = [120,24,104,100]

def domains():
    result = {}
    for i,p in enumerate(BLOCKS):
        for j,q in enumerate(PREFERENCES[:4-i]):
            x = X | set(BLOCKS[:i]) | set(PREFERENCES[:j])
            o = O5 | {p,q}
            degree = 8-len(x)
            total = comb(125-len(x)-len(o),degree)
            excluded = 11 if (i,j)==(0,0) else 0
            result[f'endpoint31-{p}-{q}'] = (x,o,degree,total,excluded)
    assert len(result)==9
    assert sum(d[3]-d[4] for d in result.values())==7160118
    return result
