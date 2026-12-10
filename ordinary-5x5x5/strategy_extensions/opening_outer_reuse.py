"""Actual replies for 13,094 early and 716 delayed preplayed-O5=0 positions.

Only 22 of the delayed positions were still pending in quiet_setup. The
complete public source theorem is an explicit, hash-bound premise.
"""
if not __debug__:
    raise RuntimeError('Run with assertions enabled.')

from pathlib import Path
import hashlib
import sys

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path[:0] = [str(HERE), str(CASE)]
import opening_outer_reuse_domains as d
from alternate_corner_prefix import sources
from corner_normal.strategy import image_certificate
from three_round import verify as v

SOURCE_REPORT_SHA256 = 'ad0ddb03ce65643703f42a15072261b81f7dd68bb48295c275513a5df07d264c'
NAMES = ('outer124', 'outer110', 'outer94', 'outer16', 'startup', 'startup48', 'startup96')
OWN_FILES = ('opening_outer_reuse.py', 'opening_outer_reuse_domains.py',
             'opening_outer_reuse_verify.py', 'opening_outer_reuse.json',
             'opening_outer_reuse_source.json', 'opening_outer_reuse.md')


def source_dependency():
    """Bind the completed full public replay; do not rerun its source coverage."""
    path = HERE/'opening_outer_reuse_source.json'
    raw = path.read_bytes()
    assert len(raw) < 1 << 20 and hashlib.sha256(raw).hexdigest() == SOURCE_REPORT_SHA256
    report = sources.parse_json(raw)
    assert report['complete'] and report['verification_mode'] == 'full'
    assert report['source_coverage_replayed'] and report['complete_dependencies_replayed']
    assert report['initial_roots'] == 6783 and report['maximum_round'] == 10
    proof = report['sources']
    assert proof['outer_nonwinning'] == 246902 and proof['outer_winning_exclusions'] == 3
    assert proof['outer_direct_h7'] == 246880 and proof['outer_deferred_h7'] == 22
    assert proof['outer_h8_source_positions'] == 6438 and proof['outer_actual_h8_bindings'] == 2442
    assert proof['startup_h7_positions'] == 6441 and proof['startup_direct_h7'] == 6439
    assert proof['startup_deferred_h7'] == 2 and proof['startup_h8_positions'] == 222
    assert proof['maximum_source_round'] == 8 and proof['source_coverage_replayed']
    hashes = {}
    for name, digest in report['source_and_code_hashes'].items():
        relative = Path(name)
        assert not relative.is_absolute() and '..' not in relative.parts
        assert hashlib.sha256((CASE/relative).read_bytes()).hexdigest() == digest, name
        hashes[name] = digest
    return {'full_source_report_sha256': SOURCE_REPORT_SHA256,
            'complete_source_theorem': 'alternate_corner_prefix',
            'source_coverage_replayed': False, 'maximum_reused_source_round': 8}, hashes


def literal_book():
    raw = (HERE/'opening_outer_reuse.json').read_bytes()
    assert len(raw) < 1 << 16
    data = sources.parse_json(raw)
    assert set(data) == {'format', 'late_collisions'}
    assert data['format'] == 'five-cube-opening-outer-reuse-v1'
    assert isinstance(data['late_collisions'], list) and len(data['late_collisions']) == 12
    result = {}
    for row in data['late_collisions']:
        assert set(row) == {'x7', 'hole', 'reply', 'certificate'}
        x = d.cells(row['x7'])
        h, q = row['hole'], row['reply']
        assert type(h) is int and type(q) is int
        assert (x, h) in d.literal_domain() and (x, h) not in result
        assert q in d.BOARD-x-d.O5-{h}
        result[x, h] = q, row['certificate']
    assert set(result) == set(d.literal_domain())
    return result


class Family:
    def __init__(self):
        self.dependency, self.source_hashes = source_dependency()
        manifest, public_hashes = sources.checked_files()
        self.source_hashes.update({'alternate_corner_prefix/'+name: digest
                                   for name, digest in public_hashes.items()})
        archive = sources.Archive(manifest)
        self.tables = {name: sources.Table(name, archive) for name in NAMES}
        self.parents = {name: self.tables[name] for name in ('outer124', 'startup')}
        self.later = {'outer124': sources.outer_bindings(self.tables['outer124'],
                       {name: self.tables[name] for name in ('outer110', 'outer94', 'outer16')})}
        sources.startup_bindings(self.tables['startup'],
                                {h: self.tables['startup'+str(h)] for h in (48, 96)})
        self.later['startup'] = {
            self.tables['startup'].index(x): ('startup'+str(h), h)
            for x, h in sources.STARTUP_LATE.items()}
        assert len(self.later['outer124']) == 22 and len(self.later['startup']) == 2
        assert self.parents['outer124'].base == d.SOURCE_B
        assert self.parents['outer124'].before == d.SOURCE_O
        assert self.parents['startup'].base == d.STARTUP
        assert self.parents['startup'].before == d.STARTUP_O
        self.literal = literal_book()

    def descriptor(self, name, x7):
        assert name in self.parents
        x = d.cells(x7)
        assert len(x) == 7 and not d.won(x)
        parent = self.parents[name]
        index = parent.index(x)
        token = parent.tokens[index]
        if token == sources.LATE:
            label, q = self.later[name][index]
            return index, token, q, label
        assert 1 <= token <= len(parent.data['supports'])
        final, _, _ = parent.data['supports'][token-1]
        final = d.cells(final)
        q, = final-parent.before
        assert final == parent.before | {q} and q in d.BOARD-x-parent.before
        return index, token, q, None


