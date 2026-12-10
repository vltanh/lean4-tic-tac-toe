"""Fresh complete replay of the three forced face-diagonal roots at 30, 60 and 90."""
from argparse import ArgumentParser
from array import array
from collections import Counter
import hashlib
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
from bulk_verify.verify import load_table, write_normalized
from forced_fifth_face import strategy as s

EXPECTED_ROUTES = {'main': 12656, 'a': 112, 'b': 224, 'ac': 1, 'bc': 2}


def check_manifest(directory):
    manifest = json.loads((directory/'manifest.json').read_text(),
                          object_pairs_hook=v.unique_object,
                          parse_constant=s.reject_constant)
    assert set(manifest) == {'format', 'maximum_round', 'roots', 'files'}
    assert manifest['format'] == s.FORMAT and manifest['maximum_round'] == 9
    assert isinstance(manifest['roots'], dict)
    assert set(manifest['roots']) == {str(hole) for hole in s.HOLES}
    for row in manifest['roots'].values():
        assert set(row) == {'auxiliary_positions', 'direct_eighth_replies',
                            'complete_ninth_books', 'ninth_responses'}
        assert all(type(n) is int and n >= 0 for n in row.values())
        assert row['auxiliary_positions'] == 246790
        assert row['direct_eighth_replies']+row['complete_ninth_books'] == 246790
        assert row['ninth_responses'] == 109*row['complete_ninth_books']
    expected = {'README.md', 'strategy.py', 'verify.py', 'strategy.json.gz'}
    expected.update(s.coverage_name(h, label) for h in s.HOLES
                    for label in s.Root(h).frames)
    assert isinstance(manifest['files'], dict) and set(manifest['files']) == expected
    for name, record in manifest['files'].items():
        assert set(record) == {'bytes', 'sha256'}
        assert type(record['bytes']) is int and record['bytes'] >= 0
        raw = (directory/name).read_bytes()
        assert len(raw) == record['bytes']
        assert hashlib.sha256(raw).hexdigest() == record['sha256']
    return manifest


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
    return lines


def prefix_routes(root, lines):
    assert not root.x5 & s.O4 and not v.won(root.x5) and not v.won(s.O4)
    holes = {next(iter(e-root.x5)) for e in lines
             if not e & s.O4 and len(e & root.x5) == 4}
    assert holes == {root.hole}
    assert all(e & root.o5 or len(e & root.x5) <= 1 for e in lines)
    counts = Counter()
    q5, initial = s.initial(root.hole)
    assert q5 == root.hole
    assert initial['x'] == sorted(root.x5) and initial['o'] == sorted(root.o5)
    for x6 in v.BOARD-root.x5-root.o5:
        q6, node6 = s.advance(initial, x6)
        x, o = frozenset(node6['x']), frozenset(node6['o'])
        assert len(x) == len(o) == 6 and not v.won(x) and not v.won(o)
        for x7 in v.BOARD-x-o:
            q7, node7 = s.advance(node6, x7)
            xx, oo = frozenset(node7['x']), frozenset(node7['o'])
            assert len(xx) == len(oo) == 7 and not v.won(xx) and not v.won(oo)
            assert node7['mode'] == 'eighth' and node7['hole'] == root.hole
            assert q6 in s.PRIORITY and q7 in s.PRIORITY and q6 != q7
            labels = [label for label, (base, final, degree) in root.frames.items()
                      if final == oo and base <= xx and len(xx-base) == degree-1]
            assert len(labels) == 1
            assert all(e & oo or len(e & xx) <= 3 for e in lines)
            assert len(v.BOARD-xx-oo) == 111
            counts[labels[0]] += 1
    assert dict(counts) == EXPECTED_ROUTES and sum(counts.values()) == 12995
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
    exact.recursive_solver = raw
    v.defender = exact
    return original, raw


def normalized_table(data, path, expected):
    x, o, degree = expected
    assert data['base_x'] == sorted(x) and data['base_o'] == sorted(o)
    assert type(data['degree']) is int and data['degree'] == degree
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
    a, b, c, _ = s.PRIORITY
    for label, row in family.data['frames'].items():
        choices = [next(i for i, token in enumerate(family.coverage[label]) if token)]
        choices.extend(sorted(map(int, row['late'])))
        for index in choices:
            table = row['table']
            extra = sorted(s.decode(index, table['variables'], table['degree']))
            assert s.index_of(frozenset(table['base_x']) | frozenset(extra), table) == index
            if label == 'main':
                moves = extra
            elif label == 'a':
                moves = [a, *extra]
            elif label == 'b':
                moves = [extra[0], b, extra[1]]
            elif label == 'ac':
                moves = [a, c, *extra]
            else:
                assert label == 'bc'
                moves = [b, c, *extra]
            assert len(moves) == 3
            _, node = s.initial(family.root.hole)
            for xp in moves:
                reply, node = s.advance(node, xp, family)
            assert node['mode'] in ('handoff', 'OWIN', 'ninth')
            assert node['x'] == sorted(frozenset(table['base_x']) | frozenset(extra))
            if node['mode'] == 'ninth':
                assert str(index) in row['late']
                for xp in v.BOARD-set(node['x'])-set(node['o']):
                    reply, child = s.advance(node, xp, family)
                    assert child['mode'] in ('handoff', 'OWIN') and len(child['o']) == 9
                    checks += 1
            else:
                assert len(node['o']) == 8
                checks += 1
    return checks


