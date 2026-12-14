"""Freshly replay the complete both-inner seventh-round position theorem."""
from argparse import ArgumentParser
import hashlib
import json
from pathlib import Path
import random
import resource
import sys
from time import monotonic

if not __debug__:
    raise RuntimeError('Run the independent checker with Python assertions enabled.')

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
from both_inner import domains as d
from both_inner.strategy import COVERAGE, TABLE, Family, load
from bulk_verify.verify import verify as verify_table
from three_round import verify as v


def bounded_exact_games():
    """Only evict memoized exact answers; never supply a precomputed truth value."""
    raw = v.defender
    cache = {}
    calls = 0

    def defend(edges):
        nonlocal calls
        key = tuple(edges)
        if key not in cache:
            answer = raw(key)
            if len(cache) >= 16384:
                cache.clear()
            cache[key] = answer
            calls += 1
            if calls % 128 == 0:
                raw.cache_clear()
        return cache[key]

    v.defender = defend
    return raw


def verify(compiler='c++'):
    assert __debug__
    resource.setrlimit(resource.RLIMIT_AS, (512 << 20, 512 << 20))
    started = monotonic()
    _, _, manifest = load()
    geometry = d.verify_geometry()
    assert set(d.LINES) == {frozenset(line) for line in v.LINES}
    raw = bounded_exact_games()
    try:
        # The native checker compiles afresh and builds a fresh crossing
        # matching at every actual X7/O7 position, accepting no missing entry.
        verify_table(TABLE, COVERAGE, compiler=compiler, fresh_matchings=True)
        lookup = Family()
        interface = 0
        for x, hole in d.four_roots().items():
            reply, certificate = lookup.find(x)
            assert reply == hole
            interface += 1
        rng = random.Random(13193120)
        quiet = 0
        while quiet < 12:
            x = d.B | set(rng.sample(d.VARIABLES, 3))
            if d.holes(x, d.O):
                continue
            lookup.find(x)
            quiet += 1
            interface += 1
        assert interface == 68
    finally:
        v.defender = raw
        v.local_setup.cache_clear()
        raw.cache_clear()
    for path in (TABLE, COVERAGE):
        assert hashlib.sha256(path.read_bytes()).hexdigest() == manifest['files'][path.name]
    report = {'complete': True, 'geometry': geometry, 'supports': manifest['supports'],
              'interface_checks': interface, 'fresh_actual_matchings': d.TOTAL,
              'maximum_round': 7, 'source_files': manifest['files'],
              'earlier_opening_claim': False, 'seconds': monotonic() - started}
    print('VERIFIED COMPLETE BOTH-INNER FAMILY: all 246905 X7 positions, including 56 fours;',
          'no X-winning exclusions or deferred books; permanent defense at O7.', flush=True)
    return report


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--compiler', default='c++')
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    report = verify(args.compiler)
    if args.report:
        args.report.write_text(json.dumps(report, indent=2) + '\n')


if __name__ == '__main__':
    main()
