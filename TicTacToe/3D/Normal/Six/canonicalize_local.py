from collections import Counter
from functools import cache
from pathlib import Path
import argparse
import ctypes
import gzip
import json

from verify_strategy import generate_lines
from verify_trace import normalize

parser = argparse.ArgumentParser(description='Identify equivalent local target families.')
parser.add_argument('library', type=Path)
parser.add_argument('output', type=Path)
args = parser.parse_args()
source = Path(__file__).resolve().parent
args.output.mkdir(parents=True, exist_ok=True)

library = ctypes.CDLL(str(args.library.resolve()))
library.canonical_family.argtypes = [
    ctypes.c_int, ctypes.c_int, ctypes.POINTER(ctypes.c_uint64), ctypes.POINTER(ctypes.c_int)
]
library.canonical_family.restype = None


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


@cache
def canonical(family):
    if not family:
        return (), ()
    n = max(family).bit_length()
    masks = (ctypes.c_uint64 * len(family))(*family)
    order = (ctypes.c_int * n)()
    library.canonical_family(n, len(family), masks, order)
    to = [0] * n
    for p, q in enumerate(order):
        to[q] = p
    new = tuple(sorted(sum(1 << to[p] for p in bits(edge)) for edge in family))
    return new, tuple(order)


def shorten(family):
    """Return a normalized family and the map from new cells back into the old graph."""
    minimal = []
    for t in sorted(set(family), key=lambda m: (m.bit_count(), m)):
        if not any(t & q == q for q in minimal):
            minimal.append(t)
    used = 0
    for t in minimal:
        used |= t
    perm = tuple(bits(used))
    compressed = tuple(
        sorted(sum(1 << i for i, p in enumerate(perm) if t >> p & 1) for t in minimal)
    )
    return compressed, perm


def read():
    strategy = json.loads((source / 'strategy.json').read_text())
    with gzip.open(source / 'local_defenses.json.gz', 'rt') as archive:
        trace = json.load(archive)
    lines = [set(line) for line in generate_lines()]
    components = [
        tuple(sorted(sum(1 << i for i, p in enumerate(points) if p in lines[line])
                     for line in assigned))
        for assigned, points in strategy['components']
    ]
    signatures = sorted(set(components), key=lambda family: (len(family), family))
    assert len(signatures) == len(trace['roots'])
    return trace, signatures, components


def build():
    archive, signatures, components = read()
    nodes = archive['nodes']
    visited = {}
    canonical_rows = {}

    def visit(node, family):
        if node in visited:
            assert visited[node] == family
            return canonical(family)
        visited[node] = family
        f, order = canonical(family)
        n = len(order)
        to = [0] * n
        for i, p in enumerate(order):
            to[p] = i
        row = nodes[node]

        def consume(child, residual):
            compressed, origin = shorten(residual)
            pattern, output = visit(child, compressed)
            return pattern, [to[origin[i]] for i in output]

        if not row:
            assert not family
            canonical_rows[f] = ()
        elif len(row) == 3:
            a, b, child = row
            pair = (1 << a) | (1 << b)
            out = consume(child, [t & ~pair for t in family if t & pair != pair])
            checked = (to[a], to[b], *out)
            previous = canonical_rows.get(f)
            if previous is None or len(previous) != 4:
                canonical_rows[f] = checked
        else:
            entries = []
            for a in range(n):
                b, child = row[0][2 * a:2 * a + 2]
                out = consume(child, [t & ~(1 << a) for t in family if not t >> b & 1])
                entries.append([to[a], to[b], *out])
            if f not in canonical_rows:
                canonical_rows[f] = sorted(entries)
        return f, order

    for node, f in zip(archive['roots'], signatures):
        visit(node, normalize(f))

    after = set()

    def reachable(f):
        if f in after:
            return
        after.add(f)
        row = canonical_rows[f]
        if not row:
            return
        if isinstance(row[0], list):
            for _, _, child, _ in row:
                reachable(child)
        else:
            reachable(row[2])

    bindings = []
    for f in components:
        p, origin = shorten(f)
        key, sorted_by = canonical(p)
        bindings.append((key, [origin[i] for i in sorted_by]))
        reachable(key)
    print('Reachable families', len(after), flush=True)
    with (args.output / 'local_canonical.json').open('x') as out:
        json.dump([[list(k), canonical_rows[k]] for k in sorted(after)], out)
    with (args.output / 'local_component_bindings.json').open('x') as out:
        json.dump(bindings, out)


if __name__ == '__main__':
    build()
