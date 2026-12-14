"""Verify the complete seventh-move continuation, with U as an explicit dependency.

Default: exact root partition, all collision leaves, every forced-parent
retiming, and actual response-interface checks.  --full-source also freshly
replays normal_universal, the complete 153,474,984-position H8 premise.
"""
from argparse import ArgumentParser
from contextlib import redirect_stdout
from itertools import combinations, product
from math import comb
from pathlib import Path
import gzip
import hashlib
import io
import json
import resource
import subprocess
import sys
import tempfile
from time import monotonic

if not __debug__:
    raise RuntimeError('Run the independent checker with assertions enabled.')

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
from three_round import verify as v
from normal_seventh import strategy as s


def geometry():
    lines = set()
    for d in product((-1, 0, 1), repeat=3):
        if next((n for n in d if n), 0) != 1:
            continue
        for a in product(range(5), repeat=3):
            if all(0 <= p+4*q < 5 for p, q in zip(a, d)):
                e = frozenset(sum((a[j]+t*d[j])*(25, 5, 1)[j] for j in range(3))
                              for t in range(5))
                assert e not in lines
                lines.add(e)
    assert len(lines) == 109 and lines == {frozenset(e) for e in v.LINES}
    assert all(len(a & b) <= 1 for a, b in combinations(lines, 2))
    return tuple(sorted(lines, key=lambda e: tuple(sorted(e))))


def bitset(x):
    return sum(1 << p for p in x)


def domains(lines):
    live = tuple(e for e in lines if not e & s.C)
    assert all(len(e & s.B) <= 1 for e in live)
    # A four uses at least three of the four variable X marks. Two distinct
    # fours cannot fit: their X cores share at most one cell.
    variables = v.BOARD-s.B-s.C-{31}
    assert len(variables) == 115
    wins = set()
    for e in live:
        required = e-s.B
        if required <= variables and len(required) <= 4:
            for filler in combinations(sorted(variables-required), 4-len(required)):
                wins.add(bitset(s.B | required | frozenset(filler)))
    assert len(wins) == 10
    roots, seen, hole31 = [], set(), []
    for e in live:
        for h in e-s.B:
            core = s.B | (e-{h})
            if 31 in core or len(core) > 7:
                continue
            for filler in combinations(sorted(v.BOARD-core-s.C-{31, h}), 7-len(core)):
                x = core | frozenset(filler)
                m = bitset(x)
                assert m not in seen and m not in wins
                seen.add(m)
                assert s.holes(x, s.C) == {h}
                q, node = s.start(x)
                assert q == h
                if h == 31:
                    assert node['mode'] == 'normal'
                    hole31.append(x)
                else:
                    assert node['mode'] == 'commuted' and not e & s.Q
                    roots.append((x, h))
    assert len(seen) == 4714 and len(hole31) == 4 and len(roots) == 4710
    total = comb(115, 4)
    nonwinning = total-len(wins)
    quiet = nonwinning-len(seen)
    assert (total, nonwinning, quiet) == (6913340, 6913330, 6908616)
    return roots, hole31, {
        'total_x7': total, 'winning_exclusions': len(wins),
        'nonwinning_roots': nonwinning, 'quiet_roots': quiet,
        'hole31_roots': len(hole31), 'default_reply_roots': quiet+len(hole31),
        'outside_four_roots': len(roots),
        'all_x8_responses_represented': nonwinning*111,
    }


def bounded_games():
    raw = v.defender
    completed, calls = {}, 0
    def defend(edges):
        nonlocal calls
        if edges not in completed:
            answer = raw(edges)
            if len(completed) >= 16384:
                completed.clear()
            completed[edges] = answer
            calls += 1
            if calls % 128 == 0:
                raw.cache_clear()
        return completed[edges]
    v.defender = defend
    return raw


def collision_archive(roots):
    expected = {(tuple(sorted(x | {31})), tuple(sorted(s.C | {h})))
                for x, h in roots}
    assert len(expected) == 4710
    path = HERE/'collisions.json.gz'
    with gzip.open(path, 'rb') as source:
        raw = source.read((16 << 20)+1)
    assert len(raw) <= 16 << 20, 'Oversized collision archive'
    def reject_constant(value):
        raise ValueError('Nonfinite JSON constant: '+value)
    data = json.loads(raw, object_pairs_hook=v.unique_object, parse_constant=reject_constant)
    assert set(data) == {'format', 'count', 'max_round', 'roots'}
    assert data['format'] == 'five-cube-main-prefix31-complete-v1'
    assert data['count'] == 4710 and data['max_round'] == 8
    assert isinstance(data['roots'], list) and len(data['roots']) == 4710
    seen = set()
    for index, row in enumerate(data['roots']):
        assert set(row) == {'x', 'o', 'reply', 'certificate'}
        x, o = v.cells(row['x']), v.cells(row['o'])
        key = tuple(sorted(x)), tuple(sorted(o))
        assert key in expected and key not in seen
        seen.add(key)
        q = row['reply']
        assert type(q) is int and q in v.BOARD-x-o
        assert len(x) == 8 and len(o) == 7 and not x & o and not v.won(x)
        v.check_cert(x, o | {q}, row['certificate'])
        if index % 128 == 0:
            v.local_setup.cache_clear()
    assert seen == expected
    return hashlib.sha256(path.read_bytes()).hexdigest()


