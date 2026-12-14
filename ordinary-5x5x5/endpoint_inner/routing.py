"""Independently compose the complete endpoint-inner response tables."""
from collections import Counter
from itertools import combinations
from math import comb
import array
import json
import sys

from three_round.verify import BOARD, LINES, won
from bulk_verify.verify import unique_object,reject_constant
from endpoint_inner.domains import X,O5,BLOCKS,PREFERENCES,domains

LS=tuple(frozenset(line) for line in LINES)

def holes(x,o):
    return {next(iter(line-x)) for line in LS
            if not line&o and len(line&x)==4}

class Table:
    def __init__(self,directory,name,expected):
        with (directory/(name+'.json')).open() as stream:
            self.data=json.load(stream,object_pairs_hook=unique_object,
                                parse_constant=reject_constant)
        self.x,self.o,self.degree,total,excluded=expected
        d=self.data
        assert d['base_x']==sorted(self.x) and d['base_o']==sorted(self.o)
        assert d['degree']==self.degree and d['total']==total
        assert d['variables']==sorted(BOARD-self.x-self.o)
        assert d['covered']==total-excluded
        self.rank={p:i for i,p in enumerate(d['variables'])}
        self.coverage=array.array('I',(directory/(name+'.coverage')).read_bytes())
        if sys.byteorder!='little':self.coverage.byteswap()
        assert len(self.coverage)==total

    def all_next(self,x,o):
        assert len(x)==7 and self.x<=x and self.o==o and not x&o
        assert len(x-self.x)==self.degree-1
        assert x-self.x<=set(self.rank)
        assert BOARD-x-o<=set(self.rank)
        assert not won(x) and not holes(x,o)
        # Every X8 lies in the full table domain. With no live four at X7,
        # none can be an already-winning X exclusion.

    def reply(self,x,o):
        assert len(x)==8 and self.x<=x and o==self.o and not x&o
        assert not won(x)
        variables=sorted(self.rank[p] for p in x-self.x)
        assert len(variables)==self.degree
        index=sum(comb(v,k) for k,v in enumerate(variables,1))
        token=self.coverage[index]
        assert 1<=token<=len(self.data['supports'])
        final_o=set(self.data['supports'][token-1][0])
        assert self.o<final_o and len(final_o)==8 and not final_o&x
        q,=final_o-self.o
        assert q in BOARD-x-self.o
        return q,final_o

def run(directory):
    specs=domains()
    tables={name:Table(directory,name,spec) for name,spec in specs.items()}
    critical=frozenset({5,31,57,83,109})
    assert critical in LS and len(critical&X)==2 and not critical&O5
    assert all(len(line&X)<=1 for line in LS if not line&O5 and line!=critical)
    assert critical-X==set(BLOCKS)

    # Check every post-X6 root and the chosen sixth reply directly.
    root_counts=Counter()
    for extra in combinations(sorted(BOARD-X-O5),2):
        x6=X|set(extra)
        assert len(x6)==6 and not won(x6)
        p=next(q for q in BLOCKS if q not in x6)
        threat=holes(x6,O5)
        assert not threat or threat=={p}
        assert not holes(x6,O5|{p})
        root_counts[p]+=1
    assert root_counts=={83:6555,5:114,109:1}

    counts=Counter();table_routes=Counter();forced_sets=0;late_histories=0
    for i,p in enumerate(BLOCKS):
        base=X|set(BLOCKS[:i]);o6=O5|{p}
        assert all(len(line&base)<=1 for line in LS if not line&o6)
        variable_count=7-len(base)
        choices=sorted(BOARD-base-o6)
        # Each X7 set has exactly variable_count histories: any one of
        # its variable marks could be the last X move. Every omitted
        # mark leaves the same legal earlier O6 choice.
        assert comb(len(choices),variable_count)*variable_count==root_counts[p]*113
        for extra in combinations(choices,variable_count):
            x7=base|set(extra)
            assert len(x7)==7 and not won(x7)
            for last in extra:
                x6=x7-{last}
                assert len(x6)==6 and next(q for q in BLOCKS if q not in x6)==p
                assert last in BOARD-x6-o6
            counts['x6_x7_histories']+=variable_count
            threat=holes(x7,o6)
            assert len(threat)<=1
            if not threat:
                q=next(v for v in PREFERENCES[:4-i] if v not in x7)
                name=f'endpoint31-{p}-{q}'
                tables[name].all_next(x7,o6|{q})
                table_routes[name]+=variable_count
                counts['quiet_histories']+=variable_count
                continue

            assert i==0
            y,=threat
            actual_o7=o6|{y}
            assert y in BOARD-x7-o6 and not holes(x7,actual_o7)
            forced_sets+=1
            counts['forced_histories']+=variable_count
            for last in BOARD-x7-actual_o7:
                x8=x7|{last}
                assert not won(x8)
                # A virtual preferred move may be chosen after X8, because
                # the actual O7 has already blocked the unique threat.
                q=next(v for v in PREFERENCES if v not in x8)
                virtual_o7=o6|{q}
                name=f'endpoint31-{p}-{q}'
                r,final_o=tables[name].reply(x8,virtual_o7)
                if q==y:
                    actual_reply=r
                else:
                    assert holes(x8,virtual_o7)=={y}
                    assert r==y
                    actual_reply=q
                assert actual_reply in BOARD-x8-actual_o7
                assert actual_o7|{actual_reply}==final_o
                late_histories+=variable_count

    assert sum(root_counts.values())==6670
    assert counts['x6_x7_histories']==6670*113==753710
    assert counts['quiet_histories']+counts['forced_histories']==753710
    assert forced_sets==44 and counts['forced_histories']==132
    assert late_histories==132*111==14652
    assert sum(table_routes.values())==counts['quiet_histories']
    print('Verified endpoint-inner controller:6,670 post-X6 roots;'
          '753,710 X6/X7 histories;44 forced-block sets and all14,652 '
          'ordered later continuations; permanent defense by O8.',flush=True)
    print('Quiet table routes:',dict(table_routes),flush=True)
