"""Enumerate cube-star subgames among the 96 noncentral winning lines.

This enumerates fixed geometric incidences, never game histories. Every
emitted target system is independently checked before packing/replay.
"""
from itertools import combinations
from pathlib import Path
import json
import time

from forcing_q3 import LINES, is_planar, check_q3


def catalogue():
    ids = [i for i, line in enumerate(LINES) if 62 not in line]
    lines = [LINES[i] for i in ids]
    size = len(lines)
    point = [[None]*size for _ in lines]
    adjacent = [set() for _ in lines]
    for i, j in combinations(range(size), 2):
        shared = lines[i] & lines[j]
        if shared:
            point[i][j] = point[j][i] = next(iter(shared))
            adjacent[i].add(j); adjacent[j].add(i)
    common = [[adjacent[i] & adjacent[j] for j in range(size)] for i in range(size)]
    seen = set()
    for a, b, c in combinations(range(size), 3):
        for w in common[a][b] & adjacent[c]:
            initial = {point[a][w], point[b][w], point[c][w]}
            if len(initial) != 3:
                continue
            for x in common[b][c] - {a, w}:
                first = initial | {point[b][x], point[c][x]}
                if len(first) != 5:
                    continue
                for y in common[a][c] - {b, w, x}:
                    second = first | {point[a][y], point[c][y]}
                    if len(second) != 7:
                        continue
                    for z in common[a][b] - {c, w, x, y}:
                        third = second | {point[a][z], point[b][z]}
                        if len(third) != 9:
                            continue
                        for d in common[x][y] & adjacent[z] - {a, b, c, w}:
                            support = third | {point[d][x], point[d][y], point[d][z]}
                            if len(support) != 12:
                                continue
                            left, right = [a, b, c, d], [x, y, z, w]
                            rows = []
                            for i, line in enumerate(left):
                                rows.append((ids[line], tuple(sorted(point[line][other]
                                                for j, other in enumerate(right) if i != j))))
                            for i, line in enumerate(right):
                                rows.append((ids[line], tuple(sorted(point[line][other]
                                                for j, other in enumerate(left) if i != j))))
                            key = tuple(sorted(rows))
                            if key in seen:
                                continue
                            seen.add(key)
                            if not is_planar(support):
                                yield {'kind': 'nonplanar', 'lines': [i for i, _ in key],
                                       'targets': [list(target) for _, target in key]}


if __name__ == '__main__':
    import argparse
    if not __debug__:
        raise SystemExit('Run with Python assertions enabled.')
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', default='strategy_extensions/forcing_q3_catalogue.json')
    args = parser.parse_args()
    start = time.monotonic()
    gadgets = list(catalogue())
    for gadget in gadgets:
        targets = list(map(set, gadget['targets']))
        assert len(gadget['lines']) == len(set(gadget['lines'])) == 8
        assert all(target <= LINES[i] and 62 not in LINES[i]
                   for i, target in zip(gadget['lines'], targets))
        assert not is_planar(set().union(*targets))
        check_q3(targets)
    Path(args.output).write_text(json.dumps(gadgets, separators=(',', ':'))+'\n')
    print(json.dumps({'nonplanar_q3': len(gadgets), 'seconds': time.monotonic()-start,
                      'output': args.output}))
