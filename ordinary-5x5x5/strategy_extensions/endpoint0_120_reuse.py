"""Exact source-entry union after the endpoint-zero fourth-root theorem.

The published283-third selector keeps priority. Its callbacks remain explicit
premises; this module does not instantiate its V8 inventory or replay old data.
"""
if not __debug__:
    raise RuntimeError('Run this source-binding gate with assertions enabled.')

from collections import Counter
from copy import deepcopy
from pathlib import Path
import argparse
import json
import resource
import sys
import time

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path[:0] = [str(CASE), str(HERE)]
import opening_complete_union as prior
import opening_frontier_union as frontier
import opening_known_sources as known
from endpoint0_120 import strategy as endpoint

FORMAT = 'endpoint-zero-120-source-reuse-v1'
DATA = HERE/'endpoint0_120_reuse.json'
BOARD, O2, O3 = known.BOARD, known.O2, known.O3
NEW_FOURTH = frozenset({0, 1, 4, 120})
NEW_THIRD = frozenset({0, 1, 120})
MissingSourcePolicy = prior.MissingSourcePolicy
ENDPOINT_CODE = ('__init__.py', 'collision.py', 'data.py', 'domains.py', 'guard.py',
                 'main.py', 'normal_verify.py', 'proof.py', 'setup_verify.py',
                 'source_verify.py', 'strategy.py', 'verify.py')
PRIMITIVES = ('three_round/verify.py', 'four_round/verify.py', 'bulk_verify/verify.py',
              'bulk_verify/check.cpp', 'matching_reduction/hall_components.hpp',
              'strategy_extensions/threat_closure_replay.py',
              'strategy_extensions/threat_closure_geometry.py')


def required_inputs():
    manifest = known.read_json(CASE/'endpoint0_120/manifest.json')
    assert manifest['format'] == 'fivecube-endpoint-zero-120-v1' and manifest['complete'] is True
    assert manifest['x4'] == sorted(NEW_FOURTH) and manifest['o3'] == sorted(O3)
    assert manifest['maximum_round'] == 9 and manifest['empty_board_complete'] is False
    names = set(prior.INPUTS) | set(PRIMITIVES)
    names |= {'strategy_extensions/opening_complete_union.'+suffix for suffix in ('py', 'json', 'md')}
    names.add('strategy_extensions/opening_complete_union_check.json')
    names |= {'endpoint0_120/'+name for name in ENDPOINT_CODE}
    names |= {'endpoint0_120/manifest.json', 'endpoint0_120/README.md'}
    for name in manifest['files']:
        assert Path(name).name == name and name.endswith('.gz')
        names.add('endpoint0_120/data/'+name)
    return names, manifest


def pin_check(data):
    names, manifest = required_inputs()
    assert set(data['source_pins']) == names
    known.validate_pins(data)
    for name, row in manifest['files'].items():
        assert data['source_pins']['endpoint0_120/data/'+name] == {
            'bytes': row['bytes'], 'sha256': row['sha256']}
    return manifest


def wrap(route, child):
    return {'mode': 'endpoint_reuse_'+route, 'x': list(child['x']),
            'o': list(child['o']), 'child': child}


