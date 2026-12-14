"""Freshly replay all nonstar certificates and the ordinary composition.

The complete normal_universal theorem is an explicit source dependency.
--full-source additionally reruns its full original-mask proof from zero.
No discovery executable, saved matching, or native oracle is imported.
"""
from argparse import ArgumentParser
from collections import Counter
from contextlib import contextmanager, redirect_stdout
from itertools import combinations, product
from pathlib import Path
import hashlib
import io
import json
import resource
import subprocess
import sys
import tempfile
from time import monotonic

if not __debug__:
    raise RuntimeError('Run with assertions enabled.')

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
from nonstar_companions import domains as d, strategy as s, tables
from three_round import verify as v


@contextmanager
def bounded_runtime():
    old_limits = resource.getrlimit(resource.RLIMIT_AS)
    caps = [512 << 20]+[n for n in old_limits if n != resource.RLIM_INFINITY]
    resource.setrlimit(resource.RLIMIT_AS, (min(caps), old_limits[1]))
    original = v.defender
    recursive = getattr(original, 'recursive_solver', original)
    clear_recursive = getattr(recursive, 'cache_clear', lambda: None)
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
                clear_recursive()
        return completed[key]

    defend.recursive_solver = recursive
    defend.cache_clear = completed.clear
    v.defender = defend
    try:
        yield
    finally:
        v.defender = original
        clear_recursive()
        v.local_setup.cache_clear()
        tables.pull_back.cache_clear()
        s.Family.primary.cache_clear()
        resource.setrlimit(resource.RLIMIT_AS, old_limits)


def geometry():
    lines = set()
    for direction in product((-1, 0, 1), repeat=3):
        if next((n for n in direction if n), 0) != 1:
            continue
        for start in product(range(5), repeat=3):
            if all(0 <= p+4*q < 5 for p, q in zip(start, direction)):
                e = frozenset(sum((start[j]+t*direction[j])*(25, 5, 1)[j]
                                  for j in range(3)) for t in range(5))
                assert e not in lines
                lines.add(e)
    assert len(lines) == 109 and lines == set(d.LINES) == {frozenset(e) for e in v.LINES}
    assert all(len(e & f) <= 1 for e, f in combinations(lines, 2))
    assert all(e & d.C or len(e & d.A) <= 1 for e in lines)
    assert frozenset((0, 31, 62, 93, 124)) in lines
    return tuple(sorted(lines, key=lambda e: tuple(sorted(e))))


def certificates(family):
    source = family.companions
    data = source.data
    for final, axis, masks in data['supports']:
        local, _ = v.local_setup(frozenset(final), axis, tuple(masks))
        assert not local & set(final)
    for key in d.representatives():
        base, variables = d.specification(key)
        h = key[1]
        for p in variables:
            xx = base | {p}
            assert d.won(xx) == (p == h)
            if p != h:
                assert d.holes(xx, d.Q) == {h}
    print('CHECKED all137 exact table domains and', len(data['supports']),
          'original local-support rows.', flush=True)
    count = 0
    reached = {key: set() for key in d.representatives()}
    for fi, (line, h) in enumerate(d.frames()):
        base = d.A | {d.S} | (line-{h})
        actual_o = d.C | {h}
        assert len(base) == 7 and d.holes(base, d.C) == {h}
        assert d.live_bound(base, actual_o) <= 2
        for p in sorted(d.BOARD-base-d.C-{d.R, h}):
            x = base | {p}
            rep, index, _ = d.companion(x, h)
            q, certificate = source.find(x, h)
            assert q == h and not d.won(x)
            assert d.holes(x, d.C | {d.R}) == {h}
            assert d.R in d.BOARD-x-actual_o
            assert actual_o | {d.R} == d.C | {d.R, q}
            v.check_cert(set(x), set(actual_o) | {d.R}, certificate)
            reached[rep].add(index)
            count += 1
        collision_x = d.A | {d.R, d.S} | (line-{h})
        q, certificate = source.collision(collision_x, actual_o)
        v.check_cert(set(collision_x), set(actual_o) | {q}, certificate)
        if (fi+1) % 30 == 0:
            v.local_setup.cache_clear()
            print('REPLAYED', fi+1, '/270 frames;', count, 'actual companions.', flush=True)
    assert count == 29700 and all(len(indices) == 110 for indices in reached.values())
    assert sum(len(indices) for indices in reached.values()) == 15070
    return {'local_support_rows': len(data['supports']), 'representatives': 137,
            'xy_fixed_frames': 4, 'representative_good_positions': 15070,
            'representative_genuine_win_exclusions': 137,
            'actual_companion_matching_checks': count, 'literal_collision_checks': 270}


