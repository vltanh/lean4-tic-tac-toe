# Nonplanar twelve-cell defense gadgets

The cube-star defense from [AXES.md](../AXES.md) has nonplanar realizations.
A twelve-cell component can protect eight full winning lines even when
those lines do not lie in a common plane. This enlarges the available
certificate class beyond planar components and ordinary pairs.

**This is a local defense theorem and a fixed geometric catalogue. No
complete earlier handoff, opening controller, or full-game strategy was
obtained from these components.**

## An explicit family

Use centered coordinates `X=x-2`, `Y=y-2`, `Z=z-2`, and choose `a=1` or
`a=2`. Take the eight full winning lines

\[
 A_{s,e}: X=sZ,\quad Y=ea,
 \qquad
 B_{t,h}: Y=tZ,\quad X=ha,
 \qquad s,e,t,h\in\{-1,1\}.
\]

Every one lies on `X²+Y²-Z²=a²`. Select the twelve cells

\[
 \{(\pm a,\pm a,\pm a)\}
 \;\cup\;
 \{(\pm a,0,0),(0,\pm a,0)\}.
\]

Each line contains exactly three selected cells. Each selected cell is
on exactly two of the eight lines. An axis point joins the two `A` lines
with the same `e`, or the two `B` lines with the same `h`; a corner joins
one `A` and one `B`. Color an `A` vertex by `se` and a `B` vertex by `-th`.
Every selected intersection joins opposite colors. The resulting graph
is simple, cubic, and bipartite with four vertices in each part. It is
therefore `K4,4` minus a perfect matching, which is the cube graph `Q3`.

The local targets are its eight vertex-stars. The existing twelve-cell
lemma defends all eight targets, and hence all eight full lines containing
them. The eight corners span three-dimensional space, so this component
cannot be placed in one plane. Permuting the negative coordinate and
choosing either radius gives six explicit realizations.

The same equations work on every odd cube `{-m,...,m}³`, with any integer
`1≤a≤m`: the eight full lines have `2m+1` points and each contains the same
three-cell target. This statement concerns these eight lines only.

## Composition and deletion

Suppose every live winning line contains a target in one of several
components, each component is Maker-first Breaker-winning, and their cell
supports are disjoint. After a Maker move in a component, use its local
response. A move outside all components can be answered anywhere. Extra
Breaker marks only help: simulate a virtual local strategy, skip its reply
when that cell is already Breaker-owned, and use any legal spare move.
If the board fills without a target completed, the defense has succeeded.

This proves a full-board Maker--Breaker certificate whenever the stated
cover exists. It also proves an ordinary-game defensive certificate,
because an earlier ordinary Breaker win is sufficient. A selected target
can be any subset of its full winning line; other cells on that line do
not weaken this implication.

Already blocked lines may be deleted from a component. After deletion,
cells on no remaining target can be discarded too. The resulting target
subgame is still Breaker-winning. This permits partial Q3 components,
with ordinary two-cell targets used for residual lines. Existing Maker
marks must be excluded from the certificate's selected targets; the
optional discovery script currently enforces this sufficient restriction.

`forcing_q3.py` checks a candidate full-board certificate without using
its component labels: it checks all target-to-line incidences, occupied
cells, disjoint supports, complete coverage, and exact local defenses.
There is currently no successful full-board JSON certificate in this
experiment.

## A finite catalogue for the center position

After O occupies the center, 96 of the 109 full winning lines remain.
Among those 96 lines there are **306 nonplanar Q3 target systems** with
eight distinct lines and twelve distinct selected intersection cells.
This count does not include Q3 systems using a central line and is not a
classification among all 109 lines.

The enumeration is over line incidences, not histories. Write the two
bipartition classes as `a,b,c,d` and `x,y,z,w`, with the four omitted
matching edges `ax,by,cz,dw`. Pick three left vertices `a<b<c`; choose `w`
meeting all three, then choose `x` meeting `b,c`, `y` meeting `a,c`, and
`z` meeting `a,b`. Finally choose `d` meeting `x,y,z`. Require eight
distinct lines and twelve distinct required intersections. These are
exactly the twelve selected cells. Retain the system precisely when the
cells are not coplanar, and deduplicate its actual line/target records.

Every Q3 system has such a labeling: each bipartition class has four
vertices and its omitted neighbors form a perfect matching. Thus this
construction is exhaustive for the stated 96-line class. It does not
assume that unselected pairs of full lines are geometrically disjoint;
additional intersections outside the chosen target incidences are harmless.

There is a useful symmetry reduction. Apply a coordinate permutation,
independent coordinate reflections, and one common permutation `f` of
the five levels satisfying `f(4-t)=4-f(t)`. These give **192 distinct
board permutations**, each preserving all 109 winning lines and the
center. The checker verifies these properties directly. On this catalogue
they give **11 disjoint orbits**:

| Orbit size | Number of orbits | Systems |
|---:|---:|---:|
| 6 | 1 | 6 |
| 12 | 1 | 12 |
| 24 | 6 | 144 |
| 48 | 3 | 144 |
| **Total** | **11** | **306** |

The committed data contains only those eleven representative records.
The fast verifier checks their local target games and their images under
all 192 permutations, including the orbit sizes and disjointness.

The two concentric three-level subcubes have union
`S={0,2,4}³ ∪ {1,2,3}³`. The catalogue contains 18 components using no
cells outside `S`, 192 using four outside cells, 72 using eight, and 24
using ten. Thus it supplies substantially more geometry than the six
explicit components above, which all lie within `S`.

## Reproduction and scope

From `ordinary-5x5x5`, run the fast check:

```sh
python3 -B strategy_extensions/forcing_q3.py
```

It checks the six explicit gadgets, eleven representatives, 306 symmetry
images, and the displayed census. The local minimax uses 10,311 cached
states; a typical run takes about 0.1 seconds. Reconstruct the catalogue
from line incidences and compare it with the orbit expansion using:

```sh
python3 -B strategy_extensions/forcing_q3.py --regenerate-catalogue
```

This takes about three seconds. To materialize and individually check all
306 records, run `forcing_q3_catalogue.py`; its output is reproducible and
is not needed by the fast check.

`forcing_q3_pack.py` is optional discovery code requiring SciPy. It takes
the 12,600 planar four-by-four-minus-matching embeddings in the 21 full
grid planes, the nonplanar catalogue, their deletions caused by existing
O marks, and ordinary pairs. A binary packing model asks for disjoint
supports covering every live line. For example:

```sh
python3 -B strategy_extensions/forcing_q3_pack.py \
  --o 0,33,62,91,124 --seconds 25 --require-nonplanar \
  --catalogue strategy_extensions/forcing_q3_orbits.json
```

Bounded packing attempts did not produce a complete handoff. The expanded
catalogue model at the displayed round-five O position was reported
infeasible by the optimizer. That exploratory result is not used as a
theorem: the independent verifier accepts only an explicit successful
certificate, and no general negative result about other decompositions or
the original game follows from these attempts.
