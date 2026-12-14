# The reserve condition alone permits a cyclic ordinary-game loss

The [reserve condition (R)](reserve_forest_repair.md) requires every live carrier not containing
a defensive pair to retain at least three free cells outside all
pair supports. The following legal cube position satisfies (R) with
no pairs at all, and O owns the cube center, but X has a forced win.
The proof uses an explicit graph argument, not a computed outcome.

## 1. A centered cube position

Use cell index 25x+5y+z. Immediately after O10, put

\[
X=\{5,15,35,45,50,65,75,95,105,110\},
\]
\[
O=\{9,14,39,44,62,69,74,79,99,109\}.
\]

All X marks lie in z=0. In its planar coordinates (x,y), the free
cells in each row are

| Row | Free columns |
|---|---|
| 0 | 0,2,4 |
| 1 | 0,1,3 |
| 2 | 1,2,4 |
| 3 | 1,2,3 |
| 4 | 0,3,4 |

Every row and column contains exactly two X marks, and both
diagonals contain none. Every line outside z=0 contains at most
one X. Consequently every live carrier has at least three free
cells: (R) holds with P empty. The critical residual triples are
exactly the ten rows and columns; each free cell belongs to two
of them.

## 2. Their graph is the ten-vertex Möbius ladder

Label the row targets, in row order, by 0,2,4,8,6, and the column
targets, in column order, by 1,3,9,7,5. A free cell is an edge
between its row and column targets. The table gives precisely

\[
G=C_{10}\cup\{05,16,27,38,49\}.
\]

Here ij denotes a graph edge, not a cube cell. X wins a row or
column by claiming all three edges incident to its graph vertex.
An O edge deletes both endpoint targets; other edges incident to
those deleted targets remain playable as private cells of their
other endpoints.

The planar center (2,2,0), cell 60, corresponds to the chord49.
All five chords are equivalent under cyclic relabeling. Thus X's
first move 60 can be analyzed as the graph move 05.

### The forcing-chain fact

Two two-cell targets joined by a path of three-cell targets give
a Maker win. Choose a shortest path, and play its successive
intersection cells starting from one end. Each move forces the
other free cell of the preceding target. At the final intersection
two distinct winning holes appear. Shortestness and linearity
exclude shortcuts that could spoil the chain. This is a direct
forcing argument.

### First reply not incident to 0 or 5

After X 05, the targets at vertices 0 and 5 have two free cells each.
If O plays outside this graph, the cycle still connects them.

Consider the two paths 0–1–6–5 and 0–9–4–5. Their interior sets
are {1,6} and {9,4}, and no graph edge joins these sets. An O edge
not incident to 0 or 5 therefore cannot delete an interior vertex
from both paths. At least one path survives, and the forcing-chain
fact wins.

### First reply incident to 0 or 5

Symmetry preserving chord 05 reduces all four possibilities to
O 01. X now takes chord 27. The two-cell targets are vertices 2,5,7.
On the surviving target vertices 2 through 9, the remaining shared
free edges are

\[
23,34,45,56,67,78,89,38,49.
\]

There are also three private free edges: 09,12,16, incident to
surviving vertices 9,2,6 respectively. Every possible O reply is
covered by this table:

| O's second graph edge | Surviving path between two two-cell targets |
|---|---|
| 23,34,38,49,89,09,12; or an outside move | 5–6–7 |
| 45,56,16 | 2–3–8–7 |
| 67,78 | 2–3–4–5 |

Every listed path avoids the deleted targets and claimed edges.
The forcing-chain fact therefore wins after every second reply.
This completes a hand proof of the graph win from chord 05.

## 3. O cannot counter-win in the ordinary cube

After X 60, all rows and columns of z=0 contain X, and both planar
diagonals contain X 60. Thus O can never win a line in z=0.

The nine original O marks in z=4 have planar coordinates

`(0,1),(0,2),(1,2),(1,3),(2,3),(2,4),(3,0),(3,4),(4,1)`.

Every row, column, or diagonal there contains at most two. The
only original O mark outside z=4 is the center 62. Of the nine
upper marks, only 14 and 74 lie on full winning lines through 62;
their lower endpoints are 110 and 50, already X. Therefore every
live line varying z contains at most one original O mark.

In the graph strategy, at most one nonforced O move can occur
outside z=0: either its first reply, followed immediately by a
forcing chain, or its second reply after an incident first reply
inside z=0. All subsequent forced replies are in z=0.

A live line varying z consequently contains at most one original
O, that one possible outside reply, and one forced z=0 reply:
at most three O marks. A line in z=4 has at most two original O
marks plus that outside reply, again at most three. Other
constant-z planes are even sparser. O never has a live four and
cannot complete a line before X's forcing win.

Initially neither player has a completed line, so the displayed
equal-size sets are a legal alternating position. This proves an
ordinary-game loss from a position satisfying (R), not a forced
route from the empty cube.

It is compatible with the opening orbit X1=1, O1=62: interchange
y and z, sending its X5 to cell1 while fixing62, and order those
two marks first. No reachability claim against a particular O
strategy is needed.

## 4. Consequence for the invariant attempt

The obstruction has no pair supports, no latent pair fans, and
free-cell degree exactly two in its critical family. Its critical
incidence graph has six independent cycles: ten target vertices,
fifteen cell vertices, and thirty incidences give 30−25+1=6.
Thus (R), even together with degree two for all critical cells,
is not a winning invariant. A successful global strengthening
must exclude or independently defend such cyclic critical cores.