def bitset(cells):
    return sum(1 << p for p in cells)


def timing(lines):
    targets = tuple(map(bitset, lines))
    qlines = tuple(bitset(e) for e in lines if not e & d.Q)
    seen = set()
    modes = Counter()
    blocks = Counter()
    transitions = 0
    primary_bindings = only93_bindings = 0
    examples = {}
    for x, h in d.roots():
        xx, o, line = d.position(x, h)
        assert xx == x and d.C | {h} == o
        key = tuple(sorted(x)), h
        assert key not in seen
        seen.add(key)
        xm, om = bitset(x), bitset(o)
        assert not any(e & xm == e for e in targets)
        if d.S in x or d.R in x:
            mode = 'only31' if d.S in x else 'only93'
            modes[mode] += 1
            examples.setdefault(mode, (x, h))
            assert d.live_bound(x, o) <= 2
            if mode == 'only93':
                for p in d.BOARD-x-o-{d.S}:
                    source = x | {p}
                    sm = xm | (1 << p)
                    assert len(source) == 8 and d.U <= source and not source & d.Q
                    assert not any(e & sm == e for e in targets)
                    hs = {(e & ~sm).bit_length()-1 for e in qlines if (e & sm).bit_count() == 4}
                    assert hs == {h} and o | {d.S} == d.Q | {h}
                    only93_bindings += 1
            continue
        modes['outside'] += 1
        source = x | {d.R}
        assert len(source) == 8 and d.U <= source and not source & d.Q and not d.won(source)
        assert d.holes(source, d.Q) == {h}
        d.companion(x | {d.S}, h)
        primary_bindings += 1
        replies = {}
        for e in targets:
            if e & om or (e & xm).bit_count() != 3:
                continue
            free = e & ~xm
            a = (free & -free).bit_length()-1
            b = (free ^ (1 << a)).bit_length()-1
            replies.setdefault(a, set()).add(b)
            replies.setdefault(b, set()).add(a)
        if not replies:
            blocks[0] += 1
            examples.setdefault('quiet', (x, h))
        else:
            blocks[1] += 1
            for p, hs in replies.items():
                assert p not in (d.R, d.S)
                assert len(hs) == 1 and not hs & {d.R, d.S}
                q, = hs
                child_x, child_o = x | {p}, o | {q}
                assert q in d.BOARD-x-o-{p}
                assert not d.won(child_x) and not d.holes(child_x, child_o)
                assert d.live_bound(child_x, child_o) <= 2
                transitions += 1
                examples.setdefault('forced', (x, h, p, q))
    assert len(seen) == 30240
    assert modes == {'outside': 29700, 'only31': 270, 'only93': 270}
    assert blocks == {0: 29148, 1: 552} and transitions == 1104
    assert primary_bindings == only93_bindings == 29700
    return examples, {'ordinary_roots': len(seen), 'root_modes': dict(modes),
                      'outer_forced_block_distribution': dict(blocks),
                      'forced_block_transitions': transitions,
                      'universal_primary_bindings': primary_bindings,
                      'universal_only93_retimings': only93_bindings,
                      'first_x8_histories': len(seen)*111,
                      'maximum_round': 10}


