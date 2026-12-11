"""Cold public proof of only the two listed quiet own100_63 H9 books."""
if not __debug__:
    raise RuntimeError('Assertions required')
import argparse
import hashlib
from itertools import product
import json
from pathlib import Path
import resource
import sys
import time

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE = ROOT/'ordinary-5x5x5'
sys.path.insert(0, str(CASE))
from last4_fibers import fiber_runtime as runtime
proof = runtime.proof
BOARD = frozenset(range(125))
BASE = frozenset((0, 1, 4, 63, 100, 104))
BEFORE = frozenset((3, 20, 33, 62, 91, 93, 123))
TARGETS = {1531: (frozenset((52, 61)), 124),
           6207: (frozenset((114, 124)), 52)}


def encoded(value):
    return (json.dumps(value, sort_keys=True, separators=(',', ':'))+'\n').encode()


def meta(path):
    raw = Path(path).read_bytes()
    return {'bytes': len(raw), 'sha256': hashlib.sha256(raw).hexdigest()}


def read(path):
    raw = Path(path).read_bytes()
    assert len(raw) <= 8 << 20
    def bad(_):
        raise ValueError('Nonfinite JSON')
    return json.loads(raw, object_pairs_hook=proof.v.unique_object, parse_constant=bad)


def cells(raw):
    assert isinstance(raw, list) and raw == sorted(set(raw))
    assert all(type(p) is int and p in BOARD for p in raw)
    return frozenset(raw)


def independent_lines():
    result = set()
    for step in product((-1, 0, 1), repeat=3):
        if next((v for v in step if v), 0) != 1:
            continue
        for start in product(range(5), repeat=3):
            if all(0 <= a+4*b < 5 for a, b in zip(start, step)):
                result.add(frozenset(sum((start[j]+k*step[j])*(25, 5, 1)[j]
                                         for j in range(3)) for k in range(5)))
    assert len(result) == 109 and result == set(map(frozenset, proof.v.LINES))
    return tuple(result)


def pins(catalog):
    paths = [Path(__file__), catalog, CASE/'last4_fibers/fiber_runtime.py',
             CASE/'last4_fibers/fiber_domains.py', CASE/'early81_guard/proof.py']
    paths += [CASE/name for name in proof.SHARED]
    return {str(p.resolve().relative_to(ROOT)): meta(p) for p in sorted(set(paths))}


def assemble(paths):
    entries = {}
    for path in paths:
        value = read(path)
        assert value['frame'] == 'own100_63' and value['candidate_only'] is True
        assert value['complete_source'] is False
        for key, entry in value['results'].items():
            assert key not in entries and int(key) in TARGETS and str(int(key)) == key
            entries[key] = entry
    assert set(map(int, entries)) == set(TARGETS)
    return {'format': 'OWN100-63-QUIET-H9-SOURCES-V1', 'frame': 'own100_63',
            'entries': entries, 'unknown': []}


def verify(path):
    data = read(path)
    assert set(data) == {'format', 'frame', 'entries', 'unknown'}
    assert data['format'] == 'OWN100-63-QUIET-H9-SOURCES-V1'
    assert data['frame'] == 'own100_63' and data['unknown'] == []
    entries = proof.v.indexed_book(data['entries'])
    assert set(entries) == set(TARGETS)
    lines = independent_lines()
    def won(x):
        return any(line <= x for line in lines)
    variables = tuple(sorted(BOARD-BASE-BEFORE))
    assert len(variables) == 112
    positions = {p: i for i, p in enumerate(variables)}
    inputs, before = pins(path), runtime.state()
    checked = 0
    digest = hashlib.sha256()
    counts = {}
    started = time.monotonic()
    with runtime.bounded_runtime():
        for index, (extras, reply) in sorted(TARGETS.items()):
            i, j = sorted(positions[p] for p in extras)
            assert i+j*(j-1)//2 == index
            x = BASE | extras
            assert len(x) == 8 and not x & BEFORE and not won(x)
            assert not {next(iter(line-x)) for line in lines if not line & BEFORE and len(line & x) == 4}
            assert reply in BOARD-x-BEFORE
            source = entries[index]
            assert set(source) == {'reply', 'node'} and source['reply'] == reply
            node, o = source['node'], BEFORE | {reply}
            assert set(node) == {'x', 'o', 'book', 'unknown'}
            assert cells(node['x']) == x and cells(node['o']) == o
            assert node['unknown'] == []
            book = proof.v.indexed_book(node['book'])
            assert set(book) == BOARD-x-o and len(book) == 109
            for xp in sorted(book):
                entry = book[xp]
                assert isinstance(entry, list) and len(entry) == 2
                q, cert = entry
                assert type(q) is int and q in BOARD-x-o-{xp}
                xx, oo = x | {xp}, o | {q}
                assert not won(xx)
                holes = {next(iter(line-xx)) for line in lines if not line & o and len(line & xx) == 4}
                assert len(holes) <= 1 and (not holes or holes == {q})
                assert isinstance(cert, list) and len(cert) == 2
                proof.v.check_cert(set(xx), set(oo), cert)
                digest.update(encoded([index, xp, q, cert]))
                checked += 1
            counts[str(index)] = len(book)
        runtime.collect_and_check()
    assert checked == 218 and runtime.state() == before and pins(path) == inputs
    report = {'format': 'OWN100-63-QUIET-H9-VERIFIED-V1',
              'complete_listed_sources': True, 'complete_pair_source': False,
              'complete_early104_source': False, 'frame': 'own100_63',
              'parent_indices': sorted(TARGETS), 'children_per_parent': counts,
              'fresh_actual_pure_leaf_checks': checked, 'maximum_round': 9,
              'remaining_after_O8': 1, 'virtual_owin_shortcuts': False,
              'native_discovery_imported': False, 'bindings_sha256': digest.hexdigest(),
              'proof_inputs': inputs}
    return report, {'seconds': time.monotonic()-started,
                    'peak_rss_kib': resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}


def main(a):
    if a.reports:
        assert not a.catalog.exists()
        data = assemble(a.reports)
        a.catalog.parent.mkdir(parents=True, exist_ok=True)
        a.catalog.write_bytes(encoded(data))
    report, performance = verify(a.catalog)
    if a.report:
        raw = encoded(report)
        if a.report.exists():
            assert a.report.read_bytes() == raw
        else:
            a.report.write_bytes(raw)
    print(json.dumps({'report': report, 'performance': performance}, sort_keys=True), flush=True)


if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--reports', type=Path, nargs='+')
    p.add_argument('--catalog', type=Path, required=True)
    p.add_argument('--report', type=Path)
    main(p.parse_args())
