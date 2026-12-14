"""Ordinary exception family with two-variable sources and one-turn resets.

The constructor exposes policies only after reconstructing every source
position, local game, and crossing matching from literal support inputs.
The complete empty-board game is outside this module's scope.
"""
from collections import Counter
from functools import cache
from itertools import combinations
from pathlib import Path
import argparse
import hashlib
import json
import sys
import time

if not __debug__:
    raise RuntimeError('Run with Python assertions enabled.')
HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE.parent)]
import endpoint20_opposite_source as literal
import endpoint20_interception as special20
from threat_closure_replay import policy_reply
from global_quiet_double_counter_pair import start_pair, advance as counter_advance, actual_result

BOARD, LINES = literal.BOARD, literal.LINES
BASE = frozenset((1, 4, 120, 124))
O4 = frozenset((0, 33, 62, 91))
O5 = O4 | {20}
O6 = O5 | {104}
PAIR = frozenset((41, 83))
RICH = frozenset(map(frozenset, ((4,34,64,94,124), (120,121,122,123,124))))
DATA = HERE/'uniform_endpoint_exception.json'
FORMAT = 'uniform-endpoint-exception-v1'
SPECS = {
    'virtual41': (BASE | {41}, O6, BOARD-BASE-O6-PAIR, 2, 83),
    'virtual83': (BASE | {83}, O6, BOARD-BASE-O6-PAIR, 2, 41),
    'early104': (BASE | {104}, O5 | {112}, BOARD-BASE-{104}-O5-{112}, 2, None),
    'double': (BASE | PAIR, O6, BOARD-BASE-PAIR-O6, 1, None),
    'collision112': (BASE | {104,112}, O5 | {24}, BOARD-BASE-{104,112}-O5-{24}, 1, None),
}
won, cells = literal.won, literal.cells


def holes(x, o):
    return {next(iter(line-x)) for line in LINES if not line&o and len(line&x) == 4}


class Book:
    """A finite source family, allowing explicitly complete next-turn books."""
    def __init__(self, name, base, before, variables, k, raw, quiet=None, allow_later=True):
        assert isinstance(raw, dict) and set(raw) == {'rows', 'later'}
        self.name, self.base, self.before = name, cells(base), cells(before)
        self.variables, self.k = tuple(sorted(cells(variables))), k
        assert type(k) is int and k in (1,2)
        assert not self.base & self.before
        assert len(self.base)+k == len(self.before)+1
        assert set(self.variables) <= BOARD-self.base-self.before
        assert isinstance(raw['rows'], list)
        self.prepared = tuple(literal.prepare(row, self.base, self.before) for row in raw['rows'])
        assert len({p[0] for p in self.prepared}) == len(self.prepared)
        self.later, self.later_reply = {}, {}
        assert isinstance(raw['later'], list) and (allow_later or not raw['later'])
        for entry in raw['later']:
            assert isinstance(entry, list) and len(entry) == 3
            extra_raw, q, rows = entry
            extra = tuple(sorted(cells(extra_raw, k)))
            assert extra_raw == list(extra) and set(extra) <= set(self.variables)
            assert extra not in self.later and type(q) is int
            x = self.base | set(extra)
            assert q in BOARD-x-self.before and not won(x) and not won(self.before | {q})
            assert not holes(x, self.before) or holes(x, self.before) == {q}
            self.later_reply[extra] = q
            self.later[extra] = Book(name, x, self.before | {q},
                BOARD-x-self.before-{q}, 1, {'rows': rows, 'later': []}, allow_later=False)
        self.selected, missing = {}, []
        for extra in combinations(self.variables, k):
            x = self.base | set(extra)
            assert not won(x)
            if extra in self.later:
                self.selected[extra] = None
                continue
            forced = holes(x, self.before)
            assert len(forced) <= 1
            for i, (row, local, groups, crossing, available) in enumerate(self.prepared):
                q = row[0]
                if forced and forced != {q} or not forced and quiet is not None and q != quiet:
                    continue
                if set(extra) & (local | {q}):
                    continue
                if literal.matching(crossing, available-set(extra)) is not None:
                    self.selected[extra] = i
                    break
            else:
                missing.append(extra)
        if missing:
            raise ValueError(f'Incomplete {name}: {len(missing)} roots, first {missing[:3]}')
        assert set(self.later) <= set(self.selected)

    def respond(self, raw):
        x = cells(raw, len(self.before)+1)
        assert self.base <= x and not x & self.before
        extra = tuple(sorted(x-self.base))
        assert extra in self.selected
        idx = self.selected[extra]
        if idx is not None:
            return literal.plan(x, self.before, self.prepared[idx])
        q = self.later_reply[extra]
        return {'kind': 'uniform_exception_later', 'reply': q,
                'x': sorted(x), 'o': sorted(self.before | {q}),
                'book': self.name, 'key': list(extra)}


