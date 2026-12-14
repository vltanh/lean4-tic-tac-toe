"""Complete ordinary continuation for X5={1,4,20,120,124}.

Two small virtual completions share a real counter pair. Their policies
survive at most one exterior forced block, after which the pair becomes
real. Literal slice supports are the only source data: every local game and
every source position's crossing matching is reconstructed here.
"""
from collections import Counter
from functools import cache
from itertools import combinations
from pathlib import Path
import hashlib
import json
import resource
import sys

if not __debug__:
    raise RuntimeError('Run the endpoint-20 interception checker with assertions enabled.')

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE.parent)]
from threat_closure_geometry import BOARD, LINES
from three_round.verify import unique_object, local_setup, check_cert
from four_round.verify import covers_twice
from threat_closure_replay import policy_from_certificate, check_policy
from global_quiet_double_counter_pair import (
    start_pair, advance as counter_advance, actual_result,
)

FORMAT = 'endpoint20-interception-v1'
DATA = HERE/'endpoint20_interception.json'
BASE = frozenset((1, 4, 20, 120, 124))
O4 = frozenset((0, 33, 62, 91))
O5 = O4 | {24}
O6 = O5 | {100}
PAIR = frozenset((43, 81))
COUNTER_LINE = frozenset((24, 43, 62, 81, 100))
RICH = frozenset(map(frozenset, (
    (4, 8, 12, 16, 20), (4, 34, 64, 94, 124),
    (20, 45, 70, 95, 120), (20, 46, 72, 98, 124),
    (120, 121, 122, 123, 124),
)))


def won(marks):
    return any(line <= marks for line in LINES)


def holes(x, o):
    return {next(iter(line-x)) for line in LINES if not line&o and len(line&x) == 4}


def cells(raw):
    assert isinstance(raw, (list, tuple, set, frozenset))
    values = tuple(raw)
    assert all(type(p) is int and p in BOARD for p in values)
    result = frozenset(values)
    assert len(result) == len(values)
    return result


def reject_constant(value):
    raise ValueError('Nonfinite JSON number: '+value)


def row_schema(row):
    assert isinstance(row, list) and len(row) == 3
    q, axis, masks = row
    assert type(q) is int and q in BOARD
    assert type(axis) is int and axis in range(3)
    assert isinstance(masks, list) and len(masks) == 5
    assert all(type(m) is int and 0 <= m < 1 << 25 for m in masks)


class LiteralBook:
    """Check a complete finite domain without accepting saved coverage flags."""
    def __init__(self, x, o, variables, rows, fixed_reply=None):
        self.x, self.o = cells(x), cells(o)
        assert len(self.x) == len(self.o) == 6 and not self.x & self.o
        assert not won(self.x) and not won(self.o)
        self.variables = tuple(sorted(cells(variables)))
        assert set(self.variables) <= BOARD-self.x-self.o
        assert isinstance(rows, list) and 0 < len(rows) <= len(self.variables)
        self.rows, local_rows = [], []
        for raw in rows:
            row_schema(raw)
            q, axis, masks = raw
            assert q in BOARD-self.x-self.o
            assert fixed_reply is None or q == fixed_reply
            final_o = self.o | {q}
            assert not won(final_o)
            local, crossing = local_setup(final_o, axis, tuple(masks))
            assert not local & (self.x | final_o)
            self.rows.append((q, axis, tuple(masks)))
            local_rows.append((local, crossing))
        assert len(set(self.rows)) == len(self.rows)
        self.selected = {}
        for xp in self.variables:
            actual_x = self.x | {xp}
            assert not won(actual_x)
            for i, ((q, axis, masks), (local, crossing)) in enumerate(zip(self.rows, local_rows)):
                if xp == q or xp in local:
                    continue
                if covers_twice(crossing, BOARD-actual_x-self.o-{q}-local):
                    check_cert(actual_x, self.o | {q}, [axis, list(masks)])
                    self.selected[xp] = i
                    break
            assert xp in self.selected, 'Uncovered source cell '+str(xp)
        assert set(self.selected.values()) == set(range(len(self.rows)))

    def policy(self, xp):
        assert type(xp) is int and xp in self.selected
        q, axis, masks = self.rows[self.selected[xp]]
        policy = policy_from_certificate(self.x | {xp}, self.o | {q}, [axis, list(masks)])
        return {**policy, 'reply': q}


