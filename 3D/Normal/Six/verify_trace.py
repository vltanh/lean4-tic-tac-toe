"""Check explicit local defensive strategies, using only Python's standard library."""
from functools import lru_cache
import gzip
import json
from struct import pack


@lru_cache(maxsize=16_384)
def normalize(family):
    # A smaller target contained in a larger one suffices for Maker, so the
    # larger one can be dropped. Relabel all remaining cells in increasing order.
    minimal = []
    for target in sorted(set(family), key=lambda mask: (mask.bit_count(), mask)):
        if not any(target & smaller == smaller for smaller in minimal):
            minimal.append(target)
    union = 0
    for target in minimal:
        union |= target
    if union & (union + 1) == 0:  # The existing indices already start at 0 with no gaps.
        return tuple(sorted(minimal))
    labels = []
    while union:
        point = union & -union
        union ^= point
        labels.append(point)
    return tuple(sorted(sum(1 << k for k, point in enumerate(labels) if target & point)
                        for target in minimal))


def verify_trace(path, families):
    """Verify the policy attached to each root in the agreed ordering of families."""
    with gzip.open(path, "rt", encoding="utf8") as stream:
        proof = json.load(stream)
    roots, nodes = proof["roots"], proof["nodes"]
    ordered = sorted(families, key=lambda e: (len(e), e))
    assert len(roots) == len(ordered)
    assert nodes and nodes[0] == []
    checked = [None] * len(nodes)

    def check(node_id, family):
        assert type(node_id) is int and 0 <= node_id < len(nodes)
        key = pack(f"<{len(family)}Q", *family)
        if checked[node_id] is not None:
            assert checked[node_id] == key
            return
        checked[node_id] = key
        if node_id == 0:
            assert not family
            return
        assert family and all(target.bit_count() >= 2 for target in family)
        size = max(family).bit_length()
        node = nodes[node_id]

        def descend(child, residual):
            assert type(child) is int and 0 <= child < node_id
            check(child, normalize(tuple(residual)))

        if len(node) == 3:
            # Reserve a pair. Every target containing both is defended by
            # the mate response. For all other targets, require a defense
            # using only the cells outside the pair.
            a, b, child = node
            assert type(a) is int and type(b) is int and 0 <= a < size and 0 <= b < size and a != b
            pair = (1 << a) | (1 << b)
            assert any(e & pair == pair for e in family)
            descend(child, (e & ~pair for e in family if e & pair != pair))
            return

        # Each cell 0,..,size-1 is a legal relevant Maker move. The stored
        # reply must be free. Hit targets die; the others lack Maker's cell.
        assert len(node) == 1
        replies = node[0]
        assert len(replies) == 2 * size
        for a in range(size):
            b, child = replies[2*a:2*a+2]
            assert type(b) is int and 0 <= b < size and a != b
            maker, breaker = 1 << a, 1 << b
            descend(child, (e & ~maker for e in family if not e & breaker))

    for root, family in zip(roots, ordered):
        check(root, normalize(family))
    assert all(key is not None for key in checked)
    return len(checked)
