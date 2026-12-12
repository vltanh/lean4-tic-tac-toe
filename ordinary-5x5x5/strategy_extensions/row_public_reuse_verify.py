"""Fresh source games, source matchings and exact ordinary row-cut bindings.

The default gate proves the stated continuation. Geometry-only and binding-only
runs are explicitly partial and cannot produce a complete report.
"""
from argparse import ArgumentParser
from array import array
from collections import Counter
from contextlib import contextmanager
from functools import lru_cache
import gc
import hashlib
from itertools import combinations
import json
import os
from pathlib import Path
import resource
import subprocess
import sys
import tempfile
from time import monotonic

if not __debug__:
    raise RuntimeError('Run the independently checked verifier with assertions enabled.')

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
from three_round import verify as v
from bulk_verify import verify as bulk
from first_diagonal import verify as fd
from first_diagonal.domains import table_domains
from strategy_extensions import row_public_reuse as s
from strategy_extensions import row_public_reuse_domains as d


def sha(path):
    h = hashlib.sha256()
    with Path(path).open('rb') as source:
        while block := source.read(1 << 20):
            h.update(block)
    return h.hexdigest()


def source_hashes():
    paths = []
    for directory in ('first_diagonal', 'forced_fifth121', 'forced_fifth_neighbors'):
        paths.extend(p for p in (CASE/directory).iterdir() if p.is_file())
    paths.extend(CASE/p for p in (
        'three_round/verify.py', 'four_round/verify.py',
        'bulk_verify/verify.py', 'bulk_verify/check.cpp',
        'matching_reduction/hall_components.hpp'))
    paths.extend(HERE/p for p in (
        'row_public_reuse.py', 'row_public_reuse_domains.py',
        'row_public_reuse_check.cpp', 'row_public_reuse_verify.py'))
    return {str(p.relative_to(CASE)): {'bytes': p.stat().st_size, 'sha256': sha(p)}
            for p in sorted(paths)}


@contextmanager
def bounded_games():
    """Memoize exact answers only; restore both shared entry points afterward."""
    original_defender, original_local = v.defender, v.local_setup
    original_bulk_local = bulk.local_setup
    raw = getattr(original_defender, 'recursive_solver', original_defender)
    completed, calls = {}, 0
    def exact(edges):
        nonlocal calls
        if edges not in completed:
            answer = raw(edges)
            if len(completed) >= 8192:
                completed.clear()
            completed[edges] = answer
            calls += 1
            if calls % 128 == 0:
                raw.cache_clear()
        return completed[edges]
    exact.recursive_solver = raw
    local = lru_cache(maxsize=1024)(original_local.__wrapped__)
    v.defender, v.local_setup, bulk.local_setup = exact, local, local
    try:
        yield
    finally:
        local.cache_clear()
        raw.cache_clear()
        v.defender, v.local_setup = original_defender, original_local
        bulk.local_setup = original_bulk_local
        original_local.cache_clear()
        gc.collect()


def write_array(path, values):
    values = array('I', values)
    assert values.itemsize == 4
    if sys.byteorder != 'little':
        values.byteswap()
    Path(path).write_bytes(values.tobytes())


def compile_checker(source, destination, compiler, extra=()):
    subprocess.run([compiler, '-O3', '-std=c++20', *extra, str(source),
                    '-o', str(destination)], check=True)


def source_table(data, name, work, values, expected, full, native):
    base, before, degree = expected
    assert data['base_x'] == sorted(base) and data['base_o'] == sorted(before)
    assert data['degree'] == degree
    assert data['variables'] == sorted(v.BOARD-base-before)
    path = work/(name+'.json')
    path.write_text(json.dumps(data, separators=(',', ':'))+'\n')
    if full:
        checked, total = bulk.load_table(path)
        assert checked == data
    else:
        total = data['total']
    assert len(values) == total
    bulk.write_normalized(data, work/(name+'.txt'))
    write_array(work/(name+'.coverage'), values)
    if full:
        assert native is not None
        subprocess.run([str(native), str(work/(name+'.txt')),
                        str(work/(name+'.coverage')), '--fresh-matchings'], check=True)
    return total