class Family:
    def __init__(self, path=DATA):
        contents = Path(path).read_bytes()
        self.sha256 = hashlib.sha256(contents).hexdigest()
        self.input_bytes = len(contents)
        raw = json.loads(contents, object_pairs_hook=literal.unique_object,
                         parse_constant=literal.reject_constant)
        assert isinstance(raw, dict) and set(raw) == {'format', 'books'}
        assert raw['format'] == FORMAT and set(raw['books']) == set(SPECS)
        self.books = {name: Book(name, b, o, vs, k, raw['books'][name], quiet)
                      for name, (b,o,vs,k,quiet) in SPECS.items()}
        assert {name: len(b.selected) for name,b in self.books.items()} == {
            'virtual41': 6328, 'virtual83': 6328, 'early104': 6441,
            'double': 113, 'collision112': 113}
        assert not self.books['virtual41'].later and not self.books['virtual83'].later
        assert not self.books['double'].later
        assert hashlib.sha256(Path(path).read_bytes()).hexdigest() == self.sha256

    def completion(self, endpoint, x):
        assert endpoint in PAIR
        return self.books['virtual'+str(endpoint)].respond(x)

    def later(self, state, xp):
        book = self.books[state['book']].later[tuple(state['key'])]
        assert cells(state['x']) == book.base and cells(state['o']) == book.before
        return actual_result(book.respond(book.base | {xp}))


@cache
def default_family():
    return Family()


def initial(a):
    """Play O5 at X5=BASE+{a}, starting from the stated actual O4 marks."""
    assert type(a) is int and a in BOARD-BASE-O4
    if a == 20:
        return special20.initial()
    return {'kind': 'uniform_exception_five', 'reply': 20,
            'x': sorted(BASE | {a}), 'o': sorted(O5)}


def replay_block(policy, blocked_x, hole):
    """Replay an earlier forced block into a permanent virtual source."""
    assert policy['kind'] == 'permanent'
    source_q = policy['reply']
    q, result = policy_reply(policy, blocked_x)
    assert q is not None
    if source_q != hole:
        assert q == hole
        actual_q = source_q
    else:
        actual_q = q
    return result, actual_q


