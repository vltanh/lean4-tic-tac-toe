"""Compose the complete ordinary defense from X2={1,121}, O2={31,62}."""
from argparse import ArgumentParser
from collections import Counter
import json
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
from three_round import verify as v
from two_round_121 import domains as d
from two_round_121 import strategy as s

DEPENDENCIES = {'early124_121': 8, 'opposite_121': 7, 'early33_121': 8,
                'six_121': 12, 'early91_121': 8}
ROUTING = {
    'third_choices': 121, 'fourth_histories': 14399, 'normal_histories': 14042,
    'early124_histories': 355, 'opposite_histories': 2, 'reflected_early4': 1,
    'normal_x4_sets': 7021, 'normal_x5_histories': 821457,
    'normal_x5_sets': 273819, 'o5_wins': 800748, 'early33_histories': 351,
    'early33_sets': 117, 'normal_x6_start_histories': 20358,
    'normal_x6_start_sets': 6786, 'normal_x6_histories': 780390,
    'six_histories': 760380, 'early91_histories': 20010,
    'six_sets': 253460, 'early91_sets': 6670,
}


def bind_sources():
    from early124_121 import domains as e124
    from opposite_121 import domains as opposite
    from early33_121 import domains as e33
    from six_121 import domains as six
    from early91_121 import domains as e91
    assert e124.B == d.EARLY_BASE and e124.O4 == d.EARLY_O4
    assert opposite.BASE == d.OPPOSITE_X4 and opposite.O4 == d.OPPOSITE_O4
    assert e33.BASE == d.A | {33} and e33.O4 == d.NORMAL_O4
    assert six.A == d.A and six.O5 == d.NORMAL_O4 | {33}
    assert e91.B == d.A | {91} and e91.O5 == six.O5
    assert all(set(e) & d.O2 or len(set(e) & d.X2) <= 1 for e in v.LINES)
    assert all(set(e) & d.NORMAL_O4 or len(set(e) & d.A) <= 1 for e in v.LINES)
    for kind in (0, 1):
        assert {d.motion(kind, p) for p in v.BOARD} == v.BOARD
        assert all(d.motion(kind, d.motion(kind, p)) == p for p in v.BOARD)
        assert {d.image(kind, e) for e in v.LINES} == {frozenset(e) for e in v.LINES}
        assert d.image(kind, d.X2) == d.X2 and d.image(kind, d.O2) == d.O2


def exercise_prefix():
    counts = Counter()
    initial = s.start()
    for a in sorted(v.BOARD - d.X2 - d.O2):
        q, third = s.advance(initial, a)
        assert q == d.third_reply(a) and third['mode'] == 'await_x4'
        counts['third'] += 1
        for b in sorted(v.BOARD - set(third['x']) - set(third['o'])):
            reply, fourth = s.advance(third, b)
            assert set(fourth['x']) == d.X2 | {a, b}
            assert set(fourth['o']) == set(third['o']) | {reply}
            assert reply in v.BOARD - set(third['x']) - set(third['o']) - {b}
            if fourth['mode'] == 'delegated':
                assert fourth['source'] == 'early124'
                child, kind = fourth['child'], fourth['motion']
                assert child['mode'] == 'await_five'
                assert d.EARLY_BASE <= set(child['x']) and set(child['o']) == d.EARLY_O4
                assert d.image(kind, child['x']) == set(fourth['x'])
                assert d.image(kind, child['o']) == set(fourth['o'])
                counts['early124'] += 1
            elif fourth['mode'] == 'normal_x5':
                assert set(fourth['o']) == d.NORMAL_O4
                counts['normal'] += 1
            else:
                assert fourth['mode'] == 'opposite_x5'
                assert set(fourth['x']) == d.OPPOSITE_X4
                assert set(fourth['o']) == d.OPPOSITE_O4
                counts['opposite'] += 1
    assert counts == {'third': 121, 'early124': 355, 'normal': 14042, 'opposite': 2}
    return dict(counts)


def exercise_continuations():
    # Constituent gates prove every later move. These executions check the
    # new wrapper at each source entry and both global-rho orientations.
    from delayed_counter.strategy import NormalFamily
    family = NormalFamily()
    paths = [
        [2, 3, 5], [33, 93, 2, 4, 5], [2, 3, 93, 5, 6, 120],
        [91, 93, 2, 3, 5], [124, 2, 3, 5], [0, 2, 3, 5],
        [120, 0, 2, 3], [124, 0, 33, 2], [0, 124, 2, 91],
    ]
    result = []
    for moves in paths:
        node = s.start()
        used = []
        for xp in moves:
            assert node['mode'] not in ('handoff', 'OWIN')
            _, node = s.advance(node, xp, family)
            used.append(xp)
        while node['mode'] not in ('handoff', 'OWIN'):
            assert len(node['o']) < 12
            xp = min(v.BOARD - set(node['x']) - set(node['o']))
            _, node = s.advance(node, xp, family)
            used.append(xp)
        assert len(node['o']) <= 12
        if node['mode'] == 'handoff':
            v.check_cert(set(node['x']), set(node['o']), node['certificate'])
        else:
            assert v.won(set(node['o']))
        result.append({'x_moves': used, 'round': len(node['o']), 'mode': node['mode']})
    return result


def verify(compiler='c++', routing_only=False):
    assert __debug__, 'Run Python with assertions enabled.'
    assert shutil.which(compiler), 'A C++20 compiler is required.'
    bind_sources()
    report = {'complete': False, 'empty_board_claim': False, 'lean_formalization': False}
    with tempfile.TemporaryDirectory(prefix='five-cube-two-round-121-') as temporary:
        directory = Path(temporary)
        native = directory / 'routing'
        subprocess.run([compiler, '-O3', '-std=c++20', str(HERE / 'routing.cpp'),
                        '-o', str(native)], check=True)
        routing = json.loads(subprocess.check_output([str(native)], text=True))
        assert routing == ROUTING
        report['routing'] = routing
        report['prefix_adapter'] = exercise_prefix()
        if routing_only:
            print('ROUTING ONLY: all opening histories reach the stated constituent '
                  'domains. Constituent certificates have not been replayed by this command.',
                  json.dumps(routing), flush=True)
            return report
        report['dependencies'] = {}
        for name, bound in DEPENDENCIES.items():
            target = directory / (name + '.json')
            subprocess.run([sys.executable, '-B', str(CASE / name / 'verify.py'),
                            '--compiler', compiler, '--report', str(target)], check=True)
            result = json.loads(target.read_text())
            assert result['ordinary_maximum_round'] == bound
            report['dependencies'][name] = result
    report['continuation_adapter'] = exercise_continuations()
    report.update(complete=True, ordinary_maximum_round=12)
    print('VERIFIED complete ordinary defense from X2={1,121}, O2={31,62}: '
          'all 121 third X moves and 14,399 third/fourth histories, including '
          'every early interception. O wins or establishes permanent defense by O12.', flush=True)
    return report


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--compiler', default='c++')
    parser.add_argument('--routing-only', action='store_true')
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    result = verify(args.compiler, args.routing_only)
    if args.report:
        args.report.write_text(json.dumps(result, indent=2) + '\n')


if __name__ == '__main__':
    main()
