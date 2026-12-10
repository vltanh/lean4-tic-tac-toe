"""Verify the exhaustive normal-O6 partition and actual strategy dispatch.

The completed component theorems are explicit dependencies. --full-sources
reruns every dependency, including both complete degree-five source families.
The default check rebuilds the complete geometric partition and exercises
the actual response adapter through its latest round.
"""
from argparse import ArgumentParser
from collections import Counter
from contextlib import contextmanager, redirect_stdout
from itertools import combinations, product
from math import comb
from pathlib import Path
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
from normal_six import domains as d, strategy as s
from three_round import verify as v
from normal_companion.proof import bounded_games

DEPENDENCIES = (
    ('normal_universal', ()), ('normal_companion', ()), ('both_inner', ()),
    ('normal_seventh', ()), ('inner_seventh', ()), ('endpoint93', ()),
    ('clean_forced_companions', ('--composition-only',)), ('nonstar_companions', ()),
)


@contextmanager
def bounded_runtime():
    old = resource.getrlimit(resource.RLIMIT_AS)
    caps = [512 << 20]+[n for n in old if n != resource.RLIM_INFINITY]
    resource.setrlimit(resource.RLIMIT_AS, (min(caps), old[1]))
    try:
        with bounded_games():
            yield
    finally:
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
    assert all(len(e & f) <= 1 for e, f in combinations(lines, 2))
    live = [e for e in lines if not e & d.C]
    assert all(len(e & d.A) <= 1 for e in live)
    minimum = 125
    for e, f in combinations(live, 2):
        for h in e-d.A:
            for k in f-d.A:
                core = d.A | (e-{h}) | (f-{k})
                if not core & {h, k}:
                    minimum = min(minimum, len(core))
    assert minimum == 8, 'No seven-X member can have two live four-lines.'
    return tuple(sorted(lines, key=lambda e: tuple(sorted(e))))


def partition(lines):
    from both_inner import domains as both
    from inner_seventh import domains as inner
    from normal_seventh import strategy as normal
    from endpoint93 import strategy as endpoint
    from clean_forced_companions import domains as clean
    from nonstar_companions import domains as nonstar
    assert d.C == both.O == inner.C == normal.C == endpoint.C == clean.C == nonstar.C
    assert d.A | d.ENDPOINTS == both.B
    assert d.A | {31} == inner.B and d.A | {93} == normal.B
    wins = d.winning_roots()
    assert len(wins) == 740 and all(d.won(x) for x in wins)
    winning_patterns = Counter(tuple(sorted(x & d.ENDPOINTS)) for x in wins)
    assert winning_patterns == {(): 720, (31,): 10, (93,): 10}
    seen = set()
    fours, examples = Counter(), {}
    for x, line, h in d.four_roots():
        code = sum(1 << p for p in x)
        assert code not in seen and x not in wins
        seen.add(code)
        assert len(x) == 7 and d.holes(x, d.C) == {h}
        route, selected = d.classify(x)
        fours[route] += 1
        examples.setdefault(route, (x, h))
        if route == 'both_inner':
            both.position(x)
        elif route == 'normal_seventh':
            q, node = normal.start(x)
            assert q == h and node['o'] == sorted(d.C | {h})
        elif route == 'inner_seventh':
            inner.position(x)
        elif route == 'normal_counter':
            assert h == selected == 31 and not x & d.ENDPOINTS
            assert not d.holes(x, d.Q)
        elif route == 'endpoint93':
            q, node = endpoint.start(x)
            assert q == selected == h == 93 and node['o'] == sorted(d.C | {h})
        elif route == 'clean_forced_companions':
            assert selected == h and len(line & d.A) == 1 and not x & d.ENDPOINTS
            xx, oo = clean.position(x, h)
            assert xx == x and oo == d.C | {h}
        else:
            assert route == 'nonstar_companions' and selected == h
            assert not line & d.A and not x & d.ENDPOINTS
            xx, oo, target = nonstar.position(x, h)
            assert xx == x and oo == d.C | {h} and target == line
        if route in ('clean_forced_companions', 'nonstar_companions'):
            o = d.C | {h}
            for e in lines:
                if e & o or len(e & x) != 3:
                    continue
                for p in e-x:
                    if p not in d.ENDPOINTS:
                        hs = d.holes(x | {p}, o)
                        if len(hs) == 1:
                            examples.setdefault(route+'_forced', (x, h, p))
    expected_fours = {'both_inner': 56, 'normal_seventh': 4714, 'inner_seventh': 4714,
                     'normal_counter': 444, 'endpoint93': 444,
                     'clean_forced_companions': 146520, 'nonstar_companions': 29700}
    assert dict(fours) == expected_fours and len(seen) == 186592
    neither = comb(115, 5)-720
    single = comb(115, 4)-10
    two = comb(115, 3)
    neither_fours = sum(fours[k] for k in ('normal_counter', 'endpoint93',
                                          'clean_forced_companions', 'nonstar_companions'))
    quiet_neither = neither-neither_fours
    routes = {'both_inner': two, 'normal_seventh': single, 'inner_seventh': single,
              'normal_counter': quiet_neither+fours['normal_counter'],
              'endpoint93': fours['endpoint93'],
              'clean_forced_companions': fours['clean_forced_companions'],
              'nonstar_companions': fours['nonstar_companions']}
    assert routes == {'both_inner': 246905, 'normal_seventh': 6913330,
                      'inner_seventh': 6913330, 'normal_counter': 153298764,
                      'endpoint93': 444, 'clean_forced_companions': 146520,
                      'nonstar_companions': 29700}
    total = comb(117, 5)
    assert sum(routes.values()) == total-len(wins) == 167548993
    assert neither == 153475428 and quiet_neither == 153298320
    return examples, {'raw_x7': total, 'winning_exclusions': len(wins),
                      'nonwinning_roots': total-len(wins), 'routes': routes,
                      'current_four_roots': len(seen), 'current_four_routes': dict(fours),
                      'quiet_neither_roots': quiet_neither,
                      'unreachable_prefix_auxiliaries_retained': 25,
                      'maximum_round': 10}


