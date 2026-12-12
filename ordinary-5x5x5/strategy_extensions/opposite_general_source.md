# Complete opposite counter source

This package gives a permanent O7 defense at every position

\[
X_7\supseteq\{1,4,31,120\},\qquad
O_6=\{0,33,62,91,93,124\}.
\]

There are exactly \(\binom{115}{3}=246{,}905\) such positions. All are covered;
56 require the unique immediate block and the other 246,849 are quiet.
This is a complete source theorem at this frame, not a solution from the
empty board.

## Why the domain is geometrically safe

Number cells by \(25x+5y+z\). The four fixed X marks and six O marks lie in
the plane \(P:x=y\). Every winning carrier contained in P already meets O.
A carrier not contained in P meets P at most once. Consequently each of
the 68 live carriers contains at most one fixed X mark.

There are 14 carriers containing a fixed X mark: two through 1 and four
each through 4, 31, and 120. A current four must use the three variable
marks on one of these carriers. Each carrier has four possible missing
cells, giving exactly \(14\cdot4=56\) forced positions. Distinct winning
carriers meet in at most one cell, so no two of these fours can coexist.
No initial X win is possible.

There is also no quiet fork. A live carrier with three X marks uses at
least two of the three variable marks. Two such carriers therefore share
an owned variable cell. Their intersection is already occupied, so their
empty continuations are disjoint. This is a geometric fact, not a stored
game outcome.

After blocking a current four, every other live carrier has at most two
X marks. It meets the blocked four in at most one cell, and meets the
remaining fixed marks in P in at most one cell.

## The permanent defense

Each archived row is only

```text
[O7 reply, slicing axis, five 25-bit support masks]
```

Within each slice, every surviving planar carrier has a target contained
in its unoccupied support. The reader solves the exact Maker-first game
on those targets afresh. For each crossing carrier, the checker reserves
two currently empty cells. A fresh bipartite matching gives distinct
cells to the two slots of every crossing carrier, disjoint from the planar
supports.

These disjoint components give a continuing defense. If X enters a local
component, O follows its exact local defense; if X touches a reserved
pair, O takes its mate. An X move outside all surviving components cannot
complete a winning carrier, and an extra O move only deletes targets.
The controller checks actual O wins and a full-board draw. A virtual O
win is never needed for this permanent-defense theorem.

The archive has 3,613 used allocations. Its support archive is 37,396
bytes and its colex row-selection archive is 282,910 bytes. The full
replay checks 1,798 distinct local games, each using at most 15 cells.
All 246,905 position-specific crossing matchings are rebuilt. No saved
matching, minimax result, or coverage-success flag is trusted.

The discovery reused already available planar masks, transported them
inside the residual planar carrier systems, and deleted targets blocked
by additional O marks. Recombining these checked local supports with new
crossing matchings closed the domain. No new planar catalog or full-board
minimax search was needed. The theorem does not depend on discovery
completeness or on the discovery scripts.

## Files and replay

`opposite_general_source.json.gz` contains the literal allocations.
`opposite_general_source.coverage.gz` contains unsigned little-endian
32-bit row indices in colex order; these select instructions, not outcomes.
The manifest pins the two compressed byte streams and their exact frame.

For variable ranks \(a<b<c\), the index is
\(a+\binom b2+\binom c3\). Python and C++ independently agree on this order.

`opposite_general_source.py` reconstructs every local game and rejects
occupied supports, malformed rows, and changed proof inputs. Its Family
constructor compiles and runs `opposite_general_source.cpp`, which rebuilds
all 109 winning lines, visits the entire domain, checks every reply and
support against actual X, enforces all forced blocks, and constructs a
fresh crossing matching at every position. An incomplete source cannot
produce a Family object.

```bash
python opposite_general_source.py --report opposite_general_source_replay.json
```

The successful replay also exercised all 56 forced source entries, 12
quiet entries, 136 later actual moves, and isolation of returned mutable
policy lists. The complete finite gate took 26.9 seconds in the recorded
run; the timing is descriptive and is not a proof premise.

## Actual policy API

```python
from opposite_general_source import Family, advance

source = Family()                 # fresh complete replay
state = source.respond(x7)        # actual permanent O7 state
state = advance(state, next_x)    # one actual X/O round
```

`respond` returns `{kind, reply, x, o, components}`. The returned marks
are actual board marks and every nested target list is newly allocated.
The continuing policy returns `permanent`, `OWIN`, or `DRAW`; the last
case has `reply=None` when X fills the final cell.

`opposite_general_collision.py` separately closes all 115 positions where
both counter endpoints are already owned by X. `opposite_normal_prefix.py`
uses these complete sources to move the theorem back to ordinary fifth
roots.
