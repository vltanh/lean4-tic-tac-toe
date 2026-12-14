"""Actual ordinary replies for the complete larger fixed-X100 normal core."""
if not __debug__:
    raise RuntimeError('Run with assertions enabled.')

from functools import lru_cache
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
from three_round import verify as v
from delayed_counter import response as dual
from alternate_corner_normal import sources
from alternate_corner_normal.domains import BOARD, LINES, B, C, Q, won, holes
from alternate_corner_normal.round_bound import MAX_HISTORY, MAX_ROUND

F3 = tuple(25*(0, 3, 2, 1, 4)[p//25]+5*(0, 3, 2, 1, 4)[p//5 % 5]
           +(0, 3, 2, 1, 4)[p % 5] for p in range(125))
PROHIBITED = Q | {93}


def cells(value):
    assert isinstance(value, (list, tuple, set, frozenset))
    return frozenset(v.cells(list(value)))


def image(points, mapping=F3):
    return frozenset(mapping[p] for p in points)


def position(x7):
    x = cells(x7)
    assert len(x) == 7 and B <= x and not x & C and not won(x)
    return x


def image_certificate(certificate, mapping):
    axis, masks = certificate
    images = [{mapping[p] for p in BOARD if v.ORIENTED[axis][p] % 5 == layer}
              for layer in range(5)]
    axes = [a for a in range(3) if all(len({v.ORIENTED[a][p] % 5 for p in group}) == 1
                                      for group in images)]
    assert len(axes) == 1
    out_axis, = axes
    out = [0]*5
    for p in BOARD:
        z = v.ORIENTED[axis][p]
        if masks[z % 5] >> (z//5) & 1:
            q = v.ORIENTED[out_axis][mapping[p]]
            out[q % 5] |= 1 << (q//5)
    return [out_axis, out]


def terminal(x, o, certificate):
    x, o = cells(x), cells(o)
    assert len(x) == len(o) <= MAX_ROUND and not x & o and not won(x)
    if won(o):
        return {'mode': 'OWIN', 'x': sorted(x), 'o': sorted(o)}
    v.check_cert(set(x), set(o), certificate)
    return {'mode': 'handoff', 'x': sorted(x), 'o': sorted(o), 'certificate': certificate}


def source_hashes():
    _, files = sources.checked_files()
    return {'alternate_corner_normal/'+name: digest for name, digest in files.items()}


class Family:
    def __init__(self):
        manifest, _ = sources.checked_files()
        self.hashes = source_hashes()
        archive = sources.Archive(manifest)
        self.primary = sources.Table('primary', archive)
        self.companion = sources.Table('companion', archive)
        self.inner = sources.Table('inner', archive)
        self.literal = sources.literal_rows(archive)
        for (x, o), (q, certificate) in self.literal.items():
            v.check_cert(set(x), set(o | {q}), certificate)

    @lru_cache(maxsize=4096)
    def source(self, x8, owned, required=None):
        x = frozenset(x8)
        assert len(x) == 8 and B <= x and owned in (31, 93) and owned in x
        before = C | ({31} if owned == 93 else {93})
        assert not x & before and not won(x)
        if owned == 93:
            q, certificate = self.primary.find(x)
        else:
            q, certificate = self.companion.find(image(x))
            q, certificate = F3[q], image_certificate(certificate, F3)
        assert q in BOARD-x-before
        if required is not None:
            assert q == required and holes(x, before) == {required}
        v.check_cert(set(x), set(before | {q}), certificate)
        return q, certificate

    def collision(self, x8, hole):
        x, o = cells(x8), C | {hole}
        assert (x, o) in self.literal
        q, certificate = self.literal[x, o]
        assert q in BOARD-x-o
        v.check_cert(set(x), set(o | {q}), certificate)
        return q, certificate



def outside_line(x, o, hole):
    lines = [line for line in LINES if not line & o and line-x == {hole}]
    assert lines
    line = min(lines, key=lambda e: tuple(sorted(e)))
    assert not line & PROHIBITED
    return {'line': sorted(line), 'hole': hole}


def validate_history(node):
    x, o = cells(node['x']), cells(node['o'])
    assert B <= x and C <= o
    history = node['history']
    assert len(history) == node['blocks']+1 and len(x) == len(o) == 6+len(history)
    assert 1 <= len(history) <= MAX_HISTORY
    lines = [cells(row['line']) for row in history]
    hs = [row['hole'] for row in history]
    assert len(set(lines)) == len(lines) and len(set(hs)) == len(hs)
    for i, (line, h) in enumerate(zip(lines, hs)):
        assert line in LINES and not line & PROHIBITED and h in line & o
        assert line-{h} <= x
        assert all(h not in other for j, other in enumerate(lines) if j != i)


def after_inner_reply(x, q):
    assert q in (31, 93) and q in BOARD-x-C
    owned = ({31, 93}-{q}) & x
    if owned:
        r, = owned
        mode = 'source'+str(r)
    else:
        mode = 'counter'+str(93 if q == 31 else 31)
    return {'mode': mode, 'x': sorted(x), 'o': sorted(C | {q})}


def blocked_start(x7, hole, family):
    """Adopt the state after actual O7=hole, without playing another move."""
    x = position(x7)
    assert holes(x, C) == {hole}
    o = C | {hole}
    if {31, 93} <= x:
        q, certificate = family.inner.find(x)
        assert q == hole
        return terminal(x, o, certificate)
    if hole in (31, 93):
        return after_inner_reply(x, hole)
    common = {'x': sorted(x), 'o': sorted(o), 'hole': hole, 'root_x': sorted(x)}
    if 31 in x:
        return {**common, 'mode': 'only31'}
    if 93 in x:
        return {**common, 'mode': 'only93'}
    _, primary = family.source(x | {93}, 93, hole)
    _, companion = family.source(x | {31}, 31, hole)
    node = {**common, 'mode': 'dual', 'r': 93, 's': 31, 'blocks': 0,
            'r_certificate': primary, 's_certificate': companion,
            'history': [outside_line(x, C, hole)]}
    dual.validate_dual(node)
    validate_history(node)
    return node


def start(x7, family):
    x = position(x7)
    if {31, 93} <= x:
        q, certificate = family.inner.find(x)
        return q, terminal(x, C | {q}, certificate)
    hs = holes(x, C)
    assert len(hs) <= 1
    if hs:
        h, = hs
        return h, blocked_start(x, h, family)
    q = 93 if 31 in x else 31
    return q, after_inner_reply(x, q)


def advance(node, xp, family):
    x, o = cells(node['x']), cells(node['o'])
    assert len(x) == len(o) and not x & o and not won(x) and not won(o)
    assert type(xp) is int and xp in BOARD-x-o
    xx, mode = x | {xp}, node['mode']
    assert not won(xx)
    if mode in ('counter31', 'counter93'):
        r = int(mode[7:])
        assert len(x) == 7 and o == C | ({93} if r == 31 else {31})
        assert not holes(x, o) and r in BOARD-x-o
        if xp != r:
            assert won(o | {r})
            return r, terminal(xx, o | {r}, None)
        q, certificate = family.source(xx, r)
        return q, terminal(xx, o | {q}, certificate)
    if mode in ('source31', 'source93'):
        r = int(mode[6:])
        assert len(x) == 7 and r in x and o == C | ({93} if r == 31 else {31})
        q, certificate = family.source(xx, r)
        return q, terminal(xx, o | {q}, certificate)
    if mode in ('only31', 'only93'):
        h = node['hole']
        owned, free = (31, 93) if mode == 'only31' else (93, 31)
        assert len(x) == 7 and o == C | {h} and owned in x and h not in (31, 93)
        assert holes(x, C) == {h}
        if xp == free:
            q, certificate = family.collision(xx, h)
        else:
            _, certificate = family.source(xx, owned, h)
            q = free
        return q, terminal(xx, o | {q}, certificate)
    if mode == 'counter':
        q, child = dual.settle_counter(node, xp)
        assert len(child['o']) <= MAX_ROUND
        return q, child
    assert mode == 'dual'
    validate_history(node)
    if len(node['history']) == MAX_HISTORY:
        # A third historical four would use only nine X marks.  The
        # transported three-carrier theorem in round_bound excludes it.
        assert len(xx) == 9 and not holes(xx, o)
    q, child = dual.advance(node, xp)
    if child['mode'] == 'dual':
        child['blocks'] = node['blocks']+1
        child['history'] = node['history']+[outside_line(xx, o, q)]
        child['hole'], child['root_x'] = node['hole'], node['root_x']
        validate_history(child)
    elif child['mode'] == 'counter':
        assert len(child['o']) <= MAX_ROUND-1 and not holes(xx, frozenset(child['o']))
    else:
        assert child['mode'] in ('handoff', 'OWIN', 'DRAW')
    assert len(child['o']) <= MAX_ROUND-1
    return q, child