def terminal(x, o, certificate):
    assert len(x) == len(o) <= 8 and not x & o and not d.won(x)
    v.check_cert(set(x), set(o), certificate)
    return {'mode': 'handoff', 'x': sorted(x), 'o': sorted(o), 'certificate': certificate}


def source_reply(x7, parent, orientation, family):
    x = d.cells(x7)
    mapping, back = d.ALL_MAPS[orientation], d.ALL_BACK[orientation]
    virtual = d.image(x, mapping)
    _, token, q, label = family.descriptor(parent, virtual)
    before = d.image(family.parents[parent].before, back)
    reply = back[q]
    assert reply in d.BOARD-x-before
    if label is None:
        checked_q, certificate = family.parents[parent].find(virtual)
        assert checked_q == q
        return reply, terminal(x, before | {reply}, image_certificate(certificate, back))
    assert token == sources.LATE and d.holes(x, before) == {reply}
    return reply, {'mode': 'outer_reuse_later', 'x': sorted(x), 'o': sorted(before | {reply}),
                   'orientation': orientation, 'label': label}


def accepts_quiet(x6):
    return d.accepts_quiet(x6)


def start(x6):
    """Play actual O6 after O5=0 in the exact 13,094-root quiet domain."""
    x = d.cells(x6)
    parent, orientation, q = d.quiet_choice(x)
    expected_base = d.SOURCE_B if parent == 'outer124' else d.STARTUP
    expected_o = d.SOURCE_O if parent == 'outer124' else d.STARTUP_O
    assert q in d.BOARD-x-d.O5
    assert expected_base <= d.image(x, d.ALL_MAPS[orientation])
    assert d.image(d.O5 | {q}, d.ALL_MAPS[orientation]) == expected_o
    return q, {'mode': 'outer_reuse', 'x': sorted(x), 'o': sorted(d.O5 | {q}),
               'parent': parent, 'orientation': orientation}


def advance(node, xp, family):
    x, o = d.cells(node['x']), d.cells(node['o'])
    assert len(x) == len(o) and not x & o and not d.won(x) and not d.won(o)
    assert type(xp) is int and xp in d.BOARD-x-o
    xx = x | {xp}
    assert not d.won(xx)
    orientation = node['orientation']
    mapping, back = d.ALL_MAPS[orientation], d.ALL_BACK[orientation]
    if node['mode'] == 'outer_reuse':
        assert len(x) == 6 and node['parent'] in family.parents
        assert d.image(o, mapping) == family.parents[node['parent']].before
        return source_reply(xx, node['parent'], orientation, family)
    assert node['mode'] == 'outer_reuse_later' and len(x) == 7
    table = family.tables[node['label']]
    assert node['label'] not in family.parents and d.image(o, mapping) == table.before
    q, certificate = table.find(d.image(xx, mapping))
    reply = back[q]
    assert reply in d.BOARD-xx-o
    return reply, terminal(xx, o | {reply}, image_certificate(certificate, back))


def accepts_delayed(x6, hole):
    x = d.cells(x6)
    return type(hole) is int and (x, hole) in d.all_delayed_domain()


def delayed_start(x6, hole, family):
    """Reply at O7 after actual O6=hole and actual X7=124."""
    x = d.cells(x6)
    assert accepts_delayed(x, hole)
    x7, actual_o6 = x | {124}, d.O5 | {hole}
    assert 124 in d.BOARD-x-actual_o6 and d.holes(x, d.O5) == {hole}
    if (x7, hole) in family.literal:
        q, certificate = family.literal[x7, hole]
        return q, terminal(x7, actual_o6 | {q}, certificate)
    orientation, corner, bound_x7 = d.delayed_domain()[x, hole]
    assert bound_x7 == x7
    virtual_reply, child = source_reply(x7, 'outer124', orientation, family)
    if corner == hole:
        reply = virtual_reply
    else:
        assert virtual_reply == hole and d.holes(x7, d.O5 | {corner}) == {hole}
        reply = corner
    assert reply in d.BOARD-x7-actual_o6
    assert d.cells(child['x']) == x7 and d.cells(child['o']) == actual_o6 | {reply}
    return reply, child


if __name__ == '__main__':
    from opening_outer_reuse_verify import main
    main()
