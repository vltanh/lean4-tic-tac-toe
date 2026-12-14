# Reuse local defenses through residual slice symmetries

A local defensive game can be reused through **any permutation preserving
its remaining targets**. The permutation need not preserve the entire
five-by-five plane or the cube. The five slices can use different
permutations. A fresh matching must then protect all crossing lines on the
actual board.

This gives a complete mathematical composition lemma and a small standalone
checker. It also gives a freshly checked permanent defense for the literal
outer position below. **It does not prove a complete outer family or the
empty-board game.**

## 1. The transport lemma

A local game consists of protected targets `E`, each a subset of a reserved
cell set `S`. Assume O has a Maker-first defensive policy: after every X
move in this local game, O can prevent X from eventually owning a target.
Let `f` be a bijection of the local cells. The image game has the same
policy after translating moves through `f` and `f⁻¹`.

More generally, suppose each new target `T` contains some image `f(E)` of
an old protected target. Preventing every `f(E)` prevents every `T`.
Consequently the image policy still defends the new game. This includes:

- deleting targets because a new O mark blocks their carriers;
- enlarging a target by reserving additional cells;
- deleting support cells that occur only in deleted targets.

The last operation must not shrink any remaining protected target. An X
mark on a still-used support cell is a collision and must be rejected.
A cell used only by deleted targets can be released before checking for
such collisions.

For five disjoint coordinate slices, transport each local game separately.
Reserve disjoint pairs for all remaining crossing lines, using a fresh
matching on the actual unoccupied, unreserved cells. The local games and
pairs are disjoint defensive components. O responds in the component X
just entered, using its defensive policy. Moves outside all components
allow any free response; claiming an extra O cell can only delete targets.
Every live full-board line contains a protected target, so X can never
complete a line.

This proves the full-board composition without requiring the five local
permutations to agree on a three-dimensional symmetry.

## 2. Residual symmetries are larger

The full five-by-five line board has twelve carriers: five rows, five
columns, and two diagonals. The checker constructs its 32 automorphisms
from simultaneous rank permutations commuting with reversal, independent
reflections, and transposition. It also enumerates all carrier incidence
symmetries independently and verifies that the two lists agree.

Once O blocks some carriers, only the unblocked family matters. In these
examples, positions are local indices `5*a+b`:

| Local O marks | Carrier permutations | Active-cell permutations |
|---|---:|---:|
| None | 32 | 32 |
| `{8}` = `{(1,3)}` | 12 | 12 |
| `{12}` = the center | 1,152 | 1,152 |
| `{0,12}` = one corner and the center | 72 | 4,608 |

An *active cell* belongs to an unblocked carrier. Isolated cells are not
reserved and are omitted from these counts; adding arbitrary permutations
of them would give irrelevant extra factors.

With O at the center, both diagonals and the central row and column are
blocked. Four rows and four columns remain. Their sixteen intersections
form the incidence pattern of `K₄,₄`, and each carrier has one private cell
in the blocked central row or column. The four rows and four columns can
be permuted independently, and the two families can be exchanged. This
gives `2·(4!)² = 1,152` permutations.

With O at the center and one corner, three rows and three columns remain.
Their nine intersections form `K₃,₃`. Each of the six carriers has two
private cells, which can be independently exchanged. There are therefore
`2·(3!)² = 72` carrier permutations and `72·2⁶ = 4,608` active-cell
permutations.

For O at `(1,3)`, the three common diagonal ranks `{0,2,4}` can be
permuted together. A transposition followed by exchanging levels 1 and 3
provides the second orientation. The resulting group has `3!·2 = 12`
elements. The main diagonal is the unique carrier containing three
three-carrier intersections; this distinguishes it from the other
carriers and makes the count exhaustive. The checker independently
reconstructs the exact incidence automorphisms in all four examples.

## 3. Enumerate supports by incidence classes

For each active cell, record the set of residual carriers containing it.
Cells with the same record form an incidence class. A carrier permutation
is valid precisely when it preserves the multiplicity of every record.
The checker uses pair intersections only to prune its search and checks
these full records at every accepted leaf. Pairwise intersection data
alone would not establish a valid transport.

If a support selects `k` cells from one incidence class, an image support
can select any `k` cells from the corresponding image class. This describes
all support images without enumerating every labeling of interchangeable
cells. The exact number of active-cell automorphisms is

\[
|G_{\rm carriers}|\prod_C |C|!.
\]

