"""Generate reserve matching certificates for the seven-cube opening strategy."""

from collections import deque
from itertools import product
from pathlib import Path
import argparse


SIDE = 7
SIZE = SIDE ** 3
DIRECTORY = Path(__file__).parent
MODULE = "TicTacToe.«3D».Normal.Seven"
NONCENTRAL_A = (555, 333, 222)
NONCENTRAL_B = (717, 171, 177, 711)
CENTRAL_B = (626, 262)
CENTRAL_C = (117, 771, 226)
CENTRAL_D = (177, 711, 355, 533)


def index(coordinates):
    x, y, z = coordinates
    return (SIDE * x + y) * SIDE + z


def point(label):
    return index(tuple(int(value) - 1 for value in str(label)))


def lines():
    """Enumerate lines in the order of the Lean geometry."""
    ordered = {}
    for axes in product(range(SIDE + 2), repeat=3):
        if all(axis < SIDE for axis in axes):
            continue
        line = tuple(sorted(
            index(tuple(t if axis == SIDE else SIDE - 1 - t if axis > SIDE else axis
                        for axis in axes))
            for t in range(SIDE)
        ))
        ordered.setdefault(line, None)
    return list(ordered)


def mask(cells):
    return sum(1 << p for p in cells)


def augment(requests, assigned, inverse, start):
    queue = deque([start])
    parent = {start: None}
    examined = set()
    while queue:
        slot = queue.popleft()
        for point in requests[slot]:
            if point in examined:
                continue
            examined.add(point)
            if point not in inverse:
                while slot is not None:
                    previous = assigned.get(slot)
                    assigned[slot] = point
                    inverse[point] = slot
                    point = previous
                    slot = parent[slot]
                return True
            occupant = inverse[point]
            if occupant not in parent:
                parent[occupant] = slot
                queue.append(occupant)
    return False


def certificate(active, spare):
    requests = [line for line in active for _ in range(2)]
    count = len(requests)
    assigned = {}
    inverse = {}
    for slot in range(count):
        assert augment(requests, assigned, inverse, slot)
    edits = []
    for line in active:
        replacements = assigned.copy()
        back = inverse.copy()
        augmented = requests + [line] * spare
        for slot in range(count, count + spare):
            assert augment(augmented, replacements, back, slot)
        edits.append([(slot, p) for slot, p in sorted(replacements.items())
                      if assigned.get(slot) != p])
    base = [assigned[slot] for slot in range(count)]
    owners = [inverse.get(p, count) for p in range(SIZE)]
    return base, owners, edits


def array(values, per_line=20):
    formatted = [str(value) for value in values]
    rows = [", ".join(formatted[i:i + per_line]) for i in range(0, len(formatted), per_line)]
    return "#[\n    " + ",\n    ".join(rows) + "\n  ]"

def pack(values):
    assert all(0 <= value < 512 for value in values)
    return sum(value << (9 * i) for i, value in enumerate(values))


def masks_file(geometric_lines):
    masks = array([mask(line) for line in geometric_lines], 4)
    return f"""module

public import {MODULE}.Certificate

namespace TicTacToe.SevenCube

@[expose] public def geometryMasks : Array Nat :=
  {masks}

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
public theorem lineMasks_eq : Bitboard.lineMasks 7 3 = geometryMasks.toList := by
  decide +kernel

end TicTacToe.SevenCube
"""


def case_file(name, labels, spare, geometric_lines):
    blocked = list(reversed([point(label) for label in labels]))
    active = [line for line in geometric_lines if set(blocked).isdisjoint(line)]
    base, inverse, edits = certificate(active, spare)
    targets = array([mask(line) for line in active], 4)
    packed = sum(mask(line) << (SIZE * i) for i, line in enumerate(active))
    patches = "[\n    " + ",\n    ".join(
        "[" + ", ".join(str(change) for change in replacement) + "]"
        for replacement in edits
    ) + "\n  ]"
    return f"""module

public import {MODULE}.LineMasks

namespace TicTacToe.SevenCube

private def targets : Array Nat :=
  {targets}

private def base : Nat :=
  {pack(base)}

private def inverse : Nat :=
  {pack(inverse)}

private def packed : Nat :=
  {packed:#x}

private def patches : List (Matching.Patch 343) :=
  {patches}

set_option maxRecDepth 12000 in
set_option maxHeartbeats 0 in
public theorem {name} : Certified {blocked} {spare} := by
  apply certify _ _ targets base inverse packed patches
  · rw [Matching.remainingTargets, lineMasks_eq]
    decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel

end TicTacToe.SevenCube
"""


def strategy_file(cases):
    imports = "\n".join(f"import {MODULE}.Cases.{name.capitalize()}" for name, _, _ in cases)

    def opening(prefix, levels, labels, padding):
        if not levels:
            return [f"{padding}exact .finish {prefix}{''.join(map(str, labels))}"]
        cells, *rest = levels
        options = [point(label) for label in cells]
        branches = " | ".join(["rfl"] * len(cells))
        rows = [
            f"{padding}refine .respond {options} (by decide) (by decide) (by decide) ?_ ?_",
            f"{padding}· intro p hp",
            f"{padding}  simp only [List.mem_cons, List.not_mem_nil, or_false] at hp",
            f"{padding}  rcases hp with {branches} <;> decide +kernel",
            f"{padding}· intro p hp",
            f"{padding}  simp only [List.mem_cons, List.not_mem_nil, or_false] at hp",
            f"{padding}  rcases hp with {branches}",
        ]
        for label in cells:
            first, *continuation = opening(prefix, rest, [*labels, label], padding + "    ")
            rows.extend([padding + "  · " + first.lstrip(), *continuation])
        return rows

    ordinary = "\n".join(opening("noncentral", [NONCENTRAL_A, NONCENTRAL_B], [], "  "))
    centered = "\n".join(opening("central", [CENTRAL_B, CENTRAL_C, CENTRAL_D], [], "  "))

    return f"""module

public import {MODULE}.Plan
{imports}

/-! The opening plan and the ordinary draw on the seven-cube. -/

namespace TicTacToe.SevenCube

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
private theorem noncentral : Plan [] [171] 1 := by
{ordinary}

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
private theorem central : Plan [171] [228] 0 := by
{centered}

/-- Both players can avoid a loss under ordinary play on the seven-cube. -/
public theorem ordinary_seven_cube_draw : OrdinaryDraw 7 3 :=
  SixCube.book_either_order (open_book central noncentral)

end TicTacToe.SevenCube
"""


def write(path, source):
    if not path.exists() or path.read_text() != source:
        path.write_text(source)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--case", help="Generate only the named opening, plus the geometry masks")
    args = parser.parse_args()
    geometric_lines = lines()
    write(DIRECTORY / "LineMasks.lean", masks_file(geometric_lines))
    cases = (
        [(f"noncentral{a}{b}", (444, a, b), 3) for a, b in product(NONCENTRAL_A, NONCENTRAL_B)]
        + [(f"central{b}{c}{d}", (555, b, c, d), 4)
           for b, c, d in product(CENTRAL_B, CENTRAL_C, CENTRAL_D)]
    )
    for name, labels, spare in cases:
        if args.case and name != args.case:
            continue
        write(DIRECTORY / "Cases" / f"{name.capitalize()}.lean",
              case_file(name, labels, spare, geometric_lines))
    if not args.case:
        write(DIRECTORY / "Strategy.lean", strategy_file(cases))


if __name__ == "__main__":
    main()
