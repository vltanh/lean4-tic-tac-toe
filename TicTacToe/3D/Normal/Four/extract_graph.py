from collections import Counter
from functools import cache
import argparse
import importlib.util
import json
from pathlib import Path
import sys

parser = argparse.ArgumentParser(description='Extract an opening proof from the Qubic TSV.')
parser.add_argument('certificate', type=Path)
parser.add_argument('verifier', type=Path)
parser.add_argument('output', type=Path)
parser.add_argument('--opening', type=int, choices=(0, 1), default=0)
args = parser.parse_args()
spec = importlib.util.spec_from_file_location('qubic_source', args.verifier)
source = importlib.util.module_from_spec(spec)
sys.modules[spec.name] = source
spec.loader.exec_module(source)

cert = source.load_tsv_certificate(str(args.certificate))
perms = [[bit.bit_length() - 1 for bit in row] for row in source.SYM_CELL_BITS]
perms_idx = {tuple(p): i for i, p in enumerate(perms)}
positions = {}
stat = Counter()
full = (1 << 64) - 1


def moves(bits):
    while bits:
        p = bits & -bits
        yield p.bit_length() - 1
        bits ^= p


@cache
def own_symmetries(a):
    images = source.all_192_transforms(a)
    smallest = min(images)
    return smallest, [i for i, image in enumerate(images) if image == smallest]


def transform(mask, i):
    return sum(source.SYM_CELL_BITS[i][q] for q in moves(mask))


def canonical(a, b):
    x, eligible = own_symmetries(a)
    y, i = min((transform(b, i), i) for i in eligible)
    return (x, y), i


def between(src, dst):
    inv = [0] * 64
    for i, j in enumerate(perms[dst]):
        inv[j] = i
    return perms_idx[tuple(inv[j] for j in perms[src])]


def tactic(a, b, seq):
    path = []
    for p in seq:
        if ((a | b) >> p) & 1:
            return None
        a2 = a | (1 << p)
        if source.has_won(a2):
            return path + [(p,)], None
        if source.winning_moves(b, a2 | b):
            return None
        threats = list(moves(source.winning_moves(a2, a2 | b)))
        if not threats:
            return None
        if len(threats) > 1:
            return path + [(p, *threats[:2])], None
        q = threats[0]
        path.append((p, q))
        a, b = a2, b | (1 << q)
    return path, (a, b)


def explore(a, b):
    if (a, b) in positions:
        return
    if (a, b) == (0, 0):
        move, sequences = args.opening, []
    else:
        node = cert[a, b]
        move, sequences = node.move, sorted(node.refutations, key=len)
    new = a | (1 << move)
    assert not ((a | b) >> move) & 1
    if source.has_won(new):
        positions[a, b] = (move, [], [])
        return
    assert not source.winning_moves(b, new | b)
    threats = list(moves(source.winning_moves(new, new | b)))
    if len(threats) >= 2:
        positions[a, b] = (move, threats[:2], [])
        return
    replies = threats or list(moves(full ^ (new | b)))
    assert replies
    groups = {}
    for q in replies:
        dest, s = canonical(new, b | (1 << q))
        groups.setdefault(dest, []).append((q, s))
    transitions = []
    for dest, related in groups.items():
        terminal = None
        continuation = None
        for seq in sequences:
            if terminal:
                break
            for q, s in related:
                res = tactic(new, b | (1 << q), seq)
                if res is None:
                    continue
                path, target = res
                if target is None:
                    terminal = q, s, path, None
                    break
                split, symmetry = canonical(*target)
                if split in cert and continuation is None:
                    continuation = q, s, path, (split, symmetry)
        if terminal:
            q, s, path, target = terminal
        elif continuation:
            q, s, path, target = continuation
        elif dest in cert:
            q, s = related[0]
            path, target = [], (dest, s)
        else:
            raise ValueError(f'missing continuation: {(a, b)}, {dest}')
        if target is not None:
            explore(*target[0])
        stat['orbit'] += 1
        stat['tactics'] += bool(path)
        stat['tactic steps'] += len(path)
        equivalent = [[r, between(t, s)] for r, t in related if r != q]
        transitions.append([q, path, target, equivalent])
    positions[a, b] = (move, threats, transitions)


explore(0, 0)
print(len(positions), stat, flush=True)
with args.output.open('x') as f:
    json.dump([[a, b, *row] for (a, b), row in positions.items()], f)
