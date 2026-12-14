"""Fresh replay of all twenty clean forced fifth-move continuations.

The default also replays clean_forced_companions and its universal source.
--composition-only leaves that explicit theorem dependency unreplayed and
reports only a complete composition, never a standalone complete proof.
"""
from argparse import ArgumentParser
from array import array
from collections import Counter
import hashlib
from itertools import combinations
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
from forced_fifth_clean import domains as d, strategy as s
from three_round import verify as v
from three_round import lift_response
from bulk_verify.verify import load_table, write_normalized
from clean_forced_companions import strategy as clean

EXPECTED_ROUTES = {'main': 12656, 'a': 112, 'b': 224, 'ac': 1, 'bc': 2}
PACKAGE_FILES = {'README.md', 'domains.py', 'strategy.py', 'verify.py', 'strategy.json.gz'}


def check_manifest(directory):
    manifest = json.loads((directory/'manifest.json').read_text(),
                          object_pairs_hook=v.unique_object, parse_constant=s.reject_constant)
    assert set(manifest) == {'format', 'maximum_round', 'source_dependency', 'roots', 'files'}
    assert manifest['format'] == s.FORMAT and manifest['maximum_round'] == 10
    assert manifest['source_dependency'] == 'clean_forced_companions'
    assert set(manifest['roots']) == set(map(str, s.HOLES))
    for row in manifest['roots'].values():
        assert set(row) == {'auxiliary_positions', 'direct_eighth_replies',
                            'complete_ninth_books', 'ninth_responses'}
        assert all(type(n) is int and n >= 0 for n in row.values())
        assert row['auxiliary_positions'] == 12654
        assert row['direct_eighth_replies']+row['complete_ninth_books'] == 12654
        assert row['ninth_responses'] == 109*row['complete_ninth_books']
    assert set(manifest['files']) == PACKAGE_FILES
    for name, record in manifest['files'].items():
        assert set(record) == {'bytes', 'sha256'}
        assert type(record['bytes']) is int and record['bytes'] >= 0
        raw = (directory/name).read_bytes()
        assert len(raw) == record['bytes']
        assert hashlib.sha256(raw).hexdigest() == record['sha256']
    return manifest


def source_snapshot():
    names = ['clean_forced_companions/'+name for name in
             ('manifest.json', 'domains.py', 'tables.py', 'strategy.py', 'verify.py',
              'tables.tar.gz', 'exceptions.json.gz')]
    names += ['bulk_verify/verify.py', 'bulk_verify/check.cpp',
              'three_round/verify.py', 'three_round/lift_response.py',
              'delayed_counter/response.py']
    return {name: hashlib.sha256((CASE/name).read_bytes()).hexdigest() for name in names}


def bounded_games():
    original = v.defender
    raw = getattr(original, 'recursive_solver', original)
    completed, calls = {}, 0
    def exact(edges):
        nonlocal calls
        key = tuple(edges)
        if key not in completed:
            answer = raw(key)
            if len(completed) >= 16384:
                completed.clear()
            completed[key] = answer
            calls += 1
            if calls % 128 == 0:
                raw.cache_clear()
        return completed[key]
    exact.recursive_solver = raw
    v.defender = exact
    return original, raw


def prefix_routes(root):
    counts, main = Counter(), set()
    q5, initial = s.initial(root.hole)
    assert q5 == root.hole and initial['x'] == sorted(root.x5)
    assert initial['o'] == sorted(root.o5)
    lines = set(d.clean.LINES)
    assert d.clean.holes(root.x5, d.O4) == {root.hole}
    assert all(e & root.o5 or len(e & root.x5) <= 1 for e in lines)
    for xp in d.BOARD-root.x5-root.o5:
        q6, n6 = s.advance(initial, xp)
        x6, o6 = frozenset(n6['x']), frozenset(n6['o'])
        assert x6 == root.x5 | {xp} and o6 == root.o5 | {q6}
        assert len(x6) == len(o6) == 6 and not d.clean.won(x6) and not d.clean.won(o6)
        for yp in d.BOARD-x6-o6:
            q7, n7 = s.advance(n6, yp)
            x, o = frozenset(n7['x']), frozenset(n7['o'])
            assert x == x6 | {yp} and o == o6 | {q7}
            assert len(x) == len(o) == 7 and not d.clean.won(x) and not d.clean.won(o)
            assert n7['hole'] == root.hole and len(d.BOARD-x-o) == 111
            if n7['mode'] == 'main':
                actual_x, actual_o = d.clean.position(x, root.hole)
                assert actual_x == x and actual_o == o == root.main_o
                main.add(tuple(sorted(x)))
                label = 'main'
            else:
                assert n7['mode'] == 'eighth'
                labels = [label for label, (base, before, degree) in root.frames.items()
                          if before == o and base <= x and len(x-base) == degree-1]
                assert len(labels) == 1
                label, = labels
                assert all(e & o or len(e & x) <= 3 for e in lines)
            counts[label] += 1
    assert dict(counts) == EXPECTED_ROUTES and sum(counts.values()) == 12995
    expected_main = {tuple(sorted(root.x5 | frozenset(extra)))
                     for extra in combinations(sorted(d.BOARD-root.x5-root.main_o), 2)}
    assert main == expected_main and len(main) == 6328
    return dict(counts)


