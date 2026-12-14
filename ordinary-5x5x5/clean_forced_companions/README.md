# Complete continuation after a clean four has been blocked

This package proves an ordinary nonlosing continuation from **151,872 exact
post-O7 positions**. Every later legal X move is allowed, including moves at
either inner counter cell, 31 or 93. O reaches an actual win or a permanent
full-board defense by **O10**. A permanent defense can continue beyond round ten.

Cells are numbered `25*x + 5*y + z`, with coordinates from zero through four.
The game uses all 109 ordinary straight winning lines and stops when either
player actually wins. This computation is not yet formalized in Lean.

## Exact starting positions

Set

```
A = {1,120}
C = {0,4,33,62,91,124}.
```

Choose one of these six lines L and any hole h in `L minus A`:

| Line | Its coordinate-swapped partner |
|---|---|
| `{104,108,112,116,120}` | `{24,48,72,96,120}` |
| `{1,6,11,16,21}` | `{1,26,51,76,101}` |
| `{100,105,110,115,120}` | `{20,45,70,95,120}` |

Let `F = A union (L minus {h})`. It has five X marks. The theorem starts at

```
X7 = F + any two cells outside F and C+{h}
O7 = C+{h},
```

with X to move. Each of the 24 choices of `(F,h)` permits all
`C(113,2)=6,328` extra pairs. The domains are disjoint and total 151,872
positions. There are no excluded actual starting positions.

The starting O set already contains h: adopting the controller plays no
additional move. It also already contains 0 and 124. **Earlier interceptions
of 0 or 124 require separate strategies.** This theorem does not assert an
earlier opening controller or settle the empty-board game.

After h has been blocked, every live line contains at most one point of F.
Thus X7 has at most three marks on every live line, and no legal X8 can win
before O responds. The verifier checks this geometry independently.

## All endpoint ownership cases

Write `s=31`, `r=93`, and `Q=C+{31}`. The exact partition is:

| X ownership at the cut | Actual roots | Continuation | Latest defense or win |
|---|---:|---|---:|
| Neither endpoint; good companion | 146,502 | Two permanent defensive completions | O10 |
| Neither endpoint; exceptional companion | 18 | One permanent completion and a literal endpoint repair | O9 |
| Only 93 | 2,664 | Normal seventh-move retiming | O8 |
| Only 31 | 2,664 | Companion retiming, including the explicit exceptional leaves | O8 |
| Both 31 and 93 | 24 | An already-aligned both-inner defense | O7 |
| **Total** | **151,872** | | |

### Two defensive completions

When both endpoints are empty, the normal source certifies

```
(X7+{93}, C+{h,31}),
```

and a companion table certifies

```
(X7+{31}, C+{h,93}).
```

Each is a pure Maker–Breaker defense with X to move. The normal source is the
published universal H8 theorem: its eight-X set contains `{1,93,120}` and has
exactly the original four, so every defensive reply is forced to be h.

The two completions can be maintained together while actual play has one
fewer mark of each color. An X move at either endpoint immediately adopts
that completion after O takes the other endpoint. If an outside X move
creates a four, both permanent defenses must answer its same unique hole,
so O makes that common forced block. If it creates no four, O takes 31 and
threatens 93 on `{0,31,62,93,124}`. X must take 93 or allow an actual O win;
after X93, the pending pure component response aligns the permanent defense.

The responses used in these virtual completions never stop on a virtual O
win. Only a line in the actual returned O set is an ordinary O win.

### Why one further forced block is enough

Only two marks have been added to F at the starting cut. Any live triple
must contain both of them and one point of F; there can be at most one such
line. If X8 completes a four on that line, it contains all three newly added
X marks. After O blocks it, every other live line meets F at most once and
that new line at most once. It therefore has at most two X marks.

X9 is consequently quiet. O can finish the counter then, and the forced X10
reply leads to a permanent defense at O10. The finite checker enumerates all
**3,096** possible common-block cases across the good starting roots and
checks this bound. It is not assumed from a simulated opponent.

### Endpoint ownership and the 18 exceptions

