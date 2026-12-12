"""Exact post-X8 domains for the exceptional early-91 fourth move."""
from itertools import combinations
from math import comb

B={1,31,57,91}
O3={4,33,62}
O4=O3|{83}
COUNTER={20,41,104}
P=[20,104,41]
LATE={
    'old91x31-61-collision41-104-o0':{457,763,771},
    'old91x31-61-force20':{
        59,289,314,317,404,856,911,916,1329,1519,1538,1539,8288,12859,
        13029,13039,22099,23374,23424,23425,31539,48918,58568,60869,
        62579,91880,95201,95282,95283,101393,101687,101692,114977,
        116084,116102,118493,119714,119736,135273,136604,138798,
        141048,141071,177534,178541,207703,
    },
}
assert sum(map(len,LATE.values()))==49

def domains():
    result={}
    for block in (61,121):
        base=B|({61} if block==121 else set())
        o5=O4|{block}
        for target in (41,104,20):
            x=base|{target};o=o5|(COUNTER-{target});degree=8-len(x)
            name=f'old91x31-{block}-force{target}'
            wins=2 if (block,target)==(61,41) else 0
            result[name]=(x,o,degree,comb(125-len(x)-len(o),degree),wins)
        for pair in combinations(sorted(COUNTER),2):
            left,=COUNTER-set(pair)
            for q in ((0,124) if block==61 else (0,)):
                x=base|set(pair)|({0} if q==124 else set())
                o=o5|{left,q};degree=8-len(x)
                name=f'old91x31-{block}-collision{pair[0]}-{pair[1]}-o{q}'
                result[name]=(x,o,degree,comb(125-len(x)-len(o),degree),0)
    assert len(result)==15
    assert sum(v[3]-v[4] for v in result.values())==740368
    return result
