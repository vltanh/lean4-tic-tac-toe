"""Construct the two-completion strategy using only independent checkers.

This module never treats a virtual O win as a successful defensive response.
It imports no discovery oracle, native library, SAT solver, or learned pool.
"""
from pathlib import Path
import sys

CASE = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(CASE))

if not __debug__:
    raise RuntimeError('Run the independent checker with assertions enabled.')
from three_round.verify import BOARD, LINES, cells, check_cert, won
from three_round.lift_response import setup, transform, defender

TARGETS = tuple(map(frozenset, LINES))


def finishers(x, o):
    return {next(iter(e-x)) for e in TARGETS if not e&o and len(e&x) == 4}


def defensive_response(x, o, added, certificate):
    """One pure Maker–Breaker response, including a possible full-board draw.

    The input is after the extra X move. Removing `added` must give a valid
    equal-turn handoff. O may have a line in this virtual board; it is ignored.
    """
    x, o = frozenset(x), frozenset(o)
    assert x <= BOARD and o <= BOARD and not x&o
    assert len(x) == len(o)+1 and added in x and not won(x)
    assert isinstance(certificate, list) and len(certificate) == 2
    axis, masks = certificate
    support, local, pairs = setup(x-{added}, o, axis, tuple(masks))
    empty = BOARD-x-o
    if not empty:
        return None, 'DRAW'
    mapped = transform(added, axis)
    z, xb = mapped % 5, 1 << (mapped//5)
    active = 0
    for e in local[z]:
        active |= e
    reply = None
    if added in support and active & xb:
        shortened = tuple(e & ~xb for e in local[z])
        choices = 0
        for e in shortened:
            choices |= e
        while choices:
            yb = choices & -choices
            choices -= yb
            remaining = tuple(sorted(set(e for e in shortened if not e & yb)))
            if defender(remaining):
                bit = yb.bit_length()-1
                reply = next(p for p in support if transform(p, axis) == 5*bit+z)
                break
        assert reply is not None, 'A certified local defense must answer every X move.'
    else:
        for a, b in pairs:
            if added == a:
                reply = b
                break
            if added == b:
                reply = a
                break
        if reply is None:
            outside = empty-support
            reply = min(outside if outside else empty)
    assert reply in empty
    updated = list(masks)
    for p in (added, reply):
        q = transform(p, axis)
        updated[q % 5] &= ~(1 << (q//5))
    result = [axis, updated]
    check_cert(set(x), set(o) | {reply}, result)
    return reply, result


def validate_dual(data):
    x, o = cells(data['x']), cells(data['o'])
    r, s = data['r'], data['s']
    assert type(r) is int and type(s) is int and r != s
    assert len(x) == len(o) and not x&o and not won(x) and not won(o)
    assert {r, s} <= BOARD-x-o
    assert any({r, s} <= e <= o | {r, s} for e in TARGETS)
    for endpoint, other, key in ((r, s, 'r_certificate'), (s, r, 's_certificate')):
        assert not won(x | {endpoint})
        assert isinstance(data[key], list)
        check_cert(x | {endpoint}, o | {other}, data[key])
    return x, o, r, s


def advance(data, xp):
    """Return the real O reply and a checked continuation description."""
    x, o, r, s = validate_dual(data)
    assert type(xp) is int and xp in BOARD-x-o
    xx = x | {xp}
    assert not won(xx)
    if xp in (r, s):
        reply = s if xp == r else r
        certificate = data['r_certificate' if xp == r else 's_certificate']
        oo = o | {reply}
        check_cert(xx, oo, certificate)
        return reply, {'mode': 'OWIN' if won(oo) else 'handoff',
                       'x': sorted(xx), 'o': sorted(oo), 'certificate': certificate}
    rr, rc = defensive_response(xx | {r}, o | {s}, xp, data['r_certificate'])
    sr, sc = defensive_response(xx | {s}, o | {r}, xp, data['s_certificate'])
    holes = finishers(xx, o)
    assert not holes & {r, s} and len(holes) <= 1
    if holes:
        h, = holes
        assert rr == sr == h
        oo = o | {h}
        if won(oo):
            return h, {'mode': 'OWIN', 'x': sorted(xx), 'o': sorted(oo)}
        child = {'mode': 'dual', 'x': sorted(xx), 'o': sorted(oo), 'r': r, 's': s,
                 'r_certificate': rc, 's_certificate': sc}
        validate_dual(child)
        return h, child
    oo = o | {s}
    if won(oo):
        return s, {'mode': 'OWIN', 'x': sorted(xx), 'o': sorted(oo)}
    assert r in finishers(oo, xx)
    return s, {'mode': 'counter', 'x': sorted(xx), 'o': sorted(oo), 'forced_x': r,
               'pending_reply': rr, 'certificate': rc}


def settle_counter(data, xp):
    assert data['mode'] == 'counter'
    x, o = cells(data['x']), cells(data['o'])
    r = data['forced_x']
    assert len(x) == len(o) and not x&o and not won(x) and not won(o)
    assert not finishers(x, o) and r in finishers(o, x)
    assert type(xp) is int and xp in BOARD-x-o
    xx = x | {xp}
    assert not won(xx)
    if xp != r:
        assert r in BOARD-xx-o and won(o | {r})
        return r, {'mode': 'OWIN', 'x': sorted(xx), 'o': sorted(o | {r})}
    reply, certificate = data['pending_reply'], data['certificate']
    if reply is None:
        assert certificate == 'DRAW' and xx | o == BOARD
        return None, {'mode': 'DRAW', 'x': sorted(xx), 'o': sorted(o)}
    assert type(reply) is int and reply in BOARD-xx-o
    oo = o | {reply}
    check_cert(xx, oo, certificate)
    return reply, {'mode': 'OWIN' if won(oo) else 'handoff',
                   'x': sorted(xx), 'o': sorted(oo), 'certificate': certificate}