def export_sources(work, *, full, compiler):
    """Export only original source records; no trusted outcome cache is read."""
    fd.check_manifest()
    s.prepare_tables(work)
    domains = table_domains()
    selected = {name: domains[name] for name in d.TABLE_NAMES}
    fd.check_domains(work, selected)
    native = work/'bulk-check'
    if full:
        compile_checker(CASE/'bulk_verify/check.cpp', native, compiler)
    names, late = [], []
    row_count = positions = 0
    for name in d.TABLE_NAMES:
        path = work/(name+'.json')
        if full:
            data, total = bulk.load_table(path)
        else:
            data, total = s.read_json(path), domains[name][3]
        bulk.write_normalized(data, work/(name+'.txt'))
        assert (work/(name+'.coverage')).stat().st_size == total*4
        if full:
            subprocess.run([str(native), str(work/(name+'.txt')),
                            str(work/(name+'.coverage')), '--fresh-matchings'], check=True)
        names.append(name)
        row_count += len(data['supports'])
        positions += total
        del data
        v.local_setup.cache_clear()
        gc.collect()
    # These two established gates include all their local games, all actual
    # source matchings, every deferred book, and their constructive adapters.
    dependency_reports = {}
    if full:
        for source in ('forced_fifth121', 'forced_fifth_neighbors'):
            report = work/(source+'-verified.json')
            subprocess.run([sys.executable, '-B', str(CASE/source/'verify.py'),
                            '--compiler', compiler, '--report', str(report)], check=True)
            result = s.read_json(report)
            assert result['complete'] and result['maximum_round'] == 9
            dependency_reports[source] = result
    for axis in d.AXES:
        if axis == 121:
            from forced_fifth121 import strategy as module
            family = module.Family()
            frames = module.FRAMES
        else:
            from forced_fifth_neighbors import strategy as module
            family = module.Family(axis)
            frames = family.root.frames
        for label in ('main', 'b', 'bc'):
            row = family.data['frames'][label]
            data = row['table']
            base, before, degree = frames[label]
            name = f'row-{axis}-{label}'
            values = family.coverage[label]
            # The full dependency gate above verifies these exact originals;
            # this export is byte-derived, not a second claimed source theorem.
            total = source_table(data, name, work, values,
                                 (base, before, degree), False, None)
            missing = {str(i) for i, token in enumerate(values) if token == 0}
            assert set(row['late']) == missing
            assert all(0 <= token <= len(data['supports']) for token in values)
            names.append(name)
            row_count += len(data['supports'])
            positions += total
            for key, book in row['late'].items():
                index = int(key)
                assert str(index) == key
                xx = frozenset(base) | module.decode(index, data['variables'], degree)
                reply = book['reply8']
                assert type(reply) is int and reply in v.BOARD-xx-before
                oo = frozenset(before) | {reply}
                child = f'{name}-late-{index}'
                count = source_table(book['table'], child, work, book['coverage'],
                                     (xx, oo, 1), False, None)
                assert count == 109
                assert all(type(t) is int and 1 <= t <= len(book['table']['supports'])
                           for t in book['coverage'])
                names.append(child)
                late.append((name, index, reply, child))
                row_count += len(book['table']['supports'])
                positions += count
        del family
        gc.collect()
    if full:
        fd.verify_guards()
    guards = s.read_json(CASE/'first_diagonal/guards.json.gz')
    assert len(guards) == 48
    with (work/'guards.txt').open('w') as output:
        output.write('48\n')
        for row in guards:
            values = [*row['line'], row['forced_o7'], *row['x'], *row['o'], row['reply']]
            output.write(' '.join(map(str, values))+'\n')
    with (work/'sources.txt').open('w') as output:
        output.write(f'ROW-PUBLIC-SOURCES-V1\n{len(names)}\n')
        output.write('\n'.join(names)+'\n')
        output.write(str(len(late))+'\n')
        for item in late:
            output.write(' '.join(map(str, item))+'\n')
    return {'original_allocations': row_count, 'source_table_positions': positions,
            'exported_tables': len(names), 'row_late_books': len(late),
            'fresh_sources_checked': full, 'dependencies': dependency_reports}