def advance(state, xp, family=None):
    kind = state['kind']
    if kind in ('counter_pair', 'pair_pending', 'permanent'):
        return counter_advance(state, xp)
    if kind.startswith('endpoint20_interception_'):
        return special20.advance(state, xp)
    x, o = cells(state['x']), cells(state['o'])
    assert len(x) == len(o) and not x&o and not won(x) and not won(o)
    assert type(xp) is int and xp in BOARD-x-o
    xx = x | {xp}
    assert not won(xx)
    f = default_family() if family is None else family
    if kind == 'uniform_exception_later':
        return f.later(state, xp)
    if kind == 'uniform_exception_five':
        assert BASE <= x and o == O5 and len(x) == 5
        forced = holes(xx, o)
        assert len(forced) <= 1
        if forced:
            q, = forced
            a,b = sorted(xx-BASE)
            return {'kind': 'uniform_exception_blocked', 'reply': q,
                    'x': sorted(xx), 'o': sorted(o | {q}), 'retained': a, 'replayed': b, 'hole': q}
        if 104 in xx:
            q, name = (24, 'collision112') if 112 in xx else (112, 'early104')
            assert q in BOARD-xx-o
            return {'kind': 'uniform_exception_source', 'reply': q,
                    'x': sorted(xx), 'o': sorted(o | {q}), 'book': name}
        if PAIR <= xx:
            return {'kind': 'uniform_exception_source', 'reply': 104,
                    'x': sorted(xx), 'o': sorted(O6), 'book': 'double'}
        if xx & PAIR:
            endpoint, = xx & PAIR
            return {'kind': 'uniform_exception_single', 'reply': 104,
                    'x': sorted(xx), 'o': sorted(O6), 'endpoint': endpoint}
        policies = {u: f.completion(u, xx | {u}) for u in PAIR}
        assert all(policies[u]['reply'] in PAIR-{u} for u in PAIR)
        return start_pair(xx, O6, PAIR, policies, reply=104)
    if kind == 'uniform_exception_source':
        assert o == f.books[state['book']].before
        return actual_result(f.books[state['book']].respond(xx))
    if kind == 'uniform_exception_single':
        u = state['endpoint']
        assert u in PAIR and o == O6 and x & PAIR == {u}
        name = 'double' if xp in PAIR else 'virtual'+str(u)
        return actual_result(f.books[name].respond(xx))
    if kind == 'uniform_exception_blocked':
        a,b,h = state['retained'], state['replayed'], state['hole']
        assert x == BASE | {a,b} and o == O5 | {h}
        assert not holes(xx, o)
        if xp == 104:
            policy = f.books['early104'].respond(xx)
            assert policy['reply'] == h and cells(policy['o']) == o | {112}
            return actual_result({**policy, 'reply': 112})
        assert 104 in BOARD-xx-o
        if xp in PAIR:
            return {'kind': 'uniform_exception_blocked_single', 'reply': 104,
                    'x': sorted(xx), 'o': sorted(o | {104}), 'endpoint': xp,
                    'retained': a, 'replayed': b, 'hole': h}
        policies = {}
        for u in PAIR:
            source = f.completion(u, (xx | {u}) - {b})
            assert source['reply'] in PAIR-{u}
            policy, q = replay_block(source, b, h)
            assert cells(policy['x']) == xx | {u}
            assert cells(policy['o']) == o | {104} | (PAIR-{u})
            policies[u] = policy
        return start_pair(xx, o | {104}, PAIR, policies, reply=104)
    assert kind == 'uniform_exception_blocked_single'
    a,b,h,u = (state[k] for k in ('retained', 'replayed', 'hole', 'endpoint'))
    assert x == BASE | {a,b,u} and o == O5 | {104,h}
    name = 'double' if xp in PAIR else 'virtual'+str(u)
    erased = b
    source = f.books[name].respond(xx-{erased})
    if source['reply'] == erased:
        # Either of the two earlier marks may be replayed. Check the other
        # erasure when a literal double-endpoint response occupies this one.
        assert name == 'double'
        erased = a
        source = f.books[name].respond(xx-{erased})
    assert source['reply'] != erased
    policy, q = replay_block(source, erased, h)
    assert q in BOARD-xx-o
    assert cells(policy['x']) == xx and cells(policy['o']) == o | {q}
    return actual_result({**policy, 'reply': q})


