"""Constructive ordinary continuation from the exact next24/45 corner root."""
if not __debug__:
    raise RuntimeError("Assertions are required.")

import hashlib
import importlib.util
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path[:0] = [str(CASE), str(CASE / 'strategy_extensions')]
from fourth_24_45 import corner_domains as d
import global_quiet_double_counter_pair as pair
import global_quiet_double_complete as permanent
import threat_closure_replay as replay
from three_round import verify as v


class Family:
    def __init__(self, raw):
        self.data = raw
        assert self.data['complete'] is True and self.data['unknowns'] == []
        assert set(self.data['virtual']) == {'41', '83'}
        for ghost in sorted(d.PAIR):
            x, o, variables = d.virtual_domain(ghost)
            table = self.data['virtual'][str(ghost)]
            assert table['base_x'] == sorted(x) and table['o'] == sorted(o)
            assert set(table['certificates']) == {str(a) for a in variables}
        early = self.data['early104']
        assert early['x'] == sorted(d.EARLY_X) and early['o'] == sorted(d.EARLY_O)
        assert early['unknown'] == []
        assert set(early['book']) == {str(a) for a in d.BOARD - d.EARLY_X - d.EARLY_O}
        inner = self.data['inner']
        assert inner['x'] == sorted(d.INNER_X) and inner['before'] == sorted(d.MAIN)
        assert type(inner['reply']) is int and inner['reply'] in d.BOARD - d.INNER_X - d.MAIN
        self.policies = {}

    def virtual(self, ghost, extra):
        x, o, variables = d.virtual_domain(ghost)
        assert type(extra) is int and extra in variables
        key = ('virtual', ghost, extra)
        if key not in self.policies:
            cert = self.data['virtual'][str(ghost)]['certificates'][str(extra)]
            assert isinstance(cert, list)
            self.policies[key] = replay.policy_from_certificate(x | {extra}, o, cert)
        return self.policies[key]

    def actual(self, x, before, reply, certificate, key):
        assert type(reply) is int and reply in d.BOARD - x - before
        assert isinstance(certificate, list), 'This source uses pure permanent leaves.'
        if key not in self.policies:
            self.policies[key] = replay.policy_from_certificate(x, before | {reply}, certificate)
        policy = self.policies[key]
        assert set(policy['x']) == set(x) and set(policy['o']) == set(before) | {reply}
        return pair.actual_result({**policy, 'reply': reply})


def start(family=None):
    """Play O5=20 at X5={1,24,45,120,124}, O4={0,33,62,91}."""
    return {'kind': 'corner_setup', 'reply': 20, 'x': sorted(d.BASE), 'o': sorted(d.O5)}


def advance(state, xp, family):
    """Return the real O reply and the next exact occupied state."""
    x, o = frozenset(state['x']), frozenset(state['o'])
    assert len(x) == len(o) and not x & o
    assert type(xp) is int and xp in d.BOARD - x - o
    assert not d.won(x) and not d.won(o)
    xx = x | {xp}
    assert not d.won(xx)
    kind = state['kind']
    if kind in ('counter_pair', 'pair_pending', 'permanent'):
        return pair.advance(state, xp)
    if kind == 'corner_setup':
        assert x == d.BASE and o == d.O5 and not d.holes(xx, o)
        if xp == 104:
            return {'kind': 'early104', 'reply': 112, 'x': sorted(xx), 'o': sorted(d.EARLY_O)}
        assert 104 in d.BOARD - xx - o
        if xp in d.PAIR:
            return {'kind': 'one_inner', 'reply': 104, 'x': sorted(xx), 'o': sorted(d.MAIN), 'owned': xp}
        return pair.start_pair(xx, d.MAIN, d.PAIR,
                               {ghost: family.virtual(ghost, xp) for ghost in d.PAIR}, reply=104)
    if kind == 'early104':
        assert x == d.EARLY_X and o == d.EARLY_O
        q, cert = family.data['early104']['book'][str(xp)]
        return family.actual(xx, o, q, cert, ('early104', xp))
    assert kind == 'one_inner'
    owned = state['owned']
    assert owned in d.PAIR and x == d.BASE | {owned} and o == d.MAIN
    mate, = d.PAIR - {owned}
    if xp == mate:
        source = family.data['inner']
        assert xx == d.INNER_X
        return family.actual(xx, o, source['reply'], source['certificate'], ('inner',))
    policy = family.virtual(owned, xp)
    assert set(policy['x']) == set(xx) and set(policy['o']) == set(o) | {mate}
    return pair.actual_result({**policy, 'reply': mate})
