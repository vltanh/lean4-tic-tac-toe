"""Remove the fixed X4 premise from the two completed inner counter sources.

The four published source theorems are explicit dependencies. This module
rebuilds the geometric reduction and freshly checks every new finite source
use. It neither reads a saved outcome map as a conclusion nor enumerates
the two degree-four domains.
"""
if not __debug__:
    raise RuntimeError('Run the independent checker with assertions enabled.')

from collections import Counter
from copy import deepcopy
from itertools import combinations, permutations
from math import comb
from pathlib import Path
import argparse
import hashlib
import json
import struct
import sys
import time

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path[:0] = [str(HERE), str(CASE)]
import global_quiet_double_complete as left_source
import opposite_general_source as right_source
from endpoint20_opposite_source import cells, prepare, plan
from threat_closure_replay import policy_from_certificate
from three_round import verify as planar

BOARD, LINES = left_source.BOARD, left_source.LINES
D = frozenset({0, 33, 62, 91, 124})
PAIR = frozenset({31, 93})
FORK_FILE = HERE/'inner_counter_forks.json'
FORK_SHA256 = '0c5b116dd55fa8295f08bf838f981ac128e7734ff97f6ef71e0a1a1d26a441ea'
SOURCES = {93: left_source, 31: right_source}
FORMAT = 'five-cube-inner-counter-extension-v1'
RANK = (0, 3, 2, 1, 4)
R = tuple(25*RANK[p//25]+5*RANK[p//5 % 5]+RANK[p % 5] for p in range(125))


def base(u):
    assert u in PAIR
    return frozenset({1, u, 120})


def before(u):
    assert u in PAIR
    return D | (PAIR-{u})


def won(x):
    return any(line <= x for line in LINES)


def fours(x, o):
    return tuple((line, next(iter(line-x))) for line in LINES
                 if not line & o and len(line & x) == 4)


def holes(x, o):
    return {h for _, h in fours(x, o)}


def bound(x, o):
    return max((len(line & x) for line in LINES if not line & o), default=0)


def ordinary(state):
    state = deepcopy(state)
    if won(frozenset(state['o'])):
        state['kind'] = 'OWIN'
    if state['kind'] == 'permanent':
        left_source.check_state(state['x'], state['o'], state['components'])
    return state


def exact(state, x, o, reply):
    assert reply in o and reply in BOARD-x-(o-{reply})
    assert cells(state['x']) == x and cells(state['o']) == o
    assert len(x) == len(o) and not x & o and not won(x)
    state = deepcopy(state)
    state['reply'] = reply
    return ordinary(state)


def fork_roots():
    """The only possible quiet forks use one of two intersecting stars."""
    b, o = base(31), before(31)
    stars = tuple(line for line in LINES if not line & o and line & b)
    result = {}
    for first, second in combinations(stars, 2):
        meeting = (first & second)-b
        if not meeting:
            continue
        p, = meeting
        for a in combinations(sorted(first-b-{p}), 2):
            for c in combinations(sorted(second-b-{p}), 2):
                x = b | set(a) | set(c)
                assert len(x) == 7 and 4 not in x and not holes(x, o)
                assert len(holes(x | {p}, o)) == 2 and x not in result
                result[x] = p
    assert len(result) == 18 and Counter(result.values()) == {6: 9, 26: 9}
    return result


def forced_roots(u):
    """Generate only current fours with X4 still absent."""
    b, o = base(u), before(u)
    result = {}
    for line in LINES:
        if line & o:
            continue
        for h in line-b:
            fixed = b | (line-{h})
            if 4 in fixed or len(fixed) > 7:
                continue
            choices = ((),) if len(fixed) == 7 else (
                (a,) for a in sorted(BOARD-fixed-o-{h, 4}))
            for extras in choices:
                x = fixed | set(extras)
                assert len(x) == 7 and not won(x) and holes(x, o) == {h}
                assert x not in result
                result[x] = (line, h)
    assert len(result) == 4714
    return result


def double_frames():
    """Two intersecting stars give 36 block orders, 18 physical states."""
    b, o = base(31), before(31)
    stars = tuple(line for line in LINES if not line & o and line & b)
    result = []
    for first, second in permutations(stars, 2):
        meeting = (first & second)-b
        if not meeting:
            continue
        p, = meeting
        a, = first & b
        c, = second & b
        for chosen in combinations(sorted(first-{a, p}), 2):
            first_four = frozenset({a, p, *chosen})
            h1, = first-first_four
            initial = b | {4} | first_four
            assert len(initial) == 7
            for later in combinations(sorted(second-{c, p}), 2):
                h2, = second-{c, p, *later}
                x8 = (initial-{4}) | set(later)
                assert len(x8) == 8 and not x8 & (o | {h1, h2, 4})
                result.append((first, second, h1, h2, initial, tuple(later), x8))
    assert len(result) == 36
    assert len({(x8, frozenset({h1, h2})) for _, _, h1, h2, _, _, x8 in result}) == 18
    return tuple(result)


class LiteralReader:
    """Fresh individual certificates from a declared complete source."""
    def __init__(self, u):
        self.u, self.source = u, SOURCES[u]
        self.rows, self.coverage, self.manifest = self.source.load()
        self.prepared, self.states = {}, {}
        self.left = left_source.Family() if u == 93 else None
        assert self.source.BASE_X == base(u) | {4}
        assert self.source.BASE_O == before(u)

    def token(self, x):
        x = self.source.position(x)
        token, = struct.unpack_from('<I', self.coverage, 4*self.source.index(x))
        assert 1 <= token <= len(self.rows)
        return token

    def instruction_reply(self, x):
        row = self.rows[self.token(x)-1]
        return row[1] if self.u == 93 else row[0]

    def respond(self, raw):
        x = self.source.position(raw)
        if x not in self.states:
            token = self.token(x)
            if self.left is not None:
                result = self.left.respond(x)
            else:
                if token not in self.prepared:
                    self.prepared[token] = prepare(self.rows[token-1],
                                                   self.source.BASE_X, before(self.u))
                result = plan(x, before(self.u), self.prepared[token])
            assert not holes(x, before(self.u)) or holes(x, before(self.u)) == {result['reply']}
            left_source.check_state(result['x'], result['o'], result['components'])
            self.states[x] = result
        return deepcopy(self.states[x])


class Family:
    """Two complete ordinary sources, conditional on four published theorems.

    Construction checks all new small bindings. Each later source call also
    freshly checks its selected local games and actual-position matching.
    """
    def __init__(self):
        input_hashes = proof_inputs()
        self.geometry = geometry()
        self.readers = {u: LiteralReader(u) for u in PAIR}
        self.nonstar, self.stars, self.doubles = {}, {}, {}
        self.small_counts = Counter()
        self._normal = self._companion = None
        self.forks = self._forks()
        for u in PAIR:
            b, o, reader = base(u), before(u), self.readers[u]
            for line in LINES:
                if line & o or 4 in line:
                    continue
                if line & b:
                    for h in line-b:
                        x = b | {4} | (line-{h})
                        state = reader.respond(x)
                        assert state['reply'] == h
                        self.stars[u, line, h] = state
                        self.small_counts['star_source_policies'] += 1
                else:
                    for h in line:
                        x7, target = b | (line-{h}), b | {4} | (line-{h})
                        # Selection is not a saved outcome: the chosen original
                        # local games and matching are checked immediately below.
                        erased = next(p for p in sorted(line-{h})
                                      if reader.instruction_reply(target-{p}) != p)
                        state = reader.respond(target-{erased})
                        q = state['reply']
                        child = left_source.advance(state, erased)
                        if q == h:
                            actual_q = child['reply']
                            self.small_counts['nonstar_already_blocked'] += 1
                        else:
                            assert q != erased and child['reply'] == h
                            actual_q = q
                            self.small_counts['nonstar_reordered'] += 1
                        self.nonstar[u, x7, h] = exact(child, target, o | {h, actual_q}, actual_q)
        assert len(self.stars) == 80 and len(self.nonstar) == 540
        for first, second, h1, h2, initial, later, x8 in double_frames():
            old = self.readers[31].respond(initial)
            assert old['reply'] == h1
            target = x8 | {4}
            result = None
            for a, b in (later, later[::-1]):
                mid = left_source.advance(old, a)
                if mid['reply'] == b:
                    continue
                child = left_source.advance(mid, b)
                if mid['reply'] == h2:
                    q = child['reply']
                    self.small_counts['double_already_blocked'] += 1
                else:
                    assert child['reply'] == h2
                    q = mid['reply']
                    self.small_counts['double_reordered'] += 1
                result = exact(child, target, before(31) | {h1, h2, q}, q)
                break
            if result is None:
                result = self._delete_pair(old, later, second, h2, target)
                self.small_counts['double_pair_deleted'] += 1
            self.doubles[x8, h1, h2] = result
        assert len(self.doubles) == 36
        assert proof_inputs() == input_hashes, 'A source changed during finite replay.'
        self.input_hashes = input_hashes
        self.finite_source_theorems_checked = True

    def _forks(self):
        raw = FORK_FILE.read_bytes()
        assert hashlib.sha256(raw).hexdigest() == FORK_SHA256
        data = json.loads(raw, object_pairs_hook=left_source.unique_object,
                          parse_constant=left_source.reject_constant)
        assert set(data) == {'format', 'base_x', 'base_o', 'supports'}
        assert data['format'] == 'inner-counter-forks-v1'
        assert cells(data['base_x']) == base(31) and cells(data['base_o']) == before(31)
        assert isinstance(data['supports'], list) and len(data['supports']) == 10
        prepared = tuple(prepare(row, base(31), before(31)) for row in data['supports'])
        assert len({item[0] for item in prepared}) == 10
        result = {}
        for x, p in fork_roots().items():
            for item in prepared:
                if item[0][0] != p or item[1] & x:
                    continue
                try:
                    state = plan(x, before(31), item)
                except AssertionError:
                    continue
                result[x] = state
                break
            assert x in result, 'An actual quiet fork has no checked guard.'
        return result

    @staticmethod
    def _delete_pair(old, later, second, h2, target):
        pair = frozenset(later)
        touched = [component for component in old['components']
                   if any(pair & set(edge) for edge in component)]
        assert len(touched) == 1 and len(touched[0]) == 1
        assert frozenset(touched[0][0]) == pair and pair <= second and h2 in second
        assert sum(pair <= line for line in LINES) == 1
        o = cells(old['o']) | {h2}
        q = min(BOARD-target-o)
        oo = o | {q}
        groups = [[list(edge) for edge in component if not set(edge) & {h2, q}]
                  for component in old['components'] if component is not touched[0]]
        child = {'kind': 'permanent', 'reply': q, 'x': sorted(target), 'o': sorted(oo),
                 'components': [group for group in groups if group]}
        # Every retained target is an original target; deleting targets only
        # makes each previously checked Maker-first component easier.
        return exact(child, target, oo, q)

    def late(self, u, raw, required=None):
        x = cells(raw, 8)
        o = before(u) | {4}
        assert base(u) <= x and not x & o and not won(x)
        assert len(holes(x, o)) <= 1
        if u == 93:
            if self._normal is None:
                from normal_universal.strategy import NormalFamily
                self._normal = NormalFamily()
            q, certificate = self._normal.find(x, required=required)
            state = policy_from_certificate(x, o | {q}, certificate)
        else:
            if self._companion is None:
                from normal_companion.strategy import CompanionFamily
                self._companion = CompanionFamily()
            normalized = frozenset(R[p] for p in x)
            demanded = None if required is None else R[required]
            canonical_q, certificate = self._companion.find(normalized, required=demanded)
            q = R[canonical_q]
            axis, masks = certificate
            pulled = [0]*5
            for p in BOARD:
                target = planar.ORIENTED[axis][R[p]]
                if masks[target % 5] >> (target//5) & 1:
                    actual = planar.ORIENTED[axis][p]
                    pulled[actual % 5] |= 1 << (actual//5)
            state = policy_from_certificate(x, o | {q}, [axis, pulled])
        assert required is None or q == required
        return exact(state, x, o | {q}, q)

    def respond(self, u, raw):
        """Play actual O7 from any nonwinning member of the selected source."""
        x, o = cells(raw, 7), before(u)
        assert base(u) <= x and not x & o and not won(x)
        current = fours(x, o)
        assert len(current) <= 1
        if 4 in x:
            return ordinary(self.readers[u].respond(x))
        if u == 31 and x in self.forks:
            assert not current
            return ordinary(self.forks[x])
        if not current or current[0][1] == 4:
            assert not holes(x, o | {4})
            return {'kind': 'inner_extension_late', 'reply': 4, 'u': u,
                    'x': sorted(x), 'o': sorted(o | {4})}
        line, h = current[0]
        return {'kind': 'inner_extension_block', 'reply': h, 'u': u,
                'x': sorted(x), 'o': sorted(o | {h}), 'line': sorted(line), 'hole': h}

    def advance(self, state, xp):
        """Consume one real X move; every reported O win has actual marks."""
        assert isinstance(state, dict)
        if state['kind'] == 'permanent':
            return left_source.advance(state, xp)
        x, o = cells(state['x']), cells(state['o'])
        assert len(x) == len(o) and not x & o and not won(x) and not won(o)
        assert type(xp) is int and xp in BOARD-x-o
        xx = x | {xp}
        assert not won(xx)
        u = state['u']
        if state['kind'] == 'inner_extension_late':
            assert len(x) == 7 and o == before(u) | {4}
            return self.late(u, xx)
        if state['kind'] == 'inner_extension_block':
            assert len(x) == 7
            h, line = state['hole'], cells(state['line'], 5)
            assert o == before(u) | {h} and fours(x, before(u)) == ((line, h),)
            if xp == 4:
                if line & base(u):
                    erased, = xx-(base(u) | {4} | (line-{h}))
                    old = deepcopy(self.stars[u, line, h])
                    child = left_source.advance(old, erased)
                    return exact(child, xx, o | {child['reply']}, child['reply'])
                return exact(self.nonstar[u, x, h], xx,
                             o | {self.nonstar[u, x, h]['reply']},
                             self.nonstar[u, x, h]['reply'])
            current = fours(xx, o)
            assert len(current) <= 1
            if not current:
                child = self.late(u, xx, required=h)
                return exact(child, xx, o | {4}, 4)
            assert u == 31
            second, k = current[0]
            assert k != 4 and (xx, h, k) in self.doubles
            assert bound(xx, o | {k}) <= 2
            return {'kind': 'inner_extension_double', 'reply': k, 'u': u,
                    'x': sorted(xx), 'o': sorted(o | {k}),
                    'first': sorted(line), 'second': sorted(second), 'holes': [h, k]}
        assert state['kind'] == 'inner_extension_double' and u == 31 and len(x) == 8
        h, k = state['holes']
        assert o == before(u) | {h, k} and (x, h, k) in self.doubles
        if xp == 4:
            child = self.doubles[x, h, k]
            return exact(child, xx, o | {child['reply']}, child['reply'])
        assert not holes(xx, o)
        first, second = cells(state['first'], 5), cells(state['second'], 5)
        candidates = sorted((second & x)-first-base(u))
        erased = next(a for a in candidates
                      if holes(xx-{a}, before(u) | {4}) == {h})
        old = self.late(u, xx-{erased}, required=h)
        child = left_source.advance(old, erased)
        assert child['reply'] == k
        return exact(child, xx, o | {4}, 4)


def geometry():
    """Small line-incidence proof of the quantified source partition."""
    assert len(BOARD) == 125 and len(LINES) == 109
    assert all(len(line) == 5 for line in LINES)
    assert all(len(a & b) <= 1 for a, b in combinations(LINES, 2))
    assert set(R) == BOARD and all(R[R[p]] == p for p in BOARD)
    assert {frozenset(R[p] for p in line) for line in LINES} == set(LINES)
    assert {R[p] for p in base(31)} == {3, 93, 120}
    assert {R[p] for p in before(31) | {4}} == before(93) | {4}
    plane = frozenset(p for p in BOARD if p//25 == p//5 % 5)
    reports = {}
    forks = fork_roots()
    doubles = double_frames()
    expected_second = set()
    for first, second, h, k, initial, later, x8 in doubles:
        assert bound(x8, before(31) | {h, k}) <= 2
        for a, b in (later, later[::-1]):
            x7 = (initial-{4}) | {a}
            assert fours(x7, before(31)) == ((first, h),)
            assert fours(x7 | {b}, before(31) | {h}) == ((second, k),)
            expected_second.add((x7, h, b, k))
        for p in BOARD-x8-before(31)-{h, k, 4}:
            xx = x8 | {p}
            assert not won(xx) and not holes(xx, before(31) | {h, k})
            choices = (second & x8)-first-base(31)
            assert len(choices) == 2
            assert any(holes(xx-{a}, before(31) | {4}) == {h} for a in choices)
    assert len(expected_second) == 72
    for u in PAIR:
        b, o = base(u), before(u)
        assert b | o | {4} <= plane
        assert all(line & o or len(line & plane) <= 1 for line in LINES)
        live = tuple(line for line in LINES if not line & o)
        stars = tuple(line for line in live if line & b)
        assert len(live) == 68 and len(stars) == 10
        assert all(len(line & b) <= 1 for line in live)
        crossings = {(a, c): (a & c)-b for a, c in combinations(stars, 2) if (a & c)-b}
        assert len(crossings) == (0 if u == 93 else 2)
        # Two current fours need >=5 nonfixed X cells, but only4 exist.
        assert 2*(4-1)-1 > 4
        wins = {b | line for line in stars}
        assert len(wins) == 10 and all(len(x) == 7 and won(x) and 4 not in x for x in wins)
        forced = forced_roots(u)
        counts = Counter()
        second_paths = set()
        for x, (line, h) in forced.items():
            if h == 4:
                counts['hole4'] += 1
                assert bound(x, o | {4}) <= 2
                continue
            counts['star' if line & b else 'nonstar'] += 1
            assert bound(x, o | {h}) <= (2 if u == 93 else 3)
            fixed = b | (line-{h})
            extras = 7-len(fixed)
            # Removing an already-played h can expose only the original
            # four, even after the next X move. No new source double appears.
            for other in live:
                if other != line and h in other:
                    assert len(other & fixed)+extras+1 <= 3
            for second in live:
                if second & {h} or len(second & x) != 3:
                    continue
                for p in second-x:
                    if p == 4:
                        continue
                    k, = second-(x | {p})
                    second_paths.add((x, h, p, k))
        assert counts == {'star': 4440, 'nonstar': 270, 'hole4': 4}
        assert second_paths == (set() if u == 93 else expected_second)
        # A quiet next-move fork needs two star triples with their free
        # intersection; each uses two of the four arbitrary marks.
        assert 3+2 > 4 and 3+3 > 4
        reports[str(u)] = {'raw_positions': comb(116, 4), 'winning_exclusions': 10,
                          'nonwinning_positions': comb(116, 4)-10,
                          'already_X4': comb(115, 3),
                          'X4_free_current_fours': len(forced),
                          'four_partition': dict(counts),
                          'quiet_forks': len(forks) if u == 31 else 0,
                          'second_block_histories': len(second_paths),
                          'handoff_or_win_by_O': 8 if u == 93 else 9}
    return reports


def proof_inputs():
    names = ['strategy_extensions/inner_counter_extension.py',
             'strategy_extensions/inner_counter_forks.json',
             'strategy_extensions/global_quiet_double_complete.py',
             'strategy_extensions/global_quiet_double_complete.cpp',
             'strategy_extensions/global_quiet_double_complete.manifest.json',
             'strategy_extensions/global_quiet_double_complete.json.gz',
             'strategy_extensions/global_quiet_double_complete.coverage.gz',
             'strategy_extensions/opposite_general_source.py',
             'strategy_extensions/opposite_general_source.cpp',
             'strategy_extensions/opposite_general_source.manifest.json',
             'strategy_extensions/opposite_general_source.json.gz',
             'strategy_extensions/opposite_general_source.coverage.gz',
             'strategy_extensions/endpoint20_opposite_source.py',
             'strategy_extensions/opening_transport_double.py',
             'strategy_extensions/threat_closure_replay.py',
             'strategy_extensions/threat_closure_geometry.py',
             'three_round/verify.py', 'four_round/verify.py',
             'bulk_verify/check.cpp', 'matching_reduction/hall_components.hpp']
    from normal_universal.proof import SOURCES as original_masks
    names += list(original_masks)
    for package in ('normal_universal', 'normal_companion'):
        names += [str(p.relative_to(CASE)) for p in sorted((CASE/package).iterdir())
                  if p.is_file() and p.suffix in ('.py', '.cpp', '.hpp', '.json', '.gz')]
    return {name: hashlib.sha256((CASE/name).read_bytes()).hexdigest() for name in sorted(set(names))}


def verify():
    started = time.monotonic()
    inputs = proof_inputs()
    family = Family()
    counts = Counter()
    # Every newly needed one-block X8=4 transition, without traversing the
    # millions of quiet inputs supplied by the four declared source theorems.
    for u in PAIR:
        for x, (line, h) in forced_roots(u).items():
            if h == 4:
                continue
            state = family.respond(u, x)
            child = family.advance(state, 4)
            assert cells(child['x']) == x | {4} and len(child['o']) == 8
            assert child['kind'] in ('permanent', 'OWIN')
            counts['one_block_X8_4_handoffs'] += 1
    for first, second, h, k, initial, later, x8 in double_frames():
        for a, b in (later, later[::-1]):
            x7 = (initial-{4}) | {a}
            first_state = family.respond(31, x7)
            second_state = family.advance(first_state, b)
            assert cells(second_state['x']) == x8 and second_state['reply'] == k
            child = family.advance(second_state, 4)
            assert child['kind'] in ('permanent', 'OWIN') and len(child['o']) == 9
            counts['two_block_X9_4_handoffs'] += 1
    for x, intersection in fork_roots().items():
        state = family.respond(31, x)
        assert state['reply'] == intersection and state['kind'] == 'permanent'
        for p in BOARD-x-cells(state['o']):
            child = family.advance(state, p)
            assert cells(child['x']) == x | {p} and len(child['o']) == 8
            counts['fork_later_replies'] += 1
    # Actual complete-source lookups exercise every remaining route kind.
    for u in PAIR:
        o = before(u)
        quiet = base(u) | set(sorted(BOARD-base(u)-o-{4})[:4])
        assert not holes(quiet, o) and quiet not in fork_roots()
        state = family.respond(u, quiet)
        for p in sorted(BOARD-quiet-cells(state['o']))[:2]:
            child = family.advance(state, p)
            assert len(child['o']) == 8
            counts['quiet_late_source_calls'] += 1
        for x, (line, h) in forced_roots(u).items():
            if h != 4:
                state = family.respond(u, x)
                p = next(p for p in sorted(BOARD-x-cells(state['o'])-{4})
                         if not holes(x | {p}, cells(state['o'])))
                child = family.advance(state, p)
                assert child['reply'] == 4 and len(child['o']) == 8
                counts['one_block_late_source_calls'] += 1
                break
    first, second, h, k, initial, later, x8 = double_frames()[0]
    a, b = later
    state = family.advance(family.respond(31, (initial-{4}) | {a}), b)
    p = min(BOARD-x8-cells(state['o'])-{4})
    child = family.advance(state, p)
    assert child['reply'] == 4 and len(child['o']) == 9
    counts['two_block_late_source_calls'] += 1
    # No returned source/component container aliases cached proof storage.
    x, _ = next(iter(fork_roots().items()))
    original = family.respond(31, x)
    expected = json.dumps(original, sort_keys=True)
    original['components'][0][0].clear()
    assert json.dumps(family.respond(31, x), sort_keys=True) == expected
    counts['isolated_return_checks'] = 1
    assert counts['one_block_X8_4_handoffs'] == 9420
    assert counts['two_block_X9_4_handoffs'] == 72 and counts['fork_later_replies'] == 1998
    assert proof_inputs() == inputs
    return {'format': FORMAT, 'complete_ordinary_composition': True,
            'sources': family.geometry, 'finite_replay': dict(family.small_counts),
            'actual_interface_checks': dict(counts),
            'complete_source_theorem_dependencies': [
                'global_quiet_double_complete', 'opposite_general_source',
                'normal_universal', 'normal_companion'],
            'large_source_coverage_replayed_here': False,
            'new_large_response_archive': False,
            'empty_board_solution_claimed': False,
            'proof_inputs': inputs, 'seconds': round(time.monotonic()-started, 3)}


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    result = json.dumps(verify(), indent=2, sort_keys=True)+'\n'
    if args.report:
        args.report.write_text(result)
    print(result, end='')
