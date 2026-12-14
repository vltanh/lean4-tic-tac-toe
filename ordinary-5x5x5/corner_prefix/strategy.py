"""Actual ordinary replies from the 117 both-corner fifth-move positions."""
if not __debug__:
    raise RuntimeError('Run with assertions enabled.')

from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
from corner_prefix import domains as d, tables
from corner_normal import strategy as normal
from three_round import verify as v


class Family:
    def __init__(self):
        manifest, _ = tables.checked_files()
        archive = tables.Archive(manifest)
        self.normal = normal.Family()
        self.books, late = tables.load_late10(archive)
        self.main = tables.Table('main', archive)
        self.guards = {q: tables.Table('guard'+str(q), archive) for q in (112, 118)}
        self.later = {name: tables.Table(name, archive, late.get(name, {}))
                      for name in d.later_domains()[0]}
        self.literal = tables.load_literal(archive)

    def main_response(self, x8):
        x = d.cells(x8)
        index = self.main.index(x)
        if index in self.main.late:
            label, q = self.main.late[index]
            source = self.later[label]
            assert d.holes(x, d.E7) == {q} and q in d.BOARD-x-d.E7
            assert source.base <= x and source.before == d.E7 | {q}
            assert len(x-source.base) == source.degree-1
            return q, {'mode': 'later_table', 'label': label,
                       'x': sorted(x), 'o': sorted(d.E7 | {q})}
        assert not d.holes(x, d.E7)
        q, certificate = self.main.find(x)
        return q, continuation(x, d.E7 | {q}, certificate)

    def later_response(self, label, x9):
        x = d.cells(x9)
        source = self.later[label]
        index = source.index(x)
        if index in source.late:
            row = source.late[index]
            q, key = row['reply'], row['book']
            assert row['x'] == sorted(x) and row['o'] == sorted(source.before)
            assert d.holes(x, source.before) == {q} and q in d.BOARD-x-source.before
            book = self.books[key]
            assert book['x'] == sorted(x) and book['o'] == sorted(source.before | {q})
            return q, {'mode': 'late_book', 'book': key,
                       'x': sorted(x), 'o': sorted(source.before | {q})}
        q, certificate = source.find(x)
        return q, continuation(x, source.before | {q}, certificate)

    def guard(self, x8, o7):
        x, o = d.cells(x8), d.cells(o7)
        assert len(x) == 8 and len(o) == 7 and d.B | {93} <= x
        assert d.E6 < o and not x & o and not d.won(x)
        if (x, o) in self.literal:
            q, certificate = self.literal[x, o]
        else:
            q7, = o-d.E6
            assert q7 in self.guards and o == self.guards[q7].before
            q, certificate = self.guards[q7].find(x)
        assert q in d.BOARD-x-o
        v.check_cert(set(x), set(o | {q}), certificate)
        return q, certificate


def continuation(x, o, certificate):
    x, o = d.cells(x), d.cells(o)
    assert len(x) == len(o) and not x & o and not d.won(x)
    assert not isinstance(certificate, dict)
    return normal.terminal(x, o, certificate)


def adopt_normal(node):
    assert len(node['x']) == len(node['o']) and 7 <= len(node['o']) <= 10
    if node['mode'] in ('handoff', 'OWIN', 'DRAW'):
        return node
    return {'mode': 'normal_delegate', 'x': node['x'], 'o': node['o'], 'delegate': node}


def early124_start(x7, family):
    """Respond after actual/virtual O6=E6; retain actual occupied sets."""
    x = d.cells(x7)
    assert len(x) == 7 and d.B <= x and not x & d.E6 and not d.won(x)
    hs = d.holes(x, d.E6)
    assert len(hs) <= 1
    if hs:
        q, = hs
        assert 93 not in x and q != 93
        mode = 'early124_forced'
    elif 93 in x:
        q, mode = (118 if 112 in x else 112), 'early124_guard'
    else:
        q, mode = 93, 'early124_main'
    assert q in d.BOARD-x-d.E6 and not d.won(d.E6 | {q})
    node = {'mode': mode, 'x': sorted(x), 'o': sorted(d.E6 | {q})}
    if mode == 'early124_forced':
        node['hole'] = q
    return q, node


