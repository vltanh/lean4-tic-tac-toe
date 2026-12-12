"""Sufficient crossing defenses from exact rank-three component decisions.

Targets are actual-cell bitmasks.  A returned certificate is an immutable
tuple of smaller targets, one of which is contained in each input target.
The certificate has rank at most three and is an exact Breaker win under
degree_two_rank_three.  Larger input targets are only truncated after the
result has been checked; an unsuccessful bounded truncation is not a loss
proof for the input game.
"""

from itertools import combinations, islice, product

import degree_two_rank_three as rank_three


def unicyclic_safe(edges):
    """Elementary invariant: at most one cycle and one two-target per part.

    The graph has a vertex for each target and an edge for each shared cell.
    Linearity and cell degree two make this graph simple.  Connected parts
    with at most as many shared cells as targets have cycle rank at most one.
    The continuing proof is independent of the literature rank-three theorem.
    """
    rank_three.validate(edges)
    if any(edge.bit_count() < 2 for edge in edges):
        return False
    for part in rank_three.components(edges):
        if sum(edge.bit_count() == 2 for edge in part) > 1:
            return False
        shared = sum(edge.bit_count() for edge in part) - rank_three.active(part).bit_count()
        if shared > len(part):
            return False
    return True


def _certified(edges):
    return unicyclic_safe(edges) or rank_three.breaker(edges)


def validate(edges):
    """Check canonical targets, linearity, and maximum cell degree two."""
    if (not isinstance(edges, tuple)
            or not all(type(edge) is int and edge >= 0 for edge in edges)
            or edges != tuple(sorted(set(edges)))):
        raise ValueError('Targets must be a sorted tuple of distinct nonnegative masks.')
    if any((left & right).bit_count() > 1
           for left, right in combinations(edges, 2)):
        raise ValueError('Distinct targets must intersect in at most one cell.')
    seen, shared = 0, 0
    for edge in edges:
        if shared & edge:
            raise ValueError('A cell belongs to more than two targets.')
        shared |= seen & edge
        seen |= edge


def private_pairs(edges):
    """Exactly remove targets with two cells private to the remaining family.

    The reserved pairs are mutually disjoint and avoid every surviving
    target.  Cells in a removed target but outside its pair remain available
    to other targets, and may become private at the next iteration.
    """
    validate(edges)
    pairs = []
    while True:
        seen, shared = 0, 0
        for edge in edges:
            shared |= seen & edge
            seen |= edge
        keep = []
        for edge in edges:
            private = edge & ~shared
            if private.bit_count() < 2:
                keep.append(edge)
                continue
            first = private & -private
            rest = private & ~first
            pairs.append(first | (rest & -rest))
        if len(keep) == len(edges):
            return tuple(sorted(pairs)), tuple(keep)
        edges = tuple(keep)


