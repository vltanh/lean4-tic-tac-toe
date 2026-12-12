"""Freshly verify the complete 118-root early-124 ordinary continuation."""
from argparse import ArgumentParser
from array import array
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
from delayed_counter.strategy import NormalFamily, read_json
from delayed_counter.verify import verify_source
from early124_121 import domains as d
from early124_121.strategy import (advance, late_four_book, main4_books,
                                  normal_seven, start, table_certificate)
from three_round import verify as v

EXPECTED_ROUTING = {
    'carrier_x7_continuations': 13221,
    'first_guard_collision_bindings': 32,
    'first_guard_h7_retimings': 32,
    'first_guard_late_routes': 32,
    'first_guard_normal_retimings': 3520,
    'first_guard_roots': 32,
    'first_guard_x7_continuations': 3616,
    'initial_x4_roots': 118,
    'late_collision_bindings': 48,
    'late_guard_roots': 48,
    'late_normal_retimings': 5280,
    'normal_default93': 240416,
    'normal_o6_histories': 760284,
    'normal_x7_fours': 52,
    'normal_x7_roots': 246905,
    'ordered_x4_x5_x6_histories': 1587690,
    'unordered_x5_roots': 6903,
    'x5_x6_histories': 793845,
    'frame_arrivals': {
        'early4_64': 114, 'early4_64_93_h8': 112, 'early4_91': 114,
        'early4_9193_axis': 112, 'early4_9193_axis92': 1,
        'early4_main': 6555, 'early91_axis63': 112,
        'early91_axis6392': 1, 'early91_axis92': 112,
        'early91_axis9290': 1, 'early91_axis_main': 6328,
        'early91_main': 6587, 'late93': 6441,
    },
}


def check_manifest():
    manifest = read_json(HERE / 'manifest.json')
    assert set(manifest) == {'format', 'files'}
    assert manifest['format'] == 'five-cube-early124-121-v1'
    expected = {f'tables/{name}.{kind}.gz' for name in d.FRAMES
                for kind in ('json', 'coverage')} | {'late_main4.json.gz', 'late_four.json.gz'}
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
    subprocess.run([compiler, '-std=c++20', '-O3', '-DFIVECUBE_BULK_ALLOW_DEFERRED',
                    str(CASE / 'bulk_verify/check.cpp'), '-o', str(executable)], check=True)
    report = {}
    for name, (base, before) in d.FRAMES.items():
        path = HERE / 'tables' / (name + '.json.gz')
        data, total = load_table(path)
        degree = len(before) + 1 - len(base)
        variables = sorted(d.BOARD - base - before)
        assert data['base_x'] == sorted(base) and data['base_o'] == sorted(before)
        assert data['degree'] == degree and data['variables'] == variables
        assert total == totals[name] == data['total']
        with gzip.open(path.with_name(name + '.coverage.gz'), 'rb') as source:
            packed = source.read(total * 4 + 1)
        assert len(packed) == total * 4
        coverage = array('I'); coverage.frombytes(packed)
        assert coverage.itemsize == 4
        if sys.byteorder != 'little':
            coverage.byteswap()
        assert all(0 <= token <= len(data['supports']) for token in coverage)
        missing = {i for i, token in enumerate(coverage) if token == 0}
        assert data['covered'] == total - len(missing)
        later = replies = 0
        if name == 'early4_main':
            assert len(missing) == 40 and set(main4_books()) == missing
            rank = {p: i for i, p in enumerate(variables)}
            for index, row in main4_books().items():
                assert type(index) is int and index in missing
                extra = row['variables']
                assert extra == sorted(v.cells(extra)) and len(extra) == degree
                assert set(extra) <= set(variables)
                assert sum(comb(rank[p], j) for j, p in enumerate(extra, 1)) == index
                x, q = base | set(extra), row['reply']
                assert type(q) is int and q in d.BOARD - x - before
                v.verify_node(row['book'], (set(x), set(before) | {q}))
                assert len(row['book']['x']) == len(row['book']['o']) == 7
                assert len(row['book']['book']) == 111
                assert all(not isinstance(certificate, dict)
                           for _, certificate in row['book']['book'].values())
                later += 1; replies += len(row['book']['book'])
                coverage[index] = 0xfffffffe
            assert later == 40 and replies == 4440
        else:
            assert missing == set()
        normalized, binary = directory / 'table.txt', directory / 'coverage.bin'
        write_normalized(data, normalized)
        if sys.byteorder != 'little':
            coverage.byteswap()
        binary.write_bytes(coverage.tobytes())
        subprocess.run([str(executable), str(normalized), str(binary),
                        '--fresh-matchings'], check=True)
        report[name] = {'positions': total, 'direct': total - later,
                        'later_books': later, 'later_replies': replies,
                        'supports': len(data['supports'])}
        v.cache.clear(); v.verified_nodes.clear(); v.local_setup.cache_clear()
        print('VERIFIED TABLE', name, report[name], flush=True)
    assert sum(row['positions'] for row in report.values()) == 772466
    return report


