"""Cold exact replay of the owned91_123 guard, allowing five H9 reserves.

The returned receipt covers this single H7 position. It is not a completed
early104 guard or opening receipt. Virtual O wins remain pure continuations.
"""
if not __debug__:
    raise RuntimeError('Assertions required')
import argparse
import hashlib
import json
from pathlib import Path
import resource
import time
import verify_complete as flat

BOARD, BASE, BEFORE = flat.BOARD, flat.BASE, flat.BEFORE


def input_pins(book_path):
    pins = flat.inputs(book_path)
    pins[str(Path(__file__).resolve().relative_to(flat.ROOT))] = flat.meta(__file__)
    return dict(sorted(pins.items()))


def cells(value):
    assert isinstance(value, list) and value == sorted(set(value))
    assert all(type(p) is int and p in BOARD for p in value)
    return frozenset(value)


def assemble(baseline, reports):
    table = flat.read(baseline/'table.json')
    tokens = flat.read(baseline/'coverage.json')
    assert table['frame'] == 'owned91_123'
    assert table['base_x'] == sorted(BASE) and table['before_o7'] == sorted(BEFORE)
    rows, late = table['supports'], {}
    for path in reports:
        record = flat.read(path)
        assert record['frame'] == 'owned91_123'
        assert record['candidate_only'] is True and record['complete_source'] is False
        for key, entry in record['results'].items():
            index = int(key)
            assert str(index) == key and 0 <= index < 111
            if index in late:
                assert late[index] == entry
            late[index] = entry
    variables = sorted(BOARD-BASE-BEFORE)
    assert len(tokens) == len(variables) == 111
    missing = {i for i, token in enumerate(tokens) if token == 0}
    assert missing == set(late), (missing, set(late))
    entries = {}
    for i, (xp, token) in enumerate(zip(variables, tokens)):
        assert type(token) is int and 0 <= token <= len(rows)
        if token:
            raw_o, axis, masks = rows[token-1]
            oo = cells(raw_o)
            assert len(oo) == 8 and BEFORE < oo
            q, = oo-BEFORE
            cert = [axis, list(masks)]
        else:
            q, cert = late[i]['reply'], late[i]['node']
            assert cells(cert['x']) == BASE | {xp}
            assert cells(cert['o']) == BEFORE | {q}
            assert cert['unknown'] == [] and len(cert['book']) == 109
        assert type(q) is int and q in BOARD-BASE-BEFORE-{xp}
        entries[str(xp)] = [q, cert]
    return {'x': sorted(BASE), 'o': sorted(BEFORE), 'book': entries, 'unknown': []}


def verify(book_path):
    source = flat.read(book_path)
    targets = flat.lines()
    def won(x):
        return any(line <= x for line in targets)
    assert not BASE & BEFORE and not won(BASE) and not won(BEFORE)
    before, pins = flat.runtime.state(), input_pins(book_path)
    digest = hashlib.sha256()
    counts = {'nodes': 0, 'root_children': 0, 'H8_flat_leaves': 0,
              'H9_flat_leaves': 0, 'H9_books': 0, 'maximum_round': 0}
    started = time.monotonic()

    def walk(node, expected_x, expected_o, remaining):
        assert isinstance(node, dict) and set(node) == {'x', 'o', 'book', 'unknown'}
        x, o = cells(node['x']), cells(node['o'])
        assert (x, o) == (expected_x, expected_o)
        assert len(x) == len(o) and not x & o and not won(x)
        assert node['unknown'] == []
        entries = flat.proof.v.indexed_book(node['book'])
        assert set(entries) == BOARD-x-o
        assert remaining in (1, 2)
        if remaining == 2:
            assert x == BASE and o == BEFORE and len(entries) == 111
        else:
            assert len(x) == 8 and len(entries) == 109
            counts['H9_books'] += 1
        counts['nodes'] += 1
        for xp in sorted(entries):
            entry = entries[xp]
            assert isinstance(entry, list) and len(entry) == 2
            q, child = entry
            assert type(q) is int and q in BOARD-x-o-{xp}
            xx, oo = x | {xp}, o | {q}
            assert not won(xx)
            holes = {next(iter(line-xx)) for line in targets if not line & o and len(line & xx) == 4}
            assert len(holes) <= 1 and (not holes or holes == {q})
            digest.update(flat.encoded([sorted(xx), sorted(oo), child]))
            counts['maximum_round'] = max(counts['maximum_round'], len(oo))
            if remaining == 2:
                counts['root_children'] += 1
            if isinstance(child, dict):
                assert remaining == 2
                walk(child, xx, oo, remaining-1)
            else:
                assert isinstance(child, list) and len(child) == 2
                flat.proof.v.check_cert(set(xx), set(oo), child)
                counts[f'H{len(oo)}_flat_leaves'] += 1

    with flat.runtime.bounded_runtime():
        walk(source, BASE, BEFORE, 2)
        flat.runtime.collect_and_check()
    assert counts['root_children'] == 111
    assert counts['H8_flat_leaves'] + counts['H9_books'] == 111
    assert counts['H9_flat_leaves'] == 109*counts['H9_books']
    assert 0 <= counts['H9_books'] <= 5
    assert input_pins(book_path) == pins and flat.runtime.state() == before
    report = {'format': 'OWNED91-123-MIXED-H8-H9-VERIFIED-V1',
              'complete': True, 'scope': 'one exact H7 root only',
              'x': sorted(BASE), 'o': sorted(BEFORE), **counts,
              'remaining': 2 if counts['H9_books'] else 1,
              'fresh_actual_pure_leaf_checks': counts['H8_flat_leaves']+counts['H9_flat_leaves'],
              'native_discovery_imported': False, 'virtual_owin_shortcuts': False,
              'bindings_sha256': digest.hexdigest(), 'proof_inputs': pins}
    return report, {'seconds': time.monotonic()-started,
                    'peak_rss_kib': resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}


def main(a):
    if a.baseline is not None:
        assert a.reserve_reports and not a.book.exists()
        book = assemble(a.baseline, a.reserve_reports)
        a.book.parent.mkdir(parents=True, exist_ok=True)
        a.book.write_bytes(flat.encoded(book))
    report, performance = verify(a.book)
    if a.report is not None:
        raw = flat.encoded(report)
        if a.report.exists():
            assert a.report.read_bytes() == raw
        else:
            a.report.write_bytes(raw)
    print(json.dumps({'report': report, 'performance': performance}, sort_keys=True), flush=True)


if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--baseline', type=Path)
    p.add_argument('--reserve-reports', type=Path, nargs='+')
    p.add_argument('--book', type=Path, required=True)
    p.add_argument('--report', type=Path)
    main(p.parse_args())
