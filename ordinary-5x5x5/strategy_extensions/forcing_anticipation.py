"""Exact two-step CLEAN reply oracle, using requirements of at most7 cells."""
from itertools import combinations
from pathlib import Path
from time import perf_counter
import json
try:
    from .forcing_clean import BOARD,LINES,clean,won,threats,forks,dominates
except ImportError:
    from forcing_clean import BOARD,LINES,clean,won,threats,forks,dominates


PAIR={(i,j):LINES[i]&LINES[j] for i in range(109) for j in range(109) if i!=j}


def two_step_replies(x,o):
    """All O replies leaving CLEAN and repairable after every next X move.

    The returned certificate contains only constraints that shrink the set of
    permitted replies. If empty, at most8 local witnesses certify failure.
    """
    free=BOARD-x-o
    if not free:
        raise ValueError('The board is full; no O reply is required or available.')
    if won(x):return set(),[{'kind':'already_won'}]
    live=[i for i,l in enumerate(LINES) if not l&o]
    occ={i:len(LINES[i]&x) for i in live}
    triples=[i for i in live if occ[i]==3]
    doubles=[i for i in live if occ[i]==2]
    allowed=set(free);certificate=[]

    def require(ids,kind,p=None):
        nonlocal allowed
        cells=free&set().union(*(LINES[i] for i in ids))
        limit={'current_four':1,'current_fork':3,'future_threat_fork':5,
               'future_2K2':7,'future_C4':5}[kind]
        assert len(cells)<=limit
        smaller=allowed&cells
        if smaller!=allowed:
            certificate.append({'kind':kind,'p':p,'lines':sorted(ids),'cells':sorted(cells)})
            allowed=smaller
        assert len(certificate)<=8
        return bool(allowed)

    for i in live:
        if occ[i]==4 and not require([i],'current_four'):return allowed,certificate
    for i,j in combinations(triples,2):
        if PAIR[i,j]&free and not require([i,j],'current_fork'):return allowed,certificate
    for p in sorted(free):
        new=[i for i in doubles if p in LINES[i]]
        if not new:continue
        old=[i for i in triples if p not in LINES[i]]
        edges={(i,j) for i in old for j in new if PAIR[i,j]&free}
        if not edges:continue
        threatening=[i for i in triples if p in LINES[i]]
        for t in threatening:
            for a,b in sorted(edges):
                if not require([t,a,b],'future_threat_fork',p):return allowed,certificate
        for a,c in combinations(old,2):
            for b,d in combinations(new,2):
                square={(a,b),(a,d),(c,b),(c,d)}&edges
                if len(square)==4:
                    if not require([a,c,b,d],'future_C4',p):return allowed,certificate
                elif square=={(a,b),(c,d)} or square=={(a,d),(c,b)}:
                    if not require([a,c,b,d],'future_2K2',p):return allowed,certificate
    return allowed,certificate


def directly_two_clean(x,o):
    """Independent literal quantifier check; use only for small audits."""
    if not clean(x,o):return False
    for p in BOARD-x-o:
        xx=x|{p};free=BOARD-xx-o
        if not free:
            if won(xx):return False
        elif not any(clean(xx,o|{q}) for q in free):return False
    return True


def check_ranked_counterhistory():
    x={0,5,10,24,25,43,50,52,83,104}
    o={1,2,6,7,13,14,18,19,64}
    start=perf_counter();allowed,certificate=two_step_replies(x,o)
    assert allowed and not allowed&{26,78}
    for q in sorted(allowed):assert directly_two_clean(x,o|{q})
    for q in (26,78):assert not directly_two_clean(x,o|{q})
    # Exact-domain audit of all rejected replies: each violates a displayed
    # necessary condition, and the direct check independently rejects it.
    for q in BOARD-x-o-allowed:
        assert not directly_two_clean(x,o|{q})
    return {'ranked_counterhistory_repair':sorted(allowed),
            'requirements':certificate,'seconds':perf_counter()-start}


