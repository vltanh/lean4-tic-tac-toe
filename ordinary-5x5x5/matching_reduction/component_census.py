"""Measure exact Hall blocks after removing mandatory matching cells."""
from collections import Counter
from pathlib import Path
import gzip
import json
import sys
import time

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
from four_round.verify import BOARD, LINES, transform
from matching_reduction.alternating import deletion_frontier


def components(choices):
    rest = [set(cells) for cells in choices]
    result = []
    while rest:
        cells = rest.pop()
        members = [frozenset(cells)]
        while True:
            j = next((j for j, other in enumerate(rest) if cells & other), None)
            if j is None:
                break
            other = rest.pop(j)
            members.append(frozenset(other))
            cells |= other
        result.append((tuple(members), frozenset(cells)))
    return result


def summarize():
    data = json.load(gzip.open(HERE.parent / 'normal_eight' / 'table.json.gz', 'rt'))
    bx = set(data['base_x'])
    mapped = [{p: transform(p, axis) for p in BOARD} for axis in range(3)]
    summaries = []
    sizes = Counter()
    shapes = Counter()
    row_maxima = Counter()
    ranks = Counter()
    start = time.monotonic()
    for i, row in enumerate(data['supports']):
        oo, axis, masks = row
        o = set(oo)
        m = mapped[axis]
        local = {p for p in BOARD if masks[m[p] % 5] >> (m[p] // 5) & 1}
        cross = [set(line) for line in LINES if not set(line) & o
                 and len({m[p] % 5 for p in line}) > 1]
        spare = BOARD - bx - o - local
        safe, matching = deletion_frontier(cross, spare)
        active = [line & safe for j, line in enumerate(cross) if matching[2 * j] in safe]
        cs = components(active)
        record = []
        for members, cells in cs:
            n = len(members)
            rank = len(cells) - 2 * n
            sizes[n] += 1
            ranks[rank] += 1
            shapes[(n, rank)] += 1
            record.append((n, len(cells)))
        maximum = max((len(members) for members, cells in cs), default=0)
        row_maxima[maximum] += 1
        summaries.append({'row': i, 'crossing': len(cross), 'mandatory': len(spare - safe),
                          'components': record})
        if i and i % 5000 == 0:
            print('PROGRESS', i, time.monotonic() - start, flush=True)
    summary = {'rows': len(summaries), 'component_line_counts': dict(sorted(sizes.items())),
               'component_slack_counts': dict(sorted(ranks.items())),
               'row_max_component_lines': dict(sorted(row_maxima.items())),
               'component_shapes': {str(k): v for k, v in sorted(shapes.items())},
               'all_nonempty_Hall_subsets': sum(v * (2**n - 1) for n, v in sizes.items()),
               'elapsed_seconds': time.monotonic() - start}
    print(json.dumps(summary, indent=2))


if __name__ == '__main__':
    summarize()
