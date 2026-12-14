"""Combine two frozen opening selectors without changing their source proofs.

The 274-entry frontier keeps priority. Nine further third roots use the
exact bindings reconstructed by early_third_bypass.cjs. Complete source
policies remain explicit premises; this is not a default complete player.
"""
if not __debug__:
    raise RuntimeError('Run this source-binding gate with assertions enabled.')

from collections import Counter
from copy import deepcopy
from pathlib import Path
import argparse
import json
import subprocess
import sys
import time

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path[:0] = [str(CASE), str(HERE)]
import opening_frontier_union as frontier
import opening_known_sources as known

FORMAT = 'opening-complete-union-v1'
DATA = HERE / 'opening_complete_union.json'
BOARD, O2 = known.BOARD, known.O2
EXTRA_ROOTS = ((1, 3, 123), (1, 4, 120), (1, 8, 16), (1, 9, 105),
               (1, 28, 76), (1, 29, 45), (1, 34, 94), (1, 37, 91), (1, 57, 91))
INPUTS = tuple('strategy_extensions/' + name for name in (
    'opening_frontier_union.py', 'opening_frontier_union.json', 'opening_frontier_union.md',
    'opening_known_sources.py', 'opening_known_sources.json', 'opening_known_sources.md',
    'early_third_bypass.cjs', 'early_third_bypass.inputs.json', 'early_third_bypass.json',
    'early_third_bypass.md', 'early_third_bypass_check.py', 'early_third_bypass_check.json'))
MissingSourcePolicy = frontier.MissingSourcePolicy

# Reconstruct the old selector, including its 410-file premise check and all
# 31,773 fourth bindings. Export only the nine additional roots and children.
# The JavaScript program is fixed text; no user string is evaluated as code.
BRIDGE = r"""
const {buildEarlyThirdBypass}=require('./early_third_bypass.cjs');
const f=buildEarlyThirdBypass(), roots=JSON.parse(process.argv[1]);
const added=roots.map(x=>{
  const entry=f.thirdSource(x), children=[];
  for(let p=0;p<125;p++) if(!x.includes(p)&&!entry.o_after.includes(p))
    children.push({move:p,binding:f.thirdChildSource(x,p)});
  return {entry,children};
});
process.stdout.write(JSON.stringify({report:f.report,roots:f.thirdRoots,added}));
"""


def pins(data):
    assert set(data['source_pins']) == set(INPUTS)
    known.validate_pins(data)


def wrap(route, child):
    # Keep the actual inner continuation object unchanged, including any
    # historical reply field. Outer occupied-set lists are separate copies.
    return {'mode': 'complete_' + route, 'x': list(child['x']),
            'o': list(child['o']), 'child': child}


