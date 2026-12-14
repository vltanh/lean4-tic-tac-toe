"""A byte-bound union of published opening theorems, not new source proofs.

The selector makes the actual O4 move and names an exact published source
entry. Only the second-pair source has a Python continuation wired here;
other entries deliberately require their named complete source policy.
"""
if not __debug__:
    raise RuntimeError('Run the known-source checker with assertions enabled.')

from collections import Counter
from functools import lru_cache
from itertools import combinations, permutations, product
from math import comb
from pathlib import Path
import argparse
import base64
import hashlib
import json
import resource
import sys
import time

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path[:0] = [str(CASE), str(HERE)]
DATA = HERE / 'opening_known_sources.json'
FORMAT = 'opening-known-sources-v1'
BOARD = frozenset(range(125))
BIT = tuple(1 << p for p in range(125))
O2 = frozenset((33, 62))
O3 = frozenset((33, 62, 91))
K = O3 | {4}
A = frozenset((1, 120))
SECOND_X = frozenset((1, 121))
SECOND_O4 = frozenset((0, 31, 62, 124))
OPPOSITE_X = frozenset((0, 1, 121, 124))
OPPOSITE_O4 = frozenset((4, 31, 62, 120))


def points(raw, size=None):
    assert isinstance(raw, (list, tuple, set, frozenset))
    values = tuple(raw)
    assert all(type(p) is int and p in BOARD for p in values)
    result = frozenset(values)
    assert len(result) == len(values) and (size is None or len(result) == size)
    return result


def mask(raw):
    return sum(BIT[p] for p in raw)


def cells(value):
    result = []
    while value:
        low = value & -value
        result.append(low.bit_length() - 1)
        value ^= low
    return tuple(result)


def image(value, motion):
    return mask(motion[p] for p in cells(value))


def set_digest(values):
    return hashlib.sha256('\n'.join(sorted(
        ','.join(map(str, cells(x))) for x in values)).encode()).hexdigest()


def file_hash(path):
    answer = hashlib.sha256()
    with path.open('rb') as source:
        for block in iter(lambda: source.read(1 << 20), b''):
            answer.update(block)
    return answer.hexdigest()


def unique_object(pairs):
    result = dict(pairs)
    assert len(result) == len(pairs), 'Duplicate JSON key'
    return result


def reject_constant(value):
    raise ValueError('Nonfinite JSON value: ' + value)


def read_json(path, limit=2 << 20):
    assert path.stat().st_size <= limit
    return json.loads(path.read_text(), object_pairs_hook=unique_object,
                      parse_constant=reject_constant)