def normalized_table(table, path, expected):
    x, o, degree = expected
    assert table['base_x'] == sorted(x) and table['base_o'] == sorted(o)
    assert type(table['degree']) is int and table['degree'] == degree
    assert table['variables'] == sorted(d.BOARD-x-o)
    assert table['total'] == comb(len(table['variables']), degree)
    path.write_text(json.dumps(table, separators=(',', ':'))+'\n')
    checked, total = load_table(path)
    assert checked == table
    return total


def native_check(table, values, work, executable):
    normalized, binary = work/'table.txt', work/'coverage.bin'
    write_normalized(table, normalized)
    encoded = array('I', values)
    assert encoded.itemsize == 4
    if sys.byteorder != 'little':
        encoded.byteswap()
    binary.write_bytes(encoded.tobytes())
    subprocess.run([str(executable), str(normalized), str(binary), '--fresh-matchings'], check=True)


def checked_child(node):
    x, o = frozenset(v.cells(node['x'])), frozenset(v.cells(node['o']))
    assert len(x) == len(o) and len(o) <= 10 and not x & o and not v.won(x)
    if node['mode'] == 'handoff':
        assert not v.won(o)
        v.check_cert(set(x), set(o), node['certificate'])
    elif node['mode'] == 'OWIN':
        assert v.won(o)
    else:
        assert node['mode'] in ('main', 'clean', 'eighth', 'ninth', 'prefix') and not v.won(o)
    return x, o


def interception_interface(family):
    checks = 0
    a, b, c, _ = family.root.priority
    for label, row in family.data['frames'].items():
        choices = [next(i for i, token in enumerate(row['coverage']) if token)]
        choices += sorted(map(int, row['late']))
        for index in choices:
            table = row['table']
            extra = sorted(s.decode(index, table['variables'], table['degree']))
            moves = ([a, *extra] if label == 'a' else
                     [extra[0], b, extra[1]] if label == 'b' else
                     [a, c, *extra] if label == 'ac' else [b, c, *extra])
            assert len(moves) == 3
            _, node = s.initial(family.root.hole)
            for xp in moves:
                q, node = s.advance(node, xp, family)
            x, o = checked_child(node)
            assert x == frozenset(table['base_x']) | frozenset(extra)
            if node['mode'] == 'ninth':
                assert str(index) in row['late'] and len(o) == 8
                for xp in d.BOARD-x-o:
                    q, child = s.advance(node, xp, family)
                    assert q in d.BOARD-x-o-{xp}
                    assert set(child['x']) == x | {xp} and set(child['o']) == o | {q}
                    assert child['mode'] in ('handoff', 'OWIN') and len(child['o']) == 9
                    checked_child(child)
                    checks += 1
            else:
                assert node['mode'] in ('handoff', 'OWIN') and len(o) == 8
                checks += 1
    return checks


