"""Transport local defensive games through residual slice symmetries.

This standalone checker uses only the Python standard library. It proves the
finite incidence claims and checks two literal full-board certificates. It
does not claim a complete outer source family or an empty-board solution.
"""
from collections import Counter, defaultdict
from functools import cache
from itertools import combinations, permutations, product
from math import factorial, prod
import json

if not __debug__:
    raise RuntimeError('Run the residual-slice checker with assertions enabled.')

PLANE_ALL = (1 << 25) - 1
BOARD = frozenset(range(125))
PLANAR_LINES = tuple(
    [sum(1 << (5 * x + y) for y in range(5)) for x in range(5)]
    + [sum(1 << (5 * x + y) for x in range(5)) for y in range(5)]
    + [sum(1 << (5 * x + x) for x in range(5)),
       sum(1 << (5 * x + 4 - x) for x in range(5))])


def points(mask):
    while mask:
        low = mask & -mask
        mask -= low
        yield low.bit_length() - 1


def bits(values):
    return sum(1 << p for p in values)


def image(mask, mapping):
    return bits(mapping[p] for p in points(mask))


def blocked(o):
    assert type(o) is int and 0 <= o <= PLANE_ALL
    return sum(1 << i for i, line in enumerate(PLANAR_LINES) if line & o)


def local_targets(mask, blocked_lines):
    assert type(mask) is int and 0 <= mask <= PLANE_ALL
    assert type(blocked_lines) is int and 0 <= blocked_lines < 1 << 12
    return tuple(sorted({line & mask for i, line in enumerate(PLANAR_LINES)
                         if not blocked_lines >> i & 1}))


@cache
def defender(edges):
    """Exact Maker-first local game, with no external solver or saved outcome."""
    if not edges:
        return True
    if any(edge.bit_count() < 2 for edge in edges):
        return False
    active = 0
    for edge in edges:
        active |= edge
    for p in points(active):
        x = 1 << p
        shortened = tuple(sorted({edge & ~x for edge in edges}))
        threats = {edge for edge in shortened if edge.bit_count() == 1}
        if len(threats) > 1:
            return False
        replies = threats if threats else (1 << q for q in points(active & ~x))
        if not any(defender(tuple(edge for edge in shortened if not edge & y))
                   for y in replies):
            return False
    return True


def checked_local_transfer(source_edges, mapping, target_edges):
    """Check the generic sufficient condition for transporting a defense.

    Every target edge must contain an image of a defended source edge.
    The mapping need not preserve all planar or three-dimensional lines.
    """
    assert len(mapping) == 25 and set(mapping) == set(range(25))
    source = tuple(sorted(set(source_edges)))
    target = tuple(sorted(set(target_edges)))
    assert all(type(e) is int and 0 <= e <= PLANE_ALL for e in source + target)
    assert defender(source)
    transported = tuple(image(edge, mapping) for edge in source)
    assert all(any(old & new == old for old in transported) for new in target)
    # This second solve is only a small independent regression of the lemma.
    # The mathematical transport proof does not require it.
    assert defender(target)
    return True


@cache
def full_plane_maps():
    result = set()
    for rank in permutations(range(5)):
        if any(rank[4 - i] != 4 - rank[i] for i in range(5)):
            continue
        for swap, rx, ry in product((False, True), repeat=3):
            mapping = []
            for p in range(25):
                x, y = divmod(p, 5)
                x, y = rank[x], rank[y]
                if rx:
                    x = 4 - x
                if ry:
                    y = 4 - y
                if swap:
                    x, y = y, x
                mapping.append(5 * x + y)
            result.add(tuple(mapping))
    assert len(result) == 32
    for mapping in result:
        assert set(mapping) == set(range(25))
        assert {image(line, mapping) for line in PLANAR_LINES} == set(PLANAR_LINES)
    return tuple(sorted(result))


