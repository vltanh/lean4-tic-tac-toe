# Complete square source and 228 initial-zero fifth roots

This reader proves a complete ordinary nonloss continuation for all
**6,441 square-source positions**, through O8. Combined with the
[three-carrier prefix reduction](initial0_square_prefix_reduction.md) and
the completed `initial0_normal` theorem, it supplies complete continuations
through **O10 for 228 physical fifth roots**.

These are stated position theorems. They do not settle the game from the
empty board, and the Python certificate proof is not a Lean formalization.

## Exact source and proof inputs

Cells have index `25*x+5*y+z`. The source starts after X7, with

```
{19,20,24,120,124} contained in X7,  |X7| = 7
O6 = {0,4,33,62,91,100}.
```

The 114 remaining cells give `choose(114,2) = 6,441` source positions.
Every O6-live carrier contains at most two of the five fixed X marks,
so there are no already-winning X exclusions. The complete domain includes
all eighteen current-four positions and all four quiet-fork positions.

The [literal input](initial0_square_source.json) contains **282 allocations
in 14,536 bytes**, with SHA256
`efcaf652ecd84f4222e8658b9f1d53be41e1856eb304174d3f71e8830472c68d`.
Each allocation contains only an O reply, a slicing axis, and five 25-bit
local support masks. It contains no position-coverage list, saved crossing
matching, or stored game outcome. The largest local support has eighteen
cells.

The reader derives every unordered pair of variable X marks independently.
For each allocation it solves the local defensive games by exact minimax.
For each actual source position it checks reply/support disjointness and
constructs a fresh crossing-line matching. The resulting partition is:

| Source positions | Continuation |
|---:|---|
| **6,439** | Direct O7 permanent defensive certificate |
| **2** | Forced O7 block and a complete O8 response book |
| **0** | Uncovered positions or winning exclusions |

The two deferred variable pairs are exactly `{48,72}` and `{72,96}`,
with forced O7=96 and O7=48 respectively. They use the existing
[complete current-four controller](initial0_outer_forced.md). Before either
deferred entry is accepted, the reader replays both complete 111-response
books, freshly checking all **222** O8 certificates. No other deferred
root is permitted.

An incomplete input makes `Family()` raise `UncoveredSource`; no partial
object is returned as a complete policy. An absent input raises
`MissingInput`. Exact local-game memoization is bounded between distinct
games, and saved outcomes or discovery programs are never imported.

## Why these allocations establish permanent defense

A slicing reserves one support in each of five disjoint parallel planes.
Every surviving planar winning line is protected by its checked local
Maker–Breaker game. Every surviving crossing line receives two distinct
empty cells, with all crossing pairs mutually disjoint and disjoint from
the local supports.

After an X move, O replies within the touched local component or its pair.
If no component is touched, a free O move can only remove obligations.
The components therefore protect every live winning line indefinitely.
This proves all later play, rather than a finite tactical horizon.

The runtime interface can execute this same component policy after a
handoff. An O win is reported only when O's actual occupied cells contain
a winning line. The final board-filling X move may instead return
`None, DRAW`, because no O move remains.

## Logical reuse during construction

The decisive earlier reduction fixes the additional X mark 20. Only three
live carriers then meet the four fixed prefix marks twice. This replaces
the broader 246,902-position outer obligation with the exact 6,441-position
source above and removes every generic corner collision.

The support construction also benefits from a simple comparison of local
reservations. Let C be the cells in a slice that lie on any live crossing
carrier. Suppose two already-checked local supports A and B both avoid
the current occupied cells and satisfy

\[
A\cap C\subseteq B\cap C.
\]

Any global allocation using B can replace it with A without disturbing
its crossing pairs. A crossing pair avoids B and hence avoids A on C;
new cells of A outside C cannot belong to a crossing pair. Supports in
the other parallel slices remain disjoint. Thus only the reserved cells
on live crossing carriers matter for this comparison.

