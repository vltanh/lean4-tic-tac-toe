"""Replay the complete defensive strategy on the 6 x 6 x 6 board."""
import argparse
import ctypes
import json
from collections import Counter
from hashlib import sha256
from itertools import permutations, product
from pathlib import Path

HERE = Path(__file__).resolve().parent
CELLS = frozenset(range(216))


def encode(p):
    return 36 * p[0] + 6 * p[1] + p[2]


def bitset(indices):
    return sum(1 << i for i in indices)


def generate_lines():
    lines = set()
    for p in product(range(6), repeat=3):
        for d in product((-1, 0, 1), repeat=3):
            if not any(d):
                continue
            if all(0 <= p[k] + 5 * d[k] < 6 for k in range(3)):
                points = (encode(tuple(p[k] + i * d[k] for k in range(3))) for i in range(6))
                lines.add(tuple(sorted(points)))
    assert len(lines) == 148
    return sorted(lines)


def cover_openings(openings):
    # Reordering the three reversal pairs commutes with t -> 5-t. Applying
    # it simultaneously on all axes therefore preserves complete lines.
    sources = [(p // 36, p // 6 % 6, p % 6) for p in openings]
    covered = set()
    for levels in permutations(range(3)):
        for axes in permutations(range(3)):
            for flips in product((False, True), repeat=3):
                for p in sources:
                    q = []
                    for axis, flip in zip(axes, flips):
                        v = p[axis]
                        w = levels[min(v, 5 - v)]
                        q.append(5 - w if (v >= 3) ^ flip else w)
                    covered.add(encode(q))
    assert covered == CELLS


def verify(path, library, trace=None):
    raw = path.read_bytes()
    print("Strategy SHA-256:", sha256(raw).hexdigest(), flush=True)
    strategy = json.loads(raw)
    assert strategy["board_size"] == 6
    roots = {int(k): v for k, v in strategy["roots"].items()}
    assert set(roots) <= CELLS
    cover_openings(roots)

    lines = generate_lines()
    through = [bitset(i for i, line in enumerate(lines) if p in line) for p in range(216)]
    all_lines = (1 << len(lines)) - 1
    components = []
    for ids, points in strategy["components"]:
        assert 0 < len(points) <= 62 and len(set(points)) == len(points) and set(points) <= CELLS
        assert 0 < len(ids) <= 62 and len(set(ids)) == len(ids) and all(0 <= i < 148 for i in ids)
        goals = tuple(sorted(bitset(k for k, p in enumerate(points) if p in lines[i]) for i in ids))
        assert all(goal.bit_count() >= 2 for goal in goals)
        components.append((bitset(points), bitset(ids), goals))

    signatures = set()
    counts = Counter()

    def leaf(maker, breaker, parts):
        unavailable = bitset(maker | breaker)
        covered = 0
        for v in breaker:
            covered |= through[v]
        for part in parts:
            assert type(part) is int and 0 <= part < len(components)
            points, assigned_lines, goals = components[part]
            assert not (points & unavailable)
            assert not (assigned_lines & covered)
            unavailable |= points
            covered |= assigned_lines
            signatures.add(goals)
        assert covered == all_lines
        counts[len(maker)] += 1

    def visit(maker, breaker, tree):
        if isinstance(tree, list):
            leaf(maker, breaker, tree)
            return
        legal = CELLS - maker - breaker
        assert isinstance(tree, dict) and {int(k) for k in tree} == legal
        for key, (o, child) in tree.items():
            x = int(key)
            assert type(o) is int and o in legal and o != x
            nx = maker | {x}
            if len(nx) >= 6:
                assert not any(nx.issuperset(line) for line in lines)
            visit(nx, breaker | {o}, child)

    first_reply = strategy["first_defender_move"]
    assert type(first_reply) is int and first_reply in CELLS
    for opening, root in roots.items():
        assert opening != first_reply
        visit({opening}, {first_reply}, root)
    print("All legal opening branches covered. Leaves by round:", dict(sorted(counts.items())), flush=True)

    if trace is not None:
        from verify_trace import verify_trace
        nodes = verify_trace(trace, signatures)
        print(f"Checked {nodes} explicit defense nodes.", flush=True)
    else:
        u64 = ctypes.c_uint64
        engine = ctypes.CDLL(str(library.resolve()))
        engine.evaluate.argtypes = [ctypes.c_int, ctypes.POINTER(u64), ctypes.c_int]
        engine.evaluate.restype = ctypes.c_int
        for goals in sorted(signatures, key=lambda family: (len(family), family)):
            result = engine.evaluate(len(goals), (u64 * len(goals))(*goals), 0)
            if result != 0:
                raise ValueError(f"Failed local defense: {goals}, solver result {result}")
    print(f"PASS: {sum(counts.values())} leaves, {len(components)} component records, "
          f"{len(signatures)} distinct local games, all defended.", flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--library", type=Path, default=HERE / "component_reference.so")
    parser.add_argument("--strategy", type=Path, default=HERE / "strategy.json")
    parser.add_argument("--trace", type=Path, help="check explicit local replies in Python instead of calling a solver")
    args = parser.parse_args()
    if not __debug__:
        raise RuntimeError("Run Python with assertions enabled.")
    verify(args.strategy, args.library, args.trace)