class Family:
    """Reconstruct both completed domains and retain exact source bindings."""
    def __init__(self, path=DATA, *, node='node'):
        self.path = Path(path)
        self.data_sha256 = known.file_hash(self.path)
        self.data = data = known.read_json(self.path)
        assert set(data) == {'format', 'source_pins', 'expected', 'added_roots', 'third_roots'}
        assert data['format'] == FORMAT
        pins(data)
        self.frontier = frontier.Family()
        result = subprocess.run([node, '-e', BRIDGE, json.dumps(EXTRA_ROOTS)],
                                cwd=HERE, check=True, stdout=subprocess.PIPE,
                                stderr=subprocess.PIPE, text=True)
        assert len(result.stdout) < 8 << 20
        old = json.loads(result.stdout, object_pairs_hook=known.unique_object,
                         parse_constant=known.reject_constant)
        assert set(old) == {'report', 'roots', 'added'}
        assert old['report'] == known.read_json(HERE / 'early_third_bypass.json')
        early = frozenset(known.mask(known.points(x, 3)) for x in old['roots'])
        assert len(early) == len(old['roots']) == 267
        assert known.set_digest(early) == old['report']['third']['exact_set_sha256']
        self.added = early - self.frontier.thirds
        assert self.added == frozenset(known.mask(x) for x in EXTRA_ROOTS)
        assert data['added_roots'] == [list(x) for x in EXTRA_ROOTS]
        self.thirds = early | self.frontier.thirds
        self.entries = self.frontier.entries
        self._entry, self._children = {}, {}
        assert len(old['added']) == 9
        for root, row in zip(EXTRA_ROOTS, old['added']):
            assert set(row) == {'entry', 'children'}
            entry, x = row['entry'], known.mask(root)
            assert entry['target'] == list(root) and entry['o_before'] == sorted(O2)
            q = entry['reply']
            assert type(q) is int and q in BOARD - set(root) - O2
            assert q == (0 if root == (1, 4, 120) else 4)
            assert entry['o_after'] == sorted(O2 | {q})
            assert entry['complete_source_policy_required'] is True
            self._entry[x] = deepcopy(entry)
            moves = BOARD - set(root) - set(entry['o_after'])
            assert len(row['children']) == len(moves) == 119
            assert [r['move'] for r in row['children']] == sorted(moves)
            for child in row['children']:
                assert set(child) == {'move', 'binding'}
                p, binding = child['move'], child['binding']
                self._validate_binding(root, p, entry, binding)
                self._children[x, p] = deepcopy(binding)
        expected = {
            'physical_third_domain': 7381, 'frontier_third_roots': 274,
            'early_third_roots': 267, 'overlap': 258, 'added_third_roots': 9,
            'third_roots': 283, 'fourth_roots': 45806, 'main_fifth_roots': 41821,
            'actual_O3_replies': {'0': 1, '4': 8, '91': 274},
            'actual_X4_bindings': 33677,
            'third_sha256': known.set_digest(self.thirds),
            'fourth_sha256': known.set_digest(self.entries)}
        assert len(early & self.frontier.thirds) == expected['overlap']
        assert len(self.thirds) == expected['third_roots']
        assert data['expected'] == expected
        assert data['third_roots'] == [list(known.cells(x)) for x in sorted(self.thirds)]
        self.unresolved_nearest = [deepcopy(row) for row in self.frontier.residuals
                                   if known.mask(row['x3']) not in self.thirds]
        assert len(self.unresolved_nearest) == 469
        assert Counter(r['missing_x4_cell'] for r in self.unresolved_nearest) == {4: 453, 120: 16}
        self.pin_check()

    def pin_check(self):
        pins(self.data)
        frontier.pin_check(self.frontier.data)
        known.validate_pins(self.frontier.known.data)
        old = known.read_json(HERE / 'early_third_bypass.inputs.json')
        known.validate_pins({'source_pins': old['files']})
        assert known.file_hash(self.path) == self.data_sha256

    def _validate_binding(self, root, move, entry, binding):
        x, before = frozenset(root) | {move}, frozenset(entry['o_after'])
        assert binding['target'] == sorted(x) and binding['o_before'] == sorted(before)
        q = binding['reply']
        assert type(q) is int and q in BOARD - x - before
        assert binding['o_after'] == sorted(before | {q})
        assert binding['complete_source_policy_required'] is True
        assert not known.won(known.mask(x))
        kind = binding['kind']
        if kind == 'commuted_fourth_binding':
            assert root in ((1, 8, 16), (1, 28, 76), (1, 34, 94)) and move != 91
            assert before == {4, 33, 62} and q == 91
            source_q, source_node = self.frontier.fourth_entry(x)
            assert source_q == 4 and source_node['o'] == sorted(before | {q})
            assert binding['inner_policy_state_unchanged'] is True
        elif kind == 'complete_third_controller_binding':
            assert root == (1, 4, 120) and binding['source'] == 'endpoint_third_bypass'
            assert before == {0, 33, 62} and q == (124 if move == 91 else 91)
            import endpoint_third_bypass as endpoint
            assert endpoint.initial(root)['o'] == sorted(before)
            assert binding['source_move'] == move
        else:
            assert kind == 'transported_source_binding'
            motion = tuple(binding['mapping'])
            assert motion in self.frontier.known.motions
            inverse = tuple(binding['inverse'])
            assert all(inverse[motion[p]] == p for p in BOARD)
            sx, so = frozenset(binding['source_x4']), frozenset(binding['source_o3'])
            assert frozenset(motion[p] for p in sx) == x
            assert frozenset(motion[p] for p in so) == before
            assert motion[binding['source_reply']] == q
            source = binding['source']
            if source in ('early91', 'early91_exception'):
                assert {1, 57, 91} <= sx and so == {4, 33, 62}
                extra, = sx - {1, 57, 91}
                assert source == ('early91_exception' if extra == 31 else 'early91')
                assert binding['source_reply'] == (83 if extra == 31 else 31)
            elif source == 'early124_121':
                assert {1, 121, 124} <= sx and 120 not in sx and so == {0, 31, 62}
                assert binding['source_reply'] == 120 and move == 91
            else:
                assert source == 'two_round_121'
                from two_round_121 import strategy as pair
                sq, node = pair.advance(pair.start(), binding['source_third'])
                assert set(node['x']) | {binding['source_move']} == sx
                assert set(node['o']) == so and motion[sq] == entry['reply']
                assert binding['source_move'] == inverse[move]

    def third_entry(self, raw):
        x = known.mask(known.points(raw, 3))
        assert x & known.BIT[1] and not x & known.mask(O2)
        if x in self.frontier.thirds:
            q, child = self.frontier.third_entry(known.cells(x))
            return q, wrap('frontier', child)
        if x not in self.added:
            raise KeyError('No completed third source in this union')
        entry = deepcopy(self._entry[x])
        return entry['reply'], {'mode': 'complete_extra', 'x': list(known.cells(x)),
                                'o': list(entry['o_after']), 'entry': entry}

    def third_child_source(self, raw, move):
        x = known.mask(known.points(raw, 3))
        q, node = self.third_entry(raw)
        assert type(move) is int and move in BOARD - set(node['x']) - set(node['o'])
        if x in self.added:
            return deepcopy(self._children[x, move])
        reply, child = self.frontier.fourth_entry(set(raw) | {move})
        return {'kind': 'frontier_source_binding', 'source': child['route'],
                'target': list(child['x']), 'o_before': list(node['o']), 'reply': reply,
                'o_after': list(child['o']), 'child': child,
                'complete_source_policy_required': True}

    def retime_fourth_answer(self, raw, move, answer):
        binding = self.third_child_source(raw, move)
        assert binding['kind'] == 'commuted_fourth_binding'
        q, child = answer
        assert q == 4 and child['x'] == binding['target'] and child['o'] == binding['o_after']
        return 91, child


