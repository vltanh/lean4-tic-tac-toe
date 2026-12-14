"""Freshly verify the complete conditional delayed-counter theorem."""
from argparse import ArgumentParser
import json
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
from delayed_counter import domains as d
from delayed_counter.response import advance, settle_counter
from delayed_counter.strategy import (SOURCE_ROWS, NormalFamily, collision_book,
                                      endpoint_response, load_source, occupied_response, start)
from four_round.verify import LINES as PUBLIC_LINES
from support_union.verify import verify as verify_support_union
from strategy_extensions import threat_closure_geometry as chain_geometry


def verify_round_bound():
    """Bind the short geometric proof to this exact delayed-counter domain."""
    assert set(d.LINES) == set(chain_geometry.LINES)
    assert d.BASE == chain_geometry.A and d.Q == chain_geometry.Q
    assert d.R == 120 and d.S == 4
    planes = chain_geometry.check_plane_lemmas()
    chains = chain_geometry.check_delayed_second_blocks()
    assert chains['latest_permanent_handoff_O_move'] == 10
    return {'planes': planes, 'chains': chains}


def verify_source(directory, compiler):
    compact = load_source()
    table = {'base_x': compact['base_x'], 'base_o': compact['base_o'],
             'degree': 4, 'variables': sorted(d.BOARD-d.FAMILY_BASE-d.Q),
             'supports': compact['supports']}
    path = directory/'source_family.json'
    path.write_text(json.dumps(table, separators=(',', ':'))+'\n')
    expected = {'base_x': sorted(d.FAMILY_BASE), 'base_o': sorted(d.Q),
                'supports': SOURCE_ROWS, 'nonwinning': 6672864, 'winning_exclusions': 12}
    report = verify_support_union(path, compiler=compiler, expected=expected)
    assert report == {'nonwinning': 6672864, 'winning_exclusions': 12,
                      'total': 6672876, 'supports': SOURCE_ROWS}
    return report


def exercise_adapter(family):
    # The general two-completion proof supplies the unrestricted quantifier.
    # These exact checks additionally exercise both forced and quiet adapter
    # paths using original certificates, never a discovery policy.
    candidates = []
    for x7, h in d.roots():
        x, o = frozenset(x7), d.Q-{d.S} | {h}
        if any(not e & (o | {d.R, d.S}) and len(e & x) == 3 for e in d.LINES):
            candidates.append((x7, h))
            if len(candidates) == 2:
                break
    assert len(candidates) == 2
    first = counters = forced = 0
    for x7, h in candidates:
        node = start(x7, h, family)
        x, o = frozenset(node['x']), frozenset(node['o'])
        for xp in d.BOARD-x-o:
            reply, child = advance(node, xp)
            assert reply in d.BOARD-x-o-{xp}
            first += 1
            if child['mode'] == 'dual':
                forced += 1
            elif child['mode'] == 'counter':
                for xp2 in d.BOARD-set(child['x'])-set(child['o']):
                    settle_counter(child, xp2)
                    counters += 1
    assert first == 222 and forced > 0
    for x7 in d.endpoint_roots():
        for xp in d.BOARD-set(x7)-(d.Q-{d.S} | {d.R}):
            endpoint_response(x7, xp, family)
    for x7, h in d.occupied_roots():
        occupied_response(x7, h, d.S, family)
        other = min(d.BOARD-set(x7)-(d.Q-{d.S} | {h})-{d.S})
        occupied_response(x7, h, other, family)
    return {'adapter_first_choices': first, 'adapter_counter_choices': counters,
            'adapter_forced_blocks': forced}


def verify(compiler='c++'):
    assert __debug__, 'Run with Python assertions enabled.'
    assert shutil.which(compiler), 'A C++20 compiler is required.'
    assert set(d.LINES) == {frozenset(e) for e in PUBLIC_LINES}
    geometry = d.verify_domains()
    round_bound = verify_round_bound()
    assert len(collision_book()) == 48
    print('VERIFIED all root domains, source bindings and 48 collision certificates:', geometry, flush=True)
    with tempfile.TemporaryDirectory(prefix='five-cube-delayed-counter-') as temporary:
        directory = Path(temporary)
        source = verify_source(directory, compiler)
    adapter = exercise_adapter(NormalFamily())
    report = {'geometry': geometry, 'round_bound': round_bound,
              'source': source, 'adapter': adapter,
              'ordinary_maximum_round': 10, 'earlier_opening_claim': False}
    print('VERIFIED unrestricted ordinary continuation for 3,832 conditional round-seven roots; '
          'O wins or reaches a permanent defense by round 10. Earlier opening remains unproved.', flush=True)
    return report


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--compiler', default='c++')
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    report = verify(args.compiler)
    if args.report:
        args.report.write_text(json.dumps(report, indent=2)+'\n')


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run this verifier with Python assertions enabled.')
    main()