def main_interface(family):
    """Exercise the zero-move adoption, source states and both counter exits."""
    root = family.root
    free = sorted(d.BOARD-root.x5-root.main_o-{31, 93})
    pairs = [(31, 93), (31, free[0]), (93, free[0]), (free[0], free[1])]
    for row in d.clean.bad_virtuals().values():
        if row['hole'] == root.hole:
            pair = tuple(sorted(row['x7']-root.x5))
            assert len(pair) == 2
            pairs.append(pair)
    calls = 0
    for pair in dict.fromkeys(pairs):
        _, node = s.initial(root.hole)
        for xp in pair:
            q, node = s.advance(node, xp, family)
        x, o = checked_child(node)
        assert node['mode'] == 'main' and x == root.x5 | frozenset(pair) and o == root.main_o
        available = d.BOARD-x-o
        first = sorted(({31, 93} & available) | {min(available)})
        for xp in first:
            q, child = s.advance(node, xp, family)
            assert q in available-{xp}
            assert set(child['x']) == x | {xp} and set(child['o']) == o | {q}
            checked_child(child)
            calls += 1
            pending = [child] if child['mode'] == 'clean' else []
            while pending:
                state = pending.pop()
                xx, oo = checked_child(state)
                source = state['source']
                legal = d.BOARD-xx-oo
                if source['mode'] == 'counter':
                    r = source['forced_x']
                    options = (r, min(legal-{r}))
                else:
                    assert source['mode'] == 'dual'
                    options = (source['r'], source['s'], min(legal-{source['r'], source['s']}))
                for yp in options:
                    qq, end = s.advance(state, yp, family)
                    assert qq in legal-{yp}
                    assert set(end['x']) == xx | {yp} and set(end['o']) == oo | {qq}
                    checked_child(end)
                    calls += 1
                    if end['mode'] == 'clean':
                        pending.append(end)
    return calls


def verify_root(root, data, archive, directory, work, executable, clean_family):
    assert set(data) == {'root_x', 'root_o', 'priority', 'frames'}
    assert data['root_x'] == sorted(root.x5) and data['root_o'] == sorted(root.o5)
    assert data['priority'] == list(root.priority) and set(data['frames']) == set(s.LABELS)
    routes = prefix_routes(root)
    lines = set(d.clean.LINES)
    direct = deferred = later = total_positions = 0
    frame_report = {}
    for label, expected in root.frames.items():
        v.local_setup.cache_clear()
        row = data['frames'][label]
        assert set(row) == {'table', 'coverage', 'late'}
        table = row['table']
        total = normalized_table(table, work/'input.json', expected)
        x, o, degree = expected
        assert all(e & o or len(e & x)+degree < 5 for e in lines)
        values = row['coverage']
        assert isinstance(values, list) and len(values) == total
        assert all(type(token) is int and 0 <= token <= len(table['supports']) for token in values)
        missing = {str(i) for i, token in enumerate(values) if token == 0}
        assert isinstance(row['late'], dict) and set(row['late']) == missing
        assert table['covered'] == total-len(missing)
        mixed = array('I', values)
        for key, book in row['late'].items():
            index = int(key)
            assert str(index) == key and set(book) == {'reply8', 'table', 'coverage'}
            xx = x | s.decode(index, table['variables'], degree)
            q8 = book['reply8']
            assert type(q8) is int and q8 in d.BOARD-xx-o
            hs = d.clean.holes(xx, o)
            assert hs <= {q8}
            oo = o | {q8}
            assert not v.won(xx) and not v.won(oo)
            assert all(e & oo or len(e & xx) <= 3 for e in lines)
            child_total = normalized_table(book['table'], work/'late.json', (xx, oo, 1))
            assert child_total == 109 and book['table']['covered'] == 109
            tokens = book['coverage']
            assert isinstance(tokens, list) and len(tokens) == child_total
            assert all(type(t) is int and 1 <= t <= len(book['table']['supports']) for t in tokens)
            native_check(book['table'], tokens, work, executable)
            mixed[index] = 0xfffffffe
            later += child_total
        native_check(table, mixed, work, executable)
        frame_report[label] = {'total': total, 'direct': total-len(missing),
                               'complete_ninth_books': len(missing)}
        direct += total-len(missing)
        deferred += len(missing)
        total_positions += total
        print('VERIFIED FRAME', root.hole, label, frame_report[label], flush=True)
    family = s.Family(root.hole, directory, archive=archive, clean_family=clean_family)
    interception_calls = interception_interface(family)
    main_calls = main_interface(family)
    assert total_positions == 12654 and direct+deferred == total_positions
    assert later == 109*deferred and interception_calls == 4+later
    v.local_setup.cache_clear()
    lift_response.setup.cache_clear()
    return {'root_x5': sorted(root.x5), 'root_o4': sorted(d.O4), 'reply5': root.hole,
            'root_o5': sorted(root.o5), 'priority': list(root.priority), 'maximum_round': 10,
            'auxiliary_positions': total_positions, 'direct_eighth_replies': direct,
            'complete_ninth_books': deferred, 'ninth_responses': later,
            'prefix_histories': sum(routes.values()), 'prefix_frames': routes,
            'normal_post_o7_states': 6328, 'normal_prefix_histories': routes['main'],
            'interception_eighth_histories': (sum(routes.values())-routes['main'])*111,
            'frames': frame_report, 'actual_interception_calls': interception_calls,
            'actual_main_calls': main_calls}