def transported(source, motion, child):
    """Keep a real public source state; transport its terminal certificate."""
    x = sorted(motion[p] for p in child['x'])
    o = sorted(motion[p] for p in child['o'])
    if child['mode'] == 'handoff':
        from three_round.verify import check_cert
        certificate = known.transport_certificate(child['certificate'], motion)
        check_cert(set(x), set(o), certificate)
        return {'mode': 'complete_handoff', 'x': x, 'o': o, 'certificate': certificate}
    if child['mode'] == 'OWIN':
        assert known.won(known.mask(o))
        return {'mode': 'OWIN', 'x': x, 'o': o}
    return {'mode': 'complete_transport', 'source': source, 'motion': list(motion),
            'x': x, 'o': o, 'child': child}


def advance(node, move, family, *, endpoint_family=None, transport_family=None, **frontier_policies):
    """Continue actual supplied policies; absent legacy callbacks stay explicit.

    A permanent handoff is terminal at this API. Its checked component
    certificate is the continuing nonloss proof. Early91 source records
    name exact complete source entries but have no Python callback here.
    """
    assert isinstance(family, Family)
    x, o = known.points(node['x']), known.points(node['o'])
    assert len(x) == len(o) and not x & o
    assert not known.won(known.mask(x)) and not known.won(known.mask(o))
    assert type(move) is int and move in BOARD - x - o
    xx = x | {move}
    assert not known.won(known.mask(xx))
    mode = node['mode']
    if mode == 'complete_frontier':
        assert node['child']['x'] == sorted(x) and node['child']['o'] == sorted(o)
        q, child = frontier.advance(node['child'], move, family.frontier, **frontier_policies)
        result = wrap('frontier', child)
    elif mode == 'complete_extra':
        assert node == family.third_entry(x)[1]
        binding = family.third_child_source(x, move)
        kind = binding['kind']
        if kind == 'commuted_fourth_binding':
            answer = family.frontier.fourth_entry(xx)
            q, child = family.retime_fourth_answer(x, move, answer)
            assert child is answer[1]
            result = wrap('frontier', child)
        elif kind == 'complete_third_controller_binding':
            import endpoint_third_bypass as endpoint
            if endpoint_family is None:
                raise MissingSourcePolicy('Supply the fully checked endpoint_third_bypass.Family.')
            assert isinstance(endpoint_family, endpoint.Family)
            child = endpoint_family.advance(endpoint.initial(x), move)
            q, result = child['reply'], wrap('endpoint', child)
        elif binding['source'] in ('early91', 'early91_exception'):
            q = binding['reply']
            result = {'mode': 'complete_legacy_entry', 'x': sorted(xx), 'o': sorted(o | {q}),
                      'binding': binding}
        else:
            source = binding['source']
            motion = tuple(binding['mapping'])
            if source == 'early124_121':
                from early124_121 import strategy as policy
                sq, child = policy.start(binding['source_x4'])
            else:
                assert source == 'two_round_121'
                from two_round_121 import strategy as policy
                _, before = policy.advance(policy.start(), binding['source_third'])
                sq, child = policy.advance(before, binding['source_move'], transport_family)
            q, result = motion[sq], transported(source, motion, child)
        assert q == binding['reply']
    elif mode == 'complete_transport':
        from importlib import import_module
        source, motion = node['source'], tuple(node['motion'])
        assert source in ('two_round_121', 'early124_121') and motion in family.frontier.known.motions
        child = node['child']
        assert {motion[p] for p in child['x']} == x and {motion[p] for p in child['o']} == o
        policy = import_module(source + '.strategy')
        sq, child = policy.advance(child, motion.index(move), transport_family)
        q, result = motion[sq], transported(source, motion, child)
    elif mode == 'complete_endpoint':
        import endpoint_third_bypass as endpoint
        if endpoint_family is None:
            raise MissingSourcePolicy('Supply the fully checked endpoint_third_bypass.Family.')
        assert isinstance(endpoint_family, endpoint.Family)
        assert node['child']['x'] == sorted(x) and node['child']['o'] == sorted(o)
        child = endpoint_family.advance(node['child'], move)
        q, result = child['reply'], wrap('endpoint', child)
    else:
        assert mode in ('complete_legacy_entry', 'complete_handoff')
        raise MissingSourcePolicy('Continue the complete source policy or permanent component certificate named by this entry.')
    assert q is None or type(q) is int and q in BOARD - xx - o
    assert result['x'] == sorted(xx) and result['o'] == sorted(o if q is None else o | {q})
    return q, result


