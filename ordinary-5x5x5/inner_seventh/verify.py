"""Verify the complete X31-only continuation with an explicit B3 premise.

Default: exact domain, all literal guards, all forced-parent retimings,
and actual interface checks. --full-source additionally replays the complete
normal_companion original-mask theorem from zero.
"""
from argparse import ArgumentParser
from contextlib import contextmanager, redirect_stdout
from itertools import combinations, product
from math import comb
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
from inner_seventh import domains as d, strategy as s
from three_round import verify as v
from normal_companion import proof as source_proof


@contextmanager
def bounded_runtime():
    old = resource.getrlimit(resource.RLIMIT_AS)
    caps = [512 << 20]+[n for n in old if n != resource.RLIM_INFINITY]
    resource.setrlimit(resource.RLIMIT_AS, (min(caps), old[1]))
    try:
        with source_proof.bounded_games():
            yield
    finally:
        s.pull_back.cache_clear()
        resource.setrlimit(resource.RLIMIT_AS, old)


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
    assert all(len(a & b) <= 1 for a, b in combinations(lines, 2))
    assert all(e & d.C or len(e & d.B) <= 1 for e in lines)
    assert {d.image(e) for e in lines} == lines
    assert d.image(d.C) == d.C and d.image(d.O) == d.Q
    assert d.image(d.B) == source_proof.B == d.CANONICAL and source_proof.O == d.Q
    return tuple(sorted(lines, key=lambda e: tuple(sorted(e))))


def bitset(x):
    return sum(1 << p for p in x)


def domains(lines):
    wins = d.winning_seventh()
    fours, guards, doubles = d.current_fours(), d.quiet_guards(), d.double_fours()
    assert len(wins) == 10 and len(fours) == 4714 and len(guards) == len(doubles) == 18
    expected_fours = {tuple(row['x7']): row for row in fours}
    expected_guards = {tuple(row['x7']): row for row in guards}
    assert not set(expected_fours) & set(expected_guards)
    quiet_predecessors = set()
    forced_predecessors = set()
    for row in doubles:
        x = frozenset(row['x8'])
        assert d.B <= x and len(x) == 8 and not x & d.O and not d.won(x)
        assert d.holes(x, d.O) == set(row['holes']) and len(row['holes']) == 2
        for p in x-d.B:
            parent = x-{p}
            key = tuple(sorted(parent))
            hs = d.holes(parent, d.C)
            if not hs:
                assert key in expected_guards and expected_guards[key]['fork'] == p
                quiet_predecessors.add(key)
            else:
                assert len(hs) == 1 and hs < set(row['holes']) and 93 not in hs
                h, = hs
                assert key in expected_fours and expected_fours[key]['hole'] == h
                forced_predecessors.add((key, h, p))
    assert quiet_predecessors == set(expected_guards) and len(forced_predecessors) == 72

    # Rebuild the entire source winning complement in the actual orientation.
    actual_wins = set()
    for e in lines:
        if e & d.O:
            continue
        needed = e-d.B
        assert len(needed) in (4, 5)
        for extra in combinations(sorted(d.BOARD-d.B-d.O-needed), 5-len(needed)):
            actual_wins.add(d.B | needed | frozenset(extra))
    source_wins, source_doubles = source_proof.exact_exclusions()
    assert len(actual_wins) == len(source_wins) == 1164
    assert {d.image(x) for x in actual_wins} == source_wins
    assert {d.image(frozenset(row['x8'])) for row in doubles} == source_doubles
    assert not actual_wins & {frozenset(row['x8']) for row in doubles}

    raw = comb(115, 4)
    nonwinning = raw-len(wins)
    quiet = nonwinning-len(fours)
    default = quiet-len(guards)+4
    assert (raw, nonwinning, quiet, default) == (6913340, 6913330, 6908616, 6908602)
    return {'raw_x7': raw, 'winning_x7_exclusions': len(wins),
            'nonwinning_roots': nonwinning, 'quiet_roots': quiet,
            'quiet_direct_h7_guards': 18, 'hole93_roots': 4,
            'default_o7_93_roots': default, 'outside_four_roots': 4710,
            'star_collision_roots': 4440, 'nonstar_collision_roots': 270,
            'source_winning_exclusions': 1164, 'source_double_four_exclusions': 18,
            'double_four_predecessor_bindings': len(forced_predecessors),
            'maximum_round': 8}


def literal_guards(family):
    counts = {}
    for kind in ('quiet', 'collisions', 'doubles'):
        for index, row in enumerate(family.guards[kind].values()):
            x = frozenset(row['x'])
            o = d.C if kind == 'quiet' else frozenset(row['o'])
            q, certificate = family.literal(kind, x, o)
            assert q in d.BOARD-x-o and not d.won(x)
            v.check_cert(set(x), set(o) | {q}, certificate)
            if kind == 'quiet':
                reply, child = s.start(x, family)
                assert reply == q and child['mode'] == 'handoff' and len(child['o']) == 7
            if kind == 'doubles':
                assert d.holes(x, o) == {q}
            if (index+1) % 100 == 0:
                v.local_setup.cache_clear()
        counts[kind] = len(family.guards[kind])
    assert counts == {'quiet': 18, 'collisions': 4710, 'doubles': 36}
    return counts