def verify_retimings(family):
    """Materialize every component reply that changes its ordinary move order."""
    assert len(late_four_book()) == 48
    late = set(d.late_blocks())
    counts = {'late_normal': 0, 'late_collision': 0, 'first_h7': 0,
              'first_normal': 0, 'first_collision': 0, 'first_late_routes': 0,
              'corner_transport': 0}
    for row, h in sorted(late):
        x = frozenset(row); o = d.N6 | {h}
        node = {'mode': 'late_wait', 'x': sorted(x), 'o': sorted(o), 'hole': h}
        for p in d.BOARD - x - o:
            q, child = advance(node, p, family)
            assert child['mode'] in ('handoff', 'OWIN')
            assert child['x'] == sorted(x | {p}) and child['o'] == sorted(o | {q})
            counts['late_collision' if p == 93 else 'late_normal'] += 1
    for row, h in d.first_blocks():
        x = frozenset(row); o = d.O5 | {h}
        node = {'mode': 'first_block', 'x': sorted(x), 'o': sorted(o), 'hole': h}
        for p in d.BOARD - x - o:
            q, child = advance(node, p, family)
            assert child['x'] == sorted(x | {p}) and child['o'] == sorted(o | {q})
            if p == 91:
                assert q == 93 and child['mode'] == 'handoff'
                counts['first_h7'] += 1
                continue
            assert q == 91
            if p == 33:
                assert child['mode'] == 'late_wait' and (tuple(child['x']), h) in late
                counts['first_late_routes'] += 1
                continue
            assert child['mode'] == 'first_counter'
            r, final = advance(child, 33, family)
            assert final['mode'] in ('handoff', 'OWIN')
            assert final['x'] == sorted(x | {p, 33})
            assert final['o'] == sorted(o | {91, r})
            counts['first_collision' if p == 93 else 'first_normal'] += 1
            # The native census proves absence of an early X win for every
            # other reply; all those replies allow this same O-winning line.
            other = min(d.BOARD - set(child['x']) - set(child['o']) - {33})
            r, final = advance(child, other, family)
            assert r == 33 and final['mode'] == 'OWIN'
    x6, o6 = d.D | {64, 93}, d.O4 | {34, 91}
    node = {'mode': 'corner4', 'x': sorted(x6), 'o': sorted(o6)}
    q, node = advance(node, 104, family)
    assert q == 24 and node['corner'] is True
    for p in d.BOARD - set(node['x']) - set(node['o']):
        q, child = advance(node, p, family)
        assert child['mode'] in ('handoff', 'OWIN')
        counts['corner_transport'] += 1
    assert counts == {'late_normal': 5280, 'late_collision': 48,
                      'first_h7': 32, 'first_normal': 3520, 'first_collision': 32,
                      'first_late_routes': 32, 'corner_transport': 111}
    print('VERIFIED every actual/virtual component binding:', counts, flush=True)
    return counts


