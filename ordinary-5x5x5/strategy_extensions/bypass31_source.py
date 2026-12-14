"""Complete delayed defense of the 115 ghost-31 bypass positions.

All source positions are actual game states. One geometric block gives a
quiet next move; the constructor checks every literal O7 source afresh.
"""
from collections import Counter
from itertools import combinations
from pathlib import Path
import argparse
import hashlib
import json
import sys
import time

if not __debug__:
    raise RuntimeError('Run this proof gate with Python assertions enabled.')
HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE.parent)]
import endpoint20_opposite_source as literal
from uniform_endpoint_exception import Book

BOARD, LINES = literal.BOARD, literal.LINES
BASE = frozenset((1, 4, 31, 91, 120))
BEFORE = frozenset((0, 33, 62, 93, 124))
VARIABLES = tuple(sorted(BOARD-BASE-BEFORE))
RICH = frozenset((1, 31, 61, 91, 121))
DATA = HERE/'bypass31_source.json'
FORMAT = 'bypass31-delayed-source-v1'
SPECS = {
    'normal': (BASE, BEFORE | {61}, 2),
    'early61': (BASE | {61}, BEFORE | {121}, 1),
}


def input_hashes(path=DATA):
    paths = [Path(__file__), Path(path), HERE/'uniform_endpoint_exception.py',
             HERE/'endpoint20_opposite_source.py', HERE/'threat_closure_replay.py',
             HERE/'residual_slice_transport.py']
    return {p.name: hashlib.sha256(p.read_bytes()).hexdigest() for p in paths}


def geometry():
    assert len(LINES) == 109 and len(VARIABLES) == 115
    assert all(len(a & b) <= 1 for a, b in combinations(LINES, 2))
    rich = tuple(line for line in LINES if not line & BEFORE and len(line & BASE) > 1)
    assert rich == (RICH,) and len(BASE & RICH) == 3
    assert RICH-BASE == {61, 121}
    for q in (61, 121):
        assert all(line & (BEFORE | {q}) or len(line & BASE) <= 1 for line in LINES)
        assert not literal.won(BEFORE | {q})
    forced = []
    for a in VARIABLES:
        x = BASE | {a}
        q = 121 if a == 61 else 61
        assert q in BOARD-x-BEFORE and not literal.won(x)
        holes = {next(iter(line-x)) for line in LINES
                 if not line & BEFORE and len(line & x) == 4}
        assert not holes or holes == {q}
        assert all(line & (BEFORE | {q}) or len(line & x) <= 2 for line in LINES)
        if holes:
            forced.append([a, q])
    assert forced == [[61, 121], [121, 61]]
    return {'source_X6_positions': 115, 'rich_carrier': sorted(RICH),
            'forced_O6_blocks': forced, 'post_O6_live_X_bound': 2,
            'post_X7_live_X_bound': 3}


class Family:
    def __init__(self, path=DATA):
        self.proof_inputs = input_hashes(path)
        raw = Path(path).read_bytes()
        assert len(raw) <= 1 << 20
        data = json.loads(raw, object_pairs_hook=literal.unique_object,
                          parse_constant=literal.reject_constant)
        assert isinstance(data, dict) and set(data) == {'format', 'books'}
        assert data['format'] == FORMAT and set(data['books']) == set(SPECS)
        self.geometry = geometry()
        literal.local_game.cache_clear()
        self.books = {}
        for name, (b, o, k) in SPECS.items():
            book = data['books'][name]
            assert isinstance(book, dict) and set(book) == {'rows', 'later'}
            assert 0 < len(book['rows']) <= 5000 and book['later'] == []
            self.books[name] = Book(name, b, o, BOARD-b-o, k, book, allow_later=False)
        assert {n: len(b.selected) for n, b in self.books.items()} == {
            'normal': 6441, 'early61': 113}
        self.fresh_local_games = literal.local_game.cache_info().misses
        self.maximum_local_support = max(
            m.bit_count() for b in self.books.values() for r in b.prepared for m in r[0][2])
        self.input_bytes = len(raw)
        assert input_hashes(path) == self.proof_inputs

    def respond(self, raw):
        x = literal.cells(raw, 6)
        assert BASE <= x and not x & BEFORE and not literal.won(x)
        a, = x-BASE
        assert a in VARIABLES
        name, q = ('early61', 121) if a == 61 else ('normal', 61)
        assert all(line & (BEFORE | {q}) or len(line & x) <= 2 for line in LINES)
        return {'kind': 'bypass31_pending', 'reply': q, 'x': sorted(x),
                'o': sorted(BEFORE | {q}), 'book': name}

    def advance(self, state, xp):
        if state['kind'] == 'permanent':
            return literal.advance(state, xp)
        assert state['kind'] == 'bypass31_pending'
        x, o = literal.cells(state['x']), literal.cells(state['o'])
        assert state == self.respond(x)
        assert type(xp) is int and xp in BOARD-x-o
        xx = x | {xp}
        assert not literal.won(xx)
        result = self.books[state['book']].respond(xx)
        assert result['kind'] == 'permanent'
        assert literal.cells(result['x']) == xx
        assert literal.cells(result['o']) == o | {result['reply']}
        return result


def verify(path=DATA):
    start = time.monotonic()
    family = Family(path)
    bindings = Counter()
    for a in VARIABLES:
        state = family.respond(BASE | {a})
        x, o = literal.cells(state['x']), literal.cells(state['o'])
        for xp in sorted(BOARD-x-o):
            result = family.advance(state, xp)
            assert not literal.won(literal.cells(result['x']))
            assert len(result['o']) == 7
            bindings[state['book']] += 1
    assert bindings == {'normal': 12882, 'early61': 113}
    traces = []
    for a, xp in ((2, 3), (61, 2), (121, 2)):
        state = family.advance(family.respond(BASE | {a}), xp)
        first = json.dumps(state, sort_keys=True)
        state['components'][0][0].clear()
        state = family.advance(family.respond(BASE | {a}), xp)
        assert json.dumps(state, sort_keys=True) == first
        rounds = 0
        while True:
            x, o = literal.cells(state['x']), literal.cells(state['o'])
            if literal.won(o) or not BOARD-x-o:
                break
            state = family.advance(state, min(BOARD-x-o))
            assert not literal.won(literal.cells(state['x']))
            rounds += 1
            if state['kind'] in ('OWIN', 'DRAW'):
                break
        traces.append({'source_variable': a, 'next_X': xp,
                       'later_policy_rounds': rounds, 'result': state['kind']})
    assert input_hashes(path) == family.proof_inputs
    return {'format': FORMAT, 'complete_source': True, **family.geometry,
            'ordinary_handoff_by_O': 7,
            'source_books': {n: len(b.selected) for n, b in family.books.items()},
            'allocations': {n: len(b.prepared) for n, b in family.books.items()},
            'actual_X7_bindings': dict(bindings), 'actual_X7_total': sum(bindings.values()),
            'fresh_local_games': family.fresh_local_games,
            'maximum_local_support': family.maximum_local_support,
            'isolated_policy_checks': 3, 'actual_continuing_traces': traces,
            'input_bytes': family.input_bytes, 'proof_inputs': family.proof_inputs,
            'empty_board_solution_claimed': False, 'ordinary_Lean_theorem_claimed': False,
            'seconds': round(time.monotonic()-start, 3)}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--input', type=Path, default=DATA)
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    report = json.dumps(verify(args.input), indent=2)+'\n'
    if args.report:
        args.report.write_text(report)
    print(report, end='')


if __name__ == '__main__':
    main()
