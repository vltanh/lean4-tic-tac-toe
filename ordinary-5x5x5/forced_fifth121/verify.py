"""Independent complete replay from the fifth-move four blocked at 121."""
from argparse import ArgumentParser
from array import array
from collections import Counter
import gzip
from itertools import combinations, product
import json
from math import comb
from pathlib import Path
import resource
import subprocess
import sys
import tempfile
from time import monotonic

if not __debug__:
    raise RuntimeError('Run the independent checker with assertions enabled.')

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
from three_round import verify as v
from bulk_verify.verify import load_table, write_normalized, reject_constant
from forced_fifth121 import strategy as s


def geometry():
    lines = set()
    for direction in product((-1, 0, 1), repeat=3):
        if next((n for n in direction if n), 0) != 1:
            continue
        for start in product(range(5), repeat=3):
            if all(0 <= a+4*b < 5 for a, b in zip(start, direction)):
                line = frozenset(sum((start[j]+t*direction[j])*(25, 5, 1)[j]
                                     for j in range(3)) for t in range(5))
                assert line not in lines
                lines.add(line)
    assert len(lines) == 109 and lines == {frozenset(e) for e in v.LINES}
    assert all(len(a & b) <= 1 for a, b in combinations(lines, 2))
    assert not s.X5 & s.O4 and not v.won(s.X5) and not v.won(s.O4)
    holes = {next(iter(e-s.X5)) for e in lines
             if not e & s.O4 and len(e & s.X5) == 4}
    assert holes == {121}
    assert all(e & s.O5 or len(e & s.X5) <= 1 for e in lines)
    return lines


def prefix_routes(lines):
    counts = Counter()
    q5, initial = s.initial()
    assert q5 == 121
    for x6 in v.BOARD-s.X5-s.O5:
        q6, node6 = s.advance(initial, x6, None)
        x, o = frozenset(node6['x']), frozenset(node6['o'])
        assert len(x) == len(o) == 6 and not v.won(x) and not v.won(o)
        for x7 in v.BOARD-x-o:
            q7, node7 = s.advance(node6, x7, None)
            xx, oo = frozenset(node7['x']), frozenset(node7['o'])
            assert len(xx) == len(oo) == 7 and not v.won(xx) and not v.won(oo)
            assert q6 in s.PRIORITY and q7 in s.PRIORITY and q6 != q7
            labels = [label for label, (base, final, degree) in s.FRAMES.items()
                      if final == oo and base <= xx and len(xx-base) == degree-1]
            assert len(labels) == 1
            label, = labels
            assert all(e & oo or len(e & xx) <= 3 for e in lines)
            # Hence all111 next X moves are nonwinning and are members of
            # the identified complete table, with exactly degree extras.
            assert len(v.BOARD-xx-oo) == 111
            counts[label] += 1
    assert dict(counts) == {'main': 12656, 'a': 112, 'b': 224, 'ac': 1, 'bc': 2}
    assert sum(counts.values()) == 12995
    return dict(counts)


def bounded_games():
    original = v.defender
    raw = getattr(original, 'recursive_solver', original)
    completed, calls = {}, 0
    def exact(edges):
        nonlocal calls
        if edges not in completed:
            answer = raw(edges)
            if len(completed) >= 16384:
                completed.clear()
            completed[edges] = answer
            calls += 1
            if calls % 128 == 0:
                raw.cache_clear()
        return completed[edges]
    v.defender = exact
    return original, raw


def normalized_table(data, path, expected):
    x, o, degree = expected
    assert data['base_x'] == sorted(x) and data['base_o'] == sorted(o)
    assert data['degree'] == degree
    assert data['variables'] == sorted(v.BOARD-x-o)
    assert data['total'] == comb(len(data['variables']), degree)
    path.write_text(json.dumps(data, separators=(',', ':'))+'\n')
    checked, total = load_table(path)
    assert checked == data
    return total


def native_check(data, values, directory, executable):
    normalized, binary = directory/'table.txt', directory/'coverage.bin'
    write_normalized(data, normalized)
    assert values.itemsize == 4
    encoded = array('I', values)
    if sys.byteorder != 'little':
        encoded.byteswap()
    binary.write_bytes(encoded.tobytes())
    subprocess.run([str(executable), str(normalized), str(binary), '--fresh-matchings'],
                   check=True)


def interface(family):
    checks = 0
    for label, row in family.data['frames'].items():
        choices = [next(i for i, token in enumerate(family.coverage[label]) if token)]
        if row['late']:
            choices.append(min(map(int, row['late'])))
        for index in choices:
            table = row['table']
            extra = sorted(s.decode(index, table['variables'], table['degree']))
            if label == 'main':
                moves = extra
            elif label == 'a':
                moves = [s.a, *extra]
            elif label == 'b':
                moves = [extra[0], s.b, extra[1]]
            elif label == 'ac':
                moves = [s.a, s.c, *extra]
            else:
                assert label == 'bc'
                moves = [s.b, s.c, *extra]
            assert len(moves) == 3
            _, node = s.initial()
            for xp in moves:
                reply, node = s.advance(node, xp, family)
            assert node['mode'] in ('handoff', 'OWIN', 'ninth')
            if node['mode'] == 'ninth':
                for xp in v.BOARD-set(node['x'])-set(node['o']):
                    reply, child = s.advance(node, xp, family)
                    assert child['mode'] in ('handoff', 'OWIN') and len(child['o']) == 9
                    checks += 1
            else:
                assert len(node['o']) == 8
                checks += 1
    return checks