def verify(path=DATA, *, node='node'):
    began = time.monotonic()
    family = Family(path, node=node)
    replies, bindings, routes = Counter(), 0, Counter()
    retimed = pair_calls = early_calls = endpoint_entries = 0
    missing_legacy = missing_endpoint = False
    for x in sorted(family.thirds):
        root = known.cells(x)
        q, state = family.third_entry(root)
        replies[str(q)] += 1
        free = BOARD - set(root) - set(state['o'])
        assert len(free) == 119
        for move in sorted(free):
            binding = family.third_child_source(root, move)
            assert binding['target'] == sorted(set(root) | {move})
            assert binding['o_before'] == state['o']
            if x in family.added and binding['source'] == 'endpoint_third_bypass':
                endpoint_entries += 1
                if not missing_endpoint:
                    try:
                        advance(state, move, family)
                    except MissingSourcePolicy:
                        missing_endpoint = True
                    else:
                        raise AssertionError('The endpoint proof Family must be supplied explicitly')
            else:
                answer, child = advance(state, move, family)
                assert answer == binding['reply'] and child['x'] == binding['target']
                assert child['o'] == binding['o_after']
                if binding['kind'] == 'commuted_fourth_binding':
                    original = family.frontier.fourth_entry(binding['target'])
                    changed = family.retime_fourth_answer(root, move, original)
                    assert changed[1] is original[1]
                    retimed += 1
                elif x in family.added and binding['source'] == 'two_round_121':
                    pair_calls += 1
                elif x in family.added and binding['source'] == 'early124_121':
                    for xp in sorted(BOARD - set(child['x']) - set(child['o'])):
                        oq, later = advance(child, xp, family)
                        assert later['x'] == sorted(set(child['x']) | {xp})
                        assert later['o'] == sorted(set(child['o']) | {oq})
                        early_calls += 1
                elif child['mode'] == 'complete_legacy_entry' and not missing_legacy:
                    xp = min(BOARD - set(child['x']) - set(child['o']))
                    try:
                        advance(child, xp, family)
                    except MissingSourcePolicy:
                        missing_legacy = True
                    else:
                        raise AssertionError('A missing legacy callback was fabricated')
            if x in family.added:
                routes[binding['source']] += 1
            bindings += 1
    assert replies == {'0': 1, '4': 8, '91': 274} and bindings == 33677
    assert routes == {'early_third_bypass': 354, 'early124_121': 3, 'two_round_121': 357,
                      'early91': 236, 'early91_exception': 2, 'endpoint_third_bypass': 119}
    assert (retimed, pair_calls, early_calls, endpoint_entries) == (354, 357, 351, 119)
    assert missing_legacy and missing_endpoint
    # Public metadata must not expose cached lists or internal source records.
    root = (1, 8, 16)
    before = family.third_entry(root)
    changed = family.third_entry(root)
    changed[1]['entry']['target'].append(999)
    assert family.third_entry(root) == before
    a = family.third_child_source(root, 91)
    b = family.third_child_source(root, 91)
    b['mapping'][0] = 999
    assert family.third_child_source(root, 91) == a
    family.pin_check()
    return {'format': FORMAT, 'complete_source_entry_union': True,
            'fourth_roots': 45806, 'main_fifth_roots': 41821, 'third_roots': 283,
            'frontier_third_roots': 274, 'early_third_roots': 267, 'overlap': 258,
            'added_roots': [list(x) for x in EXTRA_ROOTS],
            'fourth_sha256': known.set_digest(family.entries),
            'third_sha256': known.set_digest(family.thirds),
            'actual_O3_replies': dict(replies), 'actual_X4_bindings': bindings,
            'added_source_bindings': dict(routes), 'retimed_inner_states_preserved': retimed,
            'actual_pair121_O4_calls': pair_calls, 'actual_early124_O5_calls': early_calls,
            'endpoint_complete_controller_bindings': endpoint_entries,
            'unresolved_one_child_entries': 469, 'unresolved_missing_cells': {'4': 453, '120': 16},
            'maximum_ordinary_round': 10, 'source_premises_bound_by_bytes': True,
            'prior_267_selector_reconstructed': True, 'prior_frontier_reconstructed': True,
            'old_source_archives_replayed_here': False, 'missing_policy_boundaries_tested': True,
            'returned_metadata_isolated': True, 'complete_default_game_policy_exported': False,
            'new_source_certificates_claimed': False, 'new_complete_second_roots_claimed': False,
            'lean_source_policy_bridge_proved': False, 'empty_board_solution_claimed': False,
            'data_sha256': family.data_sha256, 'code_sha256': known.file_hash(Path(__file__)),
            'seconds': round(time.monotonic() - began, 3)}


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--report', type=Path)
    parser.add_argument('--node', default='node')
    args = parser.parse_args()
    result = verify(node=args.node)
    text = json.dumps(result, indent=2, sort_keys=True) + '\n'
    if args.report:
        args.report.write_text(text)
    print(text, end='')
