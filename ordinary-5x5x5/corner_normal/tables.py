"""Frozen source inputs and independent full-enumeration replay."""
from contextlib import contextmanager
import gzip
import hashlib
from itertools import combinations
import json
from math import comb
from pathlib import Path
import resource
import struct

if not __debug__:
    raise RuntimeError('Run the independent verifier with assertions enabled.')

from corner_normal import domains as d
from three_round import verify as v
from three_round import lift_response

HERE = Path(__file__).resolve().parent
FORMAT = 'five-cube-corner-normal-v1'
FRAMES = {
    'primary': (d.H | {93}, d.Q, 3, 234136, 2, 4885),
    'companion': (d.image(d.H, d.F3) | {93}, d.Q, 3, 234136, 2, 6256),
    'inner': (d.H | {31, 93}, d.C, 1, 113, 0, 30),
}
FILES = {'README.md', 'domains.py', 'strategy.py', 'tables.py', 'verify.py'} | {
    name+suffix for name in FRAMES for suffix in ('.json.gz', '.coverage.gz')}


def checked_files():
    raw = (HERE/'manifest.json').read_bytes()
    data = json.loads(raw, object_pairs_hook=v.unique_object)
    assert set(data) == {'format', 'maximum_round', 'normal_x7_positions', 'files', 'sources'}
    assert data['format'] == FORMAT and data['maximum_round'] == 10
    assert data['normal_x7_positions'] == 246903 and set(data['files']) == FILES
    assert set(data['sources']) == set(FRAMES)
    result = {'manifest.json': hashlib.sha256(raw).hexdigest()}
    for name, expected in data['files'].items():
        assert set(expected) == {'bytes', 'sha256'}
        assert type(expected['bytes']) is int and expected['bytes'] > 0
        content = (HERE/name).read_bytes()
        digest = hashlib.sha256(content).hexdigest()
        assert len(content) == expected['bytes'] and digest == expected['sha256'], name
        result[name] = digest
    for name, (base, before, degree, total, excluded, supports) in FRAMES.items():
        assert data['sources'][name] == {
            'base_x': sorted(base), 'base_o': sorted(before), 'degree': degree,
            'total': total, 'winning_exclusions': excluded,
            'nonwinning': total-excluded, 'supports': supports}
    return result


@contextmanager
def bounded_runtime():
    old_limits = resource.getrlimit(resource.RLIMIT_AS)
    caps = [512 << 20]+[n for n in old_limits if n != resource.RLIM_INFINITY]
    resource.setrlimit(resource.RLIMIT_AS, (min(caps), old_limits[1]))
    original = v.defender
    recursive = getattr(original, 'recursive_solver', original)
    clear = getattr(recursive, 'cache_clear', lambda: None)
    completed, calls = {}, 0

    def defend(edges):
        nonlocal calls
        key = tuple(edges)
        if key not in completed:
            answer = recursive(key)
            if len(completed) >= 16384:
                completed.clear()
            completed[key] = answer
            calls += 1
            if calls % 128 == 0:
                clear()
        return completed[key]

    defend.recursive_solver = recursive
    defend.cache_clear = completed.clear
    v.defender = defend
    try:
        yield
    finally:
        v.defender = original
        clear()
        v.local_setup.cache_clear()
        lift_response.setup.cache_clear()
        resource.setrlimit(resource.RLIMIT_AS, old_limits)


def exact_wins(base, before, variables, degree):
    rank = {p: i for i, p in enumerate(variables)}
    result = set()
    for line in d.LINES:
        if line & before:
            continue
        need = line-base
        if len(need) > degree:
            continue
        for extra in combinations(sorted(set(variables)-need), degree-len(need)):
            missing = need | frozenset(extra)
            assert len(missing) == degree and d.won(base | missing)
            result.add(sum(comb(rank[p], k) for k, p in enumerate(sorted(missing), 1)))
    return result


def verify_sources(*, compiler='c++', replay=True):
    """Regenerate all exclusions and freshly check every original allocation."""
    checked_files()
    table_paths, result = [], {}
    for name, (base, before, degree, total, excluded, supports) in FRAMES.items():
        json_path = HERE/(name+'.json.gz')
        coverage_path = HERE/(name+'.coverage.gz')
        data = json.loads(gzip.decompress(json_path.read_bytes()), object_pairs_hook=v.unique_object)
        assert set(data) == {'base_x', 'base_o', 'degree', 'variables', 'supports', 'total'}
        assert data['base_x'] == sorted(base) and data['base_o'] == sorted(before)
        assert data['degree'] == degree and data['total'] == total
        variables = sorted(d.BOARD-base-before)
        assert data['variables'] == variables and comb(len(variables), degree) == total
        assert len(data['supports']) == supports
        raw = gzip.decompress(coverage_path.read_bytes())
        assert len(raw) == 4*total
        tokens = struct.unpack('<'+str(total)+'I', raw)
        wins = exact_wins(base, before, variables, degree)
        assert len(wins) == excluded
        assert {i for i, token in enumerate(tokens) if token == 0xffffffff} == wins
        assert all(token == 0xffffffff if i in wins else 1 <= token <= supports
                   for i, token in enumerate(tokens))
        table_paths.append((json_path, coverage_path))
        result[name] = {'base_x': sorted(base), 'base_o': sorted(before), 'degree': degree,
                        'total': total, 'winning_exclusions': excluded,
                        'checked_nonwinning': total-excluded, 'original_supports': supports,
                        'full_local_game_and_matching_replay': replay}
    if replay:
        from bulk_verify.verify import verify_many
        with bounded_runtime():
            verify_many(table_paths, compiler=compiler, audit_hall=True)
    assert sum(row['checked_nonwinning'] for row in result.values()) == 468381
    return result
