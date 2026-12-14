# Complete corner additions and the current opening union

The combined source selector now supplies **34,653 complete main fifth-move
roots** and **38,293 complete fourth-move roots**, all through O10. It folds
the four newly proved initially-owned-0 corner roots into the previous
[seven-prefix](main_prefix_seven.md) and [O3 symmetry](opening_symmetry_reuse.md)
families. The four new sources themselves close through O8.

All eleven single-child gaps recorded by the original source census are
now closed. This does not settle the empty-board game or any complete
first-move class.

## Four newly completed fifth roots

At each root, O4=`{4,33,62,91}` and O is about to play its fifth move.
Coordinates use `25*x+5*y+z`.

| X5 | O5 | Complete source |
|---|---:|---|
| `{0,1,20,24,120}` | 60 | [Corner controller](../initial0_corner_roots/README.md) |
| `{0,1,20,100,120}` | 60 | [Corner controller](../initial0_corner_roots/README.md) |
| `{0,1,100,104,120}` | 60 | [Corner controller](../initial0_corner_roots/README.md) |
| `{0,1,24,104,120}` | 124 | [Startup controller](../initial0_startup_small/README.md) |

The three-root package freshly verifies 12,882 source positions, comprising
12,848 direct handoffs and 34 complete later books. It also checks both
113-response interception books, all 38,985 physical X6/X7 histories, and
12,432 actual later responses. Its full gate passed in 58.440 seconds.
The separate startup gate checks all 6,441 source positions and every
physical setup continuation. No lost discovery archive is used.

The finite composition checks all twelve generated line-preserving
motions fixing O4. Retaining the actual X marks 1 and 120 gives exactly
these same four new roots, disjoint from the previous 34,649-root union.
Every source reply and future certificate is used at its stated occupied
sets and player turn.

## Earlier continuations

With O3=`{33,62,91}`, the fixed O4=4 family now has 35,022 roots:

- **377** already own 120. Every one of their 117 legal X5 choices enters
  the completed fifth-source union.
- **34,645** leave 120 free. After O4=4, X cannot win immediately, and every
  X5 move except 120 loses to the actual O5=120 counterwin. The exceptional
  move enters a completed fifth source.

The census explicitly excludes the same eight live-four predecessors on
the two unblocked axial lines through cell 1. It checks the safety guard
after the actual fourth reply.

Transport under all 24 generated motions preserving O3 gives **38,293**
fourth roots. The previous 38,285-root domain is contained exactly, and
the new eight roots are recorded in the machine-readable report. Their
physical source equality, reply legality and inverse coordinate maps are
checked.

| Complete fourth-family fifth histories | Count |
|---|---:|
| Actual O5 wins | 4,395,704 |
| Exact completed fifth-source entries | 84,577 |
| **All legal X5 histories** | **4,480,281** |

The same four third-move roots remain complete with O2=`{33,62}` and
O3=91: `{1,37,115}`, `{1,37,121}`, `{1,57,95}` and `{1,57,121}`.
All 476 fourth-move children are checked. Transport introduces no extra
move, so the combined ordinary bound remains O10.

## Exact remaining frontier

Of the 273,819 main fifth roots, **239,166** remain outside this selector's
union. There are no fourth roots with exactly one missing fifth child.
The next closest families have two missing children:

| Fourth family | Roots | Missing X5 moves |
|---|---:|---|
| X4 contains `{1,20,120}` | 107 | 0 and 104 |
| X4 contains `{1,100,120}` | 107 | 0 and 24 |

The report lists the exact 214 roots; the containment predicates alone
are not their full domain. Other roots have more missing children, and
earlier branches and other opening classes remain unresolved.

The old O5=0 Python setup adapter is unchanged. Its own explicit residual
counts therefore remain separate from this larger source selector.

## Replay and response selection

From the repository root:

```sh
python3 -B ordinary-5x5x5/initial0_startup_small/verify.py
python3 -B ordinary-5x5x5/initial0_corner_roots/verify.py
node --max-old-space-size=256 ordinary-5x5x5/strategy_extensions/corner_prefix_reuse.cjs
```

The last command reproduces [`corner_prefix_reuse.json`](corner_prefix_reuse.json).
It regenerates the winning lines, motions, complete premise domain, fifth
union, fourth predecessors, and all physical fifth bindings. The new
source code, manifests and archives are hash-bound. The first two commands
prove the new source policies; the composition does not replace their
fresh local-game and matching replays with saved coverage flags.

`buildCornerPrefixReuse()` exports `fifthSource`, `fourthSource`,
`fifthContinuation` and `fourthRoots`. An unresolved selector result is an
unproved obligation. A successful source descriptor identifies the exact
completed policy and its physical coordinate transport.

The complete source policies remain explicit premises of this finite
composition. The existing conditional Lean counter lemma does not
formalize these source archives or their connection to Lean's `XWins`.