def retimings(lines, roots):
    masks = tuple(map(bitset, lines))
    live_q = tuple(bitset(e) for e in lines if not e & s.Q)
    count = collisions = 0
    for x, h in roots:
        o = s.C | {h}
        xm = bitset(x)
        assert not s.holes(x, o)
        # Only the known old four exists, and actual O7 has blocked it.
        # Hence every actual X8 is nonwinning. Check every such position
        # literally as well, including the full virtual source binding.
        for p in v.BOARD-x-o:
            xx = x | {p}
            mm = xm | (1 << p)
            assert not any(mm & e == e for e in masks)
            if p == 31:
                collisions += 1
                continue
            assert len(xx) == 8 and s.B <= xx and not xx & s.Q
            hs = {((e & ~mm).bit_length()-1) for e in live_q if (e & mm).bit_count() == 4}
            assert hs == {h}
            assert 31 in v.BOARD-xx-o and o | {31} == s.Q | {h}
            count += 1
    assert (count, collisions) == (518100, 4710)
    return count


def interface(roots, hole31):
    from normal_universal.strategy import NormalFamily
    # Candidate construction alone is not a global source proof. Every
    # response tested below is independently certified at its actual state.
    with redirect_stdout(io.StringIO()):
        normal = NormalFamily()
    collisions = s.CollisionFamily()
    quiet = frozenset((1, 7, 14, 55, 93, 111, 120))
    assert not s.holes(quiet, s.C) and not v.won(quiet)
    cases = [(quiet, 2), (hole31[0], min(v.BOARD-hole31[0]-s.Q))]
    for x, h in (roots[0], roots[len(roots)//2], roots[-1]):
        cases.append((x, 31))
        cases.append((x, min(v.BOARD-x-(s.C | {h, 31}))))
    for x, xp in cases:
        q7, node = s.start(x)
        q8, certificate = s.advance(node, xp, normal, collisions)
        assert q7 in v.BOARD-x-s.C and xp in v.BOARD-x-s.C-{q7}
        assert q8 in v.BOARD-x-s.C-{q7, xp}
        v.check_cert(set(x) | {xp}, set(s.C) | {q7, q8}, certificate)
    return len(cases)


def verify(*, full_source=False, compiler='c++', report=None):
    assert __debug__, 'Run with Python assertions enabled'
    resource.setrlimit(resource.RLIMIT_AS, (512 << 20, 512 << 20))
    started = monotonic()
    if full_source:
        with tempfile.TemporaryDirectory(prefix='five-cube-normal-seventh-') as directory:
            source_report = Path(directory)/'source.json'
            subprocess.run([sys.executable, str(CASE/'normal_universal/verify.py'),
                            '--compiler', compiler, '--report', str(source_report)], check=True)
            source = json.loads(source_report.read_text())
            assert source['complete'] is True and source['covered_nonwinning'] == 153474984
            assert source['base_x'] == sorted(s.B) and source['base_o'] == sorted(s.Q)
    original_defender = bounded_games()
    try:
        lines = geometry()
        roots, hole31, result = domains(lines)
        print('VERIFIED exact X7 partition:', result, flush=True)
        archive_hash = collision_archive(roots)
        print('VERIFIED all 4,710 literal O8 collision certificates.', flush=True)
        bindings = retimings(lines, roots)
        print('VERIFIED all 518,100 actual/virtual forced-reply bindings.', flush=True)
        checks = interface(roots, hole31)
        result.update({'complete_composition': True, 'maximum_round': 8,
                       'source_dependency': 'normal_universal', 'source_replayed': full_source,
                       'collision_sha256': archive_hash, 'retimed_source_bindings': bindings,
                       'actual_interface_checks': checks, 'seconds': round(monotonic()-started, 3),
                       'peak_kib': resource.getrusage(resource.RUSAGE_SELF).ru_maxrss})
        if report is not None:
            Path(report).write_text(json.dumps(result, indent=2)+'\n')
        print(json.dumps(result, indent=2), flush=True)
        print('VERIFIED COMPLETE SEVENTH-MOVE COMPOSITION: 6,913,330 nonwinning roots; '
              'permanent defense by O8. Normal-universal source replay: '+str(full_source)+'.', flush=True)
        return result
    finally:
        v.defender = original_defender
        v.local_setup.cache_clear()
        original_defender.cache_clear()


if __name__ == '__main__':
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--full-source', action='store_true')
    parser.add_argument('--compiler', default='c++')
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    verify(full_source=args.full_source, compiler=args.compiler, report=args.report)