@cache
def signature_classes(blocked_lines):
    """Active cells grouped by the set of residual carriers containing them."""
    assert type(blocked_lines) is int and 0 <= blocked_lines < 1 << 12
    live = tuple(i for i in range(12) if not blocked_lines >> i & 1)
    classes = defaultdict(int)
    for p in range(25):
        signature = sum(1 << i for i in live if PLANAR_LINES[i] >> p & 1)
        if signature:
            classes[signature] |= 1 << p
    return live, dict(classes)


@cache
def carrier_automorphisms(blocked_lines):
    """All carrier permutations preserving exact cell-incidence multiplicities.

    Pair intersections prune the search, but full incidence signatures are
    checked at every accepted leaf; pair data alone would be insufficient.
    """
    live, classes = signature_classes(blocked_lines)
    multiplicity = {s: mask.bit_count() for s, mask in classes.items()}
    color = {i: tuple(sorted((s.bit_count(), multiplicity[s])
                            for s in classes if s >> i & 1)) for i in live}
    candidates = {i: tuple(j for j in live if color[j] == color[i]) for i in live}
    pair = {(i, j): sum(multiplicity[s] for s in classes
                        if s >> i & 1 and s >> j & 1) for i in live for j in live}
    order = sorted(live, key=lambda i: (len(candidates[i]),
                   -sum(pair[i, j] for j in live if j != i)))
    answer, partial, used = [], {}, set()

    def visit(k):
        if k == len(order):
            moved = {sum(1 << partial[i] for i in live if s >> i & 1): n
                     for s, n in multiplicity.items()}
            if moved == multiplicity:
                answer.append(tuple(partial.get(i, i) for i in range(12)))
            return
        i = order[k]
        for j in candidates[i]:
            if j in used or any(pair[i, h] != pair[j, q] for h, q in partial.items()):
                continue
            partial[i] = j
            used.add(j)
            visit(k + 1)
            used.remove(j)
            del partial[i]
    visit(0)
    assert answer
    return tuple(answer)


def signature_image(signature, mapping):
    return sum(1 << mapping[i] for i in range(12) if signature >> i & 1)


def active_automorphism_count(blocked_lines):
    """Count active-cell bijections, omitting irrelevant isolated cells."""
    _, classes = signature_classes(blocked_lines)
    return len(carrier_automorphisms(blocked_lines)) * prod(
        factorial(mask.bit_count()) for mask in classes.values())


def support_images(mask, blocked_lines, forbidden=0, limit=None):
    """Generate exact local-game images without labeling all equivalent cells.

    A limit restricts the discovery pool only. It is not a coverage claim.
    Every returned mask has a local game isomorphic to the supplied one.
    """
    assert type(mask) is int and 0 <= mask <= PLANE_ALL
    assert type(forbidden) is int and 0 <= forbidden <= PLANE_ALL
    assert limit is None or (type(limit) is int and limit > 0)
    _, classes = signature_classes(blocked_lines)
    counts = {s: (mask & m).bit_count() for s, m in classes.items()}
    seen = set()
    for mapping in carrier_automorphisms(blocked_lines):
        choices = []
        for signature, count in counts.items():
            if not count:
                continue
            moved = signature_image(signature, mapping)
            available = classes[moved] & ~forbidden
            if available.bit_count() < count:
                break
            choices.append(tuple(bits(row) for row in combinations(points(available), count)))
        else:
            for parts in product(*choices):
                candidate = 0
                for part in parts:
                    candidate |= part
                if candidate in seen:
                    continue
                seen.add(candidate)
                yield candidate
                if limit is not None and len(seen) >= limit:
                    return


def expanded_transfers(mask, source_blocked, actual_x, actual_o, limit=None):
    """Residual symmetry, full planar relabeling, and deletion of blocked edges.

    The source local defense is a premise. Actual O may block extra carriers.
    Cells used only by deleted targets are released before the collision test.
    """
    assert not actual_x & actual_o
    assert limit is None or (type(limit) is int and limit > 0)
    target_blocked, active = blocked(actual_o), 0
    for i, line in enumerate(PLANAR_LINES):
        if not target_blocked >> i & 1:
            active |= line
    seen = set()
    for mapping in full_plane_maps():
        line_map = tuple(PLANAR_LINES.index(image(line, mapping)) for line in PLANAR_LINES)
        moved_blocked = signature_image(source_blocked, line_map)
        if moved_blocked & ~target_blocked:
            continue
        start = image(mask, mapping)
        for support in support_images(start, moved_blocked,
                                      forbidden=(actual_x | actual_o) & active):
            answer = support & active
            if answer in seen:
                continue
            assert not answer & (actual_x | actual_o)
            seen.add(answer)
            yield answer
            if limit is not None and len(seen) >= limit:
                return


