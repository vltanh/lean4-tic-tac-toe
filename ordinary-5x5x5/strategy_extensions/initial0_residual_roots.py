"""Complete fifth-move roots via shared 113-position interception sources.

The small source is freshly replayed from literal supports only. The other
branches use the existing complete initial0_normal theorem as an explicit
hash-bound dependency; its large source coverage is not replayed here.
"""
from collections import Counter
from functools import cache
from pathlib import Path
import hashlib
import json
import sys

if not __debug__:
    raise RuntimeError('Run the residual-root checker with assertions enabled.')

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path[:0] = [str(HERE), str(CASE)]
from three_round.verify import unique_object, local_setup
from threat_closure_geometry import BOARD, LINES, O4
from threat_closure_corner_family import OneVariableSource
from threat_closure_replay import (won, live_bound, check_policy,
    policy_from_certificate, policy_reply, actual_policy_result)
from initial0_normal import strategy as normal
from initial0_normal import domains as normal_domains

FORMAT = 'initial0-residual-roots-v1'
DATA = HERE/'initial0_residual_roots.json'
BASE = frozenset((19, 20, 24, 120, 124))
PREFIX = BASE-{124}
BEFORE = frozenset((0, 4, 33, 62, 91, 100))
IDENTITY = tuple(range(125))
XY = tuple(25*(p//5 % 5) + 5*(p//25) + p % 5 for p in range(125))
G = tuple(25*(p//25) + 5*(4-p % 5) + 4-p//5 % 5 for p in range(125))
NORMALIZERS = (IDENTITY, XY)
MAPS = tuple(tuple(G[n[p]] for p in range(125)) for n in NORMALIZERS)
BACK = tuple(tuple(mapping.index(p) for p in range(125)) for mapping in MAPS)
NORMAL_MANIFEST_SHA256 = 'ed1af43df0c3807cc919c64e343635f4db9101f2c6ecd91e854dbe1d4a060a32'
NORMAL_REPLAY_SHA256 = '4b3bd0347a11d524b73a2311c5f5ff646552d7324f662041be2b519c0b663b59'


def cells(values, size=None):
    assert isinstance(values, (list, tuple, set, frozenset))
    raw = tuple(values)
    assert all(type(p) is int and p in BOARD for p in raw)
    result = frozenset(raw)
    assert len(raw) == len(result) and (size is None or len(result) == size)
    return result


def image(value, mapping):
    return frozenset(mapping[p] for p in value)


def reject_constant(value):
    raise ValueError('Nonfinite JSON number: '+value)


def root_for(anchor, orientation):
    assert type(anchor) is int and anchor in BOARD-BASE-BEFORE
    assert type(orientation) is int and orientation in (0, 1)
    return image(PREFIX | {anchor}, BACK[orientation])


class Family:
    """Check every listed anchor's 113 positions before exposing its policy."""
    def __init__(self, text=None):
        if text is None:
            text = DATA.read_text()
        data = json.loads(text, object_pairs_hook=unique_object, parse_constant=reject_constant)
        assert isinstance(data, dict) and set(data) == {
            'format', 'base_x', 'base_o', 'anchors', 'supports'}
        assert data['format'] == FORMAT and data['base_x'] == sorted(BASE)
        assert data['base_o'] == sorted(BEFORE)
        anchors = cells(data['anchors'])
        assert data['anchors'] == sorted(anchors) and anchors and anchors <= BOARD-BASE-BEFORE
        assert isinstance(data['supports'], list) and data['supports']
        self.anchors = tuple(sorted(anchors))
        slices, footprints = [], []
        for row in data['supports']:
            assert isinstance(row, dict) and set(row) == {'reply', 'certificate'}
            certificate = row['certificate']
            assert isinstance(certificate, list) and len(certificate) == 2
            axis, masks = certificate
            q = row['reply']
            assert type(q) is int and q in BOARD-BASE-BEFORE
            assert type(axis) is int and axis in range(3)
            assert isinstance(masks, list) and len(masks) == 5
            assert all(type(m) is int and 0 <= m < 1 << 25 for m in masks)
            local, _ = local_setup(BEFORE | {q}, axis, tuple(masks))
            assert not local & (BASE | BEFORE | {q})
            slices.append([q, axis, masks])
            footprints.append(local | {q})
        assert len({(q, axis, tuple(masks)) for q, axis, masks in slices}) == len(slices)
        self.sources, self.roots = {}, {}
        for anchor in self.anchors:
            eligible = [row for row, footprint in zip(slices, footprints) if anchor not in footprint]
            source = OneVariableSource({'base_x': sorted(BASE | {anchor}),
                'base_o': sorted(BEFORE), 'slices': eligible, 'components': []})
            assert len(source.variables) == len(source.selected) == 113
            assert all(kind == 'slice' for kind, _ in source.selected.values())
            assert not source.continuations
            self.sources[anchor] = source
            for orientation in (0, 1):
                root = root_for(anchor, orientation)
                assert len(root) == 5 and not root & O4 and live_bound(root, O4) <= 2
                assert root not in self.roots
                self.roots[root] = anchor, orientation
        assert len(self.roots) == 2*len(self.anchors)
        self.literal_supports = len(slices)
        self.maximum_local_support = max(mask.bit_count() for _, _, masks in slices for mask in masks)


@cache
def default_family():
    return Family()


class LazyNormalFamily:
    """Load the completed normal source only when its actual lookup is needed."""
    def __init__(self):
        self.value = None

    def __getattr__(self, name):
        if self.value is None:
            self.value = normal.Family()
        return getattr(self.value, name)


@cache
def normal_family():
    return LazyNormalFamily()


def map_policy(policy, mapping):
    x, o = image(cells(policy['x']), mapping), image(cells(policy['o']), mapping)
    if policy['kind'] == 'permanent':
        result = {'kind': 'permanent', 'x': sorted(x), 'o': sorted(o),
                  'components': [[sorted(mapping[p] for p in target) for target in group]
                                 for group in policy['components']]}
        check_policy(result)
        return result
    assert policy['kind'] in ('OWIN', 'DRAW')
    if policy['kind'] == 'OWIN':
        assert won(o)
    else:
        assert x | o == BOARD
    return {'kind': policy['kind'], 'x': sorted(x), 'o': sorted(o)}


def adopt_normal(reply, source, orientation, anchor):
    """Transport an actual normal-controller reply and its full continuation."""
    back = BACK[orientation]
    x, o = image(cells(source['x']), back), image(cells(source['o']), back)
    actual_reply = None if reply is None else back[reply]
    if source['mode'] == 'handoff':
        certificate = normal.image_certificate(source['certificate'], back)
        return actual_policy_result(actual_reply, policy_from_certificate(x, o, certificate))
    if source['mode'] in ('OWIN', 'DRAW'):
        if source['mode'] == 'OWIN':
            assert won(o)
        else:
            assert x | o == BOARD
        return actual_reply, {'kind': source['mode'], 'x': sorted(x), 'o': sorted(o)}
    return actual_reply, {'kind': 'normal_source', 'orientation': orientation, 'anchor': anchor,
                         'x': sorted(x), 'o': sorted(o), 'source': source}


def start(x5, family=None):
    """Play O5 at 24, or at 104 for an x/y-reflected root."""
    x = cells(x5, 5)
    book = default_family() if family is None else family
    assert x in book.roots and not x & O4 and live_bound(x, O4) <= 2
    anchor, orientation = book.roots[x]
    reply = NORMALIZERS[orientation][24]
    assert reply in BOARD-x-O4
    return reply, {'kind': 'await_X6', 'orientation': orientation, 'anchor': anchor,
                   'x': sorted(x), 'o': sorted(O4 | {reply})}


def advance(node, xp, family=None, normal_source_family=None):
    """Consume one legal X move and return exactly one actual O response."""
    x, o = cells(node['x']), cells(node['o'])
    assert len(x) == len(o) and not x & o and not won(x) and not won(o)
    assert type(xp) is int and xp in BOARD-x-o
    if node['kind'] == 'permanent':
        return actual_policy_result(*policy_reply(node, xp))
    xx = x | {xp}
    assert not won(xx)
    orientation = node['orientation']
    assert type(orientation) is int and orientation in (0, 1)
    mapping, back = MAPS[orientation], BACK[orientation]
    anchor = node['anchor']
    assert type(anchor) is int and anchor in BOARD-BASE-BEFORE
    if node['kind'] == 'await_X6':
        norm = NORMALIZERS[orientation]
        assert x == root_for(anchor, orientation) and o == O4 | {norm[24]}
        assert live_bound(xx, o) <= 3
        if xp == norm[100]:
            reply = norm[124]
            assert image(xx, mapping) == BASE | {anchor} and image(o | {reply}, mapping) == BEFORE
            kind = 'small_wait'
        else:
            reply = norm[100]
            assert normal_domains.B <= image(xx, mapping)
            assert image(o | {reply}, mapping) == normal_domains.C
            assert live_bound(image(xx, mapping), normal_domains.C) <= 3
            kind = 'normal_wait'
        assert reply in BOARD-xx-o
        return reply, {'kind': kind, 'orientation': orientation, 'anchor': anchor,
                       'x': sorted(xx), 'o': sorted(o | {reply})}
    if node['kind'] == 'small_wait':
        assert image(x, mapping) == BASE | {anchor} and image(o, mapping) == BEFORE
        book = default_family() if family is None else family
        assert anchor in book.sources
        q, policy = book.sources[anchor].policy(image(xx, mapping))
        assert policy['kind'] in ('permanent', 'OWIN')
        reply, child = back[q], map_policy(policy, back)
    else:
        nf = normal_family() if normal_source_family is None else normal_source_family
        if node['kind'] == 'normal_wait':
            assert len(x) == 6 and image(o, mapping) == normal_domains.C
            virtual = image(xx, mapping)
            assert normal_domains.B <= virtual and len(virtual) == 7 and not won(virtual)
            q, source = normal.start(virtual, nf)
        else:
            assert node['kind'] == 'normal_source'
            assert cells(node['source']['x']) == image(x, mapping)
            assert cells(node['source']['o']) == image(o, mapping)
            q, source = normal.advance(node['source'], mapping[xp], nf)
        reply, child = adopt_normal(q, source, orientation, anchor)
    assert reply in BOARD-xx-o
    assert cells(child['x']) == xx and cells(child['o']) == o | {reply}
    assert len(child['o']) <= 10
    return reply, child


def normal_dependency():
    """Hash-bind the previously complete normal theorem; do not replay coverage."""
    root = CASE/'initial0_normal'
    assert hashlib.sha256((root/'manifest.json').read_bytes()).hexdigest() == NORMAL_MANIFEST_SHA256
    assert hashlib.sha256((root/'source_replay.json').read_bytes()).hexdigest() == NORMAL_REPLAY_SHA256
    manifest, hashes = normal.sources.checked_files()
    report = normal.sources.parse_json((root/'source_replay.json').read_bytes())
    assert report['complete'] and report['complete_composition'] and report['source_coverage_replayed']
    assert report['sources']['fresh_table_hall_and_matchings'] == 13351949
    assert manifest['base_x'] == sorted(normal_domains.B)
    assert manifest['base_o'] == sorted(normal_domains.C) and manifest['maximum_round'] == 10
    assert manifest['nonwinning_positions'] == 7160125
    return {'name': 'initial0_normal', 'nonwinning_positions': 7160125,
            'maximum_round': 10, 'manifest_sha256': NORMAL_MANIFEST_SHA256,
            'prior_full_replay_sha256': NORMAL_REPLAY_SHA256,
            'archive_sha256': manifest['archive']['sha256'],
            'bound_files_checked': len(hashes), 'source_coverage_replayed_here': False}


def verify():
    for mapping, back in zip(MAPS, BACK):
        assert set(mapping) == BOARD and set(back) == BOARD
        assert all(back[mapping[p]] == p for p in BOARD)
        assert {image(line, mapping) for line in LINES} == set(LINES)
        assert image(O4, mapping) == O4
    assert root_for(2, 0) == {0, 1, 14, 20, 120}
    assert root_for(2, 1) == {0, 1, 54, 100, 120}
    assert root_for(52, 0) == {0, 1, 20, 64, 120}
    assert root_for(52, 1) == {0, 1, 64, 100, 120}
    assert root_for(102, 0) == {0, 1, 20, 114, 120}
    assert root_for(102, 1) == {0, 1, 74, 100, 120}
    assert image(O4 | {24, 100}, G) == normal_domains.C
    assert image(O4 | {24, 124}, G) == BEFORE
    assert normal_domains.B == {19, 24, 120}
    dependency = normal_dependency()
    family, counts = Family(), Counter()
    canonical_positions = set()
    for anchor, source in family.sources.items():
        assert live_bound(BASE | {anchor}, BEFORE) <= 3
        counts['canonical_source_positions'] += len(source.selected)
        canonical_positions.update(source.x | {xp} for xp in source.variables)
    for root, (anchor, orientation) in family.roots.items():
        assert live_bound(root, O4) <= 2
        q5, initial = start(root, family)
        assert q5 == NORMALIZERS[orientation][24]
        choices = sorted(BOARD-root-cells(initial['o']))
        assert len(choices) == 115
        for x6 in choices:
            q6, child = advance(initial, x6, family)
            xx, oo = cells(child['x']), cells(child['o'])
            assert xx == root | {x6} and oo == cells(initial['o']) | {q6}
            counts['actual_X6_branches'] += 1
            if child['kind'] == 'normal_wait':
                virtual = image(xx, MAPS[orientation])
                assert normal_domains.B <= virtual and not virtual & normal_domains.C
                assert len(virtual) == 6 and live_bound(virtual, normal_domains.C) <= 3
                # One further X mark gives at most four on any live carrier.
                # This certifies all113 nextX7 choices without a pair census.
                counts['normal_O6_entries'] += 1
                counts['normal_X7_choices_certified_by_bound'] += 113
                continue
            assert child['kind'] == 'small_wait'
            counts['small_O6_entries'] += 1
            for x7 in sorted(BOARD-xx-oo):
                q7, permanent = advance(child, x7, family)
                assert permanent['kind'] == 'permanent'
                check_policy(permanent)
                assert cells(permanent['x']) == xx | {x7}
                assert cells(permanent['o']) == oo | {q7}
                counts['actual_direct_O7_handoffs'] += 1
                future = sorted(BOARD-cells(permanent['x'])-cells(permanent['o']))
                assert len(future) == 111
                for x8 in (future[0], future[-1]):
                    q8, later = advance(permanent, x8, family)
                    assert cells(later['x']) == cells(permanent['x']) | {x8}
                    assert cells(later['o']) == cells(permanent['o']) | {q8}
                    if later['kind'] == 'permanent':
                        check_policy(later)
                    else:
                        assert later['kind'] == 'OWIN' and won(cells(later['o']))
                    counts['later_actual_policy_replies'] += 1
        counts['complete_fifth_roots'] += 1

    # Genuine calls to the normal controller; each chosen X8 refuses its
    # real counter. Thus no source table lookup is needed in these fixtures.
    class NoLookupNeeded:
        def __getattr__(self, name):
            raise AssertionError('Unexpected lookup in counter fixture: '+name)
    for root, (anchor, orientation) in family.roots.items():
        _, initial = start(root, family)
        fixture = None
        for x6 in sorted(BOARD-root-cells(initial['o'])):
            _, entry = advance(initial, x6, family)
            if entry['kind'] != 'normal_wait':
                continue
            for x7 in sorted(BOARD-cells(entry['x'])-cells(entry['o'])):
                virtual = image(cells(entry['x']) | {x7}, MAPS[orientation])
                if not virtual & {31, 93} and live_bound(virtual, normal_domains.C) <= 3:
                    fixture = entry, x7
                    break
            if fixture is not None:
                break
        assert fixture is not None
        entry, x7 = fixture
        q, node = advance(entry, x7, family, NoLookupNeeded())
        assert q == BACK[orientation][31] and node['kind'] == 'normal_source'
        endpoint = BACK[orientation][93]
        x8 = min(BOARD-cells(node['x'])-cells(node['o'])-{endpoint})
        q, node = advance(node, x8, family, NoLookupNeeded())
        assert q == endpoint and node['kind'] == 'OWIN' and won(cells(node['o']))
        counts['actual_normal_counter_wins'] += 1
    n = len(family.anchors)
    assert len(canonical_positions) == 113*n-n*(n-1)//2
    assert counts == {'canonical_source_positions': 113*n, 'actual_X6_branches': 230*n,
                      'normal_O6_entries': 228*n, 'normal_X7_choices_certified_by_bound': 25764*n,
                      'small_O6_entries': 2*n, 'actual_direct_O7_handoffs': 226*n,
                      'later_actual_policy_replies': 452*n, 'complete_fifth_roots': 2*n,
                      'actual_normal_counter_wins': 2*n}
    return {'complete': True, 'anchors': list(family.anchors),
            'roots': [sorted(root) for root in family.roots], **dict(counts),
            'distinct_canonical_source_positions': len(canonical_positions),
            'literal_supports': family.literal_supports, 'literal_bytes': DATA.stat().st_size,
            'literal_sha256': hashlib.sha256(DATA.read_bytes()).hexdigest(),
            'maximum_local_support': family.maximum_local_support, 'maximum_round': 10,
            'small_branch_maximum_round': 7, 'normal_dependency': dependency,
            'saved_coverage_or_matching_used_in_new_source': False,
            'empty_board_solution_claimed': False, 'Lean_formalization_claimed': False}


if __name__ == '__main__':
    print(json.dumps(verify(), indent=2))
