"""Exhaust quiet H8 forks for the proposed left source, without solving them.

Every immediate X9 double-four comes from two currently live triples whose
two-cell free targets intersect.  A single O8 move must hit each such pair's
three-cell union.  An empty intersection is a concrete pure-defense failure.
"""
from collections import Counter
from itertools import combinations
from pathlib import Path
import json,time
import geometry as g

HERE=Path(__file__).resolve().parent


def main():
    started=time.monotonic();roots=set();seeds=0
    for left,right in combinations(g.LIVE,2):
        intersection=left&right
        if not intersection or intersection&g.B:continue
        p,=intersection
        for a in combinations(sorted(left-{p}),3):
            for b in combinations(sorted(right-{p}),3):
                seed=g.B|frozenset(a)|frozenset(b)
                if len(seed)>8:continue
                n=8-len(seed);assert n in (0,1)
                seeds+=1
                for extra in combinations(sorted(g.VARIABLES-seed-{p}),n):
                    roots.add(g.bits(seed|frozenset(extra)))
    quiet=[];unsafe=[];counts=Counter();safe_sizes=Counter();fork_counts=Counter()
    for xb in sorted(roots):
        xx=frozenset(g.cells(xb))
        if g.won(xx):counts['winning_generated']+=1;continue
        hs=g.holes(xx,g.O)
        if hs:counts['current_four_generated']+=1;continue
        targets=[e-xx for e in g.LIVE if len(e&xx)==3]
        constraints=[];bad_x=set()
        for a,b in combinations(targets,2):
            if a&b:
                assert len(a|b)==3 and len(a&b)==1
                constraints.append(a|b);bad_x|=a&b
        assert constraints
        replies=set.intersection(*(set(s)for s in constraints))
        assert replies<=g.BOARD-xx-g.O
        safe_sizes[len(replies)]+=1;fork_counts[len(constraints)]+=1
        row={'x8':sorted(xx),'X9_fork_choices':sorted(bad_x),
             'O8_cells_preventing_all_immediate_forks':sorted(replies)}
        quiet.append(row)
        if not replies:unsafe.append(row)
        # Independently test the exact stated one-ply prevention equivalence.
        for q in g.BOARD-xx-g.O:
            survives=all(len(g.holes(xx|{p},g.O|{q}))<=1 for p in bad_x-{q})
            assert survives==(q in replies)
    report={'format':'PROPOSED-UNIVERSAL-LEFT-QUIET-FORK-SCREEN-V1',
        'geometry_only':True,'new_source_claim':False,'new_opening_claim':False,
        'base_x':sorted(g.B),'before_o7':sorted(g.O),'seed_patterns':seeds,
        'generated_H8_roots':len(roots),'excluded_generated':dict(counts),
        'quiet_fork_H8_roots':len(quiet),'constraint_counts':dict(fork_counts),
        'safe_O8_count_histogram':dict(safe_sizes),
        'no_single_O8_prevents_all_immediate_forks':unsafe,
        'obstruction_count':len(unsafe),
        'interpretation':'Nonempty reply sets only defeat the immediate double-four tactic. They are not certificates for the remaining game.',
        'proof_inputs':{str(p.relative_to(g.ROOT)):g.meta(p)for p in (Path(__file__),HERE/'geometry.py')},
        'seconds':time.monotonic()-started}
    path=HERE/'quiet_forks.json';assert not path.exists();path.write_bytes(g.encoded(report))
    print(json.dumps({k:v for k,v in report.items()if k not in ('proof_inputs','no_single_O8_prevents_all_immediate_forks')},sort_keys=True),flush=True)
    print(json.dumps({'report':str(path.relative_to(g.ROOT)),**g.meta(path)},sort_keys=True),flush=True)


if __name__=='__main__':main()
