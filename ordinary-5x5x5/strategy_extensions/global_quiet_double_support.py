"""196 move-six defenses by avoiding a uniform cover's support.

The two extra X marks need not lie on the distinguished line. They may
occupy any cells outside its existing support, since that line still has
at least two free cells for a disjoint defensive pair.
"""
from functools import cache
from itertools import combinations
import argparse,json

from opening_transport_double import BOARD,LINES,BASE_X,BASE_O
from global_quiet_double import uniform_covers,check_permanent,after_next_x


@cache
def root_plans():
    result={}
    for line,components in sorted(uniform_covers().items(),key=lambda item:tuple(sorted(item[0]))):
        support={p for component in components for target in component for p in target}
        allowed=BOARD-BASE_X-BASE_O-support
        for extra in combinations(sorted(allowed),2):
            x=BASE_X|set(extra)
            free_line=sorted(line-x-BASE_O)
            assert len(free_line)>=2
            pair=tuple(free_line[:2])
            assert not set(pair)&support
            result.setdefault(x,(components,pair))
    assert len(result)==196
    return result


def six_round_handoff(x6):
    x6=frozenset(x6)
    assert all(type(p) is int and p in BOARD for p in x6)
    assert len(x6)==6 and BASE_X<=x6 and not x6&BASE_O
    assert x6 in root_plans(), 'The extra pair is outside this support-avoidance family.'
    original,pair=root_plans()[x6]
    components=[[list(t) for t in group] for group in original]+[[list(pair)]]
    check_permanent(x6,BASE_O,components)
    return {'x':sorted(x6),'o':sorted(BASE_O),'components':components}


def respond(x7):
    x7=frozenset(x7)
    assert all(type(p) is int and p in BOARD for p in x7)
    assert len(x7)==7 and BASE_X<=x7 and not x7&BASE_O
    for pair in combinations(sorted(x7-BASE_X),2):
        x6=BASE_X|set(pair)
        if x6 in root_plans():
            move,=x7-x6
            return after_next_x(six_round_handoff(x6),move)
    raise ValueError('No supported extra pair is contained in this X7 set.')


def verify(all_replies=False):
    seven=set();histories=0;replayed=0;largest=0
    live=[l for l in LINES if not l&BASE_O]
    for x6,(original,pair) in root_plans().items():
        plan=six_round_handoff(x6)
        _,size=check_permanent(x6,BASE_O,plan['components']);largest=max(largest,size)
        moves=BOARD-x6-BASE_O
        assert len(moves)==113
        seven.update(x6|{move} for move in moves)
        histories+=len(moves)
        # Every root is checked as a permanent component defense. The
        # shared local reply lemma then covers all future moves. Fixtures
        # exercise both an arbitrary free move and the newly adjoined pair.
        chosen=moves if all_replies else {min(moves),min(pair)}
        for move in chosen:
            child=after_next_x(plan,move)
            assert set(child['x'])==x6|{move}
            replayed+=1
    quiet={x for x in seven if all(len(l&x)<4 for l in live)}
    assert histories==22148 and len(seven)==20595
    assert len(quiet)==20547 and len(seven-quiet)==48
    return {'permanent_six_round_roots':len(root_plans()),
            'all_next_X_histories':histories,
            'distinct_seven_X_positions':len(seven),
            'quiet_seven_X_positions':len(quiet),
            'forced_seven_X_positions':len(seven-quiet),
            'actual_replies_replayed':replayed,
            'all_replies_replayed':all_replies,
            'largest_local_game':largest,'new_support_archives':0,
            'empty_board_solution_claimed':False}


if __name__=='__main__':
    if not __debug__:raise SystemExit('Run with Python assertions enabled.')
    parser=argparse.ArgumentParser();parser.add_argument('--all-replies',action='store_true')
    args=parser.parse_args();print(json.dumps(verify(args.all_replies),indent=2))
