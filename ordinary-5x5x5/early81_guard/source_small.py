"""Fresh actual replay of 113 shared and 28 exceptional interception guards."""
if not __debug__:
    raise RuntimeError('Assertions are required.')

from collections import Counter
from itertools import combinations
from pathlib import Path
from time import monotonic
import hashlib
import json
import resource
from .proof import BOARD, F, O5, lines, holes, fork, v, CASE, ROOT
from .proof import source_runtime

from . import data
from .proof import proof_inputs, deterministic

HERE = Path(__file__).resolve().parent
OUT = data.root()/'small_interceptions'
O6 = O5 | {104}
SHARED = F | {41, 83}


def required(ls):
    result = {frozenset(SHARED | {p}): 'shared' for p in BOARD-SHARED-O6}
    assert len(result) == 113
    for u in (41, 83):
        mate, = {41, 83}-{u}
        base = F | {u}
        for pair in combinations(sorted(BOARD-base-O6-{mate}), 2):
            x = base | set(pair)
            assert not any(e <= x for e in ls)
            if holes(x, O6 | {mate}, ls) or fork(x, O6 | {mate}, ls):
                assert len(holes(x, O6, ls)) <= 1 and x not in result
                result[frozenset(x)] = 'literal'+str(u)
    assert Counter(result.values()) == {'shared': 113, 'literal41': 16, 'literal83': 12}
    return result


def meta(p):
    b = p.read_bytes();return {'bytes': len(b), 'sha256': hashlib.sha256(b).hexdigest()}


def verify():
    start = monotonic();ls = lines();domain = required(ls)
    def reject(_):raise ValueError('Nonfinite JSON is not a proof input.')
    path = OUT/'proof.json';raw = path.read_bytes();assert len(raw) < 2 << 20
    data = json.loads(raw, object_pairs_hook=v.unique_object, parse_constant=reject)
    assert set(data) == {'format', 'roots'} and data['format'] == 'early0-small-interception-source-v1'
    assert isinstance(data['roots'], list) and len(data['roots']) == 141
    old = (v.defender, v.nodes, v.terminals, v.max_round, v.cache, v.verified_nodes,
           resource.getrlimit(resource.RLIMIT_AS))
    seen = set();direct = books = leaves = 0
    with source_runtime():
        for row in data['roots']:
            assert set(row) in ({'x7', 'o6', 'kind', 'reply7', 'certificate'},
                                {'x7', 'o6', 'kind', 'reply7', 'continuation'})
            x, before = frozenset(v.cells(row['x7'])), frozenset(v.cells(row['o6']))
            assert x in domain and x not in seen and row['kind'] == domain[x]
            seen.add(x)
            assert before == O6 and len(x) == 7 and not x & before and not v.won(x)
            q = row['reply7'];assert type(q) is int and q in BOARD-x-before
            hs = holes(x, before, ls)
            if hs:assert hs == {q}
            if 'certificate' in row:
                assert isinstance(row['certificate'], list)
                v.check_cert(x, before | {q}, row['certificate']);direct += 1
            else:
                assert hs == {q} and row['kind'] != 'shared'
                node = row['continuation']
                assert set(node) == {'x', 'o', 'book', 'unknown'} and node['unknown'] == []
                assert node['x'] == sorted(x) and node['o'] == sorted(before | {q})
                entries = v.indexed_book(node['book'])
                assert set(entries) == BOARD-x-before-{q} and len(entries) == 111
                for xp, entry in entries.items():
                    assert isinstance(entry, list) and len(entry) == 2
                    z, cert = entry
                    assert type(z) is int and z in BOARD-x-before-{q, xp}
                    assert isinstance(cert, list)
                v.verify_node(node, (set(x), set(before | {q})))
                books += 1;leaves += len(entries)
        assert seen == set(domain) and (direct, books, leaves) == (127, 14, 1554)
        assert (v.nodes, v.terminals, v.max_round) == (14, 1554, 8)
    new = (v.defender, v.nodes, v.terminals, v.max_round, v.cache, v.verified_nodes,
           resource.getrlimit(resource.RLIMIT_AS))
    assert old[0] is new[0] and old[1:4] == new[1:4]
    assert old[4] is new[4] and old[5] is new[5] and old[6] == new[6]
    inputs = proof_inputs()
    report = {'format': 'early0-small-interception-verified-v1', 'complete': True,
        'scope': 'Exactly the 113 shared and 28 regenerated exceptional X7/O6 roots; '
                 'no complete early81 or earlier opening policy is claimed.',
        'fresh_winning_lines': 109, 'shared_roots': 113, 'literal_roots': 28,
        'direct_H7': direct, 'complete_H8_books': books, 'actual_H8_replies': leaves,
        'maximum_round': 8, 'fresh_local_games_and_actual_matching': True,
        'runtime_restored': True, 'proof_inputs': proof_inputs(),
        'seconds': round(monotonic()-start, 3),
        'rss_kib': resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    assert raw == path.read_bytes()
    print(json.dumps({k:x for k,x in report.items() if k != 'proof_inputs'}, sort_keys=True), flush=True)

    return deterministic(report)
