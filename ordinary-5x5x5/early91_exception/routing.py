"""Replay the exceptional early-91 ordinary controller and delayed responses."""
from collections import Counter
from itertools import combinations
from pathlib import Path
import sys

from three_round.verify import BOARD,LINES,won
from early91_exception.domains import B,O3,O4,COUNTER,P,domains,LATE
from three_round.lift_response import lift_response
from three_round.verify import check_cert,indexed_book,verify_node
from bulk_verify.verify import unique_object,reject_constant
import array,json
from math import comb

LS=tuple(frozenset(l) for l in LINES)
SPECS={name:(x,o,degree) for name,(x,o,degree,total,wins) in domains().items()}

class Table:
    def __init__(self,directory,name,spec):
        self.x,self.o,self.degree,total,wins=spec
        with (directory/(name+'.json')).open() as source:
            self.data=json.load(source,object_pairs_hook=unique_object,
                                parse_constant=reject_constant)
        d=self.data
        assert d['base_x']==sorted(self.x) and d['base_o']==sorted(self.o)
        assert d['degree']==self.degree and d['total']==total
        late_count=len(LATE.get(name,()))
        assert d['covered']==total-wins-late_count and d['variables']==sorted(BOARD-self.x-self.o)
        self.rank={p:i for i,p in enumerate(d['variables'])}
        self.coverage=array.array('I',(directory/(name+'.coverage')).read_bytes())
        if sys.byteorder!='little':self.coverage.byteswap()
        assert len(self.coverage)==total
        self.late={}
        if name in LATE:
            with (directory/(name+'-late.json')).open() as source:
                self.late=indexed_book(json.load(source,object_pairs_hook=unique_object,
                                                parse_constant=reject_constant))
            assert set(self.late)==LATE[name]
        assert {i for i,token in enumerate(self.coverage) if not token}==set(self.late)

    def reply(self,x,o):
        assert len(x)==8 and self.x<=x and o==self.o and not x&o and not won(x)
        variables=sorted(self.rank[p] for p in x-self.x)
        assert len(variables)==self.degree
        index=sum(comb(p,k) for k,p in enumerate(variables,1))
        token=self.coverage[index]
        if not token:
            q,certificate=self.late[index]
            assert type(q) is int and q in BOARD-x-self.o
            return q,self.o|{q},certificate
        assert 1<=token<=len(self.data['supports'])
        raw_o,axis,masks=self.data['supports'][token-1]
        final_o=set(raw_o)
        assert self.o<final_o and len(final_o)==8 and not final_o&x
        q,=final_o-self.o
        assert q in BOARD-x-self.o
        return q,final_o,[axis,masks]

def holes(x,o):
    return {next(iter(l-x)) for l in LS if not l&o and len(l&x)==4}

def frame(block,x,o):
    candidates=[name for name,(base,ob,degree) in SPECS.items()
                if f'old91x31-{block}-' in name and ob==o and base<=x and
                len(x-base)==degree]
    assert len(candidates)==1,(block,sorted(x),sorted(o),candidates)
    assert len(x)==8 and len(o)==7 and not x&o and not won(x)
    return candidates[0]

def all_next(block,x7,o7):
    candidates=[name for name,(base,ob,degree) in SPECS.items()
                if f'old91x31-{block}-' in name and ob==o7 and base<=x7 and
                len(x7-base)==degree-1]
    assert len(candidates)==1,(sorted(x7),sorted(o7),candidates)
    assert not holes(x7,o7) and not won(x7)
    return candidates[0]

