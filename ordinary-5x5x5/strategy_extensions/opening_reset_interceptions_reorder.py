"""Exchange two forced blocks when the second four is nonstar.

This conditional extension closes 456 labelled X9=31 interceptions.
Its source is the completed nonstar_companions companion theorem.
No new support or response table is introduced.
"""
from collections import Counter
from functools import lru_cache
from itertools import permutations
import argparse
import json

import opening_reset_interceptions_erasure as erasure
from threat_closure_replay import (
    ROOTS, BOARD, LINES, B, O4, won, fours, live_bound, SetupInterception,
    start, policy_from_certificate, policy_reply, actual_policy_result,
    check_policy,
)

C = O4 | {0, 124}


def second_blocks():
    """Regenerate all distinct-second-block geometric obligations."""
    for h, (x5, _, first_line) in sorted(ROOTS.items()):
        for line in LINES:
            if line & (C | {h}) or len(line & x5) != 1:
                continue
            for k in sorted(line-x5):
                triple = line-x5-{k}
                if 31 in triple or k == 31:
                    continue
                assert len(triple) == 3 and 93 not in triple and k != 93
                yield h, k, first_line, line, triple


def binding(h, k, triple):
    """Bind a second-block state to the exact companion source domain."""
    assert h in ROOTS and type(k) is int
    triple = frozenset(triple)
    x5, _, first_line = ROOTS[h]
    assert len(triple) == 3 and triple <= BOARD-x5-C-{h, 31, 93}
    x8, o7 = x5 | triple, C | {h}
    assert not won(x8) and not won(o7)
    threats = fours(x8, o7)
    assert len(threats) == 1
    hole, line = threats[0]
    assert hole == k and k not in {31, 93}
    if line & B:
        raise SetupInterception('A second star four is outside this block-exchange theorem')
    assert not line & (B | C | {h, 31, 93})
    assert len(line & x5) == 1
    e, f = sorted(x5-B-line)
    source = B | {31} | (line-{k}) | {e}
    assert len(source) == 8 and not source & (C | {93})
    assert not won(source) and fours(source, C | {93}) == [(k, line)]
    assert source | {f} == x8 | {31}
    assert f not in source | C | {93, k}
    assert fours(source | {f}, C | {93, k}) == [(h, first_line)]
    assert not won(source | {f}) and live_bound(x8, o7 | {k}) <= 2
    return source, f


@lru_cache(maxsize=1)
def companion_family():
    from nonstar_companions.tables import CompanionFamily
    return CompanionFamily()


def handoff(state, lookup=None):
    """At X9=31 after O8's second block, return actual O9=93."""
    assert state['kind'] == 'second_block'
    h, k = state['hole'], state['second']
    x8, o8 = frozenset(state['x']), frozenset(state['o'])
    triple = frozenset(state['triple'])
    assert x8 == ROOTS[h][0] | triple and o8 == C | {h, k}
    assert len(x8) == len(o8) == 8 and 31 not in x8 | o8
    assert not won(x8) and not won(o8)
    source, f = binding(h, k, triple)
    if lookup is None:
        lookup = companion_family().find
    q, certificate = lookup(source, k)
    assert q == k
    policy = policy_from_certificate(source, C | {93, k}, certificate)
    reply, policy = policy_reply(policy, f)
    assert reply == h
    actual_x = x8 | {31}
    assert 93 in BOARD-actual_x-o8
    assert set(policy['x']) == actual_x
    assert set(policy['o']) == o8 | {93}
    return actual_policy_result(93, policy)


def advance(state, xp, lookup=None, companion_lookup=None):
    """Extend the earlier X31 controller by this proved second-block case."""
    x, o = set(state['x']), set(state['o'])
    assert xp in BOARD-x-o
    if state['kind'] == 'second_block' and xp == 31:
        return handoff(state, companion_lookup)
    return erasure.advance(state, xp, lookup)