def retimings(lines, family):
    targets = tuple(map(bitset, lines))
    virtual_lines = tuple(bitset(e) for e in lines if not e & d.O)
    double_sets = {tuple(row['x8']) for row in d.double_fours()}
    ordinary = exceptional = collisions = 0
    used_doubles = set()
    for row in d.current_fours():
        x, h = frozenset(row['x7']), row['hole']
        if h == 93:
            continue
        q7, node = s.start(x, family)
        assert q7 == h and node['mode'] == 'commuted'
        o = d.C | {h}
        xm = bitset(x)
        assert not d.holes(x, o)
        for p in d.BOARD-x-o:
            xx = x | {p}
            mm = xm | (1 << p)
            assert not any(e & mm == e for e in targets)
            if p == 93:
                key = tuple(sorted(xx)), tuple(sorted(o))
                assert key in family.guards['collisions']
                collisions += 1
                continue
            assert d.B <= xx and len(xx) == 8 and not xx & d.O
            hs = {(e & ~mm).bit_length()-1 for e in virtual_lines if (e & mm).bit_count() == 4}
            if len(hs) > 1:
                assert tuple(sorted(xx)) in double_sets and len(hs) == 2 and h in hs
                key = tuple(sorted(xx)), tuple(sorted(o))
                assert key in family.guards['doubles']
                reply, = hs-{h}
                assert family.guards['doubles'][key]['reply'] == reply
                used_doubles.add(key)
                exceptional += 1
            else:
                assert hs == {h}
                canonical = d.image(xx)
                assert len(canonical) == 8 and d.CANONICAL <= canonical and not canonical & d.Q
                assert d.image(o | {93}) == d.Q | {d.F3[h]}
                ordinary += 1
    assert (ordinary, exceptional, collisions) == (518028, 72, 4710)
    assert used_doubles == set(family.guards['doubles'])
    return {'retimed_source_bindings': ordinary, 'retimed_double_four_bindings': exceptional,
            'literal_collision_bindings': collisions, 'double_four_orientations': len(used_doubles)}


def interfaces(family):
    from normal_companion.strategy import CompanionFamily
    with redirect_stdout(io.StringIO()):
        family._source = CompanionFamily()
    quiet = frozenset((1, 7, 14, 31, 55, 111, 120))
    assert not d.holes(quiet, d.C) and tuple(sorted(quiet)) not in family.guards['quiet']
    hole93 = next(row for row in d.current_fours() if row['hole'] == 93)
    forced = [row for row in d.current_fours() if row['hole'] != 93]
    cases = [(quiet, 2), (frozenset(hole93['x7']), 2)]
    for row in (forced[0], forced[len(forced)//2], forced[-1]):
        x, h = frozenset(row['x7']), row['hole']
        cases.append((x, 93))
        choices = [p for p in d.BOARD-x-d.C-{h, 93}
                   if len(d.holes(x | {p}, d.O)) == 1]
        cases.append((x, min(choices)))
    double = d.double_fours()[0]
    x8 = frozenset(double['x8'])
    for p in sorted(x8-d.B):
        x = x8-{p}
        if d.holes(x, d.C):
            cases.append((x, p))
            break
    for x, p in cases:
        q7, node = s.start(x, family)
        assert node['mode'] in ('normal', 'commuted') and p in d.BOARD-x-d.C-{q7}
        q8, child = s.advance(node, p, family)
        assert q8 in d.BOARD-x-d.C-{q7, p} and child['mode'] in ('handoff', 'OWIN')
        v.check_cert(set(x) | {p}, set(d.C) | {q7, q8}, child['certificate'])
    return len(cases)


def verify(*, full_source=False, compiler='c++', report=None):
    started = monotonic()
    if full_source:
        with tempfile.TemporaryDirectory(prefix='five-cube-inner-seventh-') as directory:
            path = Path(directory)/'source.json'
            subprocess.run([sys.executable, str(CASE/'normal_companion/verify.py'),
                            '--compiler', compiler, '--report', str(path)], check=True)
            source = json.loads(path.read_text())
            assert source['complete'] is True and source['covered'] == 153474966
            assert source['base_x'] == sorted(d.CANONICAL) and source['base_o'] == sorted(d.Q)
    digest = hashlib.sha256((HERE/'guards.json.gz').read_bytes()).hexdigest()
    original, limits = v.defender, resource.getrlimit(resource.RLIMIT_AS)
    with bounded_runtime():
        lines = geometry()
        family = s.Family()
        result = domains(lines)
        print('VERIFIED exact 6,913,330-root partition and all source-exclusion predecessors.', flush=True)
        result['literal_checks'] = literal_guards(family)
        print('VERIFIED all 4,710 collisions, 18 quiet guards and 36 double-four guards.', flush=True)
        result.update(retimings(lines, family))
        print('VERIFIED all 518,100 forced-parent retimings.', flush=True)
        result['actual_interface_checks'] = interfaces(family)
        assert hashlib.sha256((HERE/'guards.json.gz').read_bytes()).hexdigest() == digest
    assert v.defender is original and resource.getrlimit(resource.RLIMIT_AS) == limits
    result.update({'complete_composition': True, 'source_dependency': 'normal_companion',
                   'source_replayed': full_source, 'guard_archive_sha256': digest,
                   'earlier_opening_claim': False, 'seconds': round(monotonic()-started, 3),
                   'peak_kib': resource.getrusage(resource.RUSAGE_SELF).ru_maxrss})
    if report is not None:
        Path(report).write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2), flush=True)
    print('VERIFIED complete X31-only composition: 6,913,330 roots; permanent defense by O8. '
          'Companion source replay: '+str(full_source)+'.', flush=True)
    return result


if __name__ == '__main__':
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--full-source', action='store_true')
    parser.add_argument('--compiler', default='c++')
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    verify(full_source=args.full_source, compiler=args.compiler, report=args.report)
