"""Nonplanar cube-star defense gadgets and independent certificate replay.

Coordinates use the ordinary 5 x 5 x 5 board. Discovery is optional and lives
in forcing_q3_pack.py; this verifier has no optimization dependency.
"""
from functools import cache
from itertools import combinations, permutations, product
import json
from pathlib import Path

from forcing_clean import BOARD, LINES, point, xyz, won


LINE_INDEX = {line: i for i, line in enumerate(LINES)}


def is_planar(support):
    coordinates = [xyz(p) for p in support]
    origin = coordinates[0]
    vectors = [tuple(a-b for a, b in zip(p, origin)) for p in coordinates[1:]]
    for a, b in combinations(vectors, 2):
        normal = (a[1]*b[2]-a[2]*b[1], a[2]*b[0]-a[0]*b[2],
                  a[0]*b[1]-a[1]*b[0])
        if any(normal):
            return all(sum(v*n for v, n in zip(vector, normal)) == 0
                       for vector in vectors)
    return True


def canonical(gadget):
    return tuple(sorted((i, tuple(sorted(target)))
                        for i, target in zip(gadget['lines'], gadget['targets'])))


@cache
def line_symmetries():
    """A 192-element group preserving all 109 winning lines."""
    levels = [(a, b, 2, 4-b, 4-a) for a in range(5) if a != 2
              for b in range(5) if b not in (2, a, 4-a)]
    maps = set()
    for level in levels:
        for permutation in permutations(range(3)):
            for flips in product((False, True), repeat=3):
                maps.add(tuple(point(*(4-level[xyz(p)[permutation[i]]] if flips[i]
                                       else level[xyz(p)[permutation[i]]]
                                       for i in range(3))) for p in range(125)))
    assert len(maps) == 192
    result = []
    for mapping in sorted(maps):
        assert set(mapping) == BOARD and mapping[62] == 62
        image_lines = tuple(LINE_INDEX[frozenset(mapping[p] for p in line)] for line in LINES)
        assert len(set(image_lines)) == 109
        result.append((mapping, image_lines))
    return tuple(result)


def orbit_images(representative):
    result = set()
    for mapping, image_lines in line_symmetries():
        result.add(tuple(sorted((image_lines[i], tuple(sorted(mapping[p] for p in target)))
                               for i, target in canonical(representative))))
    return result


def expanded_orbits(records):
    """Expand a compact catalogue; every returned record is a literal target game."""
    seen = set()
    for representative in records:
        orbit = orbit_images(representative)
        assert len(orbit) == representative['orbit_size'] and not orbit & seen
        seen |= orbit
    return [{'kind': 'nonplanar', 'lines': [i for i, _ in key],
             'targets': [list(target) for _, target in key]} for key in sorted(seen)]


def verify_orbits(regenerate=False):
    records = json.loads(Path(__file__).with_name('forcing_q3_orbits.json').read_text())
    assert len(records) == 11
    assert sorted(record['orbit_size'] for record in records) == [6, 12]+[24]*6+[48]*3
    for representative in records:
        targets = list(map(set, representative['targets']))
        assert len(representative['lines']) == len(set(representative['lines'])) == 8
        assert all(target <= LINES[i] and 62 not in LINES[i]
                   for i, target in zip(representative['lines'], targets))
        assert not is_planar(set().union(*targets))
        check_q3(targets)
    expanded = expanded_orbits(records)
    assert len(expanded) == 306
    for gadget in expanded:
        assert not is_planar({p for target in gadget['targets'] for p in target})
    core = {p for p in BOARD if set(xyz(p)) <= {0, 2, 4} or set(xyz(p)) <= {1, 2, 3}}
    outside_counts = {}
    for gadget in expanded:
        count = len({p for target in gadget['targets'] for p in target}-core)
        outside_counts[count] = outside_counts.get(count, 0)+1
    assert outside_counts == {0: 18, 4: 192, 8: 72, 10: 24}
    if regenerate:
        from forcing_q3_catalogue import catalogue
        generated = {canonical(gadget) for gadget in catalogue()}
        assert generated == {canonical(gadget) for gadget in expanded}
    return {'nonplanar_orbits': len(records), 'nonplanar_catalogue': len(expanded),
            'line_preserving_symmetries': len(line_symmetries()),
            'outside_cell_counts': outside_counts,
            'catalogue_regenerated': regenerate}


@cache
def defender(targets):
    """Independent exact Maker-first minimax on nonempty target masks."""
    if not targets:
        return True
    if min(t.bit_count() for t in targets) < 2:
        return False
    active = 0
    for target in targets:
        active |= target
    for p in range(active.bit_length()):
        bit = 1 << p
        if not active & bit:
            continue
        after = tuple(sorted({target & ~bit for target in targets}))
        singletons = {target for target in after if target.bit_count() == 1}
        if len(singletons) > 1:
            return False
        replies = singletons or {
            1 << q for q in range(active.bit_length())
            if (active & ~bit) & (1 << q)
        }
        if not any(defender(tuple(target for target in after if not target & reply))
                   for reply in replies):
            return False
    return True


def local_wins(targets):
    points = sorted(set().union(*targets)) if targets else []
    indices = {p: i for i, p in enumerate(points)}
    masks = tuple(sorted({sum(1 << indices[p] for p in target) for target in targets}))
    return defender(masks)