def check_two_step_counterexample():
    data=json.loads(Path(__file__).with_name('forcing_two_clean_small.json').read_text())
    x9,o9=set(data['x']),set(data['o'])
    assert len(x9)==len(o9)==9 and not x9&o9 and data['last_x']==99
    assert x9=={31,37,43,62,81,104,116,120,124}
    assert o9=={29,52,56,69,70,84,96,101,107}
    assert max(len(l&o9) for l in LINES)==1
    triples=[l for l in LINES if len(l&x9)==3]
    doubles=[l for l in LINES if len(l&x9)==2]
    assert len(triples)==4 and len(doubles)==6
    active={(a,b,next(iter((a&b)-x9))) for a in triples for b in doubles if (a&b)-x9}
    assert active=={(frozenset({104,108,112,116,120}),
                    frozenset({12,37,62,87,112}),112)}
    responses={0:93,12:112,24:100,25:49,49:25,87:112,
               93:0,100:24,108:112,112:108}
    for p in BOARD-x9:
        xx=x9|{p}
        if p in responses:
            assert responses[p] in BOARD-xx and clean(xx,{responses[p]})
        else:assert clean(xx,set())
    # The precursor is two-step clean even with no O marks at all.
    assert directly_two_clean(x9,set())
    x=set();o=set()
    for p,q in data['history']:
        assert p in BOARD-x-o;x.add(p);assert not won(x)
        assert q in BOARD-x-o;o.add(q);assert not won(o)
        assert directly_two_clean(x,o)
    assert (x,o)==(x9,o9)
    x10=x9|{99};assert clean(x10,o9)
    allowed,certificate=two_step_replies(x10,o9)
    assert not allowed and len(certificate)==2
    s1={24,25,49,74,100};s2={0,12,75,87,93,108,112}
    assert certificate==data['certificate']
    assert set(certificate[0]['cells'])==s1 and set(certificate[1]['cells'])==s2
    assert not s1&s2
    first=second=immediate=critical=0
    for q10 in BOARD-x10-o9:
        o10=o9|{q10};assert max(len(l&o10) for l in LINES)<=2
        if q10 not in s1:
            first+=1;x11=x10|{24}
            assert threats(x11,o10)=={100} and 49 in forks(x11,o10)
            available=BOARD-x11-o10
            assert 100 in available and len(available)==104
            immediate+=len(available)-1
            # Every other O11 reply permits the immediate X12=100 win.
            # O cannot win first: it has at most two marks on a line.
            o11=o10|{100};x12=x11|{49}
            assert len(threats(x12,o11))>=2
            assert max(len(l&o11) for l in LINES)<=3
            critical+=1
        else:
            second+=1;x11=x10|{87}
            assert not threats(x11,o10)
            assert {93,112}<=set(forks(x11,o10))
            for q11 in BOARD-x11-o10:
                o11=o10|{q11}
                surviving={93,112}&set(forks(x11,o11));assert surviving
                x12=x11|{min(surviving)}
                assert len(threats(x12,o11))>=2
                assert max(len(l&o11) for l in LINES)<=3
                critical+=1
    assert (first,second,immediate,critical)==(101,5,10403,621)
    return {'precursor_round':9,'precursor_two_step_clean_without_o':True,
            'precursor_nontrivial_next_moves':len(responses),
            'x_tenth_move':99,'disjoint_requirements':[sorted(s1),sorted(s2)],
            'first_branch_o10_choices':first,'second_branch_o10_choices':second,
            'immediate_x12_wins':immediate,'x13_fork_routes':critical,
            'ordered_o10_o11_histories':immediate+critical,
            'ordinary_x_forced_win_by_move':13}


if __name__=='__main__':
    assert __debug__
    print(json.dumps({'ranked_history':check_ranked_counterhistory(),
                      'two_step_counterexample':check_two_step_counterexample()},indent=2))