def interfaces(family, examples):
    checks = 0

    def step(node, xp):
        nonlocal checks
        q, child = s.advance(node, xp, family)
        checks += 1
        assert q is None or q in d.BOARD-set(node['x'])-set(node['o'])-{xp}
        return child

    def settle(node):
        if node['mode'] != 'counter':
            assert node['mode'] in ('handoff', 'OWIN', 'DRAW')
            return
        forced = node['forced_x']
        for xp in (forced, min(d.BOARD-set(node['x'])-set(node['o'])-{forced})):
            child = step(node, xp)
            assert child['mode'] in ('handoff', 'OWIN', 'DRAW') and len(child['o']) <= 10

    with redirect_stdout(io.StringIO()):
        family.normal
    for label in ('only31', 'only93'):
        x, h = examples[label]
        reply, node = s.block(x, family)
        assert reply == h
        free = d.R if label == 'only31' else d.S
        for xp in (free, min(d.BOARD-x-(d.C | {h, free}))):
            child = step(node, xp)
            assert child['mode'] in ('handoff', 'OWIN') and len(child['o']) == 8
    x, h = examples['quiet']
    node = s.start(x, h, family)
    for xp in (d.R, d.S, min(d.BOARD-x-(d.C | {h, d.R, d.S}))):
        settle(step(node, xp))
    x, h, p, expected = examples['forced']
    node = s.start(x, h, family)
    child = step(node, p)
    assert child['mode'] == 'dual' and child['blocks'] == 1
    assert set(child['o']) == d.C | {h, expected}
    for xp in (d.R, d.S, min(d.BOARD-set(child['x'])-set(child['o'])-{d.R, d.S})):
        settle(step(child, xp))
    return checks


def verify(*, full_source=False, compiler='c++', report=None):
    started = monotonic()
    if full_source:
        with tempfile.TemporaryDirectory(prefix='five-cube-nonstar-source-') as directory:
            path = Path(directory)/'source.json'
            subprocess.run([sys.executable, str(CASE/'normal_universal/verify.py'),
                            '--compiler', compiler, '--report', str(path)], check=True)
            source = json.loads(path.read_text())
            assert source['complete'] is True and source['covered_nonwinning'] == 153474984
            assert source['base_x'] == sorted(d.U) and source['base_o'] == sorted(d.Q)
    digest = hashlib.sha256((HERE/'proof.json.gz').read_bytes()).hexdigest()
    original, limits = v.defender, resource.getrlimit(resource.RLIMIT_AS)
    with bounded_runtime():
        lines = geometry()
        family = s.Family()
        result = certificates(family)
        examples, domain = timing(lines)
        result.update(domain)
        print('VERIFIED all30,240 ordinary roots and1,104 forced-block transitions.', flush=True)
        result['actual_interface_checks'] = interfaces(family, examples)
        assert hashlib.sha256((HERE/'proof.json.gz').read_bytes()).hexdigest() == digest
    assert v.defender is original and resource.getrlimit(resource.RLIMIT_AS) == limits
    result.update({'complete_composition': True, 'source_dependency': 'normal_universal',
                   'source_replayed': full_source, 'archive_sha256': digest,
                   'earlier_opening_claim': False,
                   'seconds': round(monotonic()-started, 3),
                   'peak_kib': resource.getrusage(resource.RUSAGE_SELF).ru_maxrss})
    if report is not None:
        Path(report).write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2), flush=True)
    print('VERIFIED all30,240 nonstar ordinary roots; handoff or O win by O10. '
          'Normal-universal source replay: '+str(full_source)+'.', flush=True)
    return result


if __name__ == '__main__':
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--full-source', action='store_true')
    parser.add_argument('--compiler', default='c++')
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    verify(full_source=args.full_source, compiler=args.compiler, report=args.report)
