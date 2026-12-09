"""Exact ordinary-game residual reduction; no external dependencies.

This is a reference solver for small residual games, not a solver for the
empty five-cube.  A target is an integer bit mask of cells a player still
needs.  Values are +1 (X wins), 0 (draw), -1 (O wins).
"""

from functools import lru_cache


def bits(mask):
    while mask:
        v = mask & -mask
        yield v
        mask ^= v


def antichain(targets):
    """Drop duplicates and targets containing a smaller target."""
    result = []
    for e in sorted(set(targets), key=lambda x: (x.bit_count(), x)):
        if not any(f & e == f for f in result):
            result.append(e)
    return tuple(sorted(result))


def after_move(x_targets, o_targets, x_turn, move):
    if x_turn:
        return antichain(e & ~move for e in x_targets), antichain(
            e for e in o_targets if not e & move
        )
    return antichain(e for e in x_targets if not e & move), antichain(
        e & ~move for e in o_targets
    )


def active_cells(x_targets, o_targets):
    active = 0
    for e in x_targets + o_targets:
        active |= e
    return active


def signatures(x_targets, o_targets, available):
    result = {}
    for v in bits(available):
        a = sum(1 << i for i, e in enumerate(x_targets) if e & v)
        b = sum(1 << i for i, e in enumerate(o_targets) if e & v)
        result[v] = (a, b)
    return result


def maximal_moves(x_targets, o_targets, available):
    """Representatives of maximal two-color target-incidence signatures.

    a is dominated by b when every X target and every O target containing
    a also contains b.  Equal signatures are interchangeable; retain the
    least numbered cell.  Fully dead cells are consequently discarded as
    soon as a live cell exists.
    """
    sig = signatures(x_targets, o_targets, available)
    result = []
    for a, sa in sig.items():
        dominated = any(
            a != b
            and sa[0] & sb[0] == sa[0]
            and sa[1] & sb[1] == sa[1]
            and (sa != sb or b < a)
            for b, sb in sig.items()
        )
        if not dominated:
            result.append(a)
    return tuple(result)


def compact(x_targets, o_targets):
    """Forget names and number of completely dead cells.

    Active cells are relabeled in increasing order.  More general residual
    hypergraph isomorphisms are valid too; this function does not search for
    them or claim a complete isomorphism canonical form.
    """
    active = tuple(bits(active_cells(x_targets, o_targets)))

    def relabel(e):
        return sum(1 << i for i, v in enumerate(active) if e & v)

    return tuple(sorted(map(relabel, x_targets))), tuple(sorted(map(relabel, o_targets)))


def value(x_targets, o_targets, x_turn=True):
    """Ordinary-game value using only residual target antichains and turn."""
    x, o = compact(antichain(x_targets), antichain(o_targets))
    return _value(x, o, x_turn)


@lru_cache(maxsize=200_000)
def _value(x, o, x_turn):
    if 0 in x:
        return 1
    if 0 in o:
        return -1
    active = active_cells(x, o)
    if not active:
        return 0
    own, opponent = (x, o) if x_turn else (o, x)
    success = 1 if x_turn else -1
    if any(e.bit_count() == 1 for e in own):
        return success
    forced = {e for e in opponent if e.bit_count() == 1}
    if len(forced) > 1:
        return -success
    moves = tuple(forced) if forced else maximal_moves(x, o, active)
    best = -success
    for move in moves:
        a, b = after_move(x, o, x_turn, move)
        a, b = compact(a, b)
        candidate = _value(a, b, not x_turn)
        if x_turn:
            best = max(best, candidate)
        else:
            best = min(best, candidate)
        if best == success:
            break
    return best


def from_position(lines, x_marks, o_marks):
    """Build the exact two-color residual game from bit-mask winning lines."""
    if x_marks & o_marks:
        raise ValueError("The occupied sets overlap")
    return antichain(line & ~x_marks for line in lines if not line & o_marks), antichain(
        line & ~o_marks for line in lines if not line & x_marks
    )
