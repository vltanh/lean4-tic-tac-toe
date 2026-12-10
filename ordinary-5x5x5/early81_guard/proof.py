"""Exact shared primitives, bounded memoization, and portable input pins."""
if not __debug__:
    raise RuntimeError('Assertions are required.')

from contextlib import contextmanager
from functools import lru_cache
from itertools import combinations, product
from pathlib import Path
import hashlib
import json
import sys

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
ROOT = CASE.parent
sys.path[:0] = [str(CASE), str(CASE/'strategy_extensions')]
from three_round import verify as v, lift_response
from delayed_counter import response
from endpoint0_120.proof import bounded_runtime

BOARD = frozenset(range(125))
F = frozenset({0, 1, 81, 91})
O5 = frozenset({4, 20, 33, 43, 62})
R = frozenset({41, 83, 104})
CODE = ('__init__.py', 'proof.py', 'data.py', 'sources.py', 'base_strategy.py',
        'strategy.py', 'source_ghost41.py', 'source_ghost83.py',
        'source_special104.py', 'source_small.py', 'source_owns31.py',
        'source_take31.py', 'actual.py', 'extended.py', 'verify.py')
SHARED = ('three_round/verify.py', 'three_round/lift_response.py',
          'four_round/verify.py', 'delayed_counter/response.py',
          'endpoint0_120/proof.py', 'endpoint0_120/domains.py',
          'bulk_verify/verify.py', 'strategy_extensions/threat_closure_replay.py',
          'strategy_extensions/threat_closure_geometry.py')


def read(path):
    raw = path.read_bytes()
    assert len(raw) <= 8 << 20
    def reject(_):
        raise ValueError('Nonfinite JSON is not a proof input.')
    return json.loads(raw, object_pairs_hook=v.unique_object, parse_constant=reject)


def meta(path):
    raw = path.read_bytes()
    return {'bytes': len(raw), 'sha256': hashlib.sha256(raw).hexdigest()}


def proof_inputs():
    manifest = read(HERE/'manifest.json')
    assert manifest['format'] == 'EARLY81-GUARD-MANIFEST-V1'
    assert set(manifest['shared_inputs']) == set(SHARED)
    for rel, pin in manifest['shared_inputs'].items():
        assert meta(CASE/rel) == pin, ('Changed shared proof input', rel)
    paths = [HERE/name for name in CODE + ('manifest.json', 'data.tar.gz')]
    paths += [CASE/name for name in SHARED]
    return {str(p.relative_to(ROOT)): meta(p) for p in sorted(paths)}


def completed_receipt():
    path = HERE/'verified.json'
    if not path.is_file():
        raise RuntimeError('Run the complete early81_guard verifier first.')
    report = read(path)
    assert report['format'] == 'EARLY81-GUARD-VERIFIED-V1'
    assert report['complete'] is True and report['fifth_roots'] == 116
    assert report['maximum_round'] == 10
    assert report['fresh_source_replay'] is True
    assert report['complete_actual_controller_gate'] is True
    assert report['proof_inputs'] == proof_inputs()
    return report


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


@contextmanager
def source_runtime():
    """Cache only completed exact games; restore all inherited verifier state."""
    with bounded_runtime() as recursive:
        completed = {}
        calls = 0
        def exact(edges):
            nonlocal calls
            key = tuple(edges)
            if key not in completed:
                answer = recursive(key)
                if len(completed) >= 16384:
                    completed.clear()
                completed[key] = answer
                calls += 1
                if calls % 128 == 0:
                    recursive.cache_clear()
            return completed[key]
        exact.cache_clear = recursive.cache_clear
        exact.recursive_solver = recursive
        v.defender = exact
        try:
            yield exact
        finally:
            completed.clear()
            v.defender = recursive


@contextmanager
def response_runtime():
    with source_runtime() as exact:
        old = (lift_response.defender, response.defender,
               lift_response.setup, response.setup)
        original = getattr(old[2], '__wrapped__', old[2])
        setup = lru_cache(maxsize=1024)(original)
        lift_response.defender = response.defender = exact
        lift_response.setup = response.setup = setup
        try:
            yield response
        finally:
            setup.cache_clear()
            (lift_response.defender, response.defender,
             lift_response.setup, response.setup) = old


def deterministic(report):
    """Performance is printed separately, never part of a source receipt."""
    return {k: value for k, value in report.items()
            if k not in ('seconds', 'peak_rss_kib', 'rss_kib', 'proof_inputs')}
