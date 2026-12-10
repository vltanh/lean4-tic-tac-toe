"""Fresh pure/flat-book replay of the safe ghost41 source, without discovery imports."""
if not __debug__:
    raise RuntimeError('Assertions are required.')

from array import array
from collections import Counter
from pathlib import Path
import hashlib
import json
import resource
import sys
from time import monotonic
from .proof import lines, holes, fork, meta, v, bounded_runtime, ROOT, CASE
from .proof import source_runtime

from . import data
from .proof import proof_inputs, deterministic

HERE = Path(__file__).resolve().parent
OUT = data.root()/'early81_ghost41'
BOARD = frozenset(range(125))
BASE = frozenset({0, 1, 41, 81, 91})
O7 = frozenset({4, 20, 33, 43, 62, 83, 104})


def read(path):
    def reject(_):
        raise ValueError('Nonfinite JSON')
    return json.loads(path.read_bytes(), object_pairs_hook=v.unique_object, parse_constant=reject)


def verify():
    started = monotonic()
    ls = lines()
    source_bytes = (OUT/'table.json').read_bytes()
    table = read(OUT/'table.json')
    assert set(table) == {'format', 'base_x', 'fixed_o', 'degree', 'variables',
                          'total', 'required', 'excluded', 'covered', 'supports'}
    assert table['format'] == 'early0-pure-post-O7-v1'
    assert table['base_x'] == sorted(BASE) and table['fixed_o'] == sorted(O7)
    assert table['degree'] == 2 and table['total'] == 6328 and table['required'] == 6312
    variables = tuple(sorted(BOARD-BASE-O7))
    assert table['variables'] == list(variables) and len(variables) == 113
    pairs = tuple((variables[i], variables[j]) for j in range(1, 113) for i in range(j))
    excluded = set()
    reasons = Counter()
    required = set()
    for i, pair in enumerate(pairs):
        x = BASE | set(pair)
        assert len(x) == 7 and not v.won(x)
        if holes(x, O7, ls):
            excluded.add(i);reasons['current_four'] += 1
        elif fork(x, O7, ls):
            excluded.add(i);reasons['quiet_fork'] += 1
        else:
            required.add(i)
    assert reasons == {'current_four': 12, 'quiet_fork': 4} and len(required) == 6312
    assert table['excluded'] == sorted(excluded)
    binary = (OUT/'table.coverage').read_bytes()
    assert len(binary) == 4*6328
    coverage = array('I');coverage.frombytes(binary)
    assert coverage.itemsize == 4
    if sys.byteorder != 'little':
        coverage.byteswap()
    assert all(coverage[i] == 0 for i in excluded)
    assert all(t == 0 or 1 <= t <= len(table['supports']) for t in coverage)
    late_path = OUT/'late.json'
    late = v.indexed_book(read(late_path)) if late_path.exists() else {}
    assert {i for i in required if not coverage[i]} == set(late)
    assert table['covered'] == sum(bool(t) for t in coverage)
    inputs = proof_inputs()
    assert not late_path.exists()
    input_hashes = proof_inputs()
    before = (v.defender, v.nodes, v.terminals, v.max_round, v.cache, v.verified_nodes,
              resource.getrlimit(resource.RLIMIT_AS))
    direct = later = leaves = 0
    with source_runtime():
        for i in sorted(required):
            x = BASE | set(pairs[i])
            token = coverage[i]
            if token:
                cert = table['supports'][token-1]
                assert isinstance(cert, list) and len(cert) == 2
                v.check_cert(x, O7, cert)
                direct += 1
            else:
                node = late[i]
                assert set(node) == {'x', 'o', 'book', 'unknown'} and node['unknown'] == []
                assert node['x'] == sorted(x) and node['o'] == sorted(O7)
                entries = v.indexed_book(node['book'])
                assert set(entries) == BOARD-x-O7 and len(entries) == 111
                for xp, entry in entries.items():
                    assert isinstance(entry, list) and len(entry) == 2
                    q, cert = entry
                    assert type(q) is int and q in BOARD-x-O7-{xp}
                    assert isinstance(cert, list)
                v.verify_node(node, (set(x), set(O7)))
                later += 1;leaves += 111
            if i % 256 == 0:
                v.defender.cache_clear()
        assert direct+later == 6312 and v.nodes == later and v.terminals == leaves
        maximum = max(7, v.max_round)
        assert maximum <= 8
    after = (v.defender, v.nodes, v.terminals, v.max_round, v.cache, v.verified_nodes,
             resource.getrlimit(resource.RLIMIT_AS))
    assert before[0] is after[0] and before[1:4] == after[1:4]
    assert before[4] is after[4] and before[5] is after[5] and before[6] == after[6]
    report = {'format': 'early0-ghost41-verified-v1', 'complete': True,
              'scope': 'Equal-turn X7/O7 roots containing the fixed ghost41 base, '
                       'excluding exactly twelve current fours and four quiet forks. '
                       'No earlier opening or entire counter controller is claimed.',
              'raw_positions': 6328, 'exact_exclusions': dict(reasons),
              'source_positions': 6312, 'fresh_pure_certificates': direct,
              'full_H8_books': later, 'actual_H8_replies': leaves,
              'original_allocations': len(table['supports']),
              'maximum_source_round': maximum,
              'fresh_local_games_and_actual_matching': True,
              'verifier_state_and_AS_restored': True,
              'proof_inputs': input_hashes,
              'seconds': round(monotonic()-started, 3),
              'peak_rss_kib': resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    assert binary == (OUT/'table.coverage').read_bytes()
    assert source_bytes == (OUT/'table.json').read_bytes()
    assert proof_inputs() == input_hashes
    print(json.dumps({k: x for k, x in report.items() if k != 'proof_inputs'}, sort_keys=True), flush=True)

    return deterministic(report)
