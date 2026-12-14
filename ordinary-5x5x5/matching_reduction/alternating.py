"""One matching determines every legal single-cell deletion.

This exploratory checker uses no discovery solver. See README.md.
"""
from collections import deque


def deletion_frontier(lines, spare):
    """Return (safe cells, a matching), or None if no double matching exists.

    A cell is safe exactly when deleting it still leaves two distinct spare
    cells for every line. The returned matching lists two cells per line.
    """
    spare = set(spare)
    choices = [set(line) & spare for line in lines]
    owner = {}
    matched = [-1] * (2 * len(lines))

    def place(slot, seen):
        for p in sorted(choices[slot // 2]):
            if p in seen:
                continue
            seen.add(p)
            old = owner.get(p)
            if old is None or place(old, seen):
                owner[p] = slot
                matched[slot] = p
                return True
        return False

    if not all(place(slot, set()) for slot in range(len(matched))):
        return None
    assert len(set(matched)) == len(matched)
    assert all(p in choices[i // 2] for i, p in enumerate(matched))

    # An arc runs from a matched cell to each alternative for its slot.
    # Reverse reachability from unmatched cells identifies all cells that can
    # be freed by an alternating path.
    incident = {p: [] for p in spare}
    for line, cells in enumerate(choices):
        for p in cells:
            incident[p].append(line)
    safe = spare - set(matched)
    queue = deque(sorted(safe))
    visited_lines = set()
    while queue:
        p = queue.popleft()
        for line in incident[p]:
            if line in visited_lines:
                continue
            visited_lines.add(line)
            for q in matched[2 * line: 2 * line + 2]:
                if q not in safe:
                    safe.add(q)
                    queue.append(q)
    return frozenset(safe), tuple(matched)
