# A positive forest repair theorem for partial pairings

This note proves a sufficient local repair criterion for the proposed
reserve invariant. It does not assert that the cube always meets the
criterion.

## The reserve invariant

Let P be disjoint pairs of free cells. A live winning carrier is
covered when it contains a whole pair of P. Write U for the free
cells outside the support of P. Require

\[
|L\cap U|\ge3\qquad\text{for every uncovered live carrier }L.\tag{R}
\]

Every live carrier then has at least two free cells, so X cannot win
on its next move. This formulation need not pair every three-free
active line: leaving such a line wholly outside P is permitted.

If X takes an endpoint p of an old pair {p,q}, O takes q and removes
that pair. Every carrier it covered is now O-blocked. The old set U
has not changed: p,q were outside it and are now occupied. Every
surviving uncovered carrier retains its three reserved cells.
Therefore **a paired X move always preserves (R), without any
allocation or exchange step**.

The only difficult case is X taking p∈U.

## Critical triples and the forest criterion

Call an uncovered carrier critical when its residual target
R(L)=L∩U has exactly three cells. All residual targets remain linear:
two distinct carriers meet in at most one cell.

After X takes p∈U, choose a legal O reply q. Delete all O-blocked
carriers and any old pair containing q. Keep using the old residual
targets R(L) for the surviving originally uncovered carriers. If q
was paired, its now unpaired mate only adds available cells, so
ignoring that additional cell is conservative.

Form the incidence graph of the surviving critical triples: its
vertices are the triples and their cells, with a triple joined to
its three cells. Let T be the component containing p, taking
T={p} if no critical triple contains p. Suppose:

1. T is a tree.
2. Every surviving originally uncovered noncritical carrier L,
   with r=|R(L)|≥4, satisfies

\[
|R(L)\cap V(T)|\le r-3,\tag{B}
\]

where V(T) here denotes the cell vertices of T.

Then P has an extension satisfying (R) after this X/O round.

### Proof

Root T at p. Every critical-triple vertex has one parent cell and
two child cells. Pair those two child cells. Each cell other than p
has exactly one parent triple, so these new pairs are disjoint and
together cover precisely the cells V(T)\{p}. They are outside all
retained old pairs and avoid q.

Every critical carrier in T is now covered. Every other surviving
critical carrier belongs to a different component and thus loses
none of its three residual cells. A noncritical carrier loses at
most r−3 residual cells by (B), counting the newly occupied p as
well as the newly paired cells. It retains at least three. Old
covered carriers remain covered unless O blocked them. Thus (R)
holds. ∎

The boundary condition is concrete: a four-cell residual target
may meet the repaired tree in at most one cell; a five-cell target
may meet it in at most two.

If the critical component containing p has exactly one cycle, O
can choose q≠p on that cycle. Deleting all carriers through q
leaves a forest, so the root component meets condition 1. Condition
2 still needs checking. More generally, the same proof works if
one free-cell deletion separates p from every critical cycle.

This gives a constructive repair for acyclic dependency branches.
Their failure to remain independent has two specific forms: a
critical cycle survives the O reply, or a higher-rank boundary
carrier meets the repaired cells too often.

## Components that can be retired permanently

There is also a useful unconditional completion criterion. Suppose
a connected component of the entire residual incidence graph of uncovered live carriers—not
only its triples—has at most one independent cycle. Then all its
carriers can receive disjoint pairs from their residual targets.
Adding those pairs affects no other component and gives permanent
defense of that component.

For a nonempty connected family S of residual targets, let m=|S|,
n=|⋃S|, I=Σ_{L∈S}|R(L)|, and let

\[
\beta=I-(m+n)+1
\]

be the number of independent cycles in its incidence graph. Then

\[
2m-n=\beta-1-\sum_{L\in S}(|R(L)|-3).\tag{*}
\]

This is an identity, obtained by eliminating I. When β≤1 and every
target has at least three cells, it gives n≥2m. The same inequality
holds component by component for every subfamily, since taking a
subgraph cannot introduce an additional independent cycle. Hall's
theorem therefore assigns two distinct cells to every target.

More generally, equation (*) says exactly how four- and five-cell
targets compensate for cycles. A connected Hall-deficient family
must have

\[
\beta>1+\sum_{L\in S}(|R(L)|-3).
\]

Thus branching itself is harmless. The obstruction is a sufficient
number of reconnections, after accounting for the extra cells on
larger targets.

### A completion theorem that allows many cycles

Suppose a residual incidence component is a cactus: each graph
edge lies on at most one cycle. Give a carrier of residual size r
exactly r−3 credits. Assume that every cycle can be charged to one
credit belonging to a carrier on that cycle, using each credit at
most once.

Then every nonempty connected subfamily has β at most its total
credits. Indeed every surviving cycle is one of the cactus's
original cycles and retains its charged carrier; the charges
remain distinct. Equation (*) gives at least 2|S|+1 cells for each
connected subfamily S. Consequently **even after any one cell is
claimed by X, the whole component can be paired**, by Hall.

This includes a tree and a single cycle containing a four-cell
target, and permits arbitrarily many cycles when their surplus
cells are located appropriately. For use as a local repair, the
same boundary condition (B), with the whole chosen component in
place of T, ensures that its new pairs preserve every outside
carrier's reserve. For an entire residual component there is no
boundary interaction at all.

## Why the reserve condition needs a cycle restriction

The [Möbius-ladder counterexample](reserve_mobius_obstruction.md) is a
legal centered cube position satisfying (R) with P empty, yet X has an
ordinary forcing win. Its ten critical triples have free-cell degree
two and form a cubic Möbius ladder. A short explicit graph argument
proves the win, including every O response and counterwin exclusion.
Thus (R) alone, even with degree two in the critical family, is not
preservable from every position satisfying it.

Nor can a completion criterion apply to the entire residual family
at the start. After a noncentral first X mark and O at the center,
96 winning carriers remain O-live on 123 free cells. If P has p pairs,
linearity means that it covers at most p carriers. At least 96−p
uncovered carriers remain on at most 123−2p residual cells, so their
Hall deficit is at least

\[
2(96-p)-(123-2p)=69.
\]

Any cycle-credit condition implying a full residual pairing therefore
fails at this initial stage. A useful global condition must distinguish
urgent critical configurations from the still dormant lines.

## What remains for the cube

The forest theorem supplies a valid local extension and an explicit
pair assignment. A full strategy from the empty board must additionally
exclude losing cyclic configurations along its own play, and prove a
reply preserving the relevant cycle and boundary conditions after every
X move. The counterexample rules out deriving that conclusion from (R)
alone. No such strengthened global invariant has been established here.

## Proof boundary

These are sufficient hand-proved repair and completion theorems. They
use Hall's theorem, elementary tree structure, and the displayed
cycle-count identity. They change no completed opening count.