@lru_cache(maxsize=1)
def geometry():
    # Generate lines from their endpoints, independently of the source kernels.
    lines = set()
    for a in range(125):
        u = (a // 25, a // 5 % 5, a % 5)
        for b in range(a + 1, 125):
            v = (b // 25, b // 5 % 5, b % 5)
            delta = tuple(y - x for x, y in zip(u, v))
            if any(d not in (-4, 0, 4) for d in delta):
                continue
            lines.add(mask(25 * (u[0] + t * delta[0] // 4)
                           + 5 * (u[1] + t * delta[1] // 4)
                           + u[2] + t * delta[2] // 4 for t in range(5)))
    assert len(lines) == 109 and all(x.bit_count() == 5 for x in lines)
    motions = set()
    for ranks in permutations(range(5)):
        if any(ranks[4-i] != 4-ranks[i] for i in range(5)):
            continue
        for axes in permutations(range(3)):
            for flips in range(8):
                mapping = []
                for p in range(125):
                    xyz = (p // 25, p // 5 % 5, p % 5)
                    q = [4-ranks[xyz[a]] if flips >> j & 1 else ranks[xyz[a]]
                         for j, a in enumerate(axes)]
                    mapping.append(25*q[0] + 5*q[1] + q[2])
                motions.add(tuple(mapping))
    motions = tuple(sorted(motions))
    assert len(motions) == 192
    inverses = []
    for motion in motions:
        assert set(motion) == BOARD and motion[62] == 62
        assert {image(line, motion) for line in lines} == lines
        inverse = [0] * 125
        for p, q in enumerate(motion):
            inverse[q] = p
        inverses.append(tuple(inverse))
    stabilizer = tuple(i for i, m in enumerate(motions)
                       if image(mask(O3), m) == mask(O3))
    assert len(stabilizer) == 24
    return tuple(sorted(lines)), motions, tuple(inverses), stabilizer


def won(x):
    return any(x & line == line for line in geometry()[0])


def quiet(x, o):
    return all(line & o or (line & x).bit_count() < 4 for line in geometry()[0])


def validate_pins(data):
    pins = data['source_pins']
    assert isinstance(pins, dict) and pins
    for relative, meta in pins.items():
        path = Path(relative)
        assert not path.is_absolute() and '..' not in path.parts and '\\' not in relative
        assert set(meta) == {'bytes', 'sha256'}
        assert type(meta['bytes']) is int and meta['bytes'] >= 0
        assert isinstance(meta['sha256'], str) and len(meta['sha256']) == 64
        target = CASE / path
        assert CASE.resolve() in target.resolve().parents
        assert target.is_file() and target.stat().st_size == meta['bytes'], relative
        assert file_hash(target) == meta['sha256'], 'Source bytes: ' + relative


def baseline_fifths(data):
    source = read_json(HERE / 'initial0_prefix_reuse.json')
    b = data['baseline_fifths']
    assert set(b) == {'encoding', 'variables', 'total', 'count', 'set_sha256', 'bits'}
    variables = tuple(sorted(BOARD - A - K))
    assert b['variables'] == list(variables) and len(variables) == 119
    assert b['encoding'] == 'base64-lsb-colex-three' and b['total'] == comb(119, 3)
    assert b['count'] == source['fifth']['complete'] == 41821
    assert b['set_sha256'] == source['fifth']['exact_set_sha256']
    assert source['complete_source_policies_are_explicit_premises'] is True
    assert source['maximum_ordinary_round'] == 10
    raw = base64.b64decode(b['bits'], validate=True)
    assert len(raw) == (b['total'] + 7) // 8
    assert not (raw[-1] >> (b['total'] % 8 or 8))
    answer = set()
    fixed = mask(A)
    for c in range(2, len(variables)):
        for z in range(1, c):
            offset = comb(z, 2) + comb(c, 3)
            for a in range(z):
                i = a + offset
                if raw[i // 8] >> (i % 8) & 1:
                    answer.add(fixed | BIT[variables[a]] | BIT[variables[z]] | BIT[variables[c]])
    assert len(answer) == 41821 and set_digest(answer) == b['set_sha256']
    assert all(x.bit_count() == 5 and not x & mask(K) and not won(x) for x in answer)
    return answer, source


class Family:
    """Source-entry selector; no cached coverage status certifies a new position."""
    def __init__(self, path=DATA):
        self.path = Path(path)
        self.input_sha256 = file_hash(self.path)
        self.data = data = read_json(self.path)
        assert set(data) == {'format', 'source_pins', 'baseline_fifths', 'expected',
                             'new_entries', 'third_roots'}
        assert data['format'] == FORMAT
        assert set(data['expected']) == {'baseline_fourth_sha256', 'fourth_count',
                                        'fourth_sha256', 'third_count', 'third_sha256'}
        assert all(type(data['expected'][k]) is int for k in ('fourth_count', 'third_count'))
        assert isinstance(data['new_entries'], list)
        for row in data['new_entries']:
            assert set(row) == {'x4', 'source', 'motion', 'source_x4', 'reply'}
            assert row['x4'] == sorted(points(row['x4'], 4))
            assert row['source_x4'] == sorted(points(row['source_x4'], 4))
            assert type(row['motion']) is int and row['motion'] in range(192)
            assert type(row['reply']) is int and row['reply'] in BOARD
            assert row['source'] in ('endpoint_four', 'two_round_121.normal_x5')
        validate_pins(data)
        self.lines, self.motions, self.inverses, self.stabilizer = geometry()
        fifths, prior = baseline_fifths(data)
        self.fifths = fifths
        self.entries = {}
        counts = Counter()
        counter = set()
        for x in fifths:
            parent = x ^ BIT[120]
            if quiet(parent, mask(K)):
                counter.add(parent)
            for p in cells(x & ~mask(A)):
                counts[x ^ BIT[p]] += 1
        all_children = {x for x, n in counts.items() if n == 117}
        assert len(counter) == 41813 and len(all_children) == 712
        assert not counter & all_children
        for x in all_children:
            assert quiet(x, mask(K))
            assert all(x | BIT[p] in fifths for p in BOARD if not (x | mask(K)) & BIT[p])
        regular = counter | all_children
        identity = self.motions.index(tuple(range(125)))
        for x in regular:
            self.entries[x] = ('baseline', identity)
        for mi in self.stabilizer:
            m = self.motions[mi]
            for source_x in regular:
                actual = image(source_x, m)
                if actual & BIT[1]:
                    self.entries.setdefault(actual, ('baseline', mi))
        assert len(regular) == 42525 and len(self.entries) == 45124
        assert set_digest(self.entries) == prior['fourth']['exact_set_sha256']
        for x in ({1,4,20,120}, {1,4,100,120}):
            assert mask(x) not in self.entries
            self.entries[mask(x)] = ('endpoint20_prefix', identity)
        self.baseline = frozenset(self.entries)
        assert len(self.baseline) == 45126
        assert set_digest(self.baseline) == data['expected']['baseline_fourth_sha256']

        def add(x, source, mi):
            assert x.bit_count() == 4 and x & BIT[1] and not x & mask(O3)
            self.entries.setdefault(x, (source, mi))

        for mi in self.stabilizer:
            m = self.motions[mi]
            required = image(mask({1,57}), m) | BIT[1]
            free = sorted(BOARD - set(cells(required)) - O3)
            for extra in combinations(free, 4-required.bit_count()):
                actual = required | mask(extra)
                name = 'endpoint_four' if actual & BIT[m[4]] else 'generic_four'
                add(actual, name, mi)
        for mi, m in enumerate(self.motions):
            after = image(mask(SECOND_O4), m)
            if mask(O3) & after != mask(O3):
                continue
            required = image(mask(SECOND_X), m) | BIT[1]
            if required & after:
                continue
            free = sorted(BOARD - set(cells(required | after)))
            for extra in combinations(free, 4-required.bit_count()):
                add(required | mask(extra), 'two_round_121.normal_x5', mi)
        for mi, m in enumerate(self.motions):
            after = image(mask(OPPOSITE_O4), m)
            actual = image(mask(OPPOSITE_X), m)
            if mask(O3) & after == mask(O3) and actual & BIT[1] and not actual & after:
                add(actual, 'opposite_121', mi)
        self.new = frozenset(self.entries.keys() - self.baseline)
        new_rows = [self.serialized_entry(x) for x in sorted(self.new)]
        assert new_rows == data['new_entries'], 'New source-entry domain or witness changed'
        actual_counts = Counter(self.entries[x][0] for x in self.new)
        assert actual_counts == {'endpoint_four': 249, 'two_round_121.normal_x5': 313}
        assert len(self.entries) == data['expected']['fourth_count'] == 45688
        assert set_digest(self.entries) == data['expected']['fourth_sha256']
        third_counts = Counter()
        for x in self.entries:
            for p in cells(x & ~BIT[1]):
                third_counts[x ^ BIT[p]] += 1
        self.thirds = frozenset(x for x, n in third_counts.items() if n == 119)
        assert len(self.thirds) == data['expected']['third_count'] == 269
        assert [list(cells(x)) for x in sorted(self.thirds)] == data['third_roots']
        assert set_digest(self.thirds) == data['expected']['third_sha256']
        assert file_hash(self.path) == self.input_sha256

    def serialized_entry(self, x):
        source, mi = self.entries[x]
        source_x = image(x, self.inverses[mi])
        m = self.motions[mi]
        if source in ('baseline', 'generic_four'):
            q = m[4]
        elif source == 'endpoint_four':
            q = m[3 if source_x & BIT[0] else 0]
        elif source == 'endpoint20_prefix':
            q = 0
        else:
            after = image(mask(SECOND_O4 if source == 'two_round_121.normal_x5'
                               else OPPOSITE_O4), m)
            q, = cells(after & ~mask(O3))
        assert q in BOARD - set(cells(x)) - O3
        return {'x4': list(cells(x)), 'source': source, 'motion': mi,
                'source_x4': list(cells(source_x)), 'reply': q}

    def fourth_entry(self, raw):
        x = mask(points(raw, 4))
        assert x & BIT[1] and not x & mask(O3)
        if x not in self.entries:
            raise KeyError('No completed source for this fourth root')
        row = self.serialized_entry(x)
        source, mi = row['source'], row['motion']
        inverse = self.inverses[mi]
        actual_o = mask(O3) | BIT[row['reply']]
        source_o = image(actual_o, inverse)
        source_x = mask(row['source_x4'])
        assert quiet(x, actual_o) and not won(x)
        if source == 'baseline':
            assert source_o == mask(K) and not source_x & mask(K)
            assert (source_x | BIT[120] in self.fifths if not source_x & BIT[120]
                    else all(source_x | BIT[p] in self.fifths
                             for p in BOARD if not (source_x | mask(K)) & BIT[p]))
            entry_mode = 'initial0_prefix_reuse.fifthContinuation'
        elif source == 'generic_four':
            assert mask({1,57}) & source_x == mask({1,57})
            assert source_o == mask(K) and not source_x & BIT[4]
            entry_mode = 'generic_four.post_O4'
        elif source == 'endpoint_four':
            assert mask({1,4,57}) & source_x == mask({1,4,57})
            assert source_o == mask(O3 | {3 if source_x & BIT[0] else 0})
            entry_mode = 'endpoint_four.post_O4'
        elif source == 'endpoint20_prefix':
            assert source_x in (mask({1,4,20,120}), mask({1,4,100,120}))
            assert source_o == mask(O3 | {0})
            entry_mode = 'endpoint20_prefix.post_O4'
        elif source == 'two_round_121.normal_x5':
            assert mask(SECOND_X) & source_x == mask(SECOND_X)
            assert source_o == mask(SECOND_O4)
            entry_mode = 'normal_x5'
        else:
            assert source == 'opposite_121'
            assert source_x == mask(OPPOSITE_X) and source_o == mask(OPPOSITE_O4)
            entry_mode = 'opposite_x5'
        child = {'mode': entry_mode, 'x': row['source_x4'], 'o': list(cells(source_o))}
        return row['reply'], {'mode': 'known_source', 'source': source, 'motion': mi,
                              'x': row['x4'], 'o': list(cells(actual_o)), 'child': child}

    def third_entry(self, raw):
        x = mask(points(raw, 3))
        assert x & BIT[1] and not x & mask(O2)
        if x not in self.thirds:
            raise KeyError('No completed all-children third root')
        assert not x & BIT[91]
        return 91, {'mode': 'await_fourth', 'x': list(cells(x)), 'o': sorted(O3)}


class MissingSourcePolicy(RuntimeError):
    """The theorem entry is complete, but this module has no runtime callback."""


def transport_certificate(certificate, motion):
    if certificate == 'OWIN':
        return certificate
    from three_round.verify import ORIENTED
    axis, masks = certificate
    layer = [p for p in BOARD if ORIENTED[axis][p] % 5 == 0]
    choices = [a for a in range(3)
               if len({ORIENTED[a][motion[p]] % 5 for p in layer}) == 1]
    assert len(choices) == 1
    target, output = choices[0], [0] * 5
    for p in BOARD:
        old = ORIENTED[axis][p]
        if masks[old % 5] >> (old // 5) & 1:
            new = ORIENTED[target][motion[p]]
            output[new % 5] |= 1 << (new // 5)
    return [target, output]


def advance(node, xp, family, source_family=None):
    """Use the actual published second-pair API; other policies fail explicitly.

    This is not a complete default player for every source in the union.
    A source-entry record for an older theorem is not a fabricated callback.
    """
    assert isinstance(family, Family)
    x, o = points(node['x']), points(node['o'])
    assert len(x) == len(o) and not x & o and not won(mask(x)) and not won(mask(o))
    assert type(xp) is int and xp in BOARD - x - o
    actual = x | {xp}
    assert not won(mask(actual))
    if node['mode'] == 'await_fourth':
        assert len(x) == 3 and o == O3 and mask(x) in family.thirds
        return family.fourth_entry(actual)
    assert node['mode'] == 'known_source'
    if node['source'] != 'two_round_121.normal_x5':
        raise MissingSourcePolicy('Supply the complete policy named by source entry: '
                                  + node['source'])
    from two_round_121 import strategy as source
    from three_round.verify import check_cert
    mi, child = node['motion'], node['child']
    assert type(mi) is int and mi in range(192)
    motion, inverse = family.motions[mi], family.inverses[mi]
    assert image(mask(child['x']), motion) == mask(x)
    assert image(mask(child['o']), motion) == mask(o)
    q, result = source.advance(child, inverse[xp], source_family)
    reply = motion[q]
    assert reply in BOARD - actual - o
    assert image(mask(result['x']), motion) == mask(actual)
    assert image(mask(result['o']), motion) == mask(o | {reply})
    if result['mode'] == 'OWIN':
        assert won(mask(o | {reply}))
        return reply, {'mode': 'OWIN', 'x': sorted(actual), 'o': sorted(o | {reply})}
    if result['mode'] == 'handoff':
        certificate = transport_certificate(result['certificate'], motion)
        check_cert(set(actual), set(o | {reply}), certificate)
        return reply, {'mode': 'handoff', 'x': sorted(actual), 'o': sorted(o | {reply}),
                       'certificate': certificate}
    assert not won(mask(o | {reply}))
    return reply, {'mode': 'known_source', 'source': node['source'], 'motion': mi,
                   'x': sorted(actual), 'o': sorted(o | {reply}), 'child': result}


def verify():
    begun = time.monotonic()
    family = Family()
    # Check exact source contracts; these imports do not replay their archives.
    from two_round_121 import domains as second
    from generic_four import verify as generic
    from endpoint_four import verify as endpoint
    from early33_121 import domains as early33
    from opposite_121 import domains as opposite
    assert second.X2 == SECOND_X and second.O2 == {31,62}
    assert generic.X2 == {1,57} and generic.O3 == O3 and generic.O4 == K
    assert generic.B == {1,57,120} and endpoint.B == {1,4,57}
    assert endpoint.O3 == O3 and endpoint.O4 == O3 | {0}
    assert endpoint.O5 == O3 | {0,124}
    assert second.NORMAL_O4 == SECOND_O4
    assert second.A == {1,93,121} and early33.O4 == SECOND_O4
    assert opposite.BASE == OPPOSITE_X and opposite.O4 == OPPOSITE_O4
    assert all(line & mask(SECOND_O4) or (line & mask(SECOND_X)).bit_count() <= 1
               for line in family.lines)
    assert not any(mask({1,57}) & line == mask({1,57}) for line in family.lines)
    assert not any(mask({1,4,57}) & line == mask({1,4,57}) for line in family.lines)
    counts = Counter()
    reply_counts = Counter()
    missing_callback_checked = False
    for x in sorted(family.new):
        q, node = family.fourth_entry(cells(x))
        counts[node['source']] += 1
        reply_counts[q] += 1
        m, inverse = family.motions[node['motion']], family.inverses[node['motion']]
        before = mask(O3) | BIT[q]
        assert image(mask(node['child']['o']), m) == before
        assert quiet(x, before)
        for xp in sorted(BOARD - set(cells(x | before))):
            actual = x | BIT[xp]
            assert not won(actual)
            canonical = image(actual, inverse)
            assert canonical == mask(node['child']['x']) | BIT[inverse[xp]]
            counts['actual_X5_bindings'] += 1
            if node['source'] == 'two_round_121.normal_x5':
                reply, child = advance(node, xp, family)
                assert mask(child['x']) == actual and mask(child['o']) == before | BIT[reply]
                counts['actual_published_O5_calls'] += 1
                counts['normal_O5_' + child['mode']] += 1
            else:
                # Endpoint_four is a proved theorem with no strategy.py API.
                assert node['source'] == 'endpoint_four'
                assert mask({1,4,57}) & canonical == mask({1,4,57})
                assert not canonical & mask(node['child']['o'])
                if not missing_callback_checked:
                    try:
                        advance(node, xp, family)
                    except MissingSourcePolicy:
                        missing_callback_checked = True
                    else:
                        raise AssertionError('A missing source callback was silently supplied')
    assert counts['actual_X5_bindings'] == 562 * 117 == 65754
    assert counts['actual_published_O5_calls'] == 313 * 117 == 36621
    assert missing_callback_checked
    third_bindings = 0
    for x in sorted(family.thirds):
        q, node = family.third_entry(cells(x))
        assert q == 91 and set(node['o']) == O3
        for xp in sorted(BOARD - set(cells(x)) - O3):
            reply, child = advance(node, xp, family)
            assert set(child['x']) == set(cells(x)) | {xp}
            assert set(child['o']) == O3 | {reply}
            assert reply in BOARD - set(child['x']) - O3
            third_bindings += 1
    assert third_bindings == 269 * 119 == 32011
    validate_pins(family.data)
    assert file_hash(DATA) == family.input_sha256
    return {'format': FORMAT, 'complete_source_entry_union': True,
            'baseline_fourth_roots': 45126, 'added_fourth_roots': 562,
            'fourth_roots': 45688, 'fourth_sha256': set_digest(family.entries),
            'third_roots': 269, 'third_sha256': set_digest(family.thirds),
            'third_O2': sorted(O2), 'actual_O3_reply': 91,
            'actual_X4_bindings': third_bindings, 'new_entry_checks': dict(counts),
            'new_actual_O4_replies': dict(sorted(reply_counts.items())),
            'generated_lines': 109, 'generated_motions': 192, 'O3_stabilizer': 24,
            'published_source_fourth_domains': {'generic_four': 7021,
                'endpoint_four': 119, 'two_round_121.normal_x5': 7021,
                'opposite_121': 1},
            'maximum_ordinary_round_from_source_premises': 10,
            'source_premises_bound_by_bytes': True,
            'old_source_archives_replayed_here': False,
            'new_source_certificates_claimed': False,
            'complete_default_game_policy_exported': False,
            'executable_callback': 'two_round_121.strategy.advance at normal_x5',
            'other_source_entries_require_their_complete_policy': True,
            'new_complete_second_roots_claimed': False,
            'lean_source_policy_bridge_proved': False, 'empty_board_solution_claimed': False,
            'data_sha256': family.input_sha256,
            'seconds': round(time.monotonic() - begun, 3),
            'peak_rss_kib': resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    soft, hard = resource.getrlimit(resource.RLIMIT_AS)
    cap = 512 << 20
    resource.setrlimit(resource.RLIMIT_AS,
                       (min(soft, cap) if soft != resource.RLIM_INFINITY else cap, hard))
    try:
        result = verify()
        text = json.dumps(result, indent=2) + '\n'
        if args.report:
            args.report.write_text(text)
        print(text, end='')
    finally:
        resource.setrlimit(resource.RLIMIT_AS, (soft, hard))


if __name__ == '__main__':
    main()
