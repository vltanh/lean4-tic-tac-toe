"""Check the finite cases in the misère opening proofs in the README."""

from collections import deque
from itertools import product
from pathlib import Path
from runpy import run_path


def check_four_square():
    source = Path(__file__).resolve().parents[1] / "TicTacToe/2D/Misere/Four/generate_certificate.py"
    game = run_path(str(source))
    survives = game["survives"]
    if not survives(0, 0) or not all(survives(1 << opening, 0) for opening in range(game["SIZE"])):
        raise ValueError("The four-square nonloss checks failed.")


def assign(root, requests, owner, assignment, omitted):
    """Find an augmenting path from an unmatched request to an unused cell."""
    queue = deque([root])
    predecessors = {root: (-1, -1)}
    while queue:
        request = queue.popleft()
        for cell in requests[request]:
            if cell == omitted:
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


def check_odd_base(side, dimension):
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


if __name__ == "__main__":
    check_four_square()
    for side, dimension in ((5, 2), (9, 3)):
        for slice_dimension in range(dimension + 1):
            check_odd_base(side, slice_dimension)
    print("Four-square opening draws and odd-base pairing certificates verified.")
