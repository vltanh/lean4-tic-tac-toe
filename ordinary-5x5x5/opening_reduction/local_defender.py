"""Exact Maker--Breaker local solver with proved incidence domination.

Only the search is reduced.  The target family, alternating move rules,
and requirement to defeat every possible Maker move are unchanged.
"""

from functools import lru_cache


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit
        mask ^= bit


def normalize(edges):
    kept = []
    for e in sorted(set(edges), key=lambda x: (x.bit_count(), x)):
        if not any(f & e == f for f in kept):
            kept.append(e)
    active = 0
    for e in kept:
        active |= e
    points = tuple(bits(active))
    return tuple(sorted(sum(1 << i for i, v in enumerate(points) if e & v)
                        for e in kept))


def maximal(edges):
    """One representative of each maximal incidence signature."""
    signatures = {}
    for i, e in enumerate(edges):
        for v in bits(e):
            signatures[v] = signatures.get(v, 0) | (1 << i)
    representatives = {}
    for v, sig in signatures.items():
        representatives.setdefault(sig, v)
    maximal_signatures = []
    for sig in sorted(representatives, key=int.bit_count, reverse=True):
        if not any(sig & other == sig for other in maximal_signatures):
            maximal_signatures.append(sig)
    # Cells hitting more short targets are searched first.  This changes
    # ordering only; every maximal signature remains in the returned list.
    weights = [1 << (8 - min(e.bit_count(), 8)) for e in edges]
    maximal_signatures.sort(
        key=lambda sig: sum(w for i, w in enumerate(weights) if sig >> i & 1),
        reverse=True,
    )
    return tuple(representatives[sig] for sig in maximal_signatures)


def paired(edges):
    """A constructive disjoint-pair terminal certificate, when available."""
    active = 0
    for e in edges:
        active |= e
    if active.bit_count() < 2 * len(edges):
        return False
    slots = tuple(e for e in sorted(edges, key=int.bit_count) for _ in (0, 1))
    owner = {}

    def place(i, seen):
        for v in bits(slots[i]):
            if v in seen:
                continue
            seen.add(v)
            if v not in owner or place(owner[v], seen):
                owner[v] = i
                return True
        return False

    return all(place(i, set()) for i in range(len(slots)))


def defender(edges):
    return _defender(normalize(edges))


@lru_cache(maxsize=500_000)
def _defender(edges):
    if not edges:
        return True
    if any(e.bit_count() < 2 for e in edges):
        return False
    if paired(edges):
        return True
    # A move whose incident targets are contained in those of another move
    # is weakly worse for either player.  The ordinary two-color lemma in
    # README applies here with an empty O target family.
    for x in maximal(edges):
        short = tuple(sorted(set(e & ~x for e in edges)))
        threats = {e for e in short if e.bit_count() == 1}
        if len(threats) > 1:
            return False
        replies = tuple(threats) if threats else maximal(short)
        if not any(defender(tuple(e for e in short if not e & y)) for y in replies):
            return False
    return True


defender.cache_info = _defender.cache_info
defender.cache_clear = _defender.cache_clear