The routine can reject occupied support cells during generation. An optional
limit merely truncates the discovery pool: every returned image remains
valid, but a truncated pool makes no exhaustive coverage claim.

## 4. Move a checked inner-slice game to a corner slice

The rank permutation `(1,0,2,4,3)` commutes with reversal. Apply it to both
coordinates and reflect the second coordinate. This full planar symmetry
sends `(1,3)` to `(0,0)`.

The checker starts from the literal support mask `6118423`, with O at local
cell 8. It solves that local game from scratch and checks the explicit
transport to O at cell 0. It then adds O at cell 4, deletes the newly
blocked targets, and applies residual symmetries. Three resulting supports
avoid X at `{19,24}` and O at `{0,4}`. Their minimum size is twelve cells.
All three local games are independently solved again in the small gate.

Thus a checked one-O inner-slice catalog can supply an outer slice with
additional O marks. The original location of the slice and any fixed X
marks used to discover its allocation impose no further restriction:
the transported support simply has to avoid the actual occupied cells.

## 5. A literal outer repair with fresh verification

This example changes the colors of cells 24 and 100. The entire occupied
set remains the same.

| Position before O7 | X7 | O6 |
|---|---|---|
| Source | `{2,5,6,19,100,120,124}` | `{0,4,24,33,62,91}` |
| Actual target | `{2,5,6,19,24,120,124}` | `{0,4,33,62,91,100}` |

Both play O7=`20`. The old and repaired five-slice masks, with slicing axis
0, are respectively:

```text
source: 482178, 24321047, 20546361, 30434745, 13107036
target: 466818, 8050711, 11895609, 22050109, 13579728
```

The target certificate is an actual permanent defense. The checker
regenerates all 109 winning lines, solves every local game exactly, and
rebuilds the crossing-line matching without saved pairs. It then executes
and checks an actual O response after each of the 111 possible next X
moves. Its largest local support has thirteen cells.

The certificate is checked as a literal mathematical witness. No optimizer,
discovery log, source archive, or asserted relation between the old and new
masks is trusted. This establishes the specified position and shows that
broader reallocation can succeed. It does not assert that the same repair
works for every source allocation or every outer position.

## 6. Small cores supply additional slice allocations

The [nine-cell row-and-column lemma](initial0_outer_forks.md) supplies
another source game. Its explicit seven-case response table defends all
three rows and three columns of a three-by-three core. A disjoint pair
can protect one further carrier. Extra incidences between that pair and
already protected carriers merely enlarge their targets, so the
transport lemma still applies.

Two relevant seven-axis slice configurations have particularly small
catalogs:

| Local position | Eleven-cell core-and-pair supports |
|---|---:|
| O `{0,4}`, X `{19,20,24}` | 29 |
| O `{12,22}`, no fixed local X | 40 |

In the first slice, choose three of the four live rows for the core. The
remaining row offers respectively `10,10,6,3` legal pairs after excluding
X, giving 29 allocations. In the second slice, choose three of the four
live columns; the fourth has ten available pairs, giving 40 allocations.
Both diagonals are already O-blocked in these slices. These counts cover
this explicit core-and-pair construction, not all possible eleven-cell
local defenses.

The [core checker](initial0_outer_forks.py) verifies the response table and
reconstructs all 69 local allocations. They can be combined with other
slice defenses only after the actual occupied-cell checks and a fresh
crossing matching. Their existence does not establish a complete outer
source family.

## APIs and reproduction

The [standalone checker](residual_slice_transport.py) uses only the standard
library. Run from the repository root:

```bash
python3 -B ordinary-5x5x5/strategy_extensions/residual_slice_transport.py
```

The reusable entry points are:

- `checked_local_transfer(source_edges, mapping, target_edges)` checks a
  bijective transport with the target-inclusion condition.
- `support_images(mask, blocked_lines, forbidden=0, limit=None)` generates
  isomorphic local support images using residual incidence classes.
- `expanded_transfers(mask, source_blocked, actual_x, actual_o, limit=None)`
  combines residual symmetries, full planar relabeling, and deletion of
  extra O-blocked targets. A checked source defense is its premise.
- `certificate_components(x, o, certificate)` performs exact local replay
  and a fresh full-board crossing matching at the actual position.

The output distinguishes the completed transport lemma and two literal
certificates from the still-missing complete outer source family. These
arguments and checks are not a Lean formalization.