def verify(directory=HERE, *, compiler='c++', composition_only=False, report=None):
    started = monotonic()
    directory = Path(directory).resolve()
    sources = source_snapshot()
    code_snapshot = {name: hashlib.sha256((directory/name).read_bytes()).hexdigest()
                     for name in PACKAGE_FILES-{'strategy.json.gz'}}
    source_result = {'dependency': 'clean_forced_companions', 'source_replayed': False,
                     'post_o7_roots': 151872, 'maximum_round': 10}
    if not composition_only:
        with tempfile.TemporaryDirectory(prefix='clean-fifth-source-') as temporary:
            path = Path(temporary)/'source.json'
            subprocess.run([sys.executable, '-B', str(CASE/'clean_forced_companions/verify.py'),
                            '--compiler', compiler, '--report', str(path)], check=True)
            checked = json.loads(path.read_text(), object_pairs_hook=v.unique_object)
            assert checked['complete'] is True and checked['maximum_round'] == 10
            source_result = {**checked, 'source_replayed': True}
    manifest = check_manifest(directory)
    assert all(manifest['files'][name]['sha256'] == digest
               for name, digest in code_snapshot.items())
    geometric = d.geometry()
    assert geometric['prefix_histories'] == 259900
    assert geometric['interception_auxiliary_positions'] == 253080
    archive = s.load_archive(directory)
    old_limits = resource.getrlimit(resource.RLIMIT_AS)
    soft = min([512 << 20]+[n for n in old_limits if n != resource.RLIM_INFINITY])
    resource.setrlimit(resource.RLIMIT_AS, (soft, old_limits[1]))
    original, solver = bounded_games()
    try:
        clean_family = clean.Family()
        with tempfile.TemporaryDirectory(prefix='five-cube-forced-fifth-clean-') as temporary:
            work = Path(temporary)
            executable = work/'check'
            subprocess.run([compiler, '-O3', '-std=c++20', '-DFIVECUBE_BULK_ALLOW_DEFERRED',
                            str(CASE/'bulk_verify/check.cpp'), '-o', str(executable)], check=True)
            roots = {str(h): verify_root(s.Root(h), archive['roots'][str(h)], archive,
                                        directory, work, executable, clean_family) for h in s.HOLES}
        result = {'complete': not composition_only, 'complete_composition': True,
                  'verification_mode': 'composition-only' if composition_only else 'full',
                  'maximum_round': 10, 'source': source_result, 'source_hashes': sources,
                  'roots': roots, 'root_count': len(roots),
                  'empty_board_claim': False, 'seconds': round(monotonic()-started, 3)}
        for key in ('auxiliary_positions', 'direct_eighth_replies', 'complete_ninth_books',
                    'ninth_responses', 'prefix_histories', 'normal_post_o7_states',
                    'normal_prefix_histories', 'interception_eighth_histories',
                    'actual_interception_calls', 'actual_main_calls'):
            result[key] = sum(r[key] for r in roots.values())
        assert result['root_count'] == 20 and result['auxiliary_positions'] == 253080
        assert result['direct_eighth_replies']+result['complete_ninth_books'] == 253080
        assert result['ninth_responses'] == 109*result['complete_ninth_books']
        assert result['prefix_histories'] == 259900 and result['normal_post_o7_states'] == 126560
        assert result['normal_prefix_histories'] == 253120
        assert result['interception_eighth_histories'] == 752580
        assert result['actual_interception_calls'] == 80+result['ninth_responses']
        for h, row in roots.items():
            for key, expected in manifest['roots'][h].items():
                assert row[key] == expected
        assert check_manifest(directory) == manifest and source_snapshot() == sources
        if report is not None:
            Path(report).write_text(json.dumps(result, indent=2)+'\n')
        print(json.dumps(result, indent=2), flush=True)
        print('VERIFIED twenty exact forced fifth-move continuations; '
              'clean source replay: '+str(not composition_only)+'.', flush=True)
        return result
    finally:
        v.defender = original
        v.local_setup.cache_clear()
        lift_response.setup.cache_clear()
        solver.cache_clear()
        resource.setrlimit(resource.RLIMIT_AS, old_limits)


if __name__ == '__main__':
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--directory', type=Path, default=HERE)
    parser.add_argument('--compiler', default='c++')
    parser.add_argument('--composition-only', action='store_true')
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    verify(args.directory, compiler=args.compiler, composition_only=args.composition_only, report=args.report)
