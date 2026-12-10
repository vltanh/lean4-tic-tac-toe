"""Protected-pair compounds joining a planar kernel to a cubic star kernel.

This is an optional geometric search vocabulary. It enumerates geometric
embeddings, not full-game histories. The composition proof is the same as
in global_response_ports.md. No external outcome archive is loaded.
"""
from collections import Counter, defaultdict
from functools import cache
from itertools import combinations
import json

from global_response_ports import (LINES, defender, mask, geometric_port_kernels,
                                   verify_local_ports)
from global_response_cubic import geometric_cubic8, verify_abstract


@cache
def cubic_port_kernels():
    result = list(geometric_cubic8(graph_types=(0,)))
    assert len(result) == 36816
    for part in result:
        assert len(part['ports']) == 4
        part['rows'] = list(zip(part['lines'], part['targets']))
        part['support'] = sorted({p for target in part['targets'] for p in target})
    return result


def geometric_cubic_pair_glues(o=(), x=(), dense_only=True):
    """Yield position-dependent weakenings of full planar/cubic port compounds.

    dense_only retains compounds using fewer than 3/2 cells per live carrier;
    it is a search filter, not a theorem about the omitted components.
    """
    o, x = set(o), set(x)
    planar = geometric_port_kernels()
    by_port = defaultdict(list)
    for i, part in enumerate(planar):
        for pair in part['ports']:
            by_port[tuple(sorted(pair))].append(i)
    seen = set()
    for j, cubic in enumerate(cubic_port_kernels()):
        cube_support = set(cubic['support'])
        cube_lines = set(cubic['lines'])
        for pair in cubic['ports']:
            pair = tuple(sorted(pair))
            for i in by_port[pair]:
                plane = planar[i]
                if cube_support & set(plane['support']) != set(pair):
                    continue
                common = cube_lines & {line for line, _ in plane['rows']}
                assert len(common) == 1
                shared_line, = common
                assert set(pair) <= LINES[shared_line]
                assert all(set(pair) <= set(target)
                           for line, target in cubic['rows'] + plane['rows']
                           if line == shared_line)
                full_rows = tuple(sorted([(line, tuple(sorted(target)))
                                          for line, target in cubic['rows'] + plane['rows']
                                          if line != shared_line] + [(shared_line, pair)]))
                rows = tuple((line, target) for line, target in full_rows
                             if not LINES[line] & o)
                if not rows or rows in seen:
                    continue
                support = {p for _, target in rows for p in target}
                assert not support & o
                if support & x or (dense_only and 2*len(support) >= 3*len(rows)):
                    continue
                seen.add(rows)
                yield {'kind': 'cubic-planar-pair-glue', 'planar_part': i,
                       'cubic_part': j, 'port': list(pair), 'full_rows': full_rows,
                       'lines': [line for line, _ in rows],
                       'targets': [list(target) for _, target in rows],
                       'support': sorted(support)}


def verify_cubic_glue(compound, o=(), x=(), exact_union=False):
    left = geometric_port_kernels()[compound['planar_part']]
    right = cubic_port_kernels()[compound['cubic_part']]
    pair = set(compound['port'])
    assert len(pair) == 2 and set(left['support']) & set(right['support']) == pair
    for part in (left, right):
        assert sorted(pair) in [sorted(p) for p in part['ports']]
        assert all(set(t) <= LINES[i] for i, t in part['rows'])
        assert defender(tuple(mask(t) for _, t in part['rows']) + (mask(pair),))
    raw = {frozenset(t) for _, t in left['rows'] + right['rows']} | {frozenset(pair)}
    minimal = {t for t in raw if not any(s < t for s in raw)}
    assert {frozenset(t) for _, t in compound['full_rows']} == minimal
    assert len(compound['full_rows']) == len(minimal)
    assert len({i for i, _ in compound['full_rows']}) == len(compound['full_rows'])
    assert all(set(t) <= LINES[i] for i, t in compound['full_rows'])
    rows = [(i, tuple(t)) for i, t in compound['full_rows'] if not LINES[i] & set(o)]
    assert list(zip(compound['lines'], map(tuple, compound['targets']))) == rows
    support = {p for _, t in rows for p in t}
    assert not support & (set(x) | set(o)) and sorted(support) == compound['support']
    if exact_union:
        assert defender(tuple(mask(t) for _, t in rows))
    return len(support), len(rows)


if __name__ == '__main__':
    import argparse
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--exact-example', action='store_true')
    args = parser.parse_args()
    if not __debug__:
        raise SystemExit('Run with assertions enabled.')
    verify_abstract()
    verify_local_ports()
    o, x = {0,4,33,91,124}, {62}
    compounds = list(geometric_cubic_pair_glues(o, x))
    counts = Counter((len(g['support']), len(g['lines'])) for g in compounds)
    assert counts == {(23,17):72, (23,16):412, (22,15):800, (20,14):8, (19,13):24}
    for compound in compounds:
        verify_cubic_glue(compound, o, x)
    report = {'full_cubic_port_embeddings': len(cubic_port_kernels()),
              'tight_center_o5_dense_compounds': len(compounds),
              'size_counts': {str(k): v for k, v in counts.items()},
              'whole_game_claim': False}
    if args.exact_example:
        example = next(g for g in compounds if len(g['lines']) == 17)
        assert verify_cubic_glue(example, o, x, True) == (23,17)
        report['independent_exact_23_cell_example'] = True
    print(json.dumps(report, indent=2))