def geometry():
    assert len(LINES) == 109
    assert all(len(a & b) <= 1 for a,b in combinations(LINES,2))
    plane = frozenset(p for p in BOARD if p//25 == p//5%5)
    assert BASE <= plane
    # Points 1,4,120 are noncollinear and span x=y. Three pairwise
    # intersecting distinct carriers form a plane unless concurrent.
    from threat_closure_geometry import xyz, sub, cross, primitive
    assert primitive(cross(sub(xyz(4),xyz(1)),sub(xyz(120),xyz(1)))) == (1,-1,0)
    assert frozenset(line for line in LINES if line <= plane and not line&O4) == RICH
    for o in (O4,O5,O6):
        assert frozenset(line for line in LINES if not line&o and len(line&BASE)==2) == RICH
        assert all(line&o or len(line&BASE)<=2 for line in LINES)
    assert all(not line & (PAIR | {20,104,112}) for line in RICH)
    assert all(a & b <= BASE for a,b in combinations(RICH,2))
    forced = []
    for line in sorted(RICH,key=lambda z:tuple(sorted(z))):
        for a,b in combinations(sorted(line-BASE),2):
            x = BASE | {a,b}
            h, = line-x
            assert holes(x,O5) == {h}
            assert all(l & (O5 | {h}) or len(l&x)<=2 for l in LINES)
            forced.append((a,b,h))
    assert len(forced) == 6
    assert frozenset((20,41,62,83,104)) in LINES
    return {'plane': 'x=y', 'live_plane_carriers': [sorted(l) for l in RICH],
            'forced_X6_sets': [list(z) for z in forced],
            'three_historical_fours_need_at_least_X_marks': 10,
            'reason': 'linearity; equality at nine forces coplanarity and three live carriers in x=y'}


def check_step(previous, xp, result):
    x,o = cells(previous['x']),cells(previous['o'])
    assert cells(result['x']) == x | {xp}
    q = result['reply']
    assert q is not None and q in BOARD-x-o-{xp}
    assert cells(result['o']) == o | {q}
    assert not won(cells(result['x']))
    if result['kind'] == 'OWIN':
        assert won(cells(result['o']))
    return result


def verify(path=DATA):
    began = time.monotonic()
    geo = geometry()
    f = Family(path)
    print('Verified all literal sources and complete later books.', file=sys.stderr, flush=True)
    special = special20.verify()
    root_variables = sorted(BOARD-BASE-O4)
    assert len(root_variables) == 117
    for a in root_variables:
        state = initial(a)
        assert cells(state['x']) == BASE | {a}
        assert cells(state['o']) == O4 | {state['reply']}
        assert max(len(l & cells(state['x'])) for l in LINES if not l & O4) <= 3
    routes = Counter()
    blocked = []
    for a,b in combinations(sorted(BOARD-BASE-O5),2):
        start = initial(a)
        state = check_step(start,b,advance(start,b,f))
        routes[state['kind']] += 1
        if state['kind'] == 'uniform_exception_blocked':
            blocked.append(state)
    assert sum(routes.values()) == 6670 and len(blocked) == 6
    print('Verified all 6,670 unordered ordinary X6 states.', file=sys.stderr, flush=True)
    source_counts = Counter()
    deferred_next = 0
    maximum_source_round = 0
    for name, book in f.books.items():
        for extra in book.selected:
            if name.startswith('virtual'):
                a,b = extra
                u = int(name.removeprefix('virtual'))
                start = advance(initial(a),u,f)
                xp = b
            elif name == 'early104':
                a,b = extra
                start = advance(initial(a),104,f)
                xp = b
            elif name == 'double':
                start = advance(initial(41),83,f)
                xp, = extra
            else:
                assert name == 'collision112'
                start = advance(initial(104),112,f)
                xp, = extra
            state = check_step(start,xp,advance(start,xp,f))
            assert cells(state['x']) == book.base | set(extra)
            source_counts[name] += 1
            if state['kind'] == 'uniform_exception_later':
                for p in sorted(BOARD-cells(state['x'])-cells(state['o'])):
                    child = check_step(state,p,advance(state,p,f))
                    assert child['kind'] in ('permanent','OWIN')
                    assert len(child['o']) == 8
                    deferred_next += 1
            else:
                assert state['kind'] in ('permanent','OWIN')
                maximum_source_round = max(maximum_source_round,len(state['o']))
    assert sum(source_counts.values()) == 19323
    expected_later = sum(len(b.later)*111 for b in f.books.values())
    assert deferred_next == expected_later == 1665
    print('Verified 19,323 actual source entries and 1,665 O8 responses.', file=sys.stderr, flush=True)
    blocked_counts = Counter()
    for start in blocked:
        for p in sorted(BOARD-cells(start['x'])-cells(start['o'])):
            state = check_step(start,p,advance(start,p,f))
            blocked_counts[state['kind']] += 1
            if state['kind'] == 'uniform_exception_blocked_single':
                for q in sorted(BOARD-cells(state['x'])-cells(state['o'])):
                    child = check_step(state,q,advance(state,q,f))
                    assert child['kind'] in ('permanent','OWIN')
                    blocked_counts['actual_single_next_replies'] += 1
            elif state['kind'] == 'uniform_exception_later':
                for q in sorted(BOARD-cells(state['x'])-cells(state['o'])):
                    child = check_step(state,q,advance(state,q,f))
                    assert child['kind'] in ('permanent','OWIN')
                    blocked_counts['actual_reordered_later_replies'] += 1
            else:
                assert state['kind'] in ('counter_pair','permanent','OWIN')
    assert blocked_counts['uniform_exception_blocked_single'] == 12
    assert blocked_counts['actual_single_next_replies'] == 1332
    assert sum(blocked_counts[k] for k in ('uniform_exception_blocked_single',
        'uniform_exception_later','counter_pair','permanent','OWIN')) == 678
    traces = []
    for a, moves in ((121,(34,122,64,2,41)), (121,(122,34,64,2,41)),
                     (121,(34,122,64,2,5)), (104,(112,100,2)),
                     (121,(122,104,2)), (41,(121,122))):
        state = initial(a)
        for p in moves:
            state = check_step(state,p,advance(state,p,f))
        assert state['kind'] in ('permanent','OWIN') and len(state['o']) <= 10
        traces.append({'a':a,'actual_X_moves':list(moves),'result':state['kind'],'round':len(state['o'])})
    assert traces[0]['round'] == traces[1]['round'] == 10
    assert traces[2]['result'] == 'OWIN'
    first = f.books['double'].respond(BASE | PAIR | {2})
    other = f.books['double'].respond(BASE | PAIR | {2})
    expected = json.dumps(other,sort_keys=True)
    first['components'][0][0].clear()
    assert json.dumps(other,sort_keys=True) == expected
    assert json.dumps(f.books['double'].respond(BASE | PAIR | {2}),sort_keys=True) == expected
    dependencies = [Path(__file__), Path(path), HERE/'endpoint20_opposite_source.py',
        HERE/'endpoint20_interception.py', HERE/'endpoint20_interception.json',
        HERE/'global_quiet_double_counter_pair.py', HERE/'threat_closure_replay.py',
        HERE/'global_quiet_double_complete.py', HERE/'opening_transport_double.py',
        HERE/'threat_closure_geometry.py', HERE.parent/'three_round/verify.py',
        HERE.parent/'four_round/verify.py']
    hashes = {str(p.relative_to(HERE.parent)):hashlib.sha256(p.read_bytes()).hexdigest() for p in dependencies}
    assert hashlib.sha256(Path(path).read_bytes()).hexdigest() == f.sha256
    return {'format':FORMAT,'complete_exceptional_fifth_roots':117,
        'latest_ordinary_handoff_or_actual_win':10,'geometry':geo,
        'literal_bytes':f.input_bytes,
        'source_positions':dict(source_counts),'source_later_responses':deferred_next,
        'X6_unordered_routes':dict(routes),'X6_ordered_histories':13340,
        'preblocked_routes':dict(blocked_counts),'actual_traces':traces,
        'special_a20':special,'proof_inputs':hashes,'seconds':round(time.monotonic()-began,3),
        'new_ordinary_Lean_theorem_claimed':False,'empty_board_solution_claimed':False}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--report',type=Path)
    args = parser.parse_args()
    report = verify()
    text = json.dumps(report,indent=2)+'\n'
    if args.report:
        args.report.write_text(text)
    print(text,end='')


if __name__ == '__main__':
    main()
