"""Check the four extra six-round templates. Run as python3 -m slices.noncenter_six."""
from itertools import permutations, product

from four_round.verify import BOARD, LINES, covers_twice, defender, index

O = frozenset({0, 8, 43, 62, 81, 124})
TEMPLATES = (
    (14383440, 31741361, 19759419, 18764805, 4307311),
    (23327680, 29643901, 26837811, 27153409, 3520910),
    (32469312, 25180093, 29197059, 22795264, 335358),
    (32455040, 21034713, 27885945, 18764929, 237359),
)


def coordinates(p):
    return p // 25, p // 5 % 5, p % 5


def eligible_x(masks):
    """X may start at any exterior cell for which all crossing lines can still be paired."""
    local = {p for p in BOARD if masks[p % 5] & (1 << (p // 5))}
    assert local.isdisjoint(O) and all(0 <= m < 1 << 25 for m in masks)
    assert not any(O.issuperset(line) for line in LINES)
    across = []
    targets = [[] for _ in masks]
    for line in LINES:
        if O.isdisjoint(line):
            z = line[0] % 5
            if all(p % 5 == z for p in line):
                targets[z].append(masks[z] & sum(1 << (p // 5) for p in line))
            else:
                across.append(line)
    assert all(defender(tuple(sorted(set(es)))) for es in targets)
    spare = BOARD - O - local
    assert len(spare) - 2 * len(across) == 6
    return {x for x in spare if covers_twice(across, spare - {x})}


def motions():
    """Signed coordinate permutations and common relabelings of the five layers."""
    all_lines = {frozenset(line) for line in LINES}
    relabel = (1, 0, 2, 4, 3)
    for axes in permutations(range(3)):
        for flips in product((False, True), repeat=3):
            for swap_layers, reverse_outer in product((False, True), repeat=2):
                motion = []
                for p in range(125):
                    xyz = coordinates(p)
                    q = [4-xyz[i] if f else xyz[i] for i, f in zip(axes, flips)]
                    if swap_layers:
                        q = [relabel[u] for u in q]
                    if reverse_outer:
                        q = [4-u if u in (0, 4) else u for u in q]
                    motion.append(index(q))
                assert set(motion) == BOARD
                assert {frozenset(motion[p] for p in line) for line in LINES} == all_lines
                yield motion


def verify():
    firsts = set().union(*(eligible_x(m) for m in TEMPLATES))
    group = list(motions())
    result = {(g[x], g[8]) for x in firsts for g in group}
    # Noncentral cells off the three central coordinate planes use only the
    # outer two distances from the center. Those using both distances form this orbit.
    replies = {p for p in BOARD if {abs(i-2) for i in coordinates(p)} == {1, 2}}
    wanted = {(a, b) for a in BOARD - {62} for b in replies if a != b}
    assert result == wanted and len(wanted) == 5904
    classes = {min((g[x], g[8]) for g in group) for x in firsts}
    assert len(classes) == 46
    print("Verified six-round defenses for 5,904 labeled openings in 46 symmetry classes.")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit('Run this verifier with Python assertions enabled.')
    verify()
