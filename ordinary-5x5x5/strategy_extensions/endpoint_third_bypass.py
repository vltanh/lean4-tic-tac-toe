"""Complete third-position defense by reversing the earlier setup order.

X3={1,4,120}, O2={33,62}. Play O3=0. All but one X4 reply
transpose into the complete uniform endpoint family. The remaining reply
is handled by a body-diagonal counter and two quiet one-block sources.
"""
from collections import Counter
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
import uniform_endpoint_prefix as uniform
import bypass31_source as source31
import bypass93_source as source93

BOARD, LINES = literal.BOARD, literal.LINES
BASE = frozenset((1, 4, 120))
O2 = frozenset((33, 62))
O3 = O2 | {0}
EXCEPTION_X = BASE | {91}
EXCEPTION_O = O3 | {124}
DIAGONAL = frozenset((0, 31, 62, 93, 124))
FORMAT = 'endpoint-third-move-order-bypass-v1'


def input_hashes():
    names = ('endpoint_third_bypass.py', 'bypass31_source.py', 'bypass31_source.json',
             'bypass93_source.py', 'bypass93_source.json', 'uniform_endpoint_prefix.py',
             'uniform_endpoint_exception.py', 'uniform_endpoint_exception.json',
             'opposite_normal_prefix.py', 'endpoint20_opposite_source.py',
             'endpoint20_interception.py', 'endpoint20_interception.json')
    result = {name: hashlib.sha256((HERE/name).read_bytes()).hexdigest() for name in names}
    for child in (uniform.normal.proof_inputs(), source31.input_hashes(), source93.proof_inputs()):
        for name, value in child.items():
            assert name not in result or result[name] == value
            result[name] = value
    return result


def initial(raw=BASE):
    x = literal.cells(raw, 3)
    assert x == BASE
    return {'kind': 'endpoint_third_start', 'reply': 0,
            'x': sorted(BASE), 'o': sorted(O3)}


def check_step(state, xp, result):
    x, o = literal.cells(state['x']), literal.cells(state['o'])
    assert type(xp) is int and xp in BOARD-x-o
    xx, oo = literal.cells(result['x']), literal.cells(result['o'])
    q = result['reply']
    assert xx == x | {xp} and not literal.won(xx)
    if q is None:
        assert result['kind'] == 'DRAW' and oo == o and xx | oo == BOARD
    else:
        assert type(q) is int and q in BOARD-xx-o and oo == o | {q}
        assert len(xx) == len(oo)
    if result['kind'] == 'OWIN':
        assert literal.won(oo)
    return result


class Family:
    def __init__(self, *, compiler='c++'):
        self.proof_inputs = input_hashes()
        self.uniform = uniform.Family(compiler=compiler)
        self.source31 = source31.Family()
        self.source93 = source93.Family()
        assert input_hashes() == self.proof_inputs

    def start(self, x3=BASE):
        return initial(x3)

    def advance(self, state, xp):
        x, o = literal.cells(state['x']), literal.cells(state['o'])
        assert type(xp) is int and xp in BOARD-x-o
        xx = x | {xp}
        assert not literal.won(xx) and not literal.won(o)
        kind = state['kind']
        if kind == 'endpoint_third_start':
            assert state == initial(x)
            if xp == 91:
                result = {'kind': 'endpoint_bypass_four', 'reply': 124,
                          'x': sorted(xx), 'o': sorted(EXCEPTION_O)}
            else:
                inner = self.uniform.start(xx)
                assert literal.cells(inner['x']) == xx
                assert literal.cells(inner['o']) == o | {91}
                # The frozen inner API records its historical reply as 0.
                # Preserve that exact state and expose the actual reply 91.
                result = {'kind': 'endpoint_third_retimed', 'reply': 91,
                          'x': sorted(xx), 'o': sorted(o | {91}), 'inner': inner}
        elif kind == 'endpoint_third_retimed':
            assert state['reply'] == 91 and BASE <= x and len(x) == 4
            assert state['inner'] == self.uniform.start(x)
            assert literal.cells(state['inner']['o']) == o
            result = self.uniform.advance(state['inner'], xp)
        elif kind == 'endpoint_bypass_four':
            assert x == EXCEPTION_X and o == EXCEPTION_O and state['reply'] == 124
            q = 93 if xp == 31 else 31
            result = {'kind': 'endpoint_bypass_counter', 'reply': q,
                      'x': sorted(xx), 'o': sorted(o | {q})}
        elif kind == 'endpoint_bypass_counter':
            assert len(x) == 5 and EXCEPTION_X <= x
            a, = x-EXCEPTION_X
            q = 93 if a == 31 else 31
            assert o == EXCEPTION_O | {q} and state['reply'] == q
            if a == 31:
                assert o == source31.BEFORE
                result = self.source31.respond(xx)
            elif a == 93 or xp == 93:
                assert o == source93.BASE_O
                result = self.source93.respond(xx)
            else:
                assert 93 in BOARD-xx-o and DIAGONAL <= o | {93}
                result = {'kind': 'OWIN', 'reply': 93,
                          'x': sorted(xx), 'o': sorted(o | {93})}
        elif kind == 'bypass31_pending':
            result = self.source31.advance(state, xp)
        elif kind == 'bypass93_wait':
            result = self.source93.advance(state, xp)
        elif kind == 'permanent':
            result = literal.advance(state, xp)
        else:
            result = self.uniform.advance(state, xp)
        return check_step(state, xp, result)


