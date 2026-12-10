"""A ten-cell buffered row/column core with an additional protected pair.

The proof is ten explicit first replies followed by disjoint pairs.  No
minimax, source archive, or whole-board discovery code is used here.
"""
if not __debug__:
    raise RuntimeError('Run the buffered-core checker with assertions enabled.')

import json

BOARD = frozenset(range(10))
TARGETS = tuple(map(frozenset, (
    (0, 1, 2, 9), (3, 4, 5), (6, 7, 8),
    (0, 3, 6), (1, 4, 7), (2, 5, 8), (5, 6))))

# First X -> (first O, four permanent response pairs).
TABLE = {
    0: (5, ((3, 6), (7, 8), (1, 4), (2, 9))),
    1: (5, ((4, 7), (6, 8), (0, 3), (2, 9))),
    2: (5, ((0, 9), (3, 6), (7, 8), (1, 4))),
    3: (5, ((0, 6), (7, 8), (1, 4), (2, 9))),
    4: (5, ((1, 7), (6, 8), (0, 3), (2, 9))),
    5: (6, ((3, 4), (2, 8), (0, 9), (1, 7))),
    6: (5, ((7, 8), (0, 3), (1, 4), (2, 9))),
    7: (5, ((6, 8), (1, 4), (0, 3), (2, 9))),
    8: (5, ((6, 7), (0, 3), (1, 4), (2, 9))),
    9: (5, ((0, 2), (7, 8), (3, 6), (1, 4))),
}

PLANAR_LINES = tuple(
    [frozenset(5*r+c for c in range(5)) for r in range(5)]
    + [frozenset(5*r+c for r in range(5)) for c in range(5)]
    + [frozenset(6*r for r in range(5)), frozenset(4+4*r for r in range(5))])
LOCAL_O = frozenset((9, 18))
EMBEDDINGS = (
    (7347215, (0, 1, 2, 10, 11, 12, 20, 21, 22, 3)),
    (7347271, (21, 1, 11, 22, 2, 12, 20, 0, 10, 6)),
    (7412743, (21, 1, 11, 22, 2, 12, 20, 0, 10, 16)),
)


def first_reply(xp):
    """Return the first O move and the four disjoint permanent pairs."""
    assert type(xp) is int and xp in BOARD
    reply, pairs = TABLE[xp]
    return reply, tuple(frozenset(pair) for pair in pairs)


def checked_embedding(mask, mapping, local_o=LOCAL_O):
    """Transport the abstract defense and allow targets to enlarge/delete."""
    assert type(mask) is int and 0 <= mask < 1 << 25
    assert len(mapping) == len(set(mapping)) == 10
    assert all(type(p) is int and 0 <= p < 25 for p in mapping)
    support = frozenset(mapping)
    assert mask == sum(1 << p for p in support) and not support & local_o
    protected = tuple(frozenset(mapping[p] for p in target) for target in TARGETS)
    actual = tuple(line & support for line in PLANAR_LINES if not line & local_o)
    assert all(any(edge <= target for edge in protected) for target in actual)
    return protected


def verify():
    assert set(TABLE) == BOARD and len(TARGETS) == 7
    for xp in BOARD:
        reply, pairs = first_reply(xp)
        assert reply in BOARD-{xp} and len(pairs) == 4
        assert all(len(pair) == 2 for pair in pairs)
        assert set().union(*pairs) == BOARD-{xp, reply}
        assert sum(map(len, pairs)) == len(set().union(*pairs))
        assert all(reply in target or any(pair <= target for pair in pairs)
                   for target in TARGETS)
    images = []
    for mask, mapping in EMBEDDINGS:
        checked_embedding(mask, mapping)
        # In the used outer source, z=1 local coordinates are 5*x+y.
        # Thus local O9 and O18 are exactly actual O46 and O91.
        assert {5*p+1 for p in LOCAL_O} == {46, 91}
        images.append({'mask': mask, 'support_cells': list(mapping),
                       'actual_slice_cells': sorted(5*p+1 for p in mapping)})
    return {'buffered_core_cells': 10, 'protected_targets': 7,
            'first_moves_checked': 10, 'permanent_pairs_per_first_move': 4,
            'literal_slice_embeddings': images, 'local_O': sorted(LOCAL_O),
            'full_game_or_source_claim': False, 'minimax_used': False}


if __name__ == '__main__':
    print(json.dumps(verify(), indent=2))