class Family:
    """Bounded Python inventory; prior executable policies must be supplied."""
    def __init__(self, path=DATA):
        self.path = Path(path)
        self.data_sha256 = known.file_hash(self.path)
        self.data = data = known.read_json(self.path)
        assert set(data) == {'format', 'source_pins', 'expected', 'third_roots'}
        assert data['format'] == FORMAT
        pin_check(data)
        self.frontier = frontier.Family()
        old = known.read_json(prior.DATA)
        prior.pins(old)
        inputs = known.read_json(HERE/'early_third_bypass.inputs.json')
        known.validate_pins({'source_pins': inputs['files']})
        early = known.read_json(HERE/'early_third_bypass.json')
        earlier = frozenset(known.mask(known.points(x, 3)) for x in early['third']['roots'])
        assert len(earlier) == len(early['third']['roots']) == 267
        assert known.set_digest(earlier) == early['third']['exact_set_sha256']
        assert earlier-self.frontier.thirds == {known.mask(x) for x in prior.EXTRA_ROOTS}
        self.prior_thirds = earlier | self.frontier.thirds
        assert len(self.prior_thirds) == 283
        assert old['third_roots'] == [list(known.cells(x)) for x in sorted(self.prior_thirds)]
        receipt = known.read_json(HERE/'opening_complete_union_check.json')
        assert receipt['code_sha256'] == known.file_hash(Path(prior.__file__))
        assert receipt['data_sha256'] == known.file_hash(prior.DATA)
        assert receipt['complete_source_entry_union'] is True and receipt['actual_X4_bindings'] == 33677
        assert receipt['third_sha256'] == old['expected']['third_sha256'] == known.set_digest(self.prior_thirds)
        assert receipt['fourth_sha256'] == known.set_digest(self.frontier.entries)
        self.new_fourth, self.new_third = known.mask(NEW_FOURTH), known.mask(NEW_THIRD)
        assert self.new_fourth not in self.frontier.entries and self.new_third not in self.prior_thirds
        self.fourths = frozenset(self.frontier.entries) | {self.new_fourth}
        self.regular_thirds = frontier.third_closure(self.fourths)
        self.thirds = self.prior_thirds | self.regular_thirds
        assert self.thirds-self.prior_thirds == {self.new_third}
        assert self.regular_thirds-self.frontier.thirds == {
            self.new_third, known.mask({1, 4, 120})}
        lines, motions, inverses, stabilizer = known.geometry()
        orbit = {known.image(self.new_fourth, motions[i]) for i in stabilizer}
        assert len(orbit) == 12 and {x for x in orbit if x & known.BIT[1]} == {self.new_fourth}
        residuals = frontier.one_child_residuals(self.fourths)
        self.unresolved = [row for row in residuals if known.mask(row['x3']) not in self.thirds]
        assert len(residuals) == 472 and len(self.unresolved) == 468
        assert Counter(row['missing_x4_cell'] for row in self.unresolved) == {4: 452, 120: 16}
        expected = {'prior_fourth_roots': 45806, 'fourth_roots': 45807,
                    'prior_third_roots': 283, 'third_roots': 284,
                    'new_fourth_roots': [sorted(NEW_FOURTH)], 'new_third_roots': [sorted(NEW_THIRD)],
                    'regular_O3_91_thirds_before': 274, 'regular_O3_91_thirds_after': 276,
                    'new_regular_O3_91_thirds': [[0, 1, 120], [1, 4, 120]],
                    'prior_O3_0_policy_retained': [1, 4, 120], 'actual_O3_replies': {'0': 1, '4': 8, '91': 275},
                    'new_X4_bindings': 119, 'new_X5_bindings': 117,
                    'combined_X4_bindings_with_prior_premise': 33796,
                    'full_O3_orbit': 12, 'anchor1_orbit': 1,
                    'fourth_sha256': known.set_digest(self.fourths),
                    'third_sha256': known.set_digest(self.thirds),
                    'regular_one_child_residuals': 472, 'unresolved_one_child_residuals': 468,
                    'unresolved_missing_cells': {'4': 452, '120': 16}}
        assert len(self.fourths) == 45807 and len(self.thirds) == 284 and len(self.regular_thirds) == 276
        assert data['expected'] == expected
        assert data['third_roots'] == [list(known.cells(x)) for x in sorted(self.thirds)]
        self._endpoint = None
        self.pin_check()

    def pin_check(self):
        pin_check(self.data)
        frontier.pin_check(self.frontier.data)
        known.validate_pins(self.frontier.known.data)
        assert known.file_hash(self.path) == self.data_sha256

    def third_entry(self, raw):
        x = known.mask(known.points(raw, 3))
        assert x & known.BIT[1] and not x & known.mask(O2)
        if x not in self.thirds:
            raise KeyError('No complete third source in this union')
        if x in self.prior_thirds:
            root = known.cells(x)
            q = 91 if x in self.frontier.thirds else (0 if root == (1, 4, 120) else 4)
            return q, {'mode': 'endpoint_reuse_prior_entry', 'x': list(root), 'o': sorted(O2 | {q}),
                       'source': 'opening_complete_union', 'source_reply': q}
        assert x == self.new_third
        return 91, {'mode': 'endpoint_reuse_fourth', 'x': list(known.cells(x)), 'o': sorted(O3)}

    def fourth_entry(self, raw):
        x = known.mask(known.points(raw, 4))
        assert x & known.BIT[1] and not x & known.mask(O3)
        if x == self.new_fourth:
            child = endpoint.start()
            q, result = child['reply'], wrap('endpoint', child)
        elif x in self.frontier.entries:
            q, child = self.frontier.fourth_entry(known.cells(x))
            result = wrap('frontier', child)
        else:
            raise KeyError('No complete fourth source in this union')
        assert type(q) is int and q in BOARD-set(known.cells(x))-O3
        assert result['x'] == list(known.cells(x)) and result['o'] == sorted(O3 | {q})
        return q, result

    def endpoint_policy(self):
        if self._endpoint is None:
            self._endpoint = endpoint.Family()
        return self._endpoint


