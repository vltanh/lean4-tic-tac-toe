"""Check the finite cases in the misère opening proofs in the README."""

from collections import deque
import argparse
from itertools import product
from pathlib import Path
from runpy import run_path


def check_four_square():
    source = Path(__file__).resolve().parents[1] / "TicTacToe/2D/Misere/Four/generate_certificate.py"
    game = run_path(str(source))
    survives = game["survives"]
    if not survives(0, 0) or not all(survives(1 << opening, 0) for opening in range(game["SIZE"])):
        raise ValueError("The four-square nonloss checks failed.")


def assign(root, requests, owner, assignment, omitted, avoid=()):
    """Find an augmenting path from an unmatched request to an unused cell."""
    queue = deque([root])
    predecessors = {root: (-1, -1)}
    while queue:
        request = queue.popleft()
        for cell in requests[request]:
            if cell == omitted or cell in avoid:
                continue
            incumbent = owner[cell]
            if incumbent == -1:
                while request != -1:
                    owner[cell] = request
                    assignment[request] = cell
                    request, cell = predecessors[request]
                return True
            if incumbent not in predecessors:
                predecessors[incumbent] = (request, cell)
                queue.append(incumbent)
    return False


def board_lines(side, dimension):
    cells = list(product(range(side), repeat=dimension))
    index = {cell: number for number, cell in enumerate(cells)}
    directions = [
        vector for vector in product((-1, 0, 1), repeat=dimension)
        if next((step for step in vector if step), 0) == 1
    ]
    lines = [
        [index[tuple(x + t * step for x, step in zip(start, direction))] for t in range(side)]
        for direction in directions
        for start in cells
        if all(step == 0 or x == (0 if step == 1 else side - 1)
               for x, step in zip(start, direction))
    ]
    return cells, lines


def check_odd_base(side, dimension):
    cells, lines = board_lines(side, dimension)
    # Two requests per line and one owner per cell give disjoint pairs.
    requests = [line for line in lines for _ in range(2)]
    owner = [-1] * len(cells)
    assignment = [-1] * len(requests)
    for request in range(len(requests)):
        if not assign(request, requests, owner, assignment, -1):
            raise ValueError(f"No line-covering pairing at side {side} in dimension {dimension}.")

    for omitted, request in enumerate(owner):
        adjusted = assignment.copy()
        if request != -1:
            available = owner.copy()
            available[omitted] = -1
            if not assign(request, requests, available, adjusted, omitted):
                raise ValueError(f"No pairing omitting {cells[omitted]} at side {side}.")
        if (len(set(adjusted)) != len(requests)
                or omitted in adjusted
                or any(cell not in line for cell, line in zip(adjusted, requests))):
            raise ValueError(f"Invalid pairing certificate omitting {cells[omitted]} at side {side}.")


def lean_entries(side, dimension):
    cells = list(product(range(side), repeat=dimension))
    index = {cell: number for number, cell in enumerate(cells)}
    lines = {}
    for axes in product(range(side + 2), repeat=dimension):
        if all(axis < side for axis in axes):
            continue
        line = [index[tuple(axis if axis < side else t if axis == side else side - 1 - t
                            for axis in axes)] for t in range(side)]
        lines.setdefault(sum(1 << cell for cell in line), line)

    pending = set(range(len(cells)))
    width = (len(cells) - 1).bit_length()
    entries = []
    while pending:
        # Prefer using cells which an earlier table already leaves free.
        omitted = min(pending)
        requests = [sorted(line, key=pending.__contains__) for line in lines.values() for _ in range(2)]
        owner = [-1] * len(cells)
        assignment = [-1] * len(requests)
        for request in range(len(requests)):
            if not assign(request, requests, owner, assignment, omitted):
                raise ValueError(f"No pairing omitting {cells[omitted]} at side {side}.")
        for cell in sorted(pending):
            if owner[cell] != -1 and assign(owner[cell], requests, owner, assignment, omitted, pending):
                owner[cell] = -1
        mate = list(range(len(cells)))
        for x, y in zip(assignment[::2], assignment[1::2]):
            mate[x], mate[y] = y, x
        pending.difference_update(p for p, q in enumerate(mate) if p == q)
        entries.append((sum(q << (width * p) for p, q in enumerate(mate)), assignment[::2]))
    return list(lines), width, entries


def list_literal(items, columns):
    strings = list(map(str, items))
    return "[" + ",\n    ".join(", ".join(strings[i:i + columns])
                               for i in range(0, len(strings), columns)) + "]"


def emit_lean(destination):
    lines = ["module", "", "public import TicTacToe.Common.BitPairingTable", "",
             "/-! Base pairings omitting any prescribed cell on odd boards. -/", "",
             "namespace TicTacToe", "", "open SixCube (empty)", "",
             "set_option maxRecDepth 32768", "set_option maxHeartbeats 0"]
    for side, dimension in ((5, 1), (5, 2), (9, 1), (9, 2), (9, 3)):
        masks, width, entries = lean_entries(side, dimension)
        name = f"pairing{side}Dim{dimension}"
        lines += ["", f"private def {name}Masks : List Nat :=",
                  "  " + list_literal([f"{mask:#x}" for mask in masks], 4), "",
                  f"private def {name}Entries : List (Nat × List (Fin {side ** dimension})) := ["]
        for i, (table, reserves) in enumerate(entries):
            comma = "," if i + 1 < len(entries) else "]"
            lines.append(f"  ({table:#x},\n    {list_literal(reserves, 20)}){comma}")
        lines += ["", f"public theorem {name}_omitting (p : Cell {side} {dimension}) :",
                  "    ∃ P : Pairing _, P.Covers HasLine empty ∧ P.mate p = p :=",
                  f"  BitPairing.of_omitting_tables (by decide) {width} {name}Masks {name}Entries",
                  "    (by decide +kernel) (by decide +kernel) (by decide +kernel) p"]
    with destination.open("x") as output:
        print("\n".join([*lines, "", "end TicTacToe"]), file=output)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--emit-lean", type=Path)
    args = parser.parse_args()
    if args.emit_lean:
        emit_lean(args.emit_lean)
    else:
        check_four_square()
        for side, dimension in ((5, 2), (9, 3)):
            for slice_dimension in range(dimension + 1):
                check_odd_base(side, slice_dimension)
        print("Four-square opening draws and odd-base pairing certificates verified.")