def pairing(edges):
    """Return disjoint defensive pairs by matching, or None if none exist."""
    validate(edges)
    if any(edge.bit_count() < 2 for edge in edges):
        return None
    ordered = sorted(edges, key=lambda edge: (edge.bit_count(), edge))
    slots = tuple(edge for edge in ordered for _ in range(2))
    owner = {}

    def place(slot, visited):
        for cell in rank_three.bits(slots[slot]):
            if cell in visited:
                continue
            visited.add(cell)
            if cell not in owner or place(owner[cell], visited):
                owner[cell] = slot
                return True
        return False

    if not all(place(slot, set()) for slot in range(len(slots))):
        return None
    pairs = [0] * len(ordered)
    for cell, slot in owner.items():
        pairs[slot // 2] |= cell
    assert all(pair.bit_count() == 2 and pair & edge == pair
               for pair, edge in zip(pairs, ordered))
    return tuple(sorted(pairs))


def _truncate(part, max_truncations):
    """Select at most one bounded collection of three-subsets per component."""
    small = tuple(edge for edge in part if edge.bit_count() <= 3)
    large = tuple(edge for edge in part if edge.bit_count() > 3)
    if not large:
        return part if _certified(part) else None
    # A Maker-winning subfamily cannot become a Breaker win by adding targets.
    if not _certified(small):
        return None
    choices = [tuple(sum(cells) for cells in islice(
        combinations(rank_three.bits(edge), 3), max_truncations))
        for edge in large]
    for selected in islice(product(*choices), max_truncations):
        candidate = tuple(sorted(set(small + selected)))
        if rank_three.obstruction(candidate):
            continue
        if _certified(candidate):
            return candidate
    return None


def check(edges, certificate):
    """Freshly check containment and the exact outcome of a proposed defense."""
    validate(edges)
    rank_three.validate(certificate)
    if rank_three.active(certificate) & ~rank_three.active(edges):
        raise ValueError('The certificate uses a cell outside the input targets.')
    if not all(any(target & edge == target for target in certificate)
               for edge in edges):
        raise ValueError('An input target lacks a contained defensive target.')
    if not _certified(certificate):
        raise ValueError('The proposed rank-three game is not a Breaker win.')
    return certificate


def construct(edges, max_truncations=256, static_first=True):
    """Return a continuing defensive certificate, or None.

    Input targets may have arbitrary finite size, but must be linear and
    have maximum cell degree two.  An empty/singleton target is rejected as
    an immediate Maker win.  Private-pair removal preserves the exact
    outcome.  If every remaining target has size at most three, the result
    is therefore exact.  Otherwise at most max_truncations combinations of
    three-subsets are tried *per connected remaining component*; None then
    makes no assertion about the original outcome.

    No game-tree search is used.  static_first only controls a cheap initial
    matching attempt; it has no effect on the validity of a returned result.
    """
    validate(edges)
    if type(max_truncations) is not int or max_truncations < 0:
        raise ValueError('The truncation budget must be a nonnegative integer.')
    if type(static_first) is not bool:
        raise ValueError('static_first must be a boolean.')
    if any(edge.bit_count() < 2 for edge in edges):
        return None
    if static_first:
        pairs = pairing(edges)
        if pairs is not None:
            return check(edges, pairs)
    pairs, remaining = private_pairs(edges)
    selected = list(pairs)
    for part in rank_three.components(remaining):
        candidate = _truncate(part, max_truncations)
        if candidate is None:
            return None
        selected.extend(candidate)
    return check(edges, tuple(sorted(set(selected))))


def advance(certificate, x, free=None):
    """Play the actual X move and return (O move, next certificate).

    Moves and free are bitmasks, as in degree_two_rank_three.reply.  The
    free mask includes X's move and may contain cells outside all targets.
    The caller deletes X and the returned O from free.  None is returned as
    O only when X has exhausted the free board.  The returned certificate
    is independently a complete continuing defense, not a short-horizon
    witness used inside the structural decision theorem.
    """
    if not unicyclic_safe(certificate):
        return rank_three.reply(certificate, x, free)
    if type(x) is not int or x <= 0 or x.bit_count() != 1:
        raise ValueError('The Maker move must be a one-bit mask.')
    if free is None:
        free = rank_three.active(certificate)
    if (type(free) is not int or free < 0 or not free & x
            or rank_three.active(certificate) & ~free):
        raise ValueError('The free-cell mask must contain the move and every target.')
    short = rank_three.contract(certificate, x)
    available = free & ~x
    if not short:
        return (available & -available if available else None), ()
    assert 0 not in short
    singles = tuple(edge for edge in short if edge.bit_count() == 1)
    assert len(singles) <= 1
    candidates = singles if singles else rank_three.bits(rank_three.active(short))
    for y in candidates:
        residual = rank_three.delete(short, y)
        if unicyclic_safe(residual):
            assert y & available
            return y, residual
    raise AssertionError('The unicyclic invariant has no preserving reply.')
