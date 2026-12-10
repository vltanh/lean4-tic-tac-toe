"""Find a misère nonloss strategy and emit its finite replay certificate."""

from collections import defaultdict
from functools import cache
from pathlib import Path


SIZE = 16
FULL = (1 << SIZE) - 1
LINES = ([15 << (4 * row) for row in range(4)]
         + [0x1111 << col for col in range(4)]
         + [0x8421, 0x1248])
LOSES = [any(mask & line == line for line in LINES) for mask in range(FULL + 1)]
MODULE = "TicTacToe.«2D».Misere.Four"
DIRECTORY = Path(__file__).parent
ROWS_PER_FILE = 256


def points(mask):
    while mask:
        next_bit = mask & -mask
        yield next_bit.bit_length() - 1
        mask ^= next_bit


@cache
def survives(own, opponent):
    free = FULL ^ (own | opponent)
    for p in points(free):
        shifted_opp = opponent | (1 << p)
        remaining = free ^ (1 << p)
        if LOSES[shifted_opp] or not remaining:
            continue
        for q in points(remaining):
            shifted_own = own | (1 << q)
            if not LOSES[shifted_own] and survives(shifted_own, shifted_opp):
                break
        else:
            return False
    return True


def proof_graph(opening):
    rows = {}

    def visit(own, opponent):
        if (own, opponent) in rows:
            return
        replies = []
        rows[own, opponent] = replies
        free = FULL ^ (own | opponent)
        for p in points(free):
            shifted_opp = opponent | (1 << p)
            remaining = free ^ (1 << p)
            if LOSES[shifted_opp] or not remaining:
                continue
            for q in points(remaining):
                shifted_own = own | (1 << q)
                if not LOSES[shifted_own] and survives(shifted_own, shifted_opp):
                    replies.append((p, q))
                    visit(shifted_own, shifted_opp)
                    break
            else:
                raise ValueError(f"No legal nonlosing reply at {own}, {opponent}, {p}")
    visit(1 << opening, 0)
    return rows


def theorem_name(own, opponent):
    return f"safe_{own}_{opponent}"


def emit(opening, rows):
    groups = defaultdict(list)
    for own, opponent in sorted(rows):
        groups[own.bit_count()].append((own, opponent))
    for tier, states in sorted(groups.items(), reverse=True):
        files = []
        for offset in range(0, len(states), ROWS_PER_FILE):
            file = f"Rank{tier}Part{offset // ROWS_PER_FILE}"
            files.append(file)
            requirement = f"{MODULE}.Certificate.Rank{tier + 1}" if tier + 1 in groups else f"{MODULE}.Rules"
            lines = ["module", f"public import {requirement}", "",
                     "namespace TicTacToe.FourSquare", ""]
            for own, opponent in states[offset:offset + ROWS_PER_FILE]:
                edges = rows[own, opponent]
                proofs = [theorem_name(own | (1 << q), opponent | (1 << p)) for p, q in edges]
                conditions = ("⟨" + ", ".join(proofs + ["True.intro"]) + "⟩"
                              if proofs else "True.intro")
                lines.extend([f"public theorem {theorem_name(own, opponent)} : Misere.Nonloss 4 2 {own} {opponent} :=",
                              f"  node {edges} (by decide +kernel)",
                              f"    {conditions}", ""])
            lines.append("end TicTacToe.FourSquare")
            (DIRECTORY / "Certificate" / f"{file}.lean").write_text("\n".join(lines) + "\n")
        imports = [f"public import {MODULE}.Certificate.{file}" for file in files]
        (DIRECTORY / "Certificate" / f"Rank{tier}.lean").write_text(
            "\n".join(["module", "", *imports]) + "\n"
        )
    (DIRECTORY / "Opening.lean").write_text(
        f"""module

public import {MODULE}.Certificate.Rank1

namespace TicTacToe.FourSquare

/-- The corner opening suffices for the first player to draw or win. -/
public theorem corner_nonloss : Misere.Nonloss 4 2 {1 << opening} 0 :=
  {theorem_name(1 << opening, 0)}

end TicTacToe.FourSquare
"""
    )


if __name__ == "__main__":
    opening = 0
    assert survives(1 << opening, 0)
    emit(opening, proof_graph(opening))