def geometry():
    assert len(BOARD-BASE-O3) == 119
    assert set(BOARD-BASE-O3-{91}) == set(uniform.ROOT_CELLS)
    assert BASE == uniform.BASE
    assert O3 | {91} == uniform.O4
    assert DIAGONAL in LINES
    rich = [line for line in LINES if not line & EXCEPTION_O and len(line & EXCEPTION_X) > 1]
    assert rich == [frozenset((1, 31, 61, 91, 121))]
    assert len(rich[0] & EXCEPTION_X) == 2
    assert all(line & EXCEPTION_O or len(line & EXCEPTION_X) <= 2 for line in LINES)
    assert source31.BASE == EXCEPTION_X | {31}
    assert source31.BEFORE == EXCEPTION_O | {93}
    assert source93.BASE_X == EXCEPTION_X | {93}
    assert source93.BASE_O == EXCEPTION_O | {31}
    uniform.geometry()
    source31.geometry()
    source93.geometry()
    return {'third_roots': 1, 'legal_X4_moves': 119, 'retimed_fourth_children': 118,
            'exceptional_fourth_X': 91, 'exceptional_O4': 124,
            'exceptional_post_X5_live_X_bound': 3}


def verify(compiler='c++'):
    start = time.monotonic()
    incidence = geometry()
    family = Family(compiler=compiler)
    print('Freshly checked the uniform family and both delayed bypass sources.', file=sys.stderr, flush=True)
    root = family.start()
    retimed_bindings = 0
    exceptional = None
    for a in sorted(BOARD-BASE-O3):
        fourth = family.advance(root, a)
        if a == 91:
            exceptional = fourth
            continue
        assert fourth['kind'] == 'endpoint_third_retimed'
        assert fourth['inner'] == family.uniform.start(BASE | {a})
        for b in sorted(BOARD-literal.cells(fourth['x'])-literal.cells(fourth['o'])):
            result = family.advance(fourth, b)
            assert result == family.uniform.advance(fourth['inner'], b)
            retimed_bindings += 1
    assert retimed_bindings == 13806 and exceptional is not None
    counts = Counter()
    entries = {'31': set(), '93': set()}
    for a in sorted(BOARD-EXCEPTION_X-EXCEPTION_O):
        fifth = family.advance(exceptional, a)
        xx, oo = literal.cells(fifth['x']), literal.cells(fifth['o'])
        assert all(line & oo or len(line & xx) <= 3 for line in LINES)
        for b in sorted(BOARD-xx-oo):
            result = family.advance(fifth, b)
            if result['kind'] == 'OWIN':
                counts['immediate_O6_wins'] += 1
            elif result['kind'] == 'bypass31_pending':
                counts['source31_bindings'] += 1
                entries['31'].add(tuple(result['x']))
            else:
                assert result['kind'] == 'bypass93_wait'
                counts['source93_bindings'] += 1
                entries['93'].add(tuple(result['x']))
    assert counts == {'immediate_O6_wins': 13110, 'source31_bindings': 115,
                      'source93_bindings': 230}
    assert {name: len(rows) for name, rows in entries.items()} == {'31': 115, '93': 115}
    actual_source_handoffs = 0
    for name, rows in entries.items():
        source = family.source31 if name == '31' else family.source93
        for row in sorted(rows):
            state = source.respond(row)
            for xp in sorted(BOARD-literal.cells(state['x'])-literal.cells(state['o'])):
                child = family.advance(state, xp)
                assert child['kind'] == 'permanent' and len(child['o']) == 7
                actual_source_handoffs += 1
    assert actual_source_handoffs == 25990
    traces = []
    histories = ((20, 124, 100, 2), (121, 124, 34, 122, 64, 2, 41),
                 (91, 31, 61, 2), (91, 31, 121, 2), (91, 93, 90, 2),
                 (91, 2, 93, 3), (91, 2, 3))
    for moves in histories:
        state = root
        for xp in moves:
            state = family.advance(state, xp)
        assert state['kind'] in ('permanent', 'OWIN') and len(state['o']) <= 10
        traces.append({'actual_X_moves': list(moves), 'kind': state['kind'], 'round': len(state['o'])})
    retimed = family.advance(root, 2)
    expected = family.advance(retimed, 3)
    retimed['inner']['x'].append(17)
    assert family.advance(family.advance(root, 2), 3) == expected
    assert input_hashes() == family.proof_inputs
    return {'format': FORMAT, 'complete_third_continuation': True, **incidence,
            'ordinary_handoff_or_win_by_O': 10, 'exceptional_handoff_or_win_by_O': 7,
            'retimed_fifth_bindings': retimed_bindings,
            'exceptional_X5_X6_histories': sum(counts.values()),
            'exceptional_routes': dict(counts), 'distinct_source_entries': {n: len(s) for n, s in entries.items()},
            'actual_source_X7_handoffs': actual_source_handoffs,
            'actual_traces': traces, 'isolated_wrapper_check': True,
            'proof_inputs': family.proof_inputs,
            'child_proof_inputs': {'uniform_normal': family.uniform.normal.input_hashes,
                                  'bypass31': family.source31.proof_inputs,
                                  'bypass93': family.source93.input_hashes},
            'empty_board_solution_claimed': False,
            'ordinary_Lean_theorem_claimed': False, 'seconds': round(time.monotonic()-start, 3)}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--compiler', default='c++')
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    result = json.dumps(verify(args.compiler), indent=2)+'\n'
    if args.report:
        args.report.write_text(result)
    print(result, end='')


if __name__ == '__main__':
    main()