def check_q3(targets):
    """Check an incidence-isomorphic Q3 vertex-star game, then its defense."""
    assert len(targets) == 8 and all(len(t) == 3 for t in targets)
    support = set().union(*targets)
    assert len(support) == 12
    assert all(sum(p in t for t in targets) == 2 for p in support)
    adjacency = [{j for j in range(8) if j != i and targets[i] & targets[j]}
                 for i in range(8)]
    assert all(len(neighbors) == 3 for neighbors in adjacency)
    assert all(len(a & b) <= 1 for a, b in combinations(targets, 2))
    color = {0: 0}
    stack = [0]
    while stack:
        i = stack.pop()
        for j in adjacency[i]:
            if j in color:
                assert color[j] != color[i]
            else:
                color[j] = 1 - color[i]
                stack.append(j)
    assert len(color) == 8 and sum(color.values()) == 4
    # A simple cubic bipartite graph on 4+4 vertices is K4,4 minus a matching.
    assert local_wins(targets)


def nonplanar_gadgets():
    """Six axis-oriented realizations of X^2+Y^2-Z^2=a^2."""
    for negative_axis in range(3):
        positive_axes = [i for i in range(3) if i != negative_axis]
        for radius in (1, 2):
            def embed(a, b, c):
                coordinates = [2, 2, 2]
                for axis, value in zip(positive_axes + [negative_axis], (a, b, c)):
                    coordinates[axis] += value
                return point(*coordinates)
            rows = []
            for sign in (-1, 1):
                for side in (-radius, radius):
                    rows.append(frozenset(embed(sign*t, side, t) for t in range(-2, 3)))
                    rows.append(frozenset(embed(side, sign*t, t) for t in range(-2, 3)))
            support = {embed(a, b, c)
                       for a in (-radius, radius)
                       for b in (-radius, radius)
                       for c in (-radius, radius)}
            support |= {embed(a, 0, 0) for a in (-radius, radius)}
            support |= {embed(0, b, 0) for b in (-radius, radius)}
            targets = [row & support for row in rows]
            assert all(row in LINE_INDEX for row in rows)
            check_q3(targets)
            yield {'kind': 'nonplanar', 'negative_axis': negative_axis,
                   'radius': radius, 'lines': [LINE_INDEX[row] for row in rows],
                   'targets': [sorted(target) for target in targets]}


def planes():
    """The 15 coordinate and six diagonal planes carrying full 5x5 grids."""
    for fixed_axis in range(3):
        other_axes = [i for i in range(3) if i != fixed_axis]
        for fixed_value in range(5):
            def embed(r, s, a=fixed_axis, v=fixed_value, other=other_axes):
                coordinates = [0, 0, 0]
                coordinates[a] = v
                coordinates[other[0]] = r
                coordinates[other[1]] = s
                return point(*coordinates)
            yield f'coordinate-{fixed_axis}-{fixed_value}', embed
    for first, second in combinations(range(3), 2):
        remaining = next(i for i in range(3) if i not in (first, second))
        for flip in (False, True):
            def embed(r, s, a=first, b=second, c=remaining, reverse=flip):
                coordinates = [0, 0, 0]
                coordinates[a] = r
                coordinates[b] = 4-r if reverse else r
                coordinates[c] = s
                return point(*coordinates)
            yield f'diagonal-{first}-{second}-{int(flip)}', embed


def planar_gadgets():
    for name, embed in planes():
        full_rows = [frozenset(embed(r, s) for s in range(5)) for r in range(5)]
        full_cols = [frozenset(embed(r, s) for r in range(5)) for s in range(5)]
        assert all(row in LINE_INDEX for row in full_rows+full_cols)
        for rows in combinations(range(5), 4):
            for cols in combinations(range(5), 4):
                for deleted in permutations(cols):
                    support = {embed(r, s) for r, d in zip(rows, deleted)
                               for s in cols if s != d}
                    lines = [full_rows[r] for r in rows]+[full_cols[s] for s in cols]
                    yield {'kind': 'planar', 'plane': name,
                           'lines': [LINE_INDEX[row] for row in lines],
                           'targets': [sorted(row & support) for row in lines]}


def verify_certificate(filename):
    certificate = json.loads(Path(filename).read_text())
    x, o = set(certificate['x']), set(certificate['o'])
    assert len(x) == len(o) and x | o <= BOARD and not x & o
    assert not won(x) and not won(o)
    used, covered = set(), set()
    kinds = {}
    for component in certificate['components']:
        lines = component['lines']
        targets = list(map(set, component['targets']))
        assert len(lines) == len(targets) and len(set(lines)) == len(lines)
        support = set().union(*targets)
        assert support and not support & (used | x | o)
        for i, target in zip(lines, targets):
            assert target <= LINES[i] and not LINES[i] & o
        assert local_wins(targets), component
        used |= support
        covered.update(lines)
        kinds[component['kind']] = kinds.get(component['kind'], 0) + 1
    assert covered == {i for i, line in enumerate(LINES) if not line & o}
    return {'round': len(x), 'live_lines': len(covered), 'used_cells': len(used),
            'free_cells': len(BOARD-x-o), 'components': kinds}


if __name__ == '__main__':
    import argparse
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('certificate', nargs='?')
    parser.add_argument('--regenerate-catalogue', action='store_true')
    args = parser.parse_args()
    if not __debug__:
        raise SystemExit('Run with Python assertions enabled.')
    gadgets = list(nonplanar_gadgets())
    assert len(gadgets) == 6
    print(json.dumps({'nonplanar_q3_gadgets': len(gadgets),
                      **verify_orbits(args.regenerate_catalogue),
                      'local_minimax_states': defender.cache_info().currsize,
                      **(verify_certificate(args.certificate) if args.certificate else {})},
                     indent=2))
