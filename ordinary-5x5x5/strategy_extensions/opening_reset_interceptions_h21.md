# Complete early-reset roots at 21 and 101

This package closes **both ordinary positions after the forced O5 blocks
at h=21 and h=101**. Every later legal X move is covered. O obtains an
actual win or a permanent full-board defense by **O10**.

The only new proof data are **71 original five-slice allocations in
4,001 bytes**. The shared
[`threat_closure_corner_family`](threat_closure_corner_family.py) checker
reconstructs their complete one-variable domains. The remaining route
uses the completed
[`clean_forced_companions`](../clean_forced_companions/README.md) theorem.
This is not an empty-board solution or a Lean theorem.

## Exact roots

Let

```
B = {1,120}
O4 = {4,33,62,91}.
```

The canonical first four lies on L={1,6,11,16,21}. After the required
block at h=21, the actual position is

```
X5 = {1,6,11,16,120}
O5 = {4,21,33,62,91}.
```

Swapping the first two coordinates gives the second proved root:

```
X5 = {1,26,51,76,120}
O5 = {4,33,62,91,101}.
```

The checker verifies that this coordinate map preserves all 109 winning
lines, both fixed corner cells, and O4.

## The two-source shortcut

After either block, every surviving line meets X5 at most once. Therefore
the next two X marks cannot complete a line; O has two setup turns.

For h=21, the complete controller is:

| Actual play | O's response | Continuation |
|---|---|---|
| X6=0 | O6=31 | The early-zero source handles every X7 at O7 |
| X6≠0 | O6=0 | Inspect ownership of 124 after X7 |
| X owns 124 after X7 | Use the shared-corner source's O7 response | Permanent defense |
| 124 remains free after X7 | O7=124 | Adopt the complete clean post-O7 controller |

The h=101 policy is the coordinate-swapped image.

The second source handles **both** X6=124 and X7=124. In either arrival
order, the same actual occupied sets reach O's seventh turn. This removes
the need for a third interception family.

The two canonical permanent sources are:

| Source | Fixed X6 | Fixed O6 | All later X7 choices | Allocations |
|---|---|---|---:|---:|
| Early zero | {0,1,6,11,16,120} | {4,21,31,33,62,91} | 113 | 38 |
| Shared opposite corner | {1,6,11,16,120,124} | {0,4,21,33,62,91} | 113 | 33 |

The early-zero source replies at 124 or 100. If X7=124, its checked
response is 100. The shared opposite-corner source replies at 100 or 104.
These are complete source families; no seventh X move is excluded.

## Why the rest follows without another response table

When neither setup corner is intercepted, the actual post-O7 sets are

```
X7 = X5 plus any two cells outside X5 and O4+{h,0,124}
O7 = O4+{h,0,124}.
```

They are exactly the clean post-O7 theorem's domain. Both inner counter
cells, 31 and 93, may be X-owned at this cut; that theorem already covers
all endpoint ownership cases and every later forced block.

There are 113 possible extra cells at this clean cut. Per root, the
opening-history partition is

```
113 early-zero histories
+ 2×113 shared-opposite-corner histories
+ 2×C(113,2) clean histories
= 12,995 ordered X6/X7 histories.
```

The factor two in the second and third terms records the two arrival
orders of the same occupied sets. The verifier checks these set identities
and the one-mark-per-live-line bound. It derives the clean history count
without enumerating its 6,328 unordered pairs.

Across both orientations, the proof binds **452 distinct direct
permanent positions** and **12,656 distinct clean source positions**.
The two books replace enumeration of the later game.

## Independent replay and actual responses

The data contain only legal O reply cells, slicing axes, and five planar
support masks per allocation. They contain no saved matching, coverage
array, optimizer output, or local-game answer.

The generic reader freshly solves every local target game, reconstructs
all 113 seventh-X positions in each canonical source, and rebuilds the
two-cell crossing matching for every accepted position. It checks the
two arrival orders, transports the policies through the verified board
automorphism, and exercises actual later O responses.

Run from the repository root:

```bash
python3 -B ordinary-5x5x5/strategy_extensions/opening_reset_interceptions_h21.py
```

The report names `clean_forced_companions` as the completed prior theorem.
This small replay does not rerun that theorem's large source archive.
Its independent full gate remains:

```bash
python3 -B ordinary-5x5x5/clean_forced_companions/verify.py
```

For actual play, add `ordinary-5x5x5/strategy_extensions` to the module
path and use `start(21)` or `start(101)`, followed by
`advance(state, next_x_cell)`. Each call produces one legal actual O
move. The controller adopts a source already reached on the board without
playing its earlier O move again. Only a winning line in the actual O set
can produce an ordinary O-win result.

