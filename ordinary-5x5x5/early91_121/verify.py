"""Freshly replay the exact 6,670-root early-91 continuation."""
from argparse import ArgumentParser
from array import array
from itertools import combinations
import gzip
import hashlib
import json
from math import comb
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
from bulk_verify.verify import load_table, write_normalized
from early91_121 import domains as d
from early91_121 import strategy as s
from three_round import verify as v

EXPECTED_ROUTING = {
    'scope': 'Conditional routing only; all four continuation tables require independent proof',
    'root_positions': 6670, 'forced_roots': 3, 'histories': 753710,
    'main_h7': 752693, 'later_four_h8': 678, 'early_four_h8': 339,
    'force90': 339, 'force92': 339, 'force94': 339,
}


def check_manifest():
    manifest = s.read_json(HERE / 'manifest.json')
    assert set(manifest) == {'format', 'files'}
    assert manifest['format'] == 'five-cube-early91-121-v1'
    expected = {name + '.' + kind + '.gz' for name in d.FRAMES
                for kind in ('json', 'coverage')} | {'main24.late.json.gz'}
    assert set(manifest['files']) == expected
    for name, row in manifest['files'].items():
        assert set(row) == {'bytes', 'sha256'}
        raw = (HERE / name).read_bytes()
        assert type(row['bytes']) is int and row['bytes'] == len(raw)
        assert row['sha256'] == hashlib.sha256(raw).hexdigest()
    return sum(row['bytes'] for row in manifest['files'].values())


def verify_tables(directory, compiler):
    totals = d.verify_parameters()
    executable = directory / 'bulk_check'
    subprocess.run([compiler, '-O3', '-std=c++20', '-DFIVECUBE_BULK_ALLOW_DEFERRED',
                    str(CASE / 'bulk_verify/check.cpp'), '-o', str(executable)], check=True)
    report = {}
    for name, (base, before, degree) in d.FRAMES.items():
        path = HERE / (name + '.json.gz')
        data, total = load_table(path)
        variables = sorted(d.BOARD - base - before)
        assert data['base_x'] == sorted(base) and data['base_o'] == sorted(before)
        assert data['degree'] == degree and data['variables'] == variables
        assert total == totals[name] == data['total']
        with gzip.open(HERE / (name + '.coverage.gz'), 'rb') as source:
            raw = source.read(4 * total + 1)
        assert len(raw) == 4 * total
        coverage = array('I'); coverage.frombytes(raw)
        assert coverage.itemsize == 4
        if sys.byteorder != 'little':
            coverage.byteswap()
        positive = {i for i, token in enumerate(coverage)
                    if 1 <= token <= len(data['supports'])}
        deferred = {i for i, token in enumerate(coverage) if token == 0xfffffffe}
        wins = {i for i, token in enumerate(coverage) if token == 0xffffffff}
        assert len(positive) + len(deferred) + len(wins) == total
        assert data['covered'] == len(positive)
        books, later_replies, line_routes = {}, 0, {}
        if name == 'main24':
            win, line_routes = d.main_exclusions()
            assert wins == {win} and set(line_routes) <= deferred
            books = s.later_books()
            assert all(str(int(key)) == key for key in books)
            assert {int(key) for key in books} == deferred - set(line_routes)
            for key, row in books.items():
                index = int(key)
                assert set(row) == {'index', 'variables', 'x', 'o', 'reply',
                                    'certificate', 'unknown'}
                assert row['index'] == index and row['unknown'] == []
                points = row['variables']
                assert points == sorted(v.cells(points)) and len(points) == degree
                assert set(points) <= set(variables)
                assert d.index_of(points, variables) == index
                x, q = base | set(points), row['reply']
                assert row['x'] == sorted(x) and row['o'] == sorted(before)
                assert type(q) is int and q in d.BOARD - x - before and not d.won(x)
                book = row['certificate']
                v.verify_node(book, (set(x), set(before) | {q}))
                assert len(book['x']) == len(book['o']) == 7
                assert len(book['book']) == 111 and book.get('unknown', []) == []
                assert all(not isinstance(certificate, dict)
                           for _, certificate in book['book'].values())
                later_replies += len(book['book'])
        else:
            assert not deferred and not wins and len(positive) == 6216
        normalized, binary = directory / 'table.txt', directory / 'coverage.bin'
        write_normalized(data, normalized)
        binary.write_bytes(raw)
        subprocess.run([str(executable), str(normalized), str(binary),
                        '--audit-hall'], check=True)
        report[name] = {'positions': total, 'direct_handoffs': len(positive),
                        'genuine_x_wins': len(wins), 'line_routes': len(line_routes),
                        'later_books': len(books), 'later_replies': later_replies,
                        'supports': len(data['supports'])}
        v.cache.clear(); v.verified_nodes.clear(); v.local_setup.cache_clear()
        v.defender.cache_clear()
        print('VERIFIED TABLE', name, report[name], flush=True)
    assert sum(row['positions'] for row in report.values()) == 265553
    return report


