# Ordinary defense after the third X mark at 91

This package certifies a second-player nonloss strategy from

`X={1,57,91}, O={4,33,62}`,

for every legal fourth X move other than 31. O answers that move with 31. All 118 permitted fourth moves and every later legal X continuation are covered. The strategy either wins for O or reaches a permanent defense by O's tenth move.

Cells are `25*x+5*y+z`, with each coordinate from 0 through 4. Play is ordinary alternating tic-tac-toe on all 125 cells and all 109 winning lines. The result does not settle the empty-board game. It is an independently replayable computational certificate, not a Lean-formalized theorem. The separate `early91_exception` package handles the fourth X move at 31.

## Replay

From the repository root:

```sh
python3 ordinary-5x5x5/early91/verify.py
```

Python 3 and a C++20 compiler named `c++` are required. The checker imports only public verification code from this repository. No discovery catalogue, search library, SAT solver, or prebuilt binary is used. Python assertions must remain enabled.

The certificate archive is distributed as 13 parts, `tables.tar.gz.part00` through `tables.tar.gz.part12`. The first 12 parts contain 3,000,000 bytes each; the last contains 1,646,038 bytes. Keep all parts beside the verifier. It checks every part's size and SHA-256 hash, joins them in the exact order recorded in `manifest.json`, and verifies the resulting 37,646,038-byte archive before extraction. The joined archive has SHA-256 `7c0ce351af2396c563b9117e83f0cfb0d724d84174c7b4fe2e02e6b25ddc105c`. Splitting changes only its distribution; the proof bytes are identical to the frozen archive.

The verifier checks all 30 universal continuation tables: 21,271,115 entries, including 37 explicitly checked positions where X has already won. The ordinary controller cannot reach those exclusions: it checks that X has no live four before each universal next-X table is entered. The 21,271,078 remaining entries each contain either a permanent defense or a complete later response book. It also checks all 147 exceptional forced-response books and all 179,408,970 ordered fourth-through-seventh X histories.

The routing proof now handles its 1,007,630 distinct core and prefix positions
using **185 explicit positions and 27 symbolic priority families**. Live-line
geometry identifies every possible exceptional threat; first-free priority
rules and guarded lines cover the rest. The original loops remain available
for an independent exhaustive comparison. The 179,408,970 histories are the
coverage count, not the number of iterations required by either implementation.
[Logical proof and audit commands](../routing_quotient/README.md)

## Opening controller

After O4=31, the fixed X marks `{1,57,91}` meet every unblocked winning line in at most one cell. The next two X moves are arbitrary.

O5 chooses 104 if X owns both 0 and 124, chooses 124 if X owns 0 alone, and chooses 0 otherwise. O6 first blocks an existing X four. If no block is required, it prepares a body-diagonal threat or blocks the live pair 91/93. The complete routing code handles early occupation of any planned reply.

Most histories reach one of three cores before O7:

| Core | Fixed X cells | Six O cells |
|---|---|---|
| force93 | 1,57,91,93 | 0,4,31,33,62,124 |
| force124 | 1,57,91,124 | 0,4,31,33,62,93 |
| early0 | 0,1,57,91 | 4,31,33,62,93,124 |

Each core permits three further arbitrary X marks. O7 takes a specified free blocking cell; if X has already made a four, O7 blocks it immediately. Those forced deviations are represented by complete ordinary response books, including every legal next X move.

An additional counterthreat handles 32 early sixth-move four-in-a-row states in the table construction. After the unique forced O6=q, if 93 remains free and X7 differs from 93, O7=93 threatens 124. X has at most three cells on any unblocked line, so X8 cannot win first. When X8=124, the final occupied sets equal the already checked force124 response with the two X moves interchanged. If X7=93 instead, O7=124 reaches the corresponding force93 response. The checker binds the final X and O sets and checks the no-immediate-X-win condition for every case. This removes 32 separate universal tables without assuming cooperative X play.

## What is certified at a terminal handoff

A terminal certificate partitions resources into five parallel 25-cell planes and disjoint pairs on the remaining crossing lines. Python independently solves each finite planar blocking game. A freshly compiled checker constructs one matching per used support and derives exact component Hall inequalities for its entire variable-X family. It uses fresh per-position matching if a component is too large for that reduction. The resulting local strategies and pair replies prevent every possible X winning line. [Matching reduction and proof](../matching_reduction/README.md)

The binary coverage arrays use colexicographic subset indices. Positive ordinary tokens select an explicit support. `0xffffffff` marks an already-winning X set, which is recomputed and checked. `0xfffffffe` marks a later response book: the native checker confirms that X has not already won, and Python separately binds that exact position to a recursively complete legal-response book. Missing entries are rejected.

All table domains, legal reply counts, occupied sets, terminal wins, and the tenth-round bound are checked. The archive contains only certificate data. File sizes, SHA-256 hashes, and the ordered archive parts are recorded in `manifest.json`.