Residual planar automorphisms and this comparison helped produce a small
pool. Their discovery completeness is not a proof premise: the public
reader rechecks the final literal games and matchings directly.

## Complete fifth-root controller

Let `K={4,33,62,91}`. The physical initial states have exactly five X marks
and O4=K. They are the following two disjoint families:

| Fixed X5 cells | Additional excluded cells | O5 |
|---|---|---:|
| `{0,1,20,120}` | 24,100,124 | 24 |
| `{0,1,100,120}` | 20,104,124 | 104 |

Add one distinct cell outside the fixed set, K, and the displayed
exclusions. There are 114 roots in each row, **228 in total**. The second
row is the x/y reflection of the first.

The coordinate maps and exact sixth/seventh replies are proved in the
[prefix reduction](initial0_square_prefix_reduction.md). In canonical
coordinates, O5=0; a quiet X6=124 receives O6=100 and enters this square
source. Every other quiet X6 receives O6=124 and enters the completed
normal family. A forced O6 block commutes with the corresponding setup
move on the next turn.

Only nine distinct six-X fours can occur. After their forced block every
surviving carrier has at most two X marks. Neither 100 nor 124 is owned
in those six-X states, so the next X move cannot create the broader
reduction's two-corner collision. The source premise of that restricted
conditional reduction is now supplied in full.

The normal-family theorem remains an explicit prior dependency. The gate
checks its pinned manifest, prior source-replay report, and all seventeen
bound files. It does not claim to replay its 13,351,949 component-source
positions again.

## Actual interfaces

With `ordinary-5x5x5/strategy_extensions` on the Python import path, use the
canonical square source directly as follows:

```python
from initial0_square_source import Family

source = Family()  # Fresh checks precede construction of the complete object.
reply, node = source.start({2,5,19,20,24,120,124})
reply, node = source.advance(node, next_actual_x_move)
```

For the complete earlier physical controller:

```python
from initial0_square_source import PrefixFamily, FIFTH_ROOTS, fifth, advance_fifth

family = PrefixFamily()
assert frozenset({0,1,2,20,120}) in FIFTH_ROOTS
reply, node = fifth({0,1,2,20,120}, family)
reply, node = advance_fifth(node, next_actual_x_move, family)
```

`FIFTH_ROOTS` is the exact 228-root domain. Replies and node occupied sets
are physical cell numbers. `advance_fifth` also continues `handoff` and
`permanent` nodes using the actual component defense. Stop at `OWIN` or
`DRAW`. Returned certificate lists are independent of the cached input
books, so caller mutation does not alter future source replies.

The complete `PrefixFamily` supplies the checked square policy to the
abstract conditional adapter. The latter remains independently useful
with its explicit source hypothesis and deliberately incomplete fixture
callbacks; its standalone geometry report is not used as a source outcome.

## Reproduce the complete gate

Run from the repository root:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/initial0_square_source.py
```

The full gate checks:

- Every original local allocation, all 6,439 selected direct matchings,
  and all 222 replies in the two complete deferred books.
- All **12,882 physical source handoffs**, one for each source position
  in each orientation, including four deferred O7 entries and their
  **444** physical O8 replies.
- All **2,034 distinct forced X7 bindings**, including eighteen actual
  exchanges into the square source. Deferred exchanged nodes must equal
  the already-checked ordinary source nodes exactly.
- **54** actual entries through the normal controller's forced-block API,
  their 54 next replies, and two actual normal counter wins.
- Actual permanent-component responses in canonical and physical
  coordinates, and independent returned certificates for the late books.

Incidence bounds and equality of occupied sets account for all remaining
move orders. In particular, the 12,882 physical source calls bind all
25,764 ordered early-interception histories; the second ordering needs
no new source proof.

`--input PATH` checks another literal candidate. `--coverage-only` proves
only the complete square source and explicitly leaves the fifth-prefix
gate unchecked. `--report PATH` saves a fresh report outside the immutable
input. No saved complete flag is accepted as a proof premise. Source and
dependency bytes are checked again before a full success report is returned.