class Family:
    """The 224 virtual completions, 113 early interceptions, and double case."""
    def __init__(self, text=None):
        data = json.loads(DATA.read_text() if text is None else text,
                          object_pairs_hook=unique_object, parse_constant=reject_constant)
        assert isinstance(data, dict) and set(data) == {'format', 'early_reply', 'books', 'double'}
        assert data['format'] == FORMAT
        early_reply = data['early_reply']
        assert type(early_reply) is int and early_reply in BOARD-BASE-O5-{100}
        books = data['books']
        assert isinstance(books, dict) and set(books) == {'virtual43', 'virtual81', 'early100'}
        self.early_reply = early_reply
        self.books = {}
        for endpoint in sorted(PAIR):
            name = 'virtual'+str(endpoint)
            mate, = PAIR-{endpoint}
            self.books[name] = LiteralBook(BASE | {endpoint}, O6,
                BOARD-BASE-O6-PAIR, books[name], fixed_reply=mate)
        self.books['early100'] = LiteralBook(BASE | {100}, O5 | {early_reply},
            BOARD-BASE-{100}-O5-{early_reply}, books['early100'])
        assert {name: len(book.variables) for name, book in self.books.items()} == {
            'virtual43': 112, 'virtual81': 112, 'early100': 113}
        row_schema(data['double'])
        self.double_row = data['double']
        self.double_policy()
        self.maximum_local_cells = max(m.bit_count()
            for book in self.books.values() for _, _, masks in book.rows for m in masks)
        self.maximum_local_cells = max(self.maximum_local_cells,
            max(m.bit_count() for m in self.double_row[2]))

    def completion(self, endpoint, variable):
        assert endpoint in PAIR
        return self.books['virtual'+str(endpoint)].policy(variable)

    def double_policy(self):
        q, axis, masks = self.double_row
        x = BASE | PAIR
        assert q in BOARD-x-O6 and not won(x) and not won(O6 | {q})
        policy = policy_from_certificate(x, O6 | {q}, [axis, masks])
        return {**policy, 'reply': q}


@cache
def default_family():
    return Family()


def initial():
    """Play the actual O5=24 at the exceptional fifth root."""
    assert 24 in BOARD-BASE-O4
    return {'kind': 'endpoint20_interception_five', 'reply': 24,
            'x': sorted(BASE), 'o': sorted(O5), 'components': []}


def advance(state, xp, family=None):
    """Consume one actual X move and make the next actual O response."""
    x, o = cells(state['x']), cells(state['o'])
    assert len(x) == len(o) and not x & o and not won(x) and not won(o)
    assert type(xp) is int and xp in BOARD-x-o
    if state['kind'] in ('counter_pair', 'pair_pending', 'permanent'):
        return counter_advance(state, xp)
    xx = x | {xp}
    assert not won(xx)
    book = default_family() if family is None else family
    assert isinstance(book, Family)
    if state['kind'] == 'endpoint20_interception_five':
        assert state == initial()
        assert not holes(xx, o)
        if xp == 100:
            q = book.early_reply
            return {'kind': 'endpoint20_interception_early', 'reply': q,
                    'x': sorted(xx), 'o': sorted(o | {q}), 'components': []}
        if xp in PAIR:
            return {'kind': 'endpoint20_interception_single', 'reply': 100,
                    'x': sorted(xx), 'o': sorted(O6), 'endpoint': xp, 'components': []}
        virtual = {p: book.completion(p, xp) for p in PAIR}
        return start_pair(xx, O6, PAIR, virtual, reply=100)
    if state['kind'] == 'endpoint20_interception_early':
        assert x == BASE | {100} and o == O5 | {book.early_reply}
        return actual_result(book.books['early100'].policy(xp))
    assert state['kind'] == 'endpoint20_interception_single'
    endpoint = state['endpoint']
    assert endpoint in PAIR and x == BASE | {endpoint} and o == O6
    if xp in PAIR:
        return actual_result(book.double_policy())
    return actual_result(book.completion(endpoint, xp))


def geometry():
    """A first four consumes one rich line; all surviving carriers reset to two."""
    assert len(LINES) == 109 and all(len(a & b) <= 1 for a, b in combinations(LINES, 2))
    assert COUNTER_LINE in LINES and COUNTER_LINE-PAIR <= O6
    assert len(BASE) == 5 and len(O4) == 4 and not BASE & O5
    for before in (O4, O5, O6):
        live = tuple(line for line in LINES if not line & before)
        assert max(len(line & BASE) for line in live) == 2
        assert frozenset(line for line in live if len(line & BASE) == 2) == RICH
    assert all(not line & PAIR for line in RICH)
    assert all(a & b <= BASE for a, b in combinations(RICH, 2))
    # A four at X7 needs both variable marks on one rich line. Other rich
    # lines acquire neither mark, and every remaining carrier acquires at
    # most one. Blocking the first four therefore leaves incidence at most2.
    forced = {}
    for line in RICH:
        for extra in combinations(sorted(line-BASE), 2):
            x = BASE | set(extra)
            hole, = line-x
            assert holes(x, O6) == {hole}
            assert hole not in PAIR and not x & PAIR
            assert max(len(other & x) for other in LINES if not other & (O6 | {hole})) <= 2
            assert x not in forced
            forced[x] = hole
    assert len(forced) == 15
    return forced