def verify_adapter():
    """Bind all roots, transported books and forced-domain adapters."""
    roots = forced = 0
    for pair in combinations(sorted(d.BOARD - d.B - d.O5), 2):
        x = d.B | set(pair)
        q, node = s.start(x)
        assert q in d.BOARD - x - d.O5
        assert node['x'] == sorted(x) and node['o'] == sorted(d.O5 | {q})
        assert node['mode'] in ('await_main', 'await_corner')
        forced += node['mode'] == 'await_corner'
        roots += 1
    assert roots == 6670 and forced == 3
    book_replies = 0
    for row in s.later_books().values():
        canonical = frozenset(row['x'])
        remove = row['variables'][0]
        for flags in range(4):
            x6 = d.image(flags, canonical - {remove})
            o6 = d.image(flags, d.FRAMES['main24'][1])
            node = {'mode': 'await_main', 'x': sorted(x6), 'o': sorted(o6),
                    'motion': flags}
            q, late = s.advance(node, d.motion(flags, remove))
            assert q == d.motion(flags, row['reply']) and late['mode'] == 'late'
            for xp in d.BOARD - set(late['x']) - set(late['o']):
                reply, child = s.advance(late, xp)
                assert child['mode'] in ('handoff', 'OWIN')
                assert child['x'] == sorted(set(late['x']) | {xp})
                assert child['o'] == sorted(set(late['o']) | {reply})
                assert len(child['o']) == 8
                book_replies += 1
        v.cache.clear(); v.local_setup.cache_clear(); v.defender.cache_clear()
    # The native controller checks every forced-domain arrival.  These
    # executions additionally materialize every motion and every hole through
    # the actual Python response adapter.
    force_replies = 0
    for h in sorted(d.H):
        base, before, _ = d.FRAMES[f'force{h}']
        variables = sorted(d.BOARD - base - before)
        for flags in range(4):
            x7 = d.image(flags, base | {variables[0]})
            o7 = d.image(flags, before)
            node = {'mode': 'await_force', 'x': sorted(x7), 'o': sorted(o7),
                    'frame': f'force{h}', 'motion': flags}
            for p in (variables[1], variables[-1]):
                q, child = s.advance(node, d.motion(flags, p))
                assert child['mode'] in ('handoff', 'OWIN') and len(child['o']) == 8
                force_replies += 1
    assert force_replies == 24
    result = {'initial_roots': roots, 'forced_roots': forced,
              'transported_book_replies': book_replies,
              'forced_domain_adapter_replies': force_replies}
    print('VERIFIED constructive adapter', result, flush=True)
    return result


def verify(compiler='c++'):
    assert __debug__, 'Run Python with assertions enabled.'
    assert shutil.which(compiler), 'A C++20 compiler is required.'
    assert set(d.LINES) == {frozenset(e) for e in v.LINES}
    archive_bytes = check_manifest()
    with tempfile.TemporaryDirectory(prefix='five-cube-early91-121-') as temporary:
        directory = Path(temporary)
        tables = verify_tables(directory, compiler)
        executable = directory / 'routing'
        subprocess.run([compiler, '-O3', '-std=c++20', str(HERE / 'routing.cpp'),
                        '-o', str(executable)], check=True)
        routing = json.loads(subprocess.check_output([str(executable)], text=True))
        assert routing == EXPECTED_ROUTING
    adapter = verify_adapter()
    result = {'initial_roots': 6670, 'histories': 753710,
              'ordinary_maximum_round': 8, 'archive_bytes': archive_bytes,
              'tables': tables, 'routing': routing, 'adapter': adapter,
              'empty_board_claim': False, 'lean_formalization': False}
    print('VERIFIED all 6,670 conditional early-91 roots and all 753,710 '
          'X6/X7 histories. O reaches a permanent defense by O8.', flush=True)
    return result


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--compiler', default='c++')
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    result = verify(args.compiler)
    if args.report:
        args.report.write_text(json.dumps(result, indent=2) + '\n')


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run Python with assertions enabled.')
    main()