def verify_root(root, data, directory, lines, work, executable, expected_late):
    assert set(data) == {'root_x', 'root_o', 'frames'}
    assert data['root_x'] == sorted(root.x5) and data['root_o'] == sorted(root.o5)
    assert set(data['frames']) == set(root.frames)
    routes = prefix_routes(root, lines)
    direct = deferred = later = total_positions = 0
    frame_report = {}
    for label, expected in root.frames.items():
        v.local_setup.cache_clear()
        row = data['frames'][label]
        assert set(row) == {'table', 'late'}
        table = row['table']
        total = normalized_table(table, work/'input.json', expected)
        x, o, degree = expected
        assert all(e & o or len(e & x)+degree < 5 for e in lines)
        values = s.read_coverage(directory/s.coverage_name(root.hole, label), total)
        assert all(0 <= token <= len(table['supports']) for token in values)
        missing = {str(i) for i, token in enumerate(values) if token == 0}
        assert isinstance(row['late'], dict) and set(row['late']) == missing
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
            assert all(e & oo or len(e & xx) <= 2 for e in lines)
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
                               'complete_ninth_books': len(missing)}
        direct += total-len(missing)
        deferred += len(missing)
        total_positions += total
        print('VERIFIED FRAME', root.hole, label, frame_report[label], flush=True)
    family = s.Family(root.hole, directory)
    assert family.data == data
    actual = interface(family)
    assert total_positions == 246790 and direct+deferred == total_positions
    assert deferred == expected_late and later == 109*deferred
    assert actual == 5+later
    return {'root_x5': sorted(root.x5), 'root_o4': sorted(s.O4), 'reply5': root.hole,
            'root_o5': sorted(root.o5), 'maximum_round': 9 if deferred else 8,
            'auxiliary_positions': total_positions, 'direct_eighth_replies': direct,
            'complete_ninth_books': deferred, 'ninth_responses': later,
            'prefix_histories': sum(routes.values()),
            'eighth_histories_represented': sum(routes.values())*111,
            'prefix_frames': routes, 'frames': frame_report,
            'actual_interface_checks': actual}


def verify(directory=HERE, *, compiler='c++', report=None):
    started = monotonic()
    directory = Path(directory).resolve()
    manifest = check_manifest(directory)
    lines = geometry()
    data = s.load_archive(directory)
    original_limits = resource.getrlimit(resource.RLIMIT_AS)
    soft = 512 << 20
    if original_limits[0] != resource.RLIM_INFINITY:
        soft = min(soft, original_limits[0])
    resource.setrlimit(resource.RLIMIT_AS, (soft, original_limits[1]))
    original, solver = bounded_games()
    try:
        with tempfile.TemporaryDirectory(prefix='five-cube-forced-fifth-face-') as temporary:
            work = Path(temporary)
            executable = work/'check'
            subprocess.run([compiler, '-O3', '-std=c++20', '-DFIVECUBE_BULK_ALLOW_DEFERRED',
                            str(CASE/'bulk_verify/check.cpp'), '-o', str(executable)], check=True)
            roots = {str(hole): verify_root(s.Root(hole), data['roots'][str(hole)],
                                          directory, lines, work, executable,
                                          manifest['roots'][str(hole)]['complete_ninth_books'])
                     for hole in s.HOLES}
        result = {'complete': True, 'maximum_round': 9, 'roots': roots,
                  'auxiliary_positions': sum(r['auxiliary_positions'] for r in roots.values()),
                  'direct_eighth_replies': sum(r['direct_eighth_replies'] for r in roots.values()),
                  'complete_ninth_books': sum(r['complete_ninth_books'] for r in roots.values()),
                  'ninth_responses': sum(r['ninth_responses'] for r in roots.values()),
                  'prefix_histories': sum(r['prefix_histories'] for r in roots.values()),
                  'eighth_histories_represented': sum(r['eighth_histories_represented'] for r in roots.values()),
                  'actual_interface_checks': sum(r['actual_interface_checks'] for r in roots.values()),
                  'seconds': round(monotonic()-started, 3)}
        assert result['auxiliary_positions'] == 740370
        assert result['direct_eighth_replies']+result['complete_ninth_books'] == 740370
        assert result['ninth_responses'] == 109*result['complete_ninth_books']
        assert result['prefix_histories'] == 38985
        assert result['eighth_histories_represented'] == 4327335
        assert result['actual_interface_checks'] == 15+result['ninth_responses']
        for hole, row in roots.items():
            for key, expected in manifest['roots'][hole].items():
                assert row[key] == expected
        if report is not None:
            Path(report).write_text(json.dumps(result, indent=2)+'\n')
        print(json.dumps(result, indent=2), flush=True)
        print('VERIFIED all three complete ordinary face-diagonal continuations at30,60,90.', flush=True)
        return result
    finally:
        v.defender = original
        v.local_setup.cache_clear()
        solver.cache_clear()
        resource.setrlimit(resource.RLIMIT_AS, original_limits)


if __name__ == '__main__':
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--directory', type=Path, default=HERE)
    parser.add_argument('--compiler', default='c++')
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    verify(args.directory, compiler=args.compiler, report=args.report)