def interface(work):
    """Check the actual Python entry and all exceptional move-order paths."""
    family = s.Family(work)
    checks, starts, sample = 0, 0, {}
    try:
        for axis in d.AXES:
            for x in d.target_roots(axis):
                o = d.O5 | {axis}
                q, node = s.start_cut(x, o, family)
                assert node['x'] == sorted(x) and node['o'] == sorted(o | {q})
                assert node['mode'] == 'delegated'
                child = node['child']
                key = (node['source'], node['axis'], node['motion'], child['mode'],
                       str(child.get('detail')))
                sample.setdefault(key, (x, o, node))
                starts += 1
        assert starts == 44630
        for x, o, node in sample.values():
            legal = sorted(v.BOARD-x-set(node['o']))
            for xp in {legal[0], legal[-1]}:
                q, child = s.advance(node, xp, family)
                assert child['x'] == sorted(x | {xp})
                assert child['o'] == sorted(set(node['o']) | {q})
                if child['mode'] == 'delegated':
                    legal2 = sorted(v.BOARD-set(child['x'])-set(child['o']))
                    for yp in {legal2[0], legal2[-1]}:
                        _, terminal = s.advance(child, yp, family)
                        assert terminal['mode'] in ('handoff', 'OWIN') and len(terminal['o']) <= 9
                        checks += 1
                else:
                    assert child['mode'] in ('handoff', 'OWIN')
                    checks += 1
        # All 48 canonical outside-four parents: bind every actual X8 move,
        # including the literal X8=31 leaf and every commuted normal reply.
        guard_roots = 0
        for row in family.diagonal.guards.values():
            x = frozenset(row['x'])-{31}
            o = d.O5 | {122}
            q, node = family.diagonal.start_cut(x, o)
            assert q == row['forced_o7'] and node['mode'] == 'guard'
            for xp in v.BOARD-x-set(node['o']):
                _, child = family.diagonal.advance(node, xp)
                assert child['mode'] in ('handoff', 'OWIN') and len(child['o']) == 8
                checks += 1
            guard_roots += 1
        assert guard_roots == 48
        # The uncommon row-source zero tokens are all actual complete O9
        # books. Exercise them through the new entry, not just their metadata.
        late_roots = 0
        for axis in d.AXES:
            module, source = family.row(axis)
            for label in ('main', 'b', 'bc'):
                row = source.data['frames'][label]
                for key in row['late']:
                    table = row['table']
                    x8 = frozenset(table['base_x']) | module.decode(
                        int(key), table['variables'], table['degree'])
                    deleted = min(x8-frozenset(table['base_x']))
                    x7 = x8-{deleted}
                    q7, node = s.start_cut(x7, d.O5 | {axis}, family)
                    assert set(node['o']) == set(table['base_o'])
                    q8, child = s.advance(node, deleted, family)
                    assert child['mode'] == 'delegated' and child['child']['mode'] == 'ninth'
                    for xp in v.BOARD-x8-set(child['o']):
                        _, terminal = s.advance(child, xp, family)
                        assert terminal['mode'] in ('handoff', 'OWIN') and len(terminal['o']) == 9
                        checks += 1
                    late_roots += 1
        # Exhaust all elementary support bits. This checks each orientation
        # and layer of every certificate transport, rather than a few masks.
        transport_checks = 0
        for kind in range(4):
            for axis in range(3):
                for p in v.BOARD:
                    pos = v.ORIENTED[axis][p]
                    masks = [0]*5
                    masks[pos % 5] = 1 << (pos // 5)
                    new_axis, changed = s.transport(kind, [axis, masks])
                    actual = {q for q in v.BOARD if changed[v.ORIENTED[new_axis][q] % 5]
                              >> (v.ORIENTED[new_axis][q] // 5) & 1}
                    assert actual == {d.motion(kind, p)}
                    transport_checks += 1
        assert transport_checks == 1500
        return {'actual_entry_calls': starts, 'actual_terminal_calls': checks,
                'actual_guard_parents': guard_roots, 'actual_late_books': late_roots,
                'support_transport_checks': transport_checks, 'adapter_checked': True}
    finally:
        family.close()


def verify(*, geometry_only=False, binding_only=False, compiler='c++', report=None):
    assert not (geometry_only and binding_only)
    started = monotonic()
    full = not geometry_only and not binding_only
    original_limits = resource.getrlimit(resource.RLIMIT_AS)
    limit = 512 << 20
    if original_limits[0] != resource.RLIM_INFINITY:
        limit = min(limit, original_limits[0])
    resource.setrlimit(resource.RLIMIT_AS, (limit, original_limits[1]))
    before = source_hashes()
    try:
        geometry = d.geometry()
        print('Independent Python target geometry:', geometry, flush=True)
        with tempfile.TemporaryDirectory(prefix='row-public-reuse-') as temporary:
            work = Path(temporary)
            executable = work/'routing'
            compile_checker(HERE/'row_public_reuse_check.cpp', executable, compiler)
            with bounded_games():
                sources = {} if geometry_only else export_sources(work, full=full, compiler=compiler)
                native_report = work/'routing.json'
                command = [str(executable), str(work), str(native_report)]
                if geometry_only:
                    command.append('--geometry-only')
                subprocess.run(command, check=True)
                native = s.read_json(native_report)
                assert native['target_roots'] == geometry['target_roots']
                assert native['total_target_roots'] == 44630 and native['maximum_round'] == 9
                adapter = {'adapter_checked': False} if geometry_only else interface(work)
        after = source_hashes()
        assert before == after, 'A proof/source file changed during the gate'
        result = {'format': 'row-public-reuse-v1', 'complete': full,
                  'geometry_only': geometry_only, 'binding_only': binding_only,
                  'maximum_round': 9, 'target_roots': geometry['target_roots'],
                  'total_target_roots': 44630, 'sources': sources, 'native': native,
                  'interface': adapter, 'source_files': after,
                  'seconds': round(monotonic()-started, 3),
                  'peak_rss_kib': resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
        if report is not None:
            Path(report).write_text(json.dumps(result, indent=2)+'\n')
        label = ('VERIFIED COMPLETE' if full else
                 'PARTIAL GEOMETRY ONLY' if geometry_only else 'PARTIAL SOURCE BINDING ONLY')
        print(label, 'row-public reuse: 44,630 stated seventh-X cuts, maximum O9.', flush=True)
        print(json.dumps({k: result[k] for k in ('complete', 'seconds', 'peak_rss_kib')}, indent=2), flush=True)
        return result
    finally:
        resource.setrlimit(resource.RLIMIT_AS, original_limits)


if __name__ == '__main__':
    parser = ArgumentParser(description=__doc__)
    modes = parser.add_mutually_exclusive_group()
    modes.add_argument('--geometry-only', action='store_true')
    modes.add_argument('--binding-only', action='store_true')
    parser.add_argument('--compiler', default='c++')
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    verify(geometry_only=args.geometry_only, binding_only=args.binding_only,
           compiler=args.compiler, report=args.report)
