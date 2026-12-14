# Nine complete quiet fifth-move roots from two covers

Two literal component covers close nine complete ordinary fifth-X roots.
No further allocation search or response table is needed. Three roots are
body-diagonal transversals; six additional roots follow by using cells that
the first cover never reserves.

The common position is

\[
O_4=\{4,33,62,91\},\qquad X_5\supseteq B=\{1,120\}.
\]

The roots are derived as follows:

| Cover | Canonical choices for the other three X5 marks | Additional images |
|---|---|---|
| First | Any three of `{19,31,41,43}` | Exchange the first two coordinates |
| Second | `{41,81,93}` | Its root is invariant under that exchange |

Thus the first row supplies eight distinct roots and the second supplies one.
The verifier reconstructs this set directly from the literal covers' unused
cells. It checks that every O4-live winning line meets each X5 in at most two
marks.

## Complete controller

Play **O5=0**. There are exactly 115 legal X6 moves in each root.

If X6 is not 124, play **O6=124**. The resulting six-X position contains B
and is disjoint from
`C={0,4,33,62,91,124}`. It has at most three X marks on a C-live carrier.
Consequently every subsequent X7 is nonwinning and satisfies the complete
[`normal_six`](../normal_six/README.md) source theorem. The controller invokes
that source in actual move order and continues its ordinary policy until a
win or permanent defense, by O10.

If **X6=124**, play **O6=20** for a canonical cover, or **O6=100** for its
coordinate image. The associated disjoint components give a permanent
Maker–Breaker defense immediately. Each component's targets lie inside
winning carriers, each local game is freshly solved, and every surviving
carrier contains a protected target.

The first cover reserves 112 cells. Together with its six O marks, this leaves
exactly `{1,19,31,41,43,120,124}` unreserved. Any six-X subset containing
`{1,120,124}` therefore has the same defense; this is the four-choice
extension in the table. The second cover reserves 113 cells and leaves exactly
`{1,41,81,93,120,124}`. Extra unreserved cells create no additional component
obligations. This is ordinary subset monotonicity of a static target cover.

## Executable proof and scope

`opening_transversal_roots.json` contains only the two original literal
target covers and their O6 reply. It stores no coverage lists, optimizer
objects, or matching tables.

`start(x5)` plays O5. `advance(state, xp, family=None)` handles every later
X move, including complete delegation to `normal_six` and subsequent play
inside a permanent component policy.

The independent gate reconstructs all nine roots, checks all **1035** X6
branches, rechecks the nine actual permanent O6 positions, and plays all
**1017** possible next-X moves in those defenses. It also executes a real
`normal_six` controller path to an ordinary O win. The remaining normal
branches use the already proved complete source theorem; this package does
not rerun its large family census.

Run from this directory:

```bash
python3 -B opening_transversal_roots.py
```

This proves complete continuations from these nine fifth-move roots. It does not claim the
other transversal roots, the whole first-move class, or the empty-board game.