def check(directory):
    tables={name:Table(directory,name,spec) for name,spec in domains().items()}
    o3={4,33,62}
    assert not any(B<=l for l in LS) and 83 in BOARD-B-o3
    prefixes=Counter()
    for a in BOARD-B-O4:
        x5=B|{a};block=121 if a==61 else 61;o5=O4|{block}
        assert block in BOARD-x5-O4 and not won(x5)
        assert not holes(x5,o5)
        prefixes[block]+=1
    assert prefixes=={61:116,121:1}

    counts=Counter();routes=Counter();forced=Counter()
    for block in (61,121):
        base=B|({61} if block==121 else set());o5=O4|{block}
        assert all(len(l&base)<=1 for l in LS if not l&o5)
        for i,p in enumerate(P[:3 if block==61 else 2]):
            fixed=base|set(P[:i]);o6=o5|{p}
            degree=7-len(fixed)
            weight=degree*(2 if block==61 else 1)
            for extra in combinations(sorted(BOARD-fixed-o6),degree):
                x7=fixed|set(extra)
                counts['x5_x6_x7_histories']+=weight
                assert not won(x7)
                threat=holes(x7,o6)
                assert len(threat)<=1
                occupied=COUNTER&x7
                if not threat:
                    free=COUNTER-x7-o6
                    if free:
                        q=next(v for v in (41,104,20) if v in free)
                    else:
                        q=next(v for v in (0,124) if v not in x7|o6)
                    o7=o6|{q}
                    if not occupied:
                        assert p==20 and q==41
                        assert not holes(x7,o7) and won(o7|{104})
                        routes[frame(block,x7|{104},o7)]+=weight
                        counts['forced_counter']+=weight
                    else:
                        routes[all_next(block,x7,o7)]+=weight
                        counts['quiet_table']+=weight
                    continue

                assert block==61 and p==20
                y,=threat;actual_o7=o6|{y}
                forced['sets']+=1;forced['histories']+=weight
                assert all(len(l&x7)<=2 for l in LS if not l&actual_o7)
                if y==41:
                    assert not occupied
                    assert won(actual_o7|{104})
                    frame(block,x7|{104},actual_o7)
                    forced['normal_counter']+=1
                    continue
                assert y not in COUNTER
                if occupied:
                    assert occupied=={41}
                    forced['already41']+=1
                    for r in BOARD-x7-actual_o7:
                        x8=x7|{r}
                        q=0 if r==104 else 104
                        virtual_o7=o6|{q}
                        name=frame(block,x8,virtual_o7)
                        assert holes(x8,virtual_o7)=={y}
                        reply,final_o,certificate=tables[name].reply(x8,virtual_o7)
                        assert reply==y and final_o==actual_o7|{q}
                        assert actual_o7|{q}==virtual_o7|{y}
                        if isinstance(certificate,dict):
                            verify_node(certificate,(x8,final_o))
                        forced['direct_x8_histories']+=weight
                    continue

                forced['delayed_counter']+=1
                virtual_x8=x7|{104};virtual_o7=o6|{41}
                name=frame(block,virtual_x8,virtual_o7)
                assert holes(virtual_x8,virtual_o7)=={y}
                certified_o8=virtual_o7|{y}
                reply,final_o,certificate=tables[name].reply(virtual_x8,virtual_o7)
                assert reply==y and final_o==certified_o8
                for r in BOARD-x7-actual_o7:
                    actual_x8=x7|{r}
                    assert not won(actual_x8)
                    if r==41:
                        alt_o7=o6|{104}
                        name=frame(block,actual_x8,alt_o7)
                        assert holes(actual_x8,alt_o7)=={y}
                        alt_reply,alt_final,alt_cert=tables[name].reply(actual_x8,alt_o7)
                        assert alt_reply==y and alt_final==actual_o7|{104}
                        assert actual_o7|{104}==alt_o7|{y}
                    elif r==104:
                        assert actual_x8==virtual_x8
                        assert actual_o7|{41}==certified_o8
                    else:
                        actual_o8=actual_o7|{41}
                        assert actual_o8==certified_o8
                        assert r in BOARD-virtual_x8-certified_o8
                        assert not holes(actual_x8,actual_o8)
                        assert 104 in BOARD-actual_x8-actual_o8
                        assert won(actual_o8|{104})
                        assert actual_x8|{104}==virtual_x8|{r}
                        actual_x9=actual_x8|{104}
                        assert not won(actual_x9) and not won(actual_o8)
                        # The earlier permanent defense responds to the X
                        # mark that occurred one turn earlier in actual play.
                        # lift_response independently verifies its residual
                        # local games and crossing-line matching.
                        response,residual=lift_response(actual_x9,actual_o8,r,certificate)
                        assert type(response) is int and response in BOARD-actual_x9-actual_o8
                        if residual=='OWIN':
                            assert won(actual_o8|{response})
                        else:
                            assert isinstance(residual,list) and len(residual)==2
                        forced['delayed_component_histories']+=weight
                    forced['delayed_x8_histories']+=weight
    assert counts['x5_x6_x7_histories']==117*115*113==1520415
    assert counts['forced_counter']+counts['quiet_table']+forced['histories']==1520415
    assert forced['sets']==44 and forced['histories']==264
    assert forced['normal_counter']==2 and forced['already41']==6 and forced['delayed_counter']==36
    assert forced['direct_x8_histories']==3996 and forced['delayed_x8_histories']==23976
    assert forced['delayed_component_histories']==23544
    print('Verified early-91 exceptional ordinary controller:',dict(counts),dict(forced),flush=True)
    print('Table routes:',dict(routes),flush=True)
