"""Fresh replay of the exact sixteen special virtual source roots, no discovery imports."""
if not __debug__:
    raise RuntimeError('Assertions are required.')

from itertools import combinations, product
from pathlib import Path
import hashlib
import json
import resource
import sys
from time import monotonic

from . import data as archive_data
from .proof import proof_inputs, deterministic

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
CASE = ROOT/'ordinary-5x5x5'
sys.path[:0] = [str(CASE), str(CASE/'strategy_extensions')]
from three_round import verify as v
from endpoint0_120.proof import bounded_runtime
from .proof import source_runtime

BOARD = frozenset(range(125))
F = frozenset({0, 1, 81, 91})
O5 = frozenset({4, 20, 33, 43, 62})
R = frozenset({41, 83, 104})


def lines():
    result = set()
    for d in product((-1, 0, 1), repeat=3):
        if next((x for x in d if x), 0) != 1:
            continue
        for a in product(range(5), repeat=3):
            if all(0 <= p+4*q < 5 for p, q in zip(a, d)):
                result.add(frozenset(sum((a[j]+i*d[j])*(25, 5, 1)[j]
                                        for j in range(3)) for i in range(5)))
    assert len(result) == 109 and result == set(map(frozenset, v.LINES))
    return tuple(result)


def holes(x, o, ls):
    return {next(iter(e-x)) for e in ls if not e & o and len(e & x) == 4}


def fork(x, o, ls):
    tails = [e-x for e in ls if not e & o and len(e & x) == 3]
    return any(a & b and a != b for a, b in combinations(tails, 2))


def domain(ls):
    bad_rows = {}
    for pair in combinations(sorted(BOARD-F-O5-R), 2):
        x = F | set(pair)
        if holes(x, O5, ls):
            continue
        assert not any(e <= x for e in ls) and not fork(x, O5, ls)
        bad = []
        for u in R:
            xx, oo = x | {u}, O5 | (R-{u})
            assert not any(e <= xx for e in ls)
            if holes(xx, oo, ls) or fork(xx, oo, ls):
                bad.append(u)
        assert len(bad) <= 1
        if bad:
            bad_rows[x] = bad[0]
    assert len(bad_rows) == 19
    result = {x | {104} for x, bad in bad_rows.items() if bad != 104}
    assert len(result) == 16
    return result


def meta(path):
    raw = path.read_bytes()
    return {'bytes': len(raw), 'sha256': hashlib.sha256(raw).hexdigest()}


def verify():
    started = monotonic()
    ls = lines()
    required = domain(ls)
    path = archive_data.root()/'special104/proof.json'
    raw = path.read_bytes()
    assert len(raw) <= 1 << 20
    def reject(_):
        raise ValueError('Nonfinite JSON value')
    data = json.loads(raw, object_pairs_hook=v.unique_object, parse_constant=reject)
    assert set(data) == {'format', 'roots'} and data['format'] == 'early0-special104-source-v1'
    assert isinstance(data['roots'], list) and len(data['roots']) == 16
    seen = set()
    pure = books = leaves = 0
    old = (v.defender, v.nodes, v.terminals, v.max_round, v.cache, v.verified_nodes,
           resource.getrlimit(resource.RLIMIT_AS))
    with source_runtime():
        for row in data['roots']:
            assert set(row) in ({'x', 'o', 'certificate'}, {'x', 'o', 'continuation'})
            x, o = v.cells(row['x']), v.cells(row['o'])
            assert frozenset(x) in required and frozenset(x) not in seen
            seen.add(frozenset(x))
            assert o == O5 | {41, 83} and len(x) == len(o) == 7 and not x & o
            assert not v.won(x) and not v.won(o) and not holes(x, o, ls) and not fork(x, o, ls)
            if 'certificate' in row:
                assert isinstance(row['certificate'], list)
                v.check_cert(x, o, row['certificate'])
                pure += 1
            else:
                node = row['continuation']
                assert set(node) == {'x', 'o', 'book', 'unknown'} and node['unknown'] == []
                assert node['x'] == sorted(x) and node['o'] == sorted(o)
                entries = v.indexed_book(node['book'])
                assert set(entries) == BOARD-x-o and len(entries) == 111
                for xp, entry in entries.items():
                    assert isinstance(entry, list) and len(entry) == 2
                    q, cert = entry
                    assert type(q) is int and q in BOARD-x-o-{xp}
                    assert isinstance(cert, list)
                v.verify_node(node, (x, o))
                books += 1
                leaves += len(entries)
        assert seen == required and (pure, books, leaves) == (1, 15, 1665)
        assert (v.nodes, v.terminals, v.max_round) == (15, 1665, 8)
    new = (v.defender, v.nodes, v.terminals, v.max_round, v.cache, v.verified_nodes,
           resource.getrlimit(resource.RLIMIT_AS))
    assert old[0] is new[0] and old[1:4] == new[1:4]
    assert old[4] is new[4] and old[5] is new[5] and old[6] == new[6]
    inputs = proof_inputs()
    report = {'format': 'early0-special104-verified-v1', 'complete': True,
              'scope': 'Only the sixteen exact equal-turn X7/O7 roots in the source. '
                       'No entire early0 opening or counter controller is claimed.',
              'winning_lines_freshly_regenerated': 109,
              'unsafe_completion_roots_regenerated': 19,
              'exact_source_roots': 16, 'pure_post_O7_certificates': pure,
              'full_H8_books': books, 'actual_H8_replies': leaves,
              'maximum_source_round': 8, 'fresh_local_games_and_actual_matching': True,
              'verifier_state_and_AS_restored': True,
              'proof_inputs': proof_inputs(),
              'seconds': round(monotonic()-started, 3),
              'peak_rss_kib': resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    assert raw == path.read_bytes()
    print(json.dumps({k: x for k, x in report.items() if k != 'proof_inputs'}, sort_keys=True), flush=True)

    return deterministic(report)