def verify_geometry():
    counts = Counter()
    for h, k, first, second, triple in second_blocks():
        counts['distinct_second_block_positions'] += 1
        if second & B:
            counts['second_star_positions_left_open'] += 1
            continue
        source, f = binding(h, k, triple)
        assert len(source) == 8 and len(source | {f}) == 9
        counts['companion_source_bindings'] += 1
    assert counts == {
        'distinct_second_block_positions': 856,
        'second_star_positions_left_open': 400,
        'companion_source_bindings': 456,
    }
    return dict(counts)


# Two original planar certificates from nonstar_companions/proof.json.gz.
# They exercise distinct first-star anchors and actual move order. The
# complete 456-case theorem uses the source family, not these fixtures.
FIXTURES = (
    (6, 10, (12, 13, 14),
     (1, 11, 12, 13, 14, 16, 31, 120),
     [1, [6762952, 23321649, 29197056, 29382293, 376249]]),
    (45, 21, (22, 23, 24),
     (1, 20, 22, 23, 24, 31, 70, 120),
     [0, [946560, 19635223, 27624057, 23090837, 505070]]),
)


def verify_adapter():
    def fixture_lookup(x, h):
        for _, k, _, source, cert in FIXTURES:
            if h == k and set(x) == set(source):
                return k, cert
        raise AssertionError('Unexpected companion fixture request')

    routes = replies = 0
    for h, k, triple, source, cert in FIXTURES:
        for order in permutations(triple):
            state = start(h)
            observed = []
            for xp in (*order, 31):
                q, state = advance(state, xp, companion_lookup=fixture_lookup)
                observed.append(q)
            assert observed == [0, 124, k, 93]
            assert set(state['x']) == ROOTS[h][0] | set(triple) | {31}
            assert set(state['o']) == C | {h, k, 93}
            assert len(state['x']) == len(state['o']) == 9
            assert state['kind'] in {'permanent', 'OWIN'}
            check_policy(state)
            routes += 1
        for xp in sorted(BOARD-set(state['x'])-set(state['o'])):
            q, child = policy_reply(state, xp)
            assert q in BOARD-set(state['x'])-set(state['o'])-{xp}
            check_policy(child)
            replies += 1
    assert routes == 12 and replies == 214
    # A geometrically different unresolved obligation must not be accepted.
    h, k, _, line, triple = next(row for row in second_blocks() if row[3] & B)
    try:
        binding(h, k, triple)
    except SetupInterception:
        pass
    else:
        raise AssertionError('An unproved second-star interception was accepted')
    return {'fresh_source_certificates': len(FIXTURES),
            'actual_ordered_routes': routes, 'genuine_later_replies': replies,
            'second_star_guard': True}


def verify_source(lookup=None):
    """Optionally replay all 456 bound source rows and both forced blocks."""
    if lookup is None:
        lookup = companion_family().find
    checked = 0
    for h, k, _, second, triple in second_blocks():
        if second & B:
            continue
        state = {'kind': 'second_block', 'hole': h, 'second': k,
                 'triple': sorted(triple), 'x': sorted(ROOTS[h][0] | triple),
                 'o': sorted(C | {h, k})}
        q, child = handoff(state, lookup)
        assert q == 93 and len(child['x']) == len(child['o']) == 9
        check_policy(child)
        checked += 1
    assert checked == 456
    return {'freshly_replayed_companion_handoffs': checked}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--full-source', action='store_true',
                        help='freshly check every one of the 456 companion uses')
    args = parser.parse_args()
    assert __debug__, 'Run Python with assertions enabled'
    result = {'geometry': verify_geometry(), 'adapter': verify_adapter(),
              'source_dependency': 'the complete nonstar_companions companion theorem',
              'all_second_block_interceptions_claimed': False,
              'empty_board_solution_claimed': False}
    if args.full_source:
        result['source_replay'] = verify_source()
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()

