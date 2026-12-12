# Complete defenses after an inner-diagonal interruption

These three finite tables establish a permanent defense at O's eighth move
for **6,913,217 nonwinning positions**. They support a continuation in which
X has occupied the inner cell 31 of O's intended body diagonal. The
empty-board outcome remains open, and these certificates are not yet
formalized in Lean.

Use cell index `25*x + 5*y + z`, with coordinates from 0 through 4. Write

\[
B=\{1,31,57,120\},\qquad O_6=\{0,4,33,62,91,124\}.
\]

The board has all 109 ordinary five-cell straight winning lines.

## Complete eighth-move tables

In each row, add the stated number of arbitrary distinct X cells outside
the fixed occupied sets. This gives eight X marks and seven O marks, with
O to move. Whenever X has not already won, the table gives a legal O8 reply
and a permanent defense against every subsequent X move.

| Table | Fixed X | Fixed O7 | Additional X cells | Nonwinning positions |
|---|---|---|---:|---:|
| First choice |B|O6 plus 83|4|6,672,865|
| Second choice |B plus 83|O6 plus 5|3|234,136|
| Third choice |B plus 83 and 5|O6 plus 109|2|6,216|

The first table also contains 11 genuine already-winning X positions. Its
complete domain has 6,672,876 entries. The other tables have no X-win
exclusions. Every exclusion is checked directly against the winning lines.

## Ordinary-game application

Suppose it is O's seventh turn, X owns B and any three further cells, and
O owns O6. Assume X has not already won. O takes the first available cell
in the order **83,5,109**. These three cells are the remaining cells of
the live X line `{5,31,57,83,109}`. At least one is free: if X owned all
three, X would already have won.

The continuation applies whenever this O7 reply leaves **no live X four**.
In particular, it applies when X7 has no live four, or when its sole live
four is on the displayed line. The verifier enumerates the complete
seventh-move domain and checks this guard rather than assuming it.

Of the 246,905 possible X7 sets, **246,860 satisfy the guard**. Forty-four
require a different blocking reply, and one is already an X win.

After O7, a single X8 move cannot win because there was no surviving four.
The occupied sets belong to the corresponding table above. Cells skipped
by the first-available rule are X-owned, giving the extra fixed X cells in
the second and third rows. Thus every legal X8 receives a certified O8
defense; the 11 already-winning table exclusions are unreachable here.

This guard is part of the statement. Positions requiring a different O7
block belong to separate tactical continuations.

## What is checked

Each terminal certificate reserves five planar supports in parallel
coordinate planes. The verifier solves their local games by exact minimax.
It then assigns two distinct spare cells to every surviving crossing line,
with no cell used twice or shared with a planar support. Playing the local
strategy or the matching partner in response to each X move prevents every
future X line.

The Python phase checks the exact table domains, all local games, and the
ordinary predecessor guard. A newly compiled C++20 checker independently
generates the109 lines, enumerates every table entry, and reconstructs a
fresh crossing-line matching. It uses no discovery program, learned
catalog, SAT solver, or precomputed matching.

Run from the repository root with Python 3.10 or later and a C++20 compiler:

```sh
python3 ordinary-5x5x5/inner_diagonal/verify.py
```

The tables and little-endian unsigned 32-bit coverage arrays are compressed
with gzip. Positive coverage entries select a support row; `0xffffffff`
denotes an already-winning X position. Zero is rejected. The manifest gives
file sizes and SHA-256 hashes. The complete result remains independently
reproducible through the public `bulk_verify` and ordinary-game verifiers.
