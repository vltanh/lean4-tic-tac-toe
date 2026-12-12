"""Exact tactical obstructions and predecessor guards for a proposed left source.

This is a geometry assessment, not a pure-source or opening theorem. It never
interprets a missing certificate as a loss. Any reported tactical obstruction
is reconstructed from the 109 actual lines.
"""
from collections import Counter,defaultdict
from itertools import combinations,product
from math import comb
from pathlib import Path
import hashlib,json,time

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
BOARD=frozenset(range(125));B=frozenset((1,4,93));O=frozenset((0,31,33,62,91,120,124))
BEFORE6=O-{120}


def encoded(x):return (json.dumps(x,sort_keys=True,separators=(',',':'))+'\n').encode()
def meta(p):
    raw=p.read_bytes();return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}
def bits(x):return sum(1<<p for p in x)
def cells(x):return [p for p in range(125) if x>>p&1]


def lines():
    out=set()
    for a in product(range(5),repeat=3):
        for delta in product((-1,0,1),repeat=3):
            if not any(delta) or not all(0<=a[j]+4*delta[j]<5 for j in range(3)):continue
            out.add(frozenset(sum((a[j]+k*delta[j])*(25,5,1)[j] for j in range(3)) for k in range(5)))
    assert len(out)==109 and all(len(a&b)<=1 for a,b in combinations(out,2))
    return tuple(sorted(out,key=lambda x:tuple(sorted(x))))


L=lines();LB=tuple(bits(e) for e in L);LIVE=tuple(e for e in L if not e&O)
LIVE_BITS=tuple(bits(e) for e in LIVE);VARIABLES=BOARD-B-O
assert len(VARIABLES)==115 and Counter(map(lambda e:len(e&B),LIVE))=={0:54,1:10}


def won(x):return any(e<=x for e in L)
def holes(x,o):return {next(iter(e-x)) for e in L if not e&o and len(e&x)==4}
def tails(x,o):return [e-x for e in L if not e&o and len(e&x)==3]