def canonical_advance(node, xp, family):
    x, o = d.cells(node['x']), d.cells(node['o'])
    assert len(x) == len(o) and not x & o and not d.won(x) and not d.won(o)
    assert type(xp) is int and xp in d.BOARD-x-o
    xx, mode = x | {xp}, node['mode']
    assert not d.won(xx)
    if mode == 'sixth':
        assert len(x) == 5 and d.H <= x and not x & d.D1 and o == d.O5
        hs = d.holes(xx, o)
        assert len(hs) <= 1
        if hs:
            q, = hs
            assert xx in d.early_fours() and d.early_fours()[xx] == q
            child = {'mode': 'early_four', 'hole': q}
        elif xp == 124:
            assert not xx & {31, 93}
            q, child = 31, {'mode': 'early124_seventh'}
        else:
            q, child = 124, {'mode': 'normal_seventh'}
        assert q in d.BOARD-xx-o
        return q, {**child, 'x': sorted(xx), 'o': sorted(o | {q})}
    if mode == 'normal_seventh':
        assert len(x) == 6 and d.H <= x and o == d.C and not d.holes(x, o)
        q, child = normal.start(xx, family.normal)
        assert set(child['x']) == xx and set(child['o']) == o | {q}
        return q, adopt_normal(child)
    if mode == 'early_four':
        h = node['hole']
        assert len(x) == 6 and d.early_fours().get(x) == h and o == d.O5 | {h}
        if xp == 124:
            virtual_q, child = early124_start(xx, family)
            assert virtual_q == h and d.holes(xx, d.E6) == {h}
            q = 31
        else:
            virtual_q, delegated = normal.start(xx, family.normal)
            assert virtual_q == h and d.holes(xx, d.C) == {h}
            child = adopt_normal(delegated)
            q = 124
        assert q in d.BOARD-xx-o and set(child['o']) == o | {q}
        assert set(child['x']) == xx
        return q, child
    if mode == 'early124_seventh':
        assert len(x) == 6 and d.B <= x and o == d.E6 and not x & {31, 93}
        return early124_start(xx, family)
    if mode == 'early124_main':
        assert len(x) == 7 and d.B <= x and o == d.E7 and not d.holes(x, o)
        return family.main_response(xx)
    if mode == 'early124_guard':
        assert len(x) == 7 and d.B | {93} <= x
        q7, = o-d.E6
        assert q7 in (112, 118) and o == d.E6 | {q7}
        assert q7 == (118 if 112 in x else 112)
        q, certificate = family.guard(xx, o)
        return q, continuation(xx, o | {q}, certificate)
    if mode == 'early124_forced':
        h = node['hole']
        assert len(x) == 7 and d.B <= x and o == d.E6 | {h}
        assert d.holes(x, d.E6) == {h} and 93 not in x
        if xp == 93:
            q, certificate = family.guard(xx, o)
            return q, continuation(xx, o | {q}, certificate)
        else:
            virtual_q, child = family.main_response(xx)
            assert virtual_q == h and d.holes(xx, d.E7) == {h}
            q = 93
            assert o | {q} == d.E7 | {virtual_q}
            assert set(child['x']) == xx and set(child['o']) == o | {q}
            return q, child
    if mode == 'later_table':
        assert len(x) == 8 and len(o) == 8 and node['label'] in family.later
        source = family.later[node['label']]
        assert source.base <= x and source.before == o
        assert len(x-source.base) == source.degree-1
        return family.later_response(node['label'], xx)
    if mode == 'late_book':
        assert len(x) == len(o) == 9 and node['book'] in family.books
        book = family.books[node['book']]
        assert book['x'] == sorted(x) and book['o'] == sorted(o)
        q, certificate = book['book'][str(xp)]
        assert type(q) is int and q in d.BOARD-xx-o
        assert not isinstance(certificate, dict)
        return q, continuation(xx, o | {q}, certificate)
    assert mode == 'normal_delegate'
    delegated = node['delegate']
    assert delegated['x'] == sorted(x) and delegated['o'] == sorted(o)
    q, child = normal.advance(delegated, xp, family.normal)
    assert set(child['x']) == xx and set(child['o']) == o | {q}
    return q, adopt_normal(child)


def wrap(node, orientation):
    assert orientation in d.MAPS
    back = d.INVERSES[orientation]
    xx, oo = d.cells(node['x']), d.cells(node['o'])
    assert len(xx) == len(oo) and 5 <= len(oo) <= 10 and not xx & oo
    x, o = d.image(xx, back), d.image(oo, back)
    assert not d.won(x)
    if node['mode'] == 'handoff':
        certificate = normal.image_certificate(node['certificate'], back)
        v.check_cert(set(x), set(o), certificate)
        return {'mode': 'handoff', 'x': sorted(x), 'o': sorted(o), 'certificate': certificate}
    if node['mode'] == 'OWIN':
        assert d.won(o)
        return {'mode': 'OWIN', 'x': sorted(x), 'o': sorted(o)}
    if node['mode'] == 'DRAW':
        assert x | o == d.BOARD and not d.won(o)
        return {'mode': 'DRAW', 'x': sorted(x), 'o': sorted(o)}
    assert not d.won(o)
    return {'mode': 'corner_prefix', 'x': sorted(x), 'o': sorted(o),
            'orientation': orientation, 'canonical': node}


def start(x5, family):
    """Return actual O5 and a continuation from a stated physical X5 root."""
    x = d.cells(x5)
    xx, q, orientation = d.normalized_root(x)
    canonical = {'mode': 'sixth', 'x': sorted(xx), 'o': sorted(d.O5)}
    node = wrap(canonical, orientation)
    assert set(node['x']) == x and set(node['o']) == d.O4 | {q}
    return q, node


def advance(node, xp, family):
    """Return the next actual O move; terminal nodes carry the actual certificate."""
    assert node['mode'] == 'corner_prefix'
    x, o = d.cells(node['x']), d.cells(node['o'])
    assert type(xp) is int and xp in d.BOARD-x-o
    orientation = node['orientation']
    assert orientation in d.MAPS
    f, back = d.MAPS[orientation], d.INVERSES[orientation]
    canonical = node['canonical']
    assert d.cells(canonical['x']) == d.image(x, f)
    assert d.cells(canonical['o']) == d.image(o, f)
    q, child = canonical_advance(canonical, f[xp], family)
    reply, actual = back[q], wrap(child, orientation)
    assert reply in d.BOARD-x-o-{xp}
    assert set(actual['x']) == x | {xp} and set(actual['o']) == o | {reply}
    return reply, actual
