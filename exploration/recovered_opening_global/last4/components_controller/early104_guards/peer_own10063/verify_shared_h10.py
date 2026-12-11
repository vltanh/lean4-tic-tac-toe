"""Cold proof of one exact shared H9 state's complete pure H10 reply book.

This validates the listed source and its two actual entry bindings only.
It does not establish either whole guard, source family, or opening.
"""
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
X = frozenset((0, 1, 4, 26, 28, 52, 63, 100, 104))
O = frozenset((3, 20, 33, 62, 76, 78, 91, 93, 123))
BASE = frozenset((0, 1, 4, 63, 100, 104))
BEFORE = frozenset((3, 20, 33, 62, 91, 93, 123))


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


def pins(book):
    paths = [Path(__file__), book, CASE/'last4_fibers/fiber_runtime.py',
             CASE/'last4_fibers/fiber_domains.py', CASE/'early81_guard/proof.py']
    paths += [CASE/name for name in proof.SHARED]
    return {str(p.resolve().relative_to(ROOT)): meta(p) for p in sorted(set(paths))}


def verify(path):
    data = read(path)
    assert set(data) == {'x', 'o', 'book', 'unknown'}
    assert cells(data['x']) == X and cells(data['o']) == O and data['unknown'] == []
    assert len(X) == len(O) == 9 and not X & O
    book = proof.v.indexed_book(data['book'])
    assert set(book) == BOARD-X-O and len(book) == 107
    lines = independent_lines()
    def won(x):
        return any(line <= x for line in lines)
    def holes(x, o):
        return {next(iter(line-x)) for line in lines if not line & o and len(line & x) == 4}
    assert not won(X) and max(len(line & X) for line in lines if not line & O) == 2
    variables = tuple(sorted(BOARD-BASE-BEFORE))
    positions = {p: i for i, p in enumerate(variables)}
    assert len(variables) == 112
    entry_bindings = []
    for index, extras, first_reply, xp, second_reply in (
        (1056, frozenset((26, 52)), 78, 28, 76),
        (1058, frozenset((28, 52)), 76, 26, 78),
    ):
        i, j = sorted(positions[p] for p in extras)
        assert i+j*(j-1)//2 == index
        xx = BASE | extras
        assert len(xx) == 8 and holes(xx, BEFORE) == {first_reply}
        oo = BEFORE | {first_reply}
        assert xp in BOARD-xx-oo and holes(xx | {xp}, oo) == {second_reply}
        assert xx | {xp} == X and oo | {second_reply} == O
        entry_bindings.append({'parent_index': index, 'xp9': xp, 'reply9': second_reply})
    inputs, before = pins(path), runtime.state()
    checked = 0
    digest = hashlib.sha256()
    started = time.monotonic()
    with runtime.bounded_runtime():
        for xp in sorted(book):
            entry = book[xp]
            assert isinstance(entry, list) and len(entry) == 2
            q, cert = entry
            assert type(q) is int and q in BOARD-X-O-{xp}
            xx, oo = X | {xp}, O | {q}
            assert len(xx) == len(oo) == 10 and not won(xx) and not holes(xx, O)
            assert isinstance(cert, list) and len(cert) == 2
            proof.v.check_cert(set(xx), set(oo), cert)
            digest.update(encoded([xp, q, cert]))
            checked += 1
        runtime.collect_and_check()
    assert checked == 107 and runtime.state() == before and pins(path) == inputs
    report = {'format': 'OWN100-63-SHARED-H10-VERIFIED-V1',
              'complete_listed_source': True, 'complete_pair_source': False,
              'complete_early104_source': False, 'x': sorted(X), 'o': sorted(O),
              'entry_bindings': entry_bindings, 'fresh_actual_pure_leaf_checks': checked,
              'maximum_round': 10, 'remaining_after_O9': 1,
              'virtual_owin_shortcuts': False, 'native_discovery_imported': False,
              'bindings_sha256': digest.hexdigest(), 'proof_inputs': inputs}
    return report, {'seconds': time.monotonic()-started,
                    'peak_rss_kib': resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}


def main(a):
    report, performance = verify(a.book)
    if a.report:
        raw = encoded(report)
        if a.report.exists():
            assert a.report.read_bytes() == raw
        else:
            a.report.write_bytes(raw)
    if a.performance:
        assert not a.performance.exists()
        a.performance.write_bytes(encoded(performance))
    print(json.dumps({'report': report, 'performance': performance}, sort_keys=True), flush=True)


if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--book', type=Path, required=True)
    p.add_argument('--report', type=Path)
    p.add_argument('--performance', type=Path)
    main(p.parse_args())
