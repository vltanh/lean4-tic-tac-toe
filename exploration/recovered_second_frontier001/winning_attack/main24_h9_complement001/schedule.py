"""Positive-only H9 proposal order with a persistent eight-start allowance."""
from collections import Counter
import geometry as g

def capacity_key(x,o,q,frequencies):
    x,o=g.cells(x),g.cells(o)
    assert q in g.safe_replies(x,o)
    final=o|{q};free=g.BOARD-x-final
    scores=[]
    for axis in range(3):
        layers=[[] for _ in range(5)];cross=0;impossible=False
        for line in g.LINES:
            if line&final:continue
            available=line-x-final
            if len(available)<2:impossible=True
            levels={(p//(25,5,1)[axis])%5 for p in line}
            if len(levels)==1:layers[next(iter(levels))].append(line)
            else:cross+=1
        # Pairwise disjoint planar rows/columns each require two distinct cells.
        # The two crossing-line cells may not be reserved for planar allocations.
        # This is only a coarse necessary capacity bound used to order proposals.
        demand=2*cross
        other=[a for a in range(3) if a!=axis]
        for planar in layers:
            directional=[]
            for a in other:
                directional.append(sum(len({(p//(25,5,1)[a])%5 for p in line})==1
                                       for line in planar))
            demand+=max([2*n for n in directional]+[2 if planar else 0])
        scores.append(demand)
    return (bool(impossible),min(scores)-len(free),sum(scores),
            -frequencies.get(q,0),q)

def replies(group,profile,tried,frequencies):
    key=group["key"];x=group["x9"];o=group["before_o8"]
    if sum(k==key and pid==profile for k,pid,_ in tried)>=8:return []
    legal=g.safe_replies(x,o);forced=g.holes(x,o)
    if forced:
        assert len(forced)==1 and legal==forced
        return sorted(q for q in legal if (key,profile,q) not in tried)
    used={q for k,_,q in tried if k==key}
    return sorted(legal-used,key=lambda q:capacity_key(x,o,q,frequencies))
