"""Optional MILP discovery for disjoint Q3 gadgets plus ordinary pairs.

Only a found certificate is mathematical evidence. A timeout proves nothing.
Replay the resulting JSON with forcing_q3.py, which uses no MILP dependency.
"""
from itertools import combinations, chain
from pathlib import Path
import argparse
import json
import time

import numpy as np
from scipy.optimize import Bounds, LinearConstraint, milp
from scipy.sparse import csc_matrix

from forcing_q3 import BOARD, LINES, nonplanar_gadgets, planar_gadgets, expanded_orbits


def discover(o, x, seconds, require_nonplanar, output, catalogue):
    start = time.monotonic()
    live = {i for i, line in enumerate(LINES) if not line & o}
    candidates = {}
    raw = 0
    extra = json.loads(Path(catalogue).read_text()) if catalogue else []
    if extra and 'orbit_size' in extra[0]:
        extra = expanded_orbits(extra)
    for gadget in chain(extra, nonplanar_gadgets(), planar_gadgets()):
        raw += 1
        rows = [(i, target) for i, target in zip(gadget['lines'], gadget['targets'])
                if i in live]
        if any(set(target) & x for i, target in rows):
            continue
        support = frozenset(p for i, target in rows for p in target)
        if len(support) >= 2*len(rows):
            continue
        lines = tuple(sorted(i for i, _ in rows))
        candidate = dict(gadget, lines=[i for i, _ in rows],
                         targets=[target for _, target in rows])
        key = support, lines
        if key not in candidates or gadget['kind'] == 'nonplanar':
            candidates[key] = candidate
    components = list(candidates.values())
    for i in sorted(live):
        for pair in combinations(sorted(LINES[i]-o-x), 2):
            components.append({'kind': 'pair', 'lines': [i], 'targets': [list(pair)]})
    rows, cols, data = [], [], []
    cost = []
    for j, component in enumerate(components):
        support = {p for target in component['targets'] for p in target}
        cost.append(len(support))
        for p in support:
            rows.append(p); cols.append(j); data.append(1)
        for i in component['lines']:
            rows.append(125+i); cols.append(j); data.append(1)
        if require_nonplanar and component['kind'] == 'nonplanar':
            rows.append(125+109); cols.append(j); data.append(1)
    nrows = 125+109+int(require_nonplanar)
    matrix = csc_matrix((np.asarray(data, dtype=np.float64),
                         (np.asarray(rows), np.asarray(cols))), shape=(nrows, len(components)))
    lower = np.zeros(nrows)
    upper = np.ones(nrows)
    for i in live:
        lower[125+i] = 1
    upper[125:] = np.inf
    if require_nonplanar:
        lower[-1] = 1
    print(json.dumps({'o': sorted(o), 'x': sorted(x), 'live_lines': len(live),
                      'raw_q3': raw, 'efficient_q3': len(candidates),
                      'variables': len(components), 'generation_s': time.monotonic()-start}), flush=True)
    result = milp(np.asarray(cost, dtype=float), integrality=np.ones(len(components)),
                  bounds=Bounds(np.zeros(len(components)), np.ones(len(components))),
                  constraints=LinearConstraint(matrix, lower, upper),
                  options={'time_limit': seconds, 'mip_rel_gap': 0.0})
    report = {'message': result.message, 'status': int(result.status),
              'elapsed_s': time.monotonic()-start}
    if result.x is not None:
        chosen = [component for component, value in zip(components, result.x) if value > .5]
        support = {p for component in chosen for target in component['targets'] for p in target}
        leftover = sorted(BOARD-o-support-x)
        if len(leftover) >= len(o)-len(x):
            x = x | set(leftover[:len(o)-len(x)])
            certificate = {'x': sorted(x), 'o': sorted(o), 'components': chosen}
            Path(output).write_text(json.dumps(certificate, indent=2)+'\n')
            report['certificate'] = output
        report.update(used_cells=len(support), x_capacity=125-len(o)-len(support),
                      selected_components=len(chosen), objective=float(result.fun))
    print(json.dumps(report, indent=2), flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--o', default='0,4,31,62,124')
    parser.add_argument('--x', default='')
    parser.add_argument('--seconds', type=float, default=30)
    parser.add_argument('--require-nonplanar', action='store_true')
    parser.add_argument('--catalogue')
    parser.add_argument('--output', default='strategy_extensions/forcing_q3_round5.json')
    args = parser.parse_args()
    o = {int(v) for v in args.o.split(',') if v}
    x = {int(v) for v in args.x.split(',') if v}
    assert x | o <= BOARD and not x & o and len(x) <= len(o)
    discover(o, x, args.seconds, args.require_nonplanar, args.output, args.catalogue)
