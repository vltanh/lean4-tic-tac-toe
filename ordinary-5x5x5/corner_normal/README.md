# Complete normal continuation with four fixed corner-branch X marks

Let

```
H = {19,24,100,120}
C = {0,4,33,62,91,124}.
```

For every nonwinning **X7 containing H**, against **O6=C**, O has an ordinary
nonlosing continuation against every subsequent legal X move. The controller
reaches an actual O win or a permanent full-board defense by **O10**.

There are **246,903** such starting positions. The entire raw domain consists
of H plus any three of the 115 remaining cells. Its only two exclusions are
the positions where X already owns `{24,48,72,96,120}` or
`{100,105,110,115,120}`. A separate opening controller must reach this domain
safely. This theorem does not establish the earlier 117 five-round roots or
the empty-board outcome. The new computational proof is not formalized in Lean.

Cells use the index `25*x+5*y+z`, with coordinates from zero through four.
All 109 ordinary straight winning lines are used; an actual win ends play.

## Three complete source families

Write `Q=C+{31}`. The package includes three original-mask tables:

| Source | Fixed X marks | O before replying | Additional X marks | Nonwinning positions |
|---|---|---|---:|---:|
| primary | `{19,24,93,100,120}` | Q | 3 | 234,134 |
| companion | `{9,24,93,100,120}` | Q | 3 | 234,134 |
| inner | `{19,24,31,93,100,120}` | C | 1 | 113 |

The first two sources each exclude exactly two genuine X wins and give a
permanent O8 defense at every other position. The inner source has no
exclusions and gives a permanent O7 defense. The input contains 4,885,
6,256, and 30 original support allocations, respectively. Every table token
selects an allocation that is independently checked at its actual position.

The common level permutation `(0,3,2,1,4)` is an involution on all three
coordinates. It preserves all winning lines and coordinate slices, fixes C,
interchanges 31 and 93, and sends H to `{9,24,100,120}`. It therefore pulls the
companion source back to the X31-owned domain with actual O7=`C+{93}`.
Actual certificates and occupied sets are checked again after transport.

## Ordinary controller

The exact disjoint root partition is:

| X7 ownership and current four | Roots | Continuation |
|---|---:|---|
| Both 31 and 93 owned | 113 | Direct inner-source O7 defense |
| Only 31 owned, quiet | 6,322 | O7=93; companion source after X8 |
| Only 93 owned, quiet | 6,322 | O7=31; primary source after X8 |
| Neither owned, quiet | 233,442 | O7=31 threatens O8=93; answer X8=93 with the primary source |
| Only 31 owned, current four | 6 | Forced block, then exact source retiming or a collision guard |
| Only 93 owned, current four | 6 | The reflected retiming and collision guard |
| Neither owned, current four | 692 | Forced block and two certified counter continuations |
| **Total** | **246,903** | **Complete by O10** |

Every current four has a unique hole outside `{31,93}`. The geometry rules
out a quiet X7 fork: two live triples cannot meet at an empty cell with only
three variable X marks in this family. Thus the quiet replies are safe.

For a forced block with one inner cell already X-owned, the source's forced
reply and the free inner reply are played in the opposite order. All 1,320
regular later replies have exact equality of the final occupied sets. The
remaining 12 bindings reduce to six actual X8 collision states. Their
certificates are constructed from the 113-position inner source by one
ordinary defensive response; no further input book is assumed.

With neither inner cell owned, both source continuations are available after
the block. The shared dual-counter adapter handles any X choice. Of the 692
roots, 674 have at most two X marks on every surviving line. Only 18 permit
another forced block; all 36 possible transitions are enumerated. After
that block, every surviving line has at most two X marks, so no further
block can delay the counter. The actual controller finishes by O10.

## Complete independent replay

From the repository root:

```sh
python3 -B ordinary-5x5x5/corner_normal/verify.py
```

The default gate first proves all three complete source tables. It solves
every local defensive game by exact minimax, freshly compiles the public
C++20 checker, and compares Hall conditions with a fresh matching at every
one of the **468,381 nonwinning source entries**. It regenerates the four
source exclusions from geometric winning lines; a zero or misplaced winning
sentinel fails. A saved coverage token is an assignment to check, not an
accepted coverage conclusion.

The composition then independently regenerates all 109 lines, all 246,903
root routes, all 704 current-four bindings, the six collision states, and
all 36 later forced-block transitions. It checks 5,232 actual response calls,
including both possible outcomes of each tested ordinary counter: its forced
X reply and an actual O win after a different reply. The geometric and source
arguments cover the full quantified domains; these interface calls also
check the executable adapter.

Only Python's standard library and a C++20 compiler are needed. `--compiler`
selects the compiler; `--report PATH` saves the fresh result. Optimized Python
mode is rejected. `--composition-only` keeps the three source theorems as
explicit, unreplayed premises and returns `complete: false` with
`complete_composition: true`; it is not the standalone default gate.

The manifest binds the public code and compressed inputs by byte length and
SHA-256. No search library, discovery log, saved source report, or supplied
matching is loaded. Working cache wrappers and address-space limits are
restored after replay.

## Actual response interface

```python
from corner_normal.strategy import Family, start, advance

family = Family()
reply7, node = start(x7, family)
while node["mode"] not in ("handoff", "OWIN", "DRAW"):
    reply, node = advance(node, next_actual_x_move, family)
```

Make `ordinary-5x5x5` importable. `x7` must satisfy the exact starting domain.
Each call consumes one actual legal X move and returns O's actual reply and
occupied sets. A final handoff contains a freshly checked permanent
certificate. Defense continues beyond the handoff round if the ordinary game
has not already ended.