def interfaces(examples):
    family = s.Family()
    checks = 0
    latest = 7

    def step(node, p):
        nonlocal checks, latest
        q, child = s.advance(node, p, family)
        checks += 1
        latest = max(latest, len(child['o']))
        return child

    def finish(node):
        while node['mode'] not in s.TERMINAL:
            state = node['state']
            x, o = frozenset(state['x']), frozenset(state['o'])
            if state['mode'] == 'counter':
                p = state['forced_x']
            elif state['mode'] == 'dual':
                p = next(p for p in sorted(d.BOARD-x-o-d.ENDPOINTS)
                         if not d.holes(x | {p}, o))
            else:
                p = min(d.BOARD-x-o)
            node = step(node, p)
        assert len(node['o']) <= 10

    quiet_neither = frozenset((1, 2, 7, 14, 55, 111, 120))
    assert not d.holes(quiet_neither, d.C) and not quiet_neither & d.ENDPOINTS
    quiet93 = frozenset((1, 7, 14, 55, 93, 111, 120))
    quiet31 = frozenset((1, 7, 14, 31, 55, 111, 120))
    both = frozenset((1, 2, 7, 31, 93, 111, 120))
    with redirect_stdout(io.StringIO()):
        # One shared U instance is reused by all delegates.
        family.normal
    for x in (quiet_neither, examples['normal_counter'][0]):
        q, node = s.start(x, family)
        assert q == 31
        for p in (93, min(d.BOARD-x-d.Q-{93})):
            finish(step(node, p))
    q, node = s.start(both, family)
    assert node['mode'] in s.TERMINAL and len(node['o']) == 7
    checks += 1
    for x in (quiet93, quiet31):
        q, node = s.start(x, family)
        finish(step(node, min(d.BOARD-x-d.C-{q})))
    for route, collision in (('normal_seventh', 31), ('inner_seventh', 93)):
        x, _ = examples[route]
        q, node = s.start(x, family)
        assert collision in d.BOARD-x-d.C-{q}
        finish(step(node, collision))
    x, _ = examples['endpoint93']
    q, node = s.start(x, family)
    for p in (31, min(d.BOARD-x-d.C-{q, 31})):
        finish(step(node, p))
    for route in ('clean_forced_companions', 'nonstar_companions'):
        x, _, p = examples[route+'_forced']
        q, node = s.start(x, family)
        for endpoint in (31, 93):
            finish(step(node, endpoint))
        finish(step(node, p))
    assert latest == 10
    return {'actual_response_calls': checks, 'latest_checked_round': latest}


def verify(*, full_sources=False, report=None):
    started = monotonic()
    if full_sources:
        for name, extra in DEPENDENCIES:
            print('REPLAYING DEPENDENCY', name, flush=True)
            subprocess.run([sys.executable, '-B', str(CASE/name/'verify.py'), *extra], check=True)
    original, limits = v.defender, resource.getrlimit(resource.RLIMIT_AS)
    with bounded_runtime():
        lines = geometry()
        examples, result = partition(lines)
        print('VERIFIED exhaustive 167,548,993-root disjoint partition.', flush=True)
        result.update(interfaces(examples))
    assert v.defender is original and resource.getrlimit(resource.RLIMIT_AS) == limits
    result.update({'complete_composition': True, 'dependencies': [name for name, _ in DEPENDENCIES],
                   'dependencies_replayed': full_sources, 'empty_board_claim': False,
                   'seconds': round(monotonic()-started, 3),
                   'peak_kib': resource.getrusage(resource.RUSAGE_SELF).ru_maxrss})
    if report is not None:
        Path(report).write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2), flush=True)
    print('VERIFIED complete normal-O6 continuation: 167,548,993 nonwinning X7 roots; '
          'ordinary nonloss by handoff or O win through O10.', flush=True)
    return result


if __name__ == '__main__':
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--full-sources', action='store_true')
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    verify(full_sources=args.full_sources, report=args.report)
