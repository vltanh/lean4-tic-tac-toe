# Geometric bounds for forced-block chains

Three short incidence arguments strengthen existing continuations without
constructing another support table:

* The 32 exceptional five-X positions in
  [the universal opening prefix](../opening_closure_prefix.md) leave **at
  most one X mark on every live line** after their forced block. Neither
  X6 nor X7 can create a four. The previous bound was two live X marks.
* The main family of the
  [delayed-counter continuation](../delayed_counter/README.md) reaches
  its counter or an existing permanent defense by X9, so its existing
  strategy wins or reaches a permanent defense by **O10**. Its earlier
  bound was O12. The other two families already finish their handoff
  by O8, so the improved bound applies to all 3,832 stated roots.
* Four historical blocked lines require at least eleven X marks, and
  five require at least twelve, whenever O owns
  `{0,33,62,91,124}`. These bounds follow from plane directions rather
  than the previous census of 5,461,512 five-line subsets.

The second claim composes the geometric proof here with the existing,
complete defensive-completion certificates. This file does not replace
their replay or prove that O can reach those roots from the empty board.
The outcome of the five-cube game remains open in this work.

The accompanying checker regenerates the 109 winning lines. It checks 13
directions, 25 plane normals, 21 relevant grid planes, eight fixed-base
stars, and two star crossings. It contains no minimax, support-table scan,
or game-history enumeration:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/threat_closure_geometry.py
```

## 1. Counting marks on historical blocked lines

A historical block is a response to an X four: O takes its unique free
hole. The supporting line is then blocked permanently. Distinct historical
blocks therefore have distinct supporting lines. Their four X marks remain
X marks for the rest of the game.

For distinct lines `L_1,...,L_t`, let `S_i` be the four X marks of the
corresponding historical four. Straight lines meet in at most one point.
Writing `m_p` for the number of sets containing a point p gives

\[
 4t-\left|\bigcup_i S_i\right|=\sum_p(m_p-1),\qquad
 \sum_p\binom{m_p}{2}\le\binom t2.
\]

In particular, three such sets use at least nine marks and four use at
least ten. Equality has a rigid geometric meaning:

**Three sets using nine marks form a triangle.** Every pair of lines meets
at a marked point, and the three intersections are distinct. Otherwise
the union would contain at least ten points. The three lines consequently
lie in one plane and have three different directions.

**Four sets using ten marks form a planar arrangement with four
directions.** Every pair meets at a different marked point. Three lines
form a triangle in a plane; the fourth meets two of them at distinct
points, so it lies in that plane too. No two are parallel.

**Five sets using at most eleven marks are coplanar.** Their total overlap
is at least nine, with at most ten intersecting line pairs. If no three
sets share a point, all but at most one pair intersects. Choose a triangle
among three lines; each remaining line meets at least two triangle lines
at distinct points and lies in their plane. If a triple intersection
occurs, it spends one additional pair intersection without increasing
the union overlap. Thus all ten pairs must intersect, there can be only
one triple intersection, and no fourfold intersection is possible.
Pairwise-intersecting lines that are not all concurrent are coplanar:
choose two lines and their plane; a third outside that plane would have
to meet both at their common point. A line not through that point must
lie in the plane, and could not meet the third line. Here total
concurrency is excluded by the overlap count.

These are statements about arbitrary real straight lines. No board
enumeration is involved.

## 2. Only 21 planes can contain four winning directions

Normalize each winning direction so its first nonzero entry is positive.
There are 13 directions in `{-1,0,1}^3`. Any plane containing two
nonparallel winning lines has a normal proportional to the cross product
of two of these directions. After dividing out the gcd and normalizing
sign, there are only 25 possible normals:

| Absolute coordinate pattern of normal | Number of normalized normals | Winning directions perpendicular to it |
|---|---:|---:|
| `(1,0,0)` | 3 | 4 |
| `(1,1,0)` | 6 | 4 |
| `(1,1,1)` | 4 | 3 |
| `(2,1,1)` | 12 | 2 |

This table follows directly by taking cross products of the 13 vectors;
the checker independently performs this tiny calculation.

For a coordinate normal, the plane must be `x_i=c`, with `c=0,...,4`.
For a normal with two nonzero coordinates, a full line varying those
coordinates forces the plane to be `x_i=x_j` or `x_i+x_j=4`.
Thus the planes with four full winning directions are exactly the fifteen
coordinate planes and six diagonal planes. In each, the four directions
are the two coordinate directions of its 5-by-5 grid and its two diagonals.

Put

```
O5 = {0,33,62,91,124}
Q  = {0,4,31,33,62,91,124}.
```

O5 already blocks at least one diagonal in each of these 21 planes.
The center blocks both diagonals in the three central coordinate planes
and the six diagonal planes. The two opposite pairs `0,124` and `33,91`
meet the remaining twelve coordinate planes on their diagonals.
Consequently every plane containing lines that avoid O5 has at most
three live directions. The assertion persists after adding O marks.

Four historical four-X lines using ten marks would contradict this
three-direction restriction. Hence **four blocks need at least eleven X
marks**. If five historical four-X lines used at most eleven marks, the
previous section would make them coplanar. With at most three direction
classes, five distinct lines have at most
`2*2 + 2*1 + 2*1 = 8` intersecting pairs, attained by class sizes 2,2,1.
Their union therefore has at least `20-8=12` X marks. Thus **five blocks
need at least twelve**.

There is also a useful earlier version. For

```
O4 = {4,33,62,91},
```

the only planes retaining four directions are `x=4`, `y=4`, and `z=0`.
None contains cell 1. If X already owns 1, the same bounds hold for
the **total number of X marks**. A four-line union of ten marks would
lie in one of those planes and would need cell 1 in addition. A five-line
union of at most eleven marks is coplanar; four direction classes allow
at most nine pair intersections, so its union has exactly eleven marks
and again needs cell 1 in addition.

## 3. Fixed X marks exclude the equality case for three blocks

Suppose a fixed set B of X marks lies in no plane that supports a live
triangle of winning lines. Then three historical four-X lines require
at least **ten total X marks**. If there were only nine, their union
would be the whole X set and would form a triangle in a plane containing
B, a contradiction.

Two bases used in the current opening work satisfy this condition with
**only O's center mark**:

```
A = {1,93,121}
B = {1,120}.
```

The three noncollinear points of A span `x=y`. In that plane, both
nonaxial directions are the body diagonals, both blocked by cell 62.
Only two live directions remain, so a live triangle cannot occur.

For the two-point base B, any plane containing it has normal n satisfying

\[
 4n_x+4n_y-n_z=0.
\]

Among the thirteen normal directions in the table above that can support
at least three winning directions, only `(1,-1,0)` satisfies this equation.
Thus the only possible triangle plane through B is again `x=y`, where
the center prevents a triangle. This checks thirteen small integer
vectors rather than enumerating triples of lines or marked positions.

### Applying the bound to the delayed-counter strategy

Every main root of the existing delayed-counter theorem has seven X
marks containing A and one already blocked outside four. Its actual O
marks contain cell 62. During the two-completion simulation, each later
four has a unique hole away from the two counter endpoints; O blocks
that hole and continues both virtual defenses.

If X8 produces another such four, this is the second historical block.
X9 cannot produce a third: three blocks would require ten X marks,
but X has only nine. Taking a counter endpoint exits the simulation
immediately into an existing permanent defense. Otherwise, by X9
there is a quiet move, and O closes its ordinary counter. X must take
the remaining endpoint on its next move or let O win. The same existing
virtual defensive reply completes the handoff by O10.

No new defensive certificate is assumed in this argument. It uses exactly
the two defenses already supplied in the main theorem. It also needs
no private-hole census: the four marked points on each historical line
alone force the geometric bound.

## 4. Only two star crossings can prolong the main counter

The shorter round bound can be made more explicit without scanning all
3,780 roots or all of their next moves. Relative to `Q union {120}`, every
live line meets A in at most one point. There are only two intersections
between live lines through different A points:

| First line, through 1 | Second line, through 121 | Intersection |
|---|---|---:|
| `{1,6,11,16,21}` | `{21,46,71,96,121}` | 21 |
| `{1,26,51,76,101}` | `{101,106,111,116,121}` | 101 |

No live star through 93 intersects another A-star. In a continuing
dual simulation, every historical four lies outside `Q union {120}`:
O already owns `Q-{4}`, while a four with hole 4 or 120 is excluded
by one of the virtual defenses.

For two historical fours to occur by X8, their four-X sets must share
a point, contain two different points of A, and have the third A point
outside their union. Disjoint sets or a shared A point would already
require nine X marks. Thus the two displayed crossings are exhaustive.

At either crossing, each line's missing cell can be any of its three
points other than its anchor and intersection. This gives
`2*3*3=18` possible eight-X sets. Either line can be blocked first,
and the second four has two possible final new X marks. There are
exactly **72 root/next-move incidents**, belonging to **36 distinct
seven-X roots**. The checker constructs these small sets directly,
checks their actual threats and legal holes, and verifies those counts.
Every other main root must leave the dual simulation on X8.

This is an exhaustive classification by incidence, not a sample of
continuations. It does not classify all subsequent ordinary positions;
those are handled by the existing virtual defenses.

## 5. A stronger reset after an early four

Here is a general fact about a linear winning hypergraph. Suppose each
live line meets a fixed X base B in at most one point, and the portions
outside B of the live lines through B are pairwise disjoint. Let X
consist of B and exactly three extra marks. A live four must use one
point of B and all three extras, so it is unique.

After O blocks its missing cell, any other live line contains at most
one X mark:

* A line through the same base point meets the blocked line only there.
* A line through a different base point cannot meet the three extras,
  by disjointness of the stars outside B.
* A line avoiding B meets the blocked line in at most one extra point.

O's later marks can only reduce live X counts. The next two X moves
therefore reach at most two and three marks per live line, respectively,
and cannot create a four.

Apply this with `B={1,120}` and `O4={4,33,62,91}`. There are eight live
B-star lines, each with four possible holes, giving the same 32 roots
already identified in the opening-prefix proof. The checker verifies
the disjoint-star premises and the strengthened bound directly at those
32 roots. After the forced O5 block, both **O6 and O7 are available for
setup moves without an intervening X four**. The opponent can still
intercept planned setup cells; the lemma does not assume those cells
remain free and does not itself supply a permanent defense.

## Verification boundary

The checker proves only the finite geometry premises used above. The
general counting and coplanarity arguments are given here in full. This
is not yet a Lean formalization. To claim the complete 3,832-position
ordinary continuation, the unchanged defensive-completion certificates
must also be checked with the existing delayed-counter replay. The
small checker alone does not certify those defensive strategies or
the empty-board outcome.