def advance(node, move, family, *, prior_policy=None, prior_options=None,
            endpoint_policy=None, frontier_options=None):
    """Continue real policies; a missing prior complete Family is explicit."""
    assert isinstance(family, Family)
    x, o = known.points(node['x']), known.points(node['o'])
    assert len(x) == len(o) and not x & o
    assert type(move) is int and move in BOARD-x-o
    xx = x | {move}
    assert not known.won(known.mask(xx)) and not known.won(known.mask(o))
    mode = node['mode']
    if mode in ('endpoint_reuse_prior_entry', 'endpoint_reuse_prior'):
        if prior_policy is None:
            raise MissingSourcePolicy('Supply the actual opening_complete_union.Family and any source callbacks it requires.')
        assert isinstance(prior_policy, prior.Family)
        assert prior_policy.data_sha256 == known.file_hash(prior.DATA)
        if mode == 'endpoint_reuse_prior_entry':
            assert node == family.third_entry(x)[1]
            q0, child = prior_policy.third_entry(x)
            assert q0 == node['source_reply'] and child['x'] == sorted(x) and child['o'] == sorted(o)
        else:
            child = node['child']
            assert child['x'] == sorted(x) and child['o'] == sorted(o)
        q, child = prior.advance(child, move, prior_policy, **(prior_options or {}))
        result = wrap('prior', child)
    elif mode == 'endpoint_reuse_fourth':
        assert node == family.third_entry(x)[1]
        q, result = family.fourth_entry(xx)
    elif mode == 'endpoint_reuse_frontier':
        child = node['child']
        assert child['x'] == sorted(x) and child['o'] == sorted(o)
        q, child = frontier.advance(child, move, family.frontier, **(frontier_options or {}))
        result = wrap('frontier', child)
    else:
        assert mode == 'endpoint_reuse_endpoint'
        child = node['child']
        assert child['x'] == sorted(x) and child['o'] == sorted(o)
        policy = family.endpoint_policy() if endpoint_policy is None else endpoint_policy
        assert isinstance(policy, endpoint.Family)
        child = endpoint.advance(child, move, policy)
        q, result = child['reply'], wrap('endpoint', child)
    assert q is None or type(q) is int and q in BOARD-xx-o
    assert result['x'] == sorted(xx) and result['o'] == sorted(o if q is None else o | {q})
    return q, result


def verify(path=DATA):
    begun = time.monotonic()
    old_limit = resource.getrlimit(resource.RLIMIT_AS)
    cap = min([512 << 20]+[n for n in old_limit if n != resource.RLIM_INFINITY])
    resource.setrlimit(resource.RLIMIT_AS, (cap, old_limit[1]))
    try:
        family = Family(path)
        replies = Counter()
        for x in family.thirds:
            q, node = family.third_entry(known.cells(x))
            assert node['x'] == list(known.cells(x)) and node['o'] == sorted(O2 | {q})
            assert q in BOARD-set(known.cells(x))-O2
            replies[str(q)] += 1
        assert replies == {'0': 1, '4': 8, '91': 275}
        q, third = family.third_entry(NEW_THIRD)
        assert q == 91
        fourth_calls = 0
        for p in sorted(BOARD-NEW_THIRD-O3):
            q, child = advance(third, p, family)
            assert child['x'] == sorted(NEW_THIRD | {p}) and child['o'] == sorted(O3 | {q})
            assert child['mode'] == ('endpoint_reuse_endpoint' if p == 4 else 'endpoint_reuse_frontier')
            fourth_calls += 1
        assert fourth_calls == 119
        _, fourth = family.fourth_entry(NEW_FOURTH)
        from endpoint0_120 import proof
        with proof.bounded_runtime():
            fifth_calls = 0
            for p in sorted(BOARD-NEW_FOURTH-set(fourth['o'])):
                q, child = advance(fourth, p, family)
                assert child['x'] == sorted(NEW_FOURTH | {p}) and child['o'] == sorted(set(fourth['o']) | {q})
                assert child['child']['kind'] == 'canonical' and not known.won(known.mask(child['x']))
                fifth_calls += 1
        assert fifth_calls == 117
        _, old = family.third_entry({1, 4, 120})
        assert old['source_reply'] == 0
        try:
            advance(old, 91, family)
        except MissingSourcePolicy:
            pass
        else:
            raise AssertionError('Missing prior policy was silently fabricated')
        original = family.third_entry({1, 4, 120})
        changed = family.third_entry({1, 4, 120})
        changed[1]['x'].append(999)
        assert family.third_entry({1, 4, 120}) == original
        family.pin_check()
        report = {'format': FORMAT, 'complete_source_entry_union': True,
                  **family.data['expected'], 'actual_new_X4_bindings': fourth_calls,
                  'actual_new_X5_bindings': fifth_calls, 'prior_priority_preserved': True,
                  'prior_executable_policy_required_explicitly': True, 'missing_prior_policy_rejected': True,
                  'old_V8_inventory_replayed': False, 'old_source_archives_replayed': False,
                  'endpoint_source_archives_replayed_here': False, 'source_premises_bound_by_bytes': True,
                  'maximum_ordinary_round': 10, 'new_endpoint_maximum_round': 9,
                  'complete_default_game_policy_exported': False, 'new_second_roots_claimed': False,
                  'empty_board_solution_claimed': False, 'lean_source_policy_bridge_proved': False,
                  'code_sha256': known.file_hash(Path(__file__)), 'data_sha256': family.data_sha256,
                  'seconds': round(time.monotonic()-begun, 3),
                  'peak_rss_kib': resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    finally:
        resource.setrlimit(resource.RLIMIT_AS, old_limit)
    return report


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    report = verify()
    text = json.dumps(report, indent=2, sort_keys=True)+'\n'
    if args.report is not None:
        args.report.write_text(text)
    print(text, end='')