def full_lines():
    answer = set()
    for direction in product((-1, 0, 1), repeat=3):
        if next((d for d in direction if d), 0) != 1:
            continue
        for start in product(range(5), repeat=3):
            if all(0 <= a + 4 * d < 5 for a, d in zip(start, direction)):
                answer.add(frozenset(25 * (start[0] + t * direction[0])
                    + 5 * (start[1] + t * direction[1]) + start[2] + t * direction[2]
                    for t in range(5)))
    assert len(answer) == 109
    assert all(len(a & b) <= 1 for a, b in combinations(answer, 2))
    return tuple(sorted(answer, key=lambda line: tuple(sorted(line))))


LINES = full_lines()


def oriented(p, axis):
    xyz = p // 25, p // 5 % 5, p % 5
    other = [d for d in range(3) if d != axis]
    return 5 * xyz[other[0]] + xyz[other[1]], xyz[axis]


def certificate_components(x, o, certificate):
    """Fresh local minimax and crossing matching at the actual full position."""
    x, o = frozenset(x), frozenset(o)
    assert x | o <= BOARD and not x & o and not any(line <= x for line in LINES)
    axis, masks = certificate
    assert type(axis) is int and axis in range(3) and len(masks) == 5
    assert all(type(m) is int and 0 <= m <= PLANE_ALL for m in masks)
    local = frozenset(p for p in BOARD
                      if masks[oriented(p, axis)[1]] >> oriented(p, axis)[0] & 1)
    assert not local & (x | o)
    planar, crossing = [[] for _ in range(5)], []
    for line in LINES:
        if line & o:
            continue
        layers = {oriented(p, axis)[1] for p in line}
        if len(layers) == 1:
            planar[next(iter(layers))].append(bits(line & local))
        else:
            crossing.append(line)
    components = [tuple(sorted(set(edges))) for edges in planar if edges]
    for component in components:
        assert defender(component)
    spare = BOARD - x - o - local
    slots = [tuple(sorted(line & spare)) for line in crossing for _ in range(2)]
    owner = {}

    def augment(slot, visited):
        for p in slots[slot]:
            if p in visited:
                continue
            visited.add(p)
            if p not in owner or augment(owner[p], visited):
                owner[p] = slot
                return True
        return False
    assert all(augment(slot, set()) for slot in range(len(slots)))
    assigned = {slot: p for p, slot in owner.items()}
    assert len(assigned) == len(slots)
    for i in range(len(crossing)):
        components.append((bits((assigned[2 * i], assigned[2 * i + 1])),))
    check_components(x, o, components)
    return tuple(components)


def check_components(x, o, components):
    used, targets = 0, []
    occupied = bits(x | o)
    for component in components:
        active = 0
        for edge in component:
            active |= edge
        assert not active & (occupied | used)
        used |= active
        assert defender(component)
        targets.extend(component)
    for line in LINES:
        if not line & o:
            line_mask = bits(line)
            assert any(edge & line_mask == edge for edge in targets)


def checked_reply(x, o, components, xp):
    """One actual reply using the permanent disjoint-component strategy."""
    assert xp in BOARD - x - o
    xx, bit = x | {xp}, 1 << xp
    assert not any(line <= xx for line in LINES)
    touched = [i for i, component in enumerate(components)
               if any(edge & bit for edge in component)]
    assert len(touched) <= 1
    shortened = [tuple(sorted({edge & ~bit for edge in component}))
                 for component in components]
    free = BOARD - xx - o
    assert free
    if touched:
        component = shortened[touched[0]]
        active = 0
        for edge in component:
            active |= edge
        q = next(q for q in points(active) if q in free
                 and defender(tuple(edge for edge in component if not edge >> q & 1)))
    else:
        q = min(free)
    after = tuple(tuple(edge for edge in component if not edge >> q & 1)
                  for component in shortened)
    check_components(xx, o | {q}, after)
    return q


