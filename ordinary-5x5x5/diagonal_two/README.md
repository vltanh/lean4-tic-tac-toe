# Complete ordinary defense on the third unused body diagonal

This certificate proves a nonlosing ordinary-game strategy for O from each
of the following sixteen positions, with X to move:

\[
X_5=\{57,79,120,p,q\},\qquad O_5=\{0,4,33,62,91\},
\]

where

\[
p\in\{20,41,83,104\},\qquad q\in\{24,43,81,100\}.
\]

Every subsequent legal X move is allowed. O either completes a winning line
or reaches a permanent Maker–Breaker defense by the end of round eight.
The checker covers all 115 choices of X6 and all 113 choices of X7 from
each root: 207,920 ordered histories in total. It also verifies every later
response used by the strategy.

Cells use the index `25*x + 5*y + z`, with each coordinate in `0..4`.
The geometry contains all 109 ordinary five-cell straight winning lines.

The empty-board outcome remains open in this project. This conditional
certificate has not yet been formalized in Lean.

## Physical and canonical coordinates

The package uses the involution

\[
h(x,y,z)=(4-z,\ y,\ 4-x).
\]

It preserves the winning-line family and fixes the O4 set
`{4,33,62,91}`. The verifier checks these facts directly.

This branch applies after the physical X5 set has the form

\[
\{1,57,120,a,b\},\quad
a\in\{0,31,93,124\},\quad
b\in\{24,43,81,100\},
\]

and physical O5 is 104. The two extra X marks block the first two unused
body diagonals. The third, `{20,41,62,83,104}`, remains unblocked.
Under h, the fixed X marks become `{57,79,120}`, h(a) is p, h(b) is q,
and O5 = 104 becomes canonical O5 = 0.

The normal continuation has these exact coordinate correspondences:

| Move | Physical cell | Canonical cell |
|---|---:|---:|
| O5 |104|0|
| O6 |20|124|
| O7 |83|31|
| Forced X8 |41|93|

The exceptional replies are transported through the same involution.

## Strategy composition

In canonical coordinates, O normally answers X6 with 124. If X6 is124,
O instead takes 31. Every X6 position is checked for an earlier X win.

After the normal O6 = 124, the strategy distinguishes whether X has occupied
31, 93, both, or neither. Occupation of93 uses family A. Occupation of31
uses family B through the coordinate rank permutation that exchanges 1
and 3 and fixes 0, 2, 4. Occupation of both uses an explicit response book.
The checker verifies that this rank permutation preserves all winning
lines and the relevant O set.

When neither inner cell is occupied and X has no surviving four, O7 = 31
forces X8 = 93. A different X8 move allows O8 = 93 to win immediately. The
guard proves that X cannot win first. Every surviving X four receives its
forced blocking reply, followed by a verified permanent defense or an
explicit book of all next X moves.

When X6 = 124, the endpoint continuation uses O6 = 31. The usual O7 = 93
continuation is family C. Before using it, the strategy handles 174 selected
X7 states by explicit earlier-response certificates. Of those states, 166
create a live triple from the fixed six X marks. Eight additional sparse
states cover the exceptional C20/100 pairs. A table entry is needed only
when at least one of its two variable cells lies outside the selected
earlier-response set. The checker derives this domain and checks that the
earlier-response books cover every selected X7 state.

## Certificate scope

| Part | Verified entries |
|---|---:|
| A: full post-X8 tables |99,456|
| B: nonwinning post-X8 tables |99,452|
| C: post-X8 tables under the preceding O7 policy |98,358|
| Total post-X8 table entries |297,266|
| Distinct exceptional/preemption states |286|
| Direct H7 certificates among those states |188|
| Complete next-move books among those states |98|
| Terminal replies in those books |10,878|

Family B contains four genuine X-win table exclusions. The earlier forced
blocking replies make them unreachable under the strategy. Family C's
excluded pairs are delegated to the explicit O7 books. Both claims are
checked during composition.

Each terminal handoff reserves five planar supports and pairs of distinct
spare cells for the remaining crossing lines. The independent checker
solves each finite planar game by exact minimax and reconstructs the
crossing-line matching. This yields a defense against all future play.

## Reproduce the verification

Run from the repository root with Python 3.10 or later:

```sh
python3 ordinary-5x5x5/diagonal_two/verify.py
```

The verifier uses the Python standard library and the public proof code in
`three_round/verify.py` and `four_round/verify.py`. It does not load the
discovery programs, native libraries, or search catalogs. Assertions must
remain enabled; the main entry point rejects Python's optimized mode.

The expected final line reports sixteen roots, 207,920 X6/X7 histories,
a handoff by round eight, and 286 distinct repair states.

## Files

- `verify.py` checks the complete ordinary-game composition.
- `verify_post8.py` checks the A/B tables.
- `verify_filtered_d2_c.py` checks the precise C domains.
- `storage.py` reads the compressed certificates strictly, including
  rejecting duplicate JSON keys.
- `tables/` contains 48 JSON tables and their coverage arrays.
- `guard_replies.json.gz`, `collision_replies.json.gz`, and
  `preemption_replies.json.gz` contain the ordinary response books.
- `manifest.json` lists the package file sizes and SHA-256 hashes.

Coverage arrays use little-endian 32-bit unsigned integers. Positive
indices select table support rows; `0xffffffff` marks an excluded entry.
The table-specific verifier reconstructs the exact meaning and domain of
each exclusion.