def exercise_prefix():
    # Each root is instantiated. The independent native census covers every
    # subsequent branch; these executions additionally cover each adapter mode.
    for a in d.BOARD - d.B - d.O3 - {120}:
        q, node = start(d.B | {a})
        assert q == 120 and node['o'] == sorted(d.O4)
    cases = [
        (2, 3, 5, 'normal_counter'),
        (91, 2, 3, 'table'),
        (91, 93, 2, 'carrier_main'),
        (91, 93, 63, 'carrier63'),
        (4, 2, 3, 'table'),
        (4, 91, 2, 'table'),
        (4, 91, 93, 'carrier4'),
        (4, 64, 2, 'table'),
        (4, 64, 93, 'corner4'),
    ]
    for a, b, c, mode in cases:
        _, node = start(d.B | {a})
        _, node = advance(node, b)
        _, node = advance(node, c)
        assert node['mode'] == mode
        if mode.startswith('carrier'):
            choices = [92, 90, 2]
            for p in choices:
                if p in d.BOARD - set(node['x']) - set(node['o']):
                    q, child = advance(node, p)
                    assert child['mode'] == 'table'
                    base, before = d.FRAMES[child['frame']]
                    assert base <= set(child['x']) and before == set(child['o'])
    # A quiet default counter, an already-owned 33, and the early H7/H8 book
    # all use their explicit actual state rather than a virtual terminal test.
    q, node = normal_seven(d.A | {2, 3, 5})
    assert q == 93 and node['mode'] == 'normal_wait'
    for row in main4_books().values():
        node = {'mode': 'table', 'frame': 'early4_main',
                'x': sorted(set(row['book']['x']) - {row['variables'][0]}),
                'o': sorted(d.FRAMES['early4_main'][1])}
        q, child = advance(node, row['variables'][0])
        assert q == row['reply'] and child['mode'] == 'book'
        p = min(d.BOARD - set(child['x']) - set(child['o']))
        _, final = advance(child, p)
        assert final['mode'] in ('handoff', 'OWIN') and len(final['o']) == 8
    return {'initial_roots': 118, 'prefix_modes': len(cases), 'later_book_adapters': 40}


def verify(compiler='c++'):
    assert __debug__, 'Run Python with assertions enabled.'
    assert shutil.which(compiler), 'A C++20 compiler is required.'
    assert set(d.LINES) == {frozenset(e) for e in v.LINES}
    archive_bytes = check_manifest()
    with tempfile.TemporaryDirectory(prefix='five-cube-early124-121-') as temporary:
        directory = Path(temporary)
        tables = verify_tables(directory, compiler)
        # This public gate reconstructs all local games and the complete
        # 6,672,864-position support union from the hash-bound source masks.
        source = verify_source(directory, compiler)
        executable, report_path = directory / 'routing', directory / 'routing.json'
        subprocess.run([compiler, '-std=c++20', '-O3', str(HERE / 'routing.cpp'),
                        '-o', str(executable)], check=True)
        subprocess.run([str(executable), str(report_path)], check=True)
        routing = json.loads(report_path.read_text())
        assert routing == EXPECTED_ROUTING
    bindings = verify_retimings(NormalFamily())
    adapter = exercise_prefix()
    report = {'initial_roots': 118, 'archive_bytes': archive_bytes, 'tables': tables,
              'normal_dependency': source, 'routing': routing, 'bindings': bindings,
              'adapter': adapter, 'ordinary_maximum_round': 8,
              'earlier_opening_claim': False}
    print('VERIFIED all 118 conditional early-124 roots. O wins or reaches a '
          'permanent defense by round 8. No earlier opening is claimed.', flush=True)
    return report


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--compiler', default='c++')
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    report = verify(args.compiler)
    if args.report:
        args.report.write_text(json.dumps(report, indent=2) + '\n')


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run Python with assertions enabled.')
    main()
