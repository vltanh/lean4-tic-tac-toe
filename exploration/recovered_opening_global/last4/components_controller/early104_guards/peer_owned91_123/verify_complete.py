"""Cold public replay of the exact owned91_123 111-child flat H8 book.

No discovery module, native finder, saved matching, or saved truth cache is
imported. Candidate tokens select certificates; every actual leaf is replayed.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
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
BASE = frozenset((0, 1, 4, 91, 100, 104, 123))
BEFORE = frozenset((3, 20, 31, 33, 62, 63, 93))


def encoded(value):
    return (json.dumps(value, sort_keys=True, separators=(',', ':'))+'\n').encode()


def meta(path):
    raw = Path(path).read_bytes()
    return {'bytes': len(raw), 'sha256': hashlib.sha256(raw).hexdigest()}


def read(path):
    raw = Path(path).read_bytes()
    assert len(raw) <= 8 << 20
    def unique(pairs):
        out = {}
        for key, value in pairs:
            assert key not in out
            out[key] = value
        return out
    def invalid(_):
        raise ValueError('Nonfinite JSON')
    return json.loads(raw, object_pairs_hook=unique, parse_constant=invalid)


def lines():
    found = set()
    for step in product((-1, 0, 1), repeat=3):
        if next((v for v in step if v), 0) != 1:
            continue
        for start in product(range(5), repeat=3):
            if all(0 <= a+4*b < 5 for a, b in zip(start, step)):
                found.add(frozenset(sum((start[j]+k*step[j])*(25, 5, 1)[j]
                                        for j in range(3)) for k in range(5)))
    assert len(found) == 109
    assert found == set(map(frozenset, proof.v.LINES))
    return tuple(found)


def inputs(book_path):
    paths = [Path(__file__), book_path, CASE/'last4_fibers/fiber_runtime.py',
             CASE/'last4_fibers/fiber_domains.py', CASE/'early81_guard/proof.py']
    paths += [CASE/name for name in proof.SHARED]
    return {str(p.resolve().relative_to(ROOT)): meta(p) for p in sorted(set(paths))}


def make_book(table_path, coverage_path):
    table, tokens = read(table_path), read(coverage_path)
    assert table['frame'] == 'owned91_123'
    assert table['base_x'] == sorted(BASE) and table['before_o7'] == sorted(BEFORE)
    rows = table['supports']
    variables = sorted(BOARD-BASE-BEFORE)
    assert len(variables) == len(tokens) == 111
    assert all(type(t) is int and 1 <= t <= len(rows) for t in tokens)
    entries = {}
    for xp, token in zip(variables, tokens):
        oo, axis, masks = rows[token-1]
        assert isinstance(oo, list) and oo == sorted(set(oo))
        actual_o = frozenset(oo)
        assert len(actual_o) == 8 and BEFORE <= actual_o
        q, = actual_o-BEFORE
        assert q in BOARD-BASE-BEFORE-{xp}
        assert type(axis) is int and axis in range(3)
        assert isinstance(masks, list) and len(masks) == 5
        assert all(type(m) is int and 0 <= m < 1 << 25 for m in masks)
        entries[str(xp)] = [q, [axis, list(masks)]]
    return {'x': sorted(BASE), 'o': sorted(BEFORE), 'book': entries, 'unknown': []}


def verify(book_path):
    book = read(book_path)
    assert set(book) == {'x', 'o', 'book', 'unknown'}
    assert book['x'] == sorted(BASE) and book['o'] == sorted(BEFORE) and book['unknown'] == []
    entries = proof.v.indexed_book(book['book'])
    assert set(entries) == BOARD-BASE-BEFORE and len(entries) == 111
    targets = lines()
    def won(cells):
        return any(line <= cells for line in targets)
    assert not BASE & BEFORE and not won(BASE) and not won(BEFORE)
    pins, before = inputs(book_path), runtime.state()
    checked, digest = 0, hashlib.sha256()
    started = time.monotonic()
    with runtime.bounded_runtime():
        for xp in sorted(entries):
            entry = entries[xp]
            assert isinstance(entry, list) and len(entry) == 2
            q, cert = entry
            assert type(q) is int and q in BOARD-BASE-BEFORE-{xp}
            assert isinstance(cert, list) and len(cert) == 2
            xx, oo = BASE | {xp}, BEFORE | {q}
            assert len(xx) == len(oo) == 8 and not xx & oo
            assert not won(xx)
            holes = {next(iter(line-xx)) for line in targets if not line & BEFORE and len(line & xx) == 4}
            assert len(holes) <= 1 and (not holes or holes == {q})
            proof.v.check_cert(set(xx), set(oo), cert)
            digest.update(encoded([sorted(xx), sorted(oo), cert]))
            checked += 1
        runtime.collect_and_check()
    assert runtime.state() == before and inputs(book_path) == pins
    report = {'format': 'OWNED91-123-FLAT-H8-VERIFIED-V1',
              'complete': True, 'scope': 'one exact H7 root only',
              'x': sorted(BASE), 'o': sorted(BEFORE), 'children': checked,
              'fresh_actual_pure_leaf_checks': checked, 'maximum_round': 8,
              'native_discovery_imported': False, 'virtual_owin_shortcuts': False,
              'bindings_sha256': digest.hexdigest(), 'proof_inputs': pins}
    assert checked == 111
    return report, {'seconds': time.monotonic()-started,
                    'peak_rss_kib': resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}


def main(args):
    if args.table is not None:
        assert args.coverage is not None and not args.book.exists()
        book = make_book(args.table, args.coverage)
        args.book.parent.mkdir(parents=True, exist_ok=True)
        args.book.write_bytes(encoded(book))
    report, performance = verify(args.book)
    if args.report is not None:
        raw = encoded(report)
        if args.report.exists():
            assert args.report.read_bytes() == raw
        else:
            args.report.write_bytes(raw)
    print(json.dumps({'report': report, 'performance': performance}, sort_keys=True), flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--table', type=Path)
    parser.add_argument('--coverage', type=Path)
    parser.add_argument('--book', type=Path, required=True)
    parser.add_argument('--report', type=Path)
    main(parser.parse_args())