def main():
    started=time.monotonic();winning=set()
    for e in LIVE:
        need=e-B
        if len(need)==5:winning.add(bits(B|need))
        else:
            assert len(need)==4
            winning.update(bits(B|need|{p}) for p in VARIABLES-need)
    assert len(winning)==1164
    # Every current-four root contains one explicitly chosen four-subset of
    # a live line. The remaining one or two variable marks are exhausted.
    forced={}
    for e in LIVE:
        for h in sorted(e-B):
            seed=B|(e-{h});n=8-len(seed);assert n in (1,2)
            for extra in combinations(sorted(VARIABLES-seed-{h}),n):
                x=bits(seed|frozenset(extra))
                if x in winning:continue
                forced[x]=forced.get(x,0)|(1<<h)
    double={x:hs for x,hs in forced.items() if hs.bit_count()>1}
    assert len(double)==18 and all(h.bit_count()==2 for h in double.values())
    old=ROOT/'exploration/recovered_second_frontier001/components/parameterized_second001/geometry.json'
    old_report=json.loads(old.read_text())['common_endpoint_sources'][0]
    assert {tuple(cells(x)) for x in double}=={tuple(x) for x in old_report['nonwinning_double_fours']}
    predecessors=defaultdict(list)
    for x in sorted(double):
        xx=frozenset(cells(x));assert not won(xx) and holes(xx,O)==set(cells(double[x]))
        for p in sorted(xx-B):predecessors[tuple(sorted(xx-{p}))].append({'X8':p,'x8':sorted(xx),'holes':cells(double[x])})
    guard_counts=Counter();guards=[]
    for xx,arrivals in sorted(predecessors.items()):
        x=frozenset(xx);hs=holes(x,BEFORE6)
        t=tails(x,BEFORE6)
        fork=any(a!=b and a&b for i,a in enumerate(t) for b in t[:i])
        kind='four' if len(hs)==1 else 'double_four' if hs else 'quiet_fork' if fork else 'quiet'
        guard_counts[kind]+=1
        guards.append({'x7':list(xx),'before_o6':sorted(BEFORE6),'kind':kind,'holes':sorted(hs),
                       'bad_X8':sorted({a['X8'] for a in arrivals}),'arrivals':arrivals})
    # A forced O8 cannot choose another cell in a pure defense. If that block
    # leaves two live triples sharing a free cell, X9 produces two holes.
    post_block_forks=[];post_max=Counter()
    for xb,hb in forced.items():
        if hb.bit_count()!=1:continue
        h=hb.bit_length()-1
        remaining=[e for e in LIVE_BITS if not e&hb]
        nmax=max((e&xb).bit_count() for e in remaining)
        assert nmax<=3;post_max[nmax]+=1
        tt=[e&~xb for e in remaining if (e&xb).bit_count()==3]
        choices=set()
        for i,a in enumerate(tt):
            for b in tt[:i]:
                if a!=b and a&b:choices.update(cells(a&b))
        if choices:
            xx=frozenset(cells(xb));oo=O|{h};assert holes(xx,O)=={h}
            witnessed=[]
            for p in sorted(choices):
                x9=xx|{p};hs=holes(x9,oo)
                assert p not in xx|oo and not won(x9) and len(hs)>=2
                witnessed.append({'X9':p,'holes':sorted(hs)})
            post_block_forks.append({'x8':sorted(xx),'forced_O8':h,'X9_forks':witnessed})
    marker_set={30,34,121,123}
    known_union=comb(115,5)-comb(111,5)
    known_bad=sum(bool(set(cells(x))&marker_set) for x in winning|set(double))
    result={'format':'PROPOSED-UNIVERSAL-LEFT-TACTICAL-ASSESSMENT-V1','geometry_only':True,
        'new_source_claim':False,'new_opening_claim':False,'base_x':sorted(B),'before_o7':sorted(O),
        'raw_H8':comb(115,5),'live_lines':len(LIVE),'X_wins':len(winning),
        'nonwinning_current_four_roots':len(forced),'single_four_roots':len(forced)-len(double),
        'nonwinning_double_four_roots':len(double),'target_after_these_exclusions':comb(115,5)-len(winning)-len(double),
        'double_four_states':[{'x8':cells(x),'holes':cells(h)} for x,h in sorted(double.items())],
        'predecessor_guards':guards,'predecessor_counts':dict(guard_counts),
        'ordered_double_four_predecessor_bindings':sum(map(len,predecessors.values())),
        'fixed_b_markers_that_can_belong_to_a_double_four':sorted(set().union(*(set(cells(x))-B for x in double))),
        'forced_O8_postblock_max_live_incidence':dict(post_max),
        'one_forced_block_then_fork_obstructions':post_block_forks,
        'one_forced_block_then_fork_obstruction_count':len(post_block_forks),
        'published_extra_marker_union':{'markers':sorted(marker_set),'raw_covered_by_domain_inclusion':known_union,
            'excluded_positions_in_union':known_bad,'safe_positions_by_inclusion':known_union-known_bad,
            'uncovered_raw_without_all_four_markers':comb(111,5),'source_data_replayed':False},
        'interpretation':'No certificate search was run. The complement still needs a source theorem; a zero count of these specific tactical obstructions is not a feasibility proof.',
        'proof_inputs':{str(p.relative_to(ROOT)):meta(p) for p in (Path(__file__),old)},
        'seconds':time.monotonic()-started}
    out=HERE/'geometry.json';assert not out.exists();out.write_bytes(encoded(result))
    print(json.dumps({k:result[k] for k in ('raw_H8','X_wins','single_four_roots','nonwinning_double_four_roots','predecessor_counts','one_forced_block_then_fork_obstruction_count','published_extra_marker_union','seconds')},sort_keys=True),flush=True)
    print(json.dumps({'report':str(out.relative_to(ROOT)),**meta(out)},sort_keys=True),flush=True)


if __name__=='__main__':main()
