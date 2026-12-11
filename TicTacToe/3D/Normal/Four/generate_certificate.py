"""Translate a Qubic move graph into a Lean winning-strategy certificate."""

import argparse
from collections import defaultdict, deque
from itertools import product
import json
from pathlib import Path
import re


SIZE = 64
FULL = (1 << SIZE) - 1
MODULE = "TicTacToe.«3D».Normal.Four"
DIRECTORY = Path(__file__).parent
ROWS_PER_FILE = 64
TURNS = 33


def coordinates(i):
    return i % 4, i // 4 % 4, i // 16


def index(x, y, z):
    return x + 4 * y + 16 * z


def points(bits):
    while bits:
        bit = bits & -bits
        yield bit.bit_length() - 1
        bits ^= bit


def compose(p, q):
    return tuple(p[j] for j in q)


def inverse(p):
    out = [0] * len(p)
    for i, j in enumerate(p):
        out[j] = i
    return tuple(out)


def syms_in_source_order():
    axes = ((0, 1, 2), (0, 2, 1), (1, 0, 2), (1, 2, 0), (2, 0, 1), (2, 1, 0))
    for axis, code, flip_y, flip_z in product(axes, range(8), range(2), range(2)):
        mapping = list(range(4))
        for v in range(4):
            position = v
            if code & 1 and position in (0, 3):
                position ^= 3
            if code & 2 and position in (1, 2):
                position ^= 3
            mapping[v] = position ^ (1 if code & 4 else 0)
        symmetry = []
        for i in range(SIZE):
            coords = coordinates(i)
            x, y, z = (mapping[coords[k]] for k in axis)
            symmetry.append(index(x, 3 - y if flip_y else y, 3 - z if flip_z else z))
        yield tuple(symmetry)


def write_symmetries(symmetries):
    number = {p: i for i, p in enumerate(symmetries)}
    identity = tuple(range(SIZE))
    generators = {
        "swapXY": tuple(index(y, x, z) for x, y, z in map(coordinates, range(SIZE))),
        "swapYZ": tuple(index(x, z, y) for x, y, z in map(coordinates, range(SIZE))),
        "flipX": tuple(index(3 - x, y, z) for x, y, z in map(coordinates, range(SIZE))),
        "swapShells": tuple(index(x ^ 1, y ^ 1, z ^ 1)
                            for x, y, z in map(coordinates, range(SIZE))),
        "flipInner": tuple(index(*[3 - t if t in (1, 2) else t for t in coordinates(i)])
                           for i in range(SIZE)),
    }
    text = [f"""module

public import {MODULE}.SparseTransport

@[expose] public section

namespace TicTacToe.Qubic

open Ordinary (Symmetry image)

def lookup (table : Nat) (p : Point) : Point :=
  Fin.ofNat 64 ((table >>> (6 * p.val)) &&& 63)

def involution (table : Nat) (inv : ∀ p, lookup table (lookup table p) = p)
    (lines : targets.all (fun l => targets.contains (image (lookup table) l)) = true) :
    Symmetry 4 3 :=
  ⟨⟨lookup table, lookup table, inv, inv⟩,
    Ordinary.preserves_of_check _ (target_geometry.symm ▸ lines),
    Ordinary.preserves_of_check _ (target_geometry.symm ▸ lines)⟩

set_option maxRecDepth 12000
set_option maxHeartbeats 0
"""]
    for label, perm in {"sym0": identity, **generators}.items():
        code = sum(p << (6 * i) for i, p in enumerate(perm))
        text.append(f"def {label} : Symmetry 4 3 :=\n  involution {code:#x} (by decide +kernel) (by decide +kernel)\n")
    todo = deque([identity])
    seen = {identity}
    while todo:
        p = todo.popleft()
        for name, q in generators.items():
            child = compose(q, p)
            if child in seen:
                continue
            seen.add(child)
            todo.append(child)
            text.append(f"def sym{number[child]} : Symmetry 4 3 := {name}.compose sym{number[p]}")
    assert seen == set(symmetries) and number[identity] == 0
    text.append("\nend TicTacToe.Qubic")
    (DIRECTORY / "Symmetries.lean").write_text("\n".join(text) + "\n")
    return number


def win_name(a, b):
    return f"win_{a:x}_{b:x}"


def tactic(path):
    result = ""
    for step in reversed(path):
        if len(step) == 1:
            result = f".win {step[0]}"
        elif len(step) == 3:
            result = f".fork {' '.join(map(str, step))}"
        else:
            x, o = step
            result = f".force {x} {o} ({result})"
    return result


