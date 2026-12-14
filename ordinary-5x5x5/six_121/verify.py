"""Fresh verification of the complete conditional six-round continuation."""
from argparse import ArgumentParser
from itertools import combinations
import json
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
from bulk_verify.verify import verify as verify_bulk
from delayed_counter import domains as d
from delayed_counter.strategy import NormalFamily, read_json
from delayed_counter.verify import verify as verify_delayed
from six_121 import domains as s
from six_121.strategy import advance, first_block_book, seven_reply, six_reply

EXPECTED = {
    'pre_o6_nonlosing': 253460, 'pre_o6_default91': 253428,
    'pre_o6_outside_blocks': 32, 'pre_o6_four_at91': 1,
    'post_o6_total': 253460, 'post_o6_four_exclusions': 32,
    'post_o6_nonlosing': 253428, 'post_x7_total': 7160245,
    'post_x7_winning_exclusions': 8, 'post_x7_nonwinning': 7160237,
    'routes': [6441, 3780, 4, 48, 48, 240416, 240416, 6669084],
}


def exercise_adapter():
    """Execution checks supplement the exhaustive domains and general proofs."""
    family = NormalFamily()
    candidates = [s.DOUBLE_BASE | {2, 3}, frozenset(d.roots()[0][0]),
                  frozenset(d.endpoint_roots()[0]),
                  frozenset(d.occupied_roots()[0][0]),
                  d.image(d.occupied_roots()[0][0])]
    quiet_r = next(s.A | {s.R} | set(extra)
                   for extra in combinations(sorted(d.BOARD - s.A - s.Q - {s.R}), 3)
                   if not d.finishers(s.A | {s.R} | set(extra), s.O6))
    quiet_none = next(s.A | set(extra)
                      for extra in combinations(sorted(d.BOARD - s.A - s.Q - {s.R}), 4)
                      if not d.won(s.A | set(extra)) and
                      not d.finishers(s.A | set(extra), s.O6))
    hole_s = next(s.A | (e - {s.S}) for e in d.LINES
                  if s.S in e and not e & s.O6 and len(s.A | (e - {s.S})) == 7)
    candidates.extend([quiet_r, d.image(quiet_r), quiet_none, hole_s])
    replies = followups = 0
    for x in candidates:
        x = frozenset(x)
        reply, node = seven_reply(x, family)
        assert reply in d.BOARD - x - s.O6
        assert set(node['x']) == x and set(node['o']) == s.O6 | {reply}
        replies += 1
        mode = node['mode']
        if mode in ('handoff', 'OWIN', 'dual'):
            continue
        empty = d.BOARD - x - set(node['o'])
        if mode in ('occupied_wait', 'endpoint_wait', 'force_r'):
            special = (s.R if node.get('reflected') or mode == 'force_r' else s.S)
            choices = [special, min(empty - {special})]
        else:
            choices = [min(empty)]
        for xp in choices:
            q, child = advance(node, xp, family)
            assert q in empty - {xp}
            assert set(child['x']) == x | {xp}
            assert set(child['o']) == set(node['o']) | {q}
            assert child['mode'] in ('handoff', 'OWIN')
            followups += 1
    for x, h in s.first_blocks():
        q, node = six_reply(x)
        assert q == h and node['mode'] == 'first_block'
        reply, child = advance(node, 91, family)
        assert set(child['x']) == set(x) | {91}
        assert set(child['o']) == s.O5 | {h, reply}
        assert child['mode'] in ('handoff', 'OWIN')
        followups += 1
    x, h = s.first_blocks()[0]
    _, node = six_reply(x)
    other = min(d.BOARD - set(x) - set(node['o']) - {91, s.R, s.S})
    for xp in (s.R, s.S, other):
        reply, child = advance(node, xp, family)
        assert reply == 91 and set(child['x']) == set(x) | {xp}
        assert set(child['o']) == s.O6 | {h}
        assert child['mode'] in ('occupied_wait', 'dual')
        followups += 1
    for x in (s.A | {2, 3, 5}, s.A | {90, 92, 94}):
        reply, node = six_reply(x)
        assert reply == 91 and node['mode'] == 'await_seven'
        assert set(node['o']) == s.O6 and not d.finishers(x, s.O6)
    return {'seven_reply_examples': replies, 'later_response_examples': followups,
            'first_block_collision_responses': 32}


def verify(compiler='c++'):
    assert __debug__, 'Run Python with assertions enabled.'
    assert shutil.which(compiler), 'A C++20 compiler is required.'
    table = read_json(HERE / 'double_endpoint.json.gz', True)
    assert table['base_x'] == sorted(s.DOUBLE_BASE)
    assert table['base_o'] == sorted(s.O6) and table['degree'] == 2
    assert table['variables'] == sorted(d.BOARD - s.DOUBLE_BASE - s.O6)
    assert table['covered'] == table['total'] == 6441
    assert len(table['supports']) == 570
    verify_bulk(HERE / 'double_endpoint.json.gz',
                HERE / 'double_endpoint.coverage.gz', compiler,
                fresh_matchings=True)
    first = s.verify_first_blocks()
    assert len(first_block_book()) == 32
    print('VERIFIED all first-block domains, ordinary bindings and 32 direct collision leaves:',
          first, flush=True)
    # This includes a fresh full source-family union, local games, all 48
    # occupied-endpoint repairs and the geometric three-block round bound.
    dependency = verify_delayed(compiler)
    assert dependency['ordinary_maximum_round'] == 10
    with tempfile.TemporaryDirectory(prefix='five-cube-six-121-') as temporary:
        directory = Path(temporary)
        binary, report_path = directory / 'routing', directory / 'routing.json'
        subprocess.run([compiler, '-std=c++20', '-O3', str(HERE / 'routing.cpp'),
                        '-o', str(binary)], check=True)
        subprocess.run([str(binary), str(report_path)], check=True)
        routing = json.loads(report_path.read_text())
    assert routing == EXPECTED
    adapter = exercise_adapter()
    report = {'routing': routing, 'first_blocks': first,
              'double_endpoint': {'positions': 6441, 'supports': 570},
              'dependency': dependency, 'adapter': adapter,
              'ordinary_maximum_round': 10, 'earlier_opening_claim': False}
    print('VERIFIED 7,160,237 post-X7 positions, 253,428 post-O6 positions, and '
          '253,460 pre-O6 positions with 91 free. O wins or reaches a permanent '
          'defense by round 10; earlier interceptions remain outside this theorem.', flush=True)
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
    if not __debug__:
        raise SystemExit('Run this verifier with Python assertions enabled.')
    main()