With only 93 already owned, the `normal_seventh` adapter reorders the already
played block h with O's later 31. With only 31 owned, the companion table
reorders h with O's later 93. Every state reached when X acquires both inner
marks has the form `F+{31,93,t}`. The both-inner certificate at `F+{31,93}`
already uses O7=h; feeding it t gives an actual O8 response. This constructs
all **2,664 endpoint-collision defenses** without a new collision table.

Eighteen otherwise legal virtual companions have a second four and therefore
cannot supply the second permanent completion. They are not called defended
by the virtual table. Their actual X7 positions have a single live triple
with holes 31 and k. If X8=31, the archive supplies the checked actual O8=k
defense. Every other X8 uses the normal completion, directly or through the
ordinary counter, ending by O9. The same literal leaves handle the two
possible arrival orders when 31 was already X at the starting cut.

## Compact original proof inputs

`tables.tar.gz` contains twelve companion representatives and their colex
coverage arrays. There are 5,576 original planar-support rows, covering all
73,251 good canonical positions, or 146,502 after x/y exchange. The canonical
coordinate map applies rank permutation `(0,3,2,1,4)` on every coordinate,
optionally after exchanging x and y. All line and plane mappings are checked.

The auxiliary table domain has 74,592 pairs: 1,332 already complete X's
original line by taking h, and nine have a second four. Both exclusion classes
are regenerated exactly. The first cannot arise in an actual starting root,
where O already owns h; the second is covered by the 18 actual ordinary
repairs after symmetry. There are no missing virtual good cases or omitted
actual ordinary cases. `exceptions.json.gz` contains only those 18 literal
actual certificates.

## Independent replay and source dependencies

From the repository root:

```sh
python3 -B ordinary-5x5x5/clean_forced_companions/verify.py
```

The **default gate is self-contained within the public repository**. It first
reruns the complete `normal_universal` source gate in a subprocess, including
all 153,474,984 nonwinning source positions and the exact 1,164 winning
exclusions. It then:

1. Regenerates all 109 lines, all 151,872 actual roots, both endpoint cases,
   every excluded virtual pair, and all 3,096 common-block geometries.
2. Solves every companion local game by exact minimax and freshly compiles
   the public matching checker. Every good canonical entry receives a fresh
   crossing-line matching. Saved matchings and search outcomes are not proof inputs.
3. Checks the 24 actual both-inner source certificates and constructs every
   endpoint collision, including both actual arrival orders.
4. Checks all 18 literal exceptions, all their X8 moves and the exceptional
   retimings with 31 already owned.
5. Exercises the two-completion adapter in every clean hole class, including
   every X9 move after 48 selected forced blocks and the actual counter exits.
   These execution checks supplement the universal component invariant and
   complete finite source bindings; they do not replace either proof.

Only Python's standard library, a C++20 compiler and public checker modules
are needed. The checker rejects Python `-O`, limits its address space to
512 MiB and restores the previous limit afterward. The manifest binds the
package code and inputs; dependency hashes are recorded and checked for
changes during replay. `--compiler` selects a compiler; `--report PATH` saves
the fresh result.

`--composition-only` skips the expensive universal-source replay during
review. Its report explicitly says `complete:false`, retains U as an
unreplayed proof dependency, and does not use the full-verification label.

The other public components used are `both_inner` for 24 freshly checked
literal sources, the `normal_seventh` response adapter, and the pure
Maker–Breaker response/dual-completion adapter in `delayed_counter`. No
discovery oracle, SAT solver, private scratch file, or saved local truth
value is imported.

## Actual controller

```python
import sys
sys.path.insert(0, 'ordinary-5x5x5')
from clean_forced_companions.strategy import Family, start, advance

family = Family()
node = start({1,2,3,108,112,116,120}, 104, family)
# O7 already equals {0,4,33,62,91,104,124}; start plays no move.
reply, node = advance(node, next_x_move, family)
```

Continue with `advance` until the mode is `handoff` or `OWIN`. A handoff
includes a permanent certificate checked at the actual occupied sets. An
OWIN state contains an actual O winning line. All intervening node positions
preserve the ordinary turn order.
