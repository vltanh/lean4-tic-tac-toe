"""Validate five source defenses, then send their symmetry images to the four-ply checker."""

from itertools import combinations
from pathlib import Path
import subprocess
import sys

from four_round.verify import BOARD, LINES, defender
from slices.noncenter_six import motions

# Each certificate supplies the O marks, five planar supports and transverse response pairs.
ROOTS = (
    (
        (0, 4, 33, 62, 91, 124),
        (15677840, 19947175, 19170171, 26670105, 473568),
        ((9, 8), (12, 10), (19, 16), (24, 21), (28, 25), (38, 37), (43, 41), (48, 45), (52, 50), (58, 57), (67, 66), (70, 74), (79, 76), (81, 82), (87, 86), (98, 97), (102, 100), (109, 108), (111, 113), (117, 116), (112, 104), (49, 31), (75, 99), (96, 72), (83, 5), (119, 15)),
    ),
    (
        (0, 4, 38, 41, 72, 81, 112),
        (32328640, 13653525, 1409402, 20312091, 30093248),
        ((9, 6), (13, 12), (16, 15), (24, 20), (28, 26), (33, 31), (48, 47), (53, 52), (57, 56), (64, 60), (65, 67), (76, 75), (86, 85), (94, 91), (97, 96), (104, 100), (107, 106), (118, 117), (122, 121), (66, 58), (87, 79), (37, 25), (74, 50), (43, 19), (109, 5), (36, 10)),
    ),
    (
        (13, 20, 31, 33, 54, 67, 87, 100),
        (965568, 13759517, 19989299, 27042872, 29295053),
        ((3, 0), (5, 8), (17, 15), (25, 29), (38, 37), (43, 41), (46, 49), (58, 57), (64, 63), (72, 70), (79, 77), (83, 80), (92, 91), (97, 96), (106, 105), (113, 114), (117, 115), (121, 120), (112, 108), (12, 6), (56, 50), (110, 86), (48, 24), (52, 26), (36, 10)),
    ),
    (
        (24, 31, 41, 52, 79, 93, 100, 120),
        (469838, 22856725, 27067358, 24207121, 20199872),
        ((2, 0), (6, 9), (14, 13), (16, 18), (26, 25), (35, 38), (49, 46), (57, 56), (61, 60), (66, 67), (74, 72), (84, 81), (87, 89), (95, 99), (107, 106), (114, 112), (118, 116), (8, 4), (54, 70), (68, 50), (105, 33), (110, 86), (115, 19), (88, 36), (98, 20)),
    ),
    (
        (0, 8, 43, 62, 81, 124),
        (14383440, 31741361, 19759419, 18764805, 4307311),
        ((11, 12), (16, 18), (24, 23), (25, 28), (32, 33), (35, 39), (47, 49), (54, 50), (56, 57), (67, 68), (72, 74), (75, 78), (89, 86), (90, 94), (96, 99), (101, 102), (109, 105), (112, 113), (118, 117), (45, 37), (87, 83), (104, 108), (52, 76), (48, 120), (5, 31), (119, 15)),
    ),
)


def checked_root(o_marks, masks, pairs):
    o = set(o_marks)
    assert len(o) == len(o_marks) and o <= BOARD
    assert len(masks) == 5 and all(0 <= m < 1 << 25 and m.bit_count() >= 2 for m in masks)
    local = {p for p in BOARD if masks[p % 5] & (1 << (p // 5))}
    endpoints = {p for pair in pairs for p in pair}
    assert len(endpoints) == 2 * len(pairs) and endpoints <= BOARD
    assert not (o & local or o & endpoints or local & endpoints)
    x = BOARD - o - local - endpoints
    assert len(x) == len(o) <= 8
    targets = [[] for _ in masks]
    for line in LINES:
        assert not (x.issuperset(line) or o.issuperset(line))
        if not o.isdisjoint(line):
            continue
        z = line[0] % 5
        if all(p % 5 == z for p in line):
            targets[z].append(masks[z] & sum(1 << (p // 5) for p in line))
        else:
            assert any(a in line and b in line for a, b in pairs)
    assert all(defender(tuple(sorted(set(es)))) for es in targets)
    # Nonnegative codes name the mate. Other cells carry their color or planar component.
    codes = [-10 - p % 5 for p in range(125)]
    for p in o:
        codes[p] = -2
    for p in x:
        codes[p] = -3
    for a, b in pairs:
        codes[a], codes[b] = b, a
    return codes


def verify(binary):
    group = list(motions())
    roots = [checked_root(*root) for root in ROOTS]
    representatives = {
        min(tuple(sorted((g[x], g[y]))) for g in group)
        for x, y in combinations(sorted(BOARD), 2)
    }
    assert len(representatives) == 97
    data = [f"{len(LINES)} {len(roots)*len(group)} {len(representatives)}"]
    data += [" ".join(map(str, line)) for line in LINES]
    for root in roots:
        for g in group:
            codes = [0] * 125
            for p, value in enumerate(root):
                codes[g[p]] = g[value] if value >= 0 else value
            data.append(" ".join(map(str, codes)))
    data += [f"{x} {y}" for x, y in sorted(representatives)]
    subprocess.run([str(Path(binary).resolve())], input="\n".join(data), text=True, check=True)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run this verifier with Python assertions enabled.")
    verify(sys.argv[1])
