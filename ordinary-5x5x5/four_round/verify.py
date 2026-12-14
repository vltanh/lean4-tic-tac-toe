"""Verify a first-player-first Maker–Breaker defense from the specified five-round position."""

from functools import cache
from itertools import product
from pathlib import Path

O4 = (4, 33, 62, 91)
BOARD = frozenset(range(125))


def index(p):
    return 25 * p[0] + 5 * p[1] + p[2]


def transform(cell, axis):
    xyz = (cell // 25, cell // 5 % 5, cell % 5)
    axes = [d for d in range(3) if d != axis] + [axis]
    return index([xyz[d] for d in axes])


def straight_lines():
    for direction in product((-1, 0, 1), repeat=3):
        if next((d for d in direction if d), 0) != 1:
            continue
        for start in product(range(5), repeat=3):
            if all(0 <= a + 4*d < 5 for a,d in zip(start,direction)):
                yield tuple(index([a+t*d for a,d in zip(start,direction)]) for t in range(5))


LINES = tuple(straight_lines())


def points(mask):
    while mask:
        low = mask & -mask
        yield low
        mask ^= low


@cache
def defender(edges):
    """Exact minimax, with the attacker to move on these nonempty-cell masks."""
    if not edges:
        return True
    if any(e.bit_count() < 2 for e in edges):
        return False
    active = 0
    for e in edges:
        active |= e
    for x in points(active):
        short = [e & ~x for e in edges]
        threats = {e for e in short if e.bit_count() == 1}
        if len(threats) > 1:
            return False
        replies = threats if threats else points(active & ~x)
        if not any(defender(tuple(sorted({e for e in short if not e & y}))) for y in replies):
            return False
    return True


def covers_twice(lines, spare):
    """A bipartite matching assigns two distinct spare cells to each crossing line."""
    slots = [tuple(p for p in line if p in spare) for line in lines for _ in range(2)]
    owner = {}

    def place(i, seen):
        for p in slots[i]:
            if p in seen:
                continue
            seen.add(p)
            if p not in owner or place(owner[p], seen):
                owner[p] = i
                return True
        return False

    return all(place(i, set()) for i in range(len(slots)))


@cache
def setup(round_number, reply, axis, masks, x5, o5):
    assert round_number in (6, 7) and axis in range(3)
    assert len(masks) == 5 and all(0 <= m < 1 << 25 for m in masks)
    before = o5 if round_number == 6 else o5 | {0}
    assert reply in BOARD - x5 - before
    o = before | {reply}
    assert not any(o.issuperset(line) for line in LINES)
    oriented = tuple(transform(p, axis) for p in range(125))
    local = frozenset(p for p in BOARD if masks[oriented[p]%5] & (1 << (oriented[p]//5)))
    assert local.isdisjoint(x5 | o)
    planar = [[] for _ in masks]
    cross = []
    for line in LINES:
        if not o.isdisjoint(line):
            continue
        layer = oriented[line[0]] % 5
        if all(oriented[p] % 5 == layer for p in line):
            planar[layer].append(masks[layer] & sum(1 << (oriented[p]//5) for p in line))
        else:
            cross.append(line)
    assert all(defender(tuple(sorted(set(es)))) for es in planar)
    return o, local, cross


def certifies(template, path, x5, o5):
    r, y, axis, *masks = template
    o, local, cross = setup(r, y, axis, tuple(masks), x5, o5)
    x = x5.union(path)
    assert len(path) == r - 5 and len(x) == r
    if not x.isdisjoint(local | o):
        return False
    return covers_twice(cross, BOARD - x - o - local)


def verify_position(x4, reply_five, late, filename):
    x5 = frozenset((*x4, 120))
    o5 = frozenset((*O4, reply_five))
    assert len(LINES) == len(set(LINES)) == 109
    assert len(x5 | o5) == 10 and x5 | o5 <= BOARD
    # At round four, X cannot end the game on move five. Failing to block
    # at 120 gives O an immediate ordinary win there.
    assert max(len(set(x4).intersection(line)) for line in LINES) <= 3
    assert any(set(line) == set(O4) | {120} for line in LINES)
    assert all(not o5.issuperset(line) for line in LINES)
    # Even X7 cannot terminate the game before a promised O response.
    assert max(len(x5.intersection(line)) for line in LINES) <= 2
    assert late <= BOARD - x5 - o5 - {0}
    if late:
        assert 0 not in x5 | o5
    expected = {(x,) for x in BOARD - x5 - o5 - late}
    expected.update((x,y) for x in late for y in BOARD - x5 - o5 - {x,0})
    checked = set()
    data = Path(__file__).with_name(filename)
    for row in data.read_text().splitlines():
        left, right = row.split('|')
        template = tuple(map(int, left.split()))
        assert len(template) == 8
        for code in map(int, right.split()):
            path = (code,) if template[0] == 6 else divmod(code, 125)
            assert path in expected and path not in checked
            assert certifies(template, path, x5, o5), (template, path)
            checked.add(path)
    assert checked == expected


def verify():
    verify_position((1, 57, 67, 90), 0, set(), 'sixth-move-handoffs.txt')
    print("Verified all 115 sixth moves from the round-five position with O at 0.")
    verify_position((13, 14, 30, 54), 124, {34, 39, 59, 69, 89, 94}, 'handoffs.txt')
    print("Verified 109 round-six handoffs and all 678 continuations of the other six moves.")


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run this verifier with Python assertions enabled.')
    verify()