def emit_row(row, symmetries, sym_index, opening=False):
    a, b, p, threats, branches = row
    checked = "(by decide +kernel)"
    remaining = TURNS - a.bit_count()
    head = f"public theorem {win_name(a, b)} : Winning {remaining} {a:#x} {b:#x} :="
    if opening:
        assert a == b == 0 and not threats and branches
        head = (f"public theorem opening_{p} (q : Point) (ne : q ≠ {p}) :\n"
                f"    Winning 32 (Bitboard.put 0 ({p} : Point)) (Bitboard.put 0 q) :=")
    if not branches:
        if len(threats) >= 2:
            q, r = threats
            checks = " ".join([checked] * 7)
            return [head, f"  moveForksPacked {p} {q} {r} {checks}", ""]
        return [head, f"  moveWinsPacked {p} {checked} {checked}", ""]

    options = defaultdict(int)
    bridges = {}
    for q, path, target, related in branches:
        for r, symmetry in [(q, 0), *related]:
            undo = inverse(symmetries[symmetry])
            actions = [tuple(undo[m] for m in step) for step in path]
            if target is None:
                options[tuple(actions)] |= 1 << r
                continue
            (child_a, child_b), direct = target
            back = compose(undo, inverse(symmetries[direct]))
            bridge = (f"transportedSparse sym{sym_index[back]} {checked} {checked} "
                      f"{win_name(child_a, child_b)}")
            for advance, reply in reversed(actions):
                bridge = f"moveForcesPacked {advance} {reply} {' '.join([checked] * 4)} ({bridge})"
            bridges[r] = bridge
    selected = next(points(FULL ^ (a | b | 1 << p))) if not threats else threats[0]
    forced = "true" if threats else "false"
    group_rows = ",\n    ".join(f"({group:#x}, {tactic(path)})" for path, group in options.items())
    checker = f"openingPacked {p} {selected}" if opening else f"nodePacked {p} {selected} {forced}"
    code = [head, f"  {checker}"]
    code.append(f"    [{group_rows}]" if options else "    []")
    code.append(f"    {list(bridges)} {checked}")
    if bridges:
        terms = ",\n     ".join([*bridges.values(), "True.intro"])
        code.append(f"    ⟨{terms}⟩")
    else:
        code.append("    True.intro")
    if opening:
        code.append("    q ne")
    return code + [""]


def edge_rows(rows):
    existing = set()
    for path in (DIRECTORY / "Certificate").glob("Rank*Part*.lean"):
        existing.update((int(a, 16), int(b, 16)) for a, b in
                        re.findall(r"theorem win_([\da-f]+)_([\da-f]+)", path.read_text()))
    by_position = {(row[0], row[1]): row for row in rows}
    assert by_position[0, 0][2] == 1
    needed = {(0, 0)}
    waiting = [(0, 0)]
    while waiting:
        for _, _, target, _ in by_position[waiting.pop()][4]:
            if target is not None:
                child = tuple(target[0])
                if child not in needed and child not in existing:
                    needed.add(child)
                    waiting.append(child)
    return [by_position[position] for position in needed]


def emit_all(rows, only=None, edge_output=None):
    symmetries = list(syms_in_source_order())
    output = edge_output or DIRECTORY / "Certificate"
    output.mkdir(parents=True, exist_ok=True)
    module = f"{MODULE}.Certificate"
    requirement = f"{MODULE}.Symmetries"
    if edge_output:
        rows = edge_rows(rows)
        module += ".Edge"
        requirement = f"{MODULE}.Certificate.Rank1"
        sym_index = {p: i for i, p in enumerate(symmetries)}
    else:
        sym_index = write_symmetries(symmetries)
    groups = defaultdict(list)
    for row in sorted(rows):
        groups[row[0].bit_count()].append(row)
    for rank, states in sorted(groups.items(), reverse=True):
        files = []
        higher = min((group for group in groups if group > rank), default=None)
        dependency = f"{module}.Rank{higher}" if higher is not None else requirement
        if only is not None and rank != only:
            continue
        for offset in range(0, len(states), ROWS_PER_FILE):
            file = f"Rank{rank}Part{offset // ROWS_PER_FILE}"
            files.append(file)
            code = ["module", f"public import {dependency}", "", "namespace TicTacToe.Qubic", "",
                    "set_option maxRecDepth 12000", "set_option maxHeartbeats 0", ""]
            for row in states[offset:offset + ROWS_PER_FILE]:
                if not edge_output or rank != 0:
                    code.extend(emit_row(row, symmetries, sym_index))
                if rank == 0:
                    code.extend(emit_row(row, symmetries, sym_index, opening=True))
            code.append("end TicTacToe.Qubic")
            (output / f"{file}.lean").write_text("\n".join(code) + "\n")
        imports = [f"public import {module}.{file}" for file in files]
        (output / f"Rank{rank}.lean").write_text(
            "\n".join(["module", "", *imports]) + "\n")


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("graph", type=Path)
    cli.add_argument("--rank", type=int)
    cli.add_argument("--edge-output", type=Path)
    args = cli.parse_args()
    with args.graph.open() as stream:
        emit_all(json.load(stream), args.rank, args.edge_output)