def verify():
    forced_geometry = geometry()
    family = Family()
    start = initial()
    canonical = 0
    for book in family.books.values():
        for variable in book.variables:
            plan = book.policy(variable)
            assert plan['kind'] == 'permanent'
            check_policy(plan)
            canonical += 1
    family.double_policy()
    canonical += 1
    assert canonical == 338
    early_x, early_o = BASE | {100}, O5 | {family.early_reply}
    assert max(len(line & early_x) for line in LINES if not line & early_o) <= 3

    counts, forced, quiet_fixtures = Counter(), [], 0
    for a in sorted(BOARD-BASE-O5):
        state = advance(start, a, family)
        if a == 100:
            for b in sorted(BOARD-cells(state['x'])-cells(state['o'])):
                plan = advance(state, b, family)
                assert plan['kind'] == 'permanent'
                counts['early100_O7_handoffs'] += 1
            continue
        if a in PAIR:
            for b in sorted(BOARD-cells(state['x'])-cells(state['o'])):
                plan = advance(state, b, family)
                assert plan['kind'] == 'permanent'
                counts['double_O7_handoffs' if b in PAIR else 'single_O7_handoffs'] += 1
            continue
        assert state['kind'] == 'counter_pair'
        exercised = False
        for b in sorted(BOARD-cells(state['x'])-cells(state['o'])):
            xx = BASE | {a, b}
            assert not won(xx)
            if b in PAIR:
                plan = advance(state, b, family)
                assert plan['kind'] == 'permanent'
                counts['voluntary_O7_handoffs'] += 1
                continue
            hs = holes(xx, O6)
            if hs:
                assert len(hs) == 1 and forced_geometry[xx] in hs
                child = advance(state, b, family)
                assert child['kind'] == 'counter_pair' and child['reply'] == forced_geometry[xx]
                forced.append(child)
                counts['forced_O7_blocks'] += 1
                continue
            counts['quiet_O7_pair_forcings'] += 1
            if not exercised:
                pending = advance(state, b, family)
                assert pending['kind'] == 'pair_pending'
                finish = advance(pending, 43, family)
                assert finish['kind'] == 'permanent'
                assert len(finish['x']) == len(finish['o']) == 8
                refusal = min(BOARD-cells(pending['x'])-cells(pending['o'])-{43})
                win = advance(pending, refusal, family)
                assert win['kind'] == 'OWIN' and won(cells(win['o']))
                quiet_fixtures += 1
                exercised = True
    assert counts == {'early100_O7_handoffs': 113, 'single_O7_handoffs': 224,
        'double_O7_handoffs': 2, 'voluntary_O7_handoffs': 224,
        'forced_O7_blocks': 30, 'quiet_O7_pair_forcings': 12402}
    assert sum(counts.values()) == 115*113 and quiet_fixtures == 112

    delayed, delayed_fixtures, later = Counter(), 0, 0
    for state in forced:
        x, o = cells(state['x']), cells(state['o'])
        assert max(len(line & x) for line in LINES if not line & o) <= 2
        exercised = False
        for c in sorted(BOARD-x-o):
            xx = x | {c}
            assert not won(xx) and not holes(xx, o)
            if c in PAIR:
                child = advance(state, c, family)
                assert child['kind'] == 'permanent'
                delayed['O8_handoffs'] += 1
                continue
            delayed['quiet_O9_handoffs'] += 1
            if not exercised:
                pending = advance(state, c, family)
                assert pending['kind'] == 'pair_pending'
                finish = advance(pending, 43, family)
                assert finish['kind'] == 'permanent'
                assert len(finish['x']) == len(finish['o']) == 9
                delayed_fixtures += 1
                exercised = True
                if later < 2:
                    xp = min(BOARD-cells(finish['x'])-cells(finish['o']))
                    result = advance(finish, xp, family)
                    assert len(result['x']) == len(result['o']) == 10
                    assert result['kind'] in ('permanent', 'OWIN')
                    later += 1
    assert delayed == {'O8_handoffs': 60, 'quiet_O9_handoffs': 3270}
    assert delayed_fixtures == 30
    return {'complete': True, 'complete_exceptional_fifth_roots': 1,
        'base_x': sorted(BASE), 'before_O5': sorted(O4), 'actual_O5': 24,
        'canonical_source_positions': canonical,
        'book_allocations': {name: len(book.rows) for name, book in family.books.items()},
        'double_allocations': 1, 'maximum_local_cells': family.maximum_local_cells,
        **counts, 'quiet_pending_routes_replayed': quiet_fixtures,
        'delayed_routes_counted': dict(delayed),
        'delayed_pending_routes_replayed': delayed_fixtures,
        'later_replies_replayed': later, 'maximum_exterior_blocks': 1,
        'latest_handoff_or_actual_win': 9,
        'literal_bytes': DATA.stat().st_size,
        'literal_sha256': hashlib.sha256(DATA.read_bytes()).hexdigest(),
        'saved_coverage_or_matching_used': False,
        'large_source_archive_used': False,
        'empty_board_solution_claimed': False, 'Lean_formalization_claimed': False}


if __name__ == '__main__':
    soft, hard = resource.getrlimit(resource.RLIMIT_AS)
    bound = 512 << 20
    if soft != resource.RLIM_INFINITY:
        bound = min(bound, soft)
    resource.setrlimit(resource.RLIMIT_AS, (bound, hard))
    print(json.dumps(verify(), indent=2))