def verify(directory=HERE, *, compiler='c++', report=None):
    resource.setrlimit(resource.RLIMIT_AS, (512 << 20, 512 << 20))
    started = monotonic()
    directory = Path(directory)
    lines = geometry()
    routes = prefix_routes(lines)
    with gzip.open(directory/'strategy.json.gz', 'rb') as source:
        raw_data = source.read((32 << 20)+1)
    assert len(raw_data) <= 32 << 20
    data = json.loads(raw_data, object_pairs_hook=v.unique_object, parse_constant=reject_constant)
    assert set(data) == {'format', 'root_x', 'root_o', 'priority', 'frames'}
    assert data['format'] == 'five-cube-forced-fifth121-v1'
    assert data['root_x'] == sorted(s.X5) and data['root_o'] == sorted(s.O5)
    assert data['priority'] == list(s.PRIORITY) and set(data['frames']) == set(s.FRAMES)
    original, solver = bounded_games()
    direct = deferred = later = total_positions = 0
    frame_report = {}
    try:
        with tempfile.TemporaryDirectory(prefix='five-cube-forced-fifth121-') as temporary:
            work = Path(temporary)
            executable = work/'check'
            subprocess.run([compiler, '-O3', '-std=c++20', '-DFIVECUBE_BULK_ALLOW_DEFERRED',
                            str(CASE/'bulk_verify/check.cpp'), '-o', str(executable)], check=True)
            for label, expected in s.FRAMES.items():
                v.local_setup.cache_clear()
                row = data['frames'][label]
                assert set(row) == {'table', 'late'}
                table = row['table']
                total = normalized_table(table, work/'input.json', expected)
                x, o, degree = expected
                assert all(e & o or len(e & x)+degree < 5 for e in lines)
                values = s.read_coverage(directory/(label+'.coverage.gz'), total)
                assert all(0 <= token <= len(table['supports']) for token in values)
                missing = {str(i) for i, token in enumerate(values) if token == 0}
                assert set(row['late']) == missing
                assert table['covered'] == total-len(missing)
                mixed = array('I', values)
                for key, book in row['late'].items():
                    index = int(key)
                    assert str(index) == key and set(book) == {'reply8', 'table', 'coverage'}
                    xx = x | s.decode(index, table['variables'], degree)
                    q8 = book['reply8']
                    assert type(q8) is int and q8 in v.BOARD-xx-o
                    holes = {next(iter(e-xx)) for e in lines if not e & o and len(e & xx) == 4}
                    assert holes == {q8}
                    oo = o | {q8}
                    assert not v.won(xx) and not v.won(oo)
                    assert all(e & oo or len(e & xx) <= 3 for e in lines)
                    child_total = normalized_table(book['table'], work/'late.json', (xx, oo, 1))
                    assert child_total == 109 and book['table']['covered'] == 109
                    tokens = book['coverage']
                    assert isinstance(tokens, list) and len(tokens) == child_total
                    assert all(type(t) is int and 1 <= t <= len(book['table']['supports']) for t in tokens)
                    native_check(book['table'], array('I', tokens), work, executable)
                    mixed[index] = 0xfffffffe
                    later += child_total
                native_check(table, mixed, work, executable)
                frame_report[label] = {'total': total, 'direct': total-len(missing),
                                       'complete_later_books': len(missing)}
                direct += total-len(missing)
                deferred += len(missing)
                total_positions += total
                print('VERIFIED FRAME', label, frame_report[label], flush=True)
        family = s.Family(directory)
        assert family.data == data
        actual = interface(family)
        assert total_positions == 246790 and direct+deferred == total_positions
        result = {'complete': True, 'root_x': sorted(s.X5), 'root_o': sorted(s.O5),
                  'maximum_round': 9, 'auxiliary_positions': total_positions,
                  'direct_eighth_replies': direct, 'complete_ninth_books': deferred,
                  'ninth_responses': later, 'prefix_histories': sum(routes.values()),
                  'eighth_histories_represented': sum(routes.values())*111,
                  'prefix_frames': routes, 'frames': frame_report,
                  'actual_interface_checks': actual, 'seconds': round(monotonic()-started, 3)}
        if report is not None:
            Path(report).write_text(json.dumps(result, indent=2)+'\n')
        print(json.dumps(result, indent=2), flush=True)
        print('VERIFIED complete ordinary continuation from the fixed fifth-move four at121.', flush=True)
        return result
    finally:
        v.defender = original
        v.local_setup.cache_clear()
        solver.cache_clear()


if __name__ == '__main__':
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--directory', type=Path, default=HERE)
    parser.add_argument('--compiler', default='c++')
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    verify(args.directory, compiler=args.compiler, report=args.report)