FIXTURE = {
    'source_x7': (2, 5, 6, 19, 100, 120, 124),
    'source_o6': (0, 4, 24, 33, 62, 91),
    'target_x7': (2, 5, 6, 19, 24, 120, 124),
    'target_o6': (0, 4, 33, 62, 91, 100),
    'reply': 20,
    'source_certificate': (0, (482178, 24321047, 20546361, 30434745, 13107036)),
    'target_certificate': (0, (466818, 8050711, 11895609, 22050109, 13579728)),
}


def verify():
    group_cases = ((0, 32, 32), (1 << 8, 12, 12), (1 << 12, 1152, 1152),
                   ((1 << 0) | (1 << 12), 72, 4608))
    groups = []
    for o, carrier_count, active_count in group_cases:
        signature = blocked(o)
        assert len(carrier_automorphisms(signature)) == carrier_count
        assert active_automorphism_count(signature) == active_count
        groups.append({'o': list(points(o)), 'carrier_automorphisms': carrier_count,
                       'active_cell_automorphisms': active_count})
    assert set(carrier_automorphisms(0)) == {
        tuple(PLANAR_LINES.index(image(line, mapping)) for line in PLANAR_LINES)
        for mapping in full_plane_maps()}

    # The rank permutation commuting with reversal, followed by one axis
    # reflection, sends the inner O at(1,3) to the corner(0,0).
    rank = (1, 0, 2, 4, 3)
    mapping = tuple(5 * rank[p // 5] + 4 - rank[p % 5] for p in range(25))
    assert mapping in full_plane_maps() and mapping[8] == 0
    source_mask, source_o = 6118423, 1 << 8
    source_game = local_targets(source_mask, blocked(source_o))
    assert defender(source_game)
    target_mask, target_o = image(source_mask, mapping), 1 << 0
    checked_local_transfer(source_game, mapping,
                           local_targets(target_mask, blocked(target_o)))
    local_images = list(expanded_transfers(source_mask, blocked(source_o),
                        (1 << 19) | (1 << 24), (1 << 0) | (1 << 4)))
    assert len(local_images) == 3 and min(m.bit_count() for m in local_images) == 12
    for mask in local_images:
        assert defender(local_targets(mask, blocked((1 << 0) | (1 << 4))))
        assert not mask & bits((0, 4, 19, 24))

    source_x, source_o = frozenset(FIXTURE['source_x7']), frozenset(FIXTURE['source_o6'])
    target_x, target_o = frozenset(FIXTURE['target_x7']), frozenset(FIXTURE['target_o6'])
    q = FIXTURE['reply']
    assert len(source_x) == len(target_x) == 7 and len(source_o) == len(target_o) == 6
    assert q in BOARD - source_x - source_o and q in BOARD - target_x - target_o
    assert source_x | source_o == target_x | target_o
    certificate_components(source_x, source_o | {q}, FIXTURE['source_certificate'])
    components = certificate_components(target_x, target_o | {q}, FIXTURE['target_certificate'])
    counts = Counter()
    for xp in sorted(BOARD - target_x - target_o - {q}):
        checked_reply(target_x, target_o | {q}, components, xp)
        counts['actual_next_x_replies'] += 1
    assert counts['actual_next_x_replies'] == 111
    return {'complete_residual_transport_lemma': True,
            'groups': groups, 'inner_O_to_corner_images_checked': 3,
            'literal_full_board_certificates_checked': 2, **counts,
            'largest_target_local_support': max(m.bit_count() for m in FIXTURE['target_certificate'][1]),
            'new_outer_family_claimed': False, 'empty_board_outcome_claimed': False,
            'external_solver_or_archive_used': False}


if __name__ == '__main__':
    print(json.dumps(verify(), indent=2))
