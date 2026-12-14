# A sharp preclaim threshold for pure forcing attacks in every dimension

This is a restriction on attacks, not a drawing strategy for the full
five-cube. A **pure forcing attack** means that every subsequent Maker
move either completes a live winning line or creates a live line with
n−1 Maker marks and hence demands an immediate defensive reply. Quiet
preparatory moves are excluded.

**Theorem.** For every n≥5 and d≥2, consider the standard n-in-a-row
winning lines in the grid {0,...,n−1}^d. From any nonwinning position
with at most 2n−4 Maker marks, with Breaker to move and arbitrary
existing Breaker marks, Breaker can prevent every win by a pure forcing
attack. The threshold is sharp: 2n−3 nonwinning preclaims can already
force an immediate win after any Breaker reply.

In particular, six X marks in the 5 by 5 by 5 cube cannot launch a
winning attack consisting entirely of immediate threats. Any winning
continuation against the defense must include a quiet preparatory move.

The result is Maker–Breaker and therefore also excludes such a forced
ordinary-game win. It does not rely on O's own counterthreats.

## An affine-plane consequence of the square theorem

The [planar handicap theorem](planar_handicap.md) applies to the full
winning lines lying in any affine two-plane P of the grid, even if its
cross-section is not a usual square plane.

The two-dimensional direction space of P has some nonzero two-by-two
coordinate minor. Projection onto those two coordinates is therefore
injective on P. Every full grid winning line in P projects to a full
row, column, or diagonal of the n by n square: the projection cannot
collapse its direction to zero, and both direction coordinates belong
to {−1,0,1}.

Give Breaker every square cell absent from the projected cross-section.
These extra defensive marks only help. A projected full square line
entirely inside the cross-section lifts to an actual grid winning line.
Each omitted coordinate is affine along that line; its increment is an
integer with absolute value at most one, since all n values are integers
between 0 and n−1. Thus no extra initial Maker win is introduced.

The square theorem supplies a permanent local defense. A prescribed
reply already held by Breaker, or outside the projected cross-section,
can be recorded virtually while Breaker spends the actual move anywhere
legal. All simulated defensive marks relevant to an actual grid line
remain genuinely owned by Breaker. If no legal move remains, the board
has filled without a Maker win.

## Case 1: an initial (n−1)-mark threat exists

There is at most one such live threat: distinct threatened carriers
would require at least 2(n−1)−1=2n−3 Maker marks. Block the missing cell
on its carrier L.

At most n−3 Maker marks lie outside L. Every other carrier meets L in
at most one point, and therefore contains at most n−2 Maker marks. To
contain exactly n−2, it must contain all n−3 outside marks. There is
at most one such carrier M, since n−3≥2 and two distinct straight lines
cannot share two points.

If M does not exist, no forcing move is available. If it does, every
possible next forcing move grows M to n−1 marks. Block its remaining
cell. All Maker marks then lie on the two blocked carriers L and M.
Every other carrier meets each at most once and contains at most two
Maker marks. Since 2<n−2, no further forcing move is possible.

## Case 2: there is no initial (n−1)-mark threat

Call a live carrier with n−2 Maker marks preparatory. If none exists,
no forcing move is available after any defensive reply. If exactly one
exists, block it; again no forcing move remains.

Otherwise choose two distinct preparatory carriers L and M.

**Coplanar carriers.** Their union contains at least 2n−5 of the at
most 2n−4 Maker marks, leaving at most one outside their common affine
plane P. Every carrier not lying in P meets P in at most one point,
so it contains at most two Maker marks. Consequently a forcing move
cannot lie outside P: a move creating an (n−1)-mark threat must start
from a preparatory carrier, and 2<n−2. Apply the affine-plane handicap
defense. By induction, every move of the pure forcing attack remains
in P and is defended there.

**Noncoplanar carriers.** L and M are disjoint, so their two sets of
n−2 marks use all 2n−4 Maker marks. Every other carrier meets each at
most once and has at most two Maker marks. Block L. The only possible
forcing move is now on M; block the resulting threat. All Maker marks
still lie on L union M, so no other preparatory carrier appears and
the forcing attack ends.

These cases exhaust the possibilities and prove the defensive claim.

## Sharpness

In one coordinate square, preclaim the first n−1 cells of its first
row and the first n−1 cells of its first column, including their shared
corner. Fix every other coordinate. This uses 2n−3 Maker marks, has no
completed winning line, and threatens two different missing endpoints.
Breaker can claim at most one. Maker takes the other and wins immediately.

## Application to the proposed five-guard frame

For

`O={0,4,41,43,62}`,

the theorem rules out finding a counterexample with six initial X marks
by a search restricted to immediate-threat sequences. Any actual
counterexample must use a quiet preparatory X move.

The frame also has a useful permanent partial defense. Each of its five
constant-z planes already contains an O mark on a planar diagonal:

| z | O cell | Planar role |
|---:|---:|---|
| 0 | 0 | main-diagonal corner |
| 1 | 41 | anti-diagonal interior |
| 2 | 62 | center |
| 3 | 43 | anti-diagonal interior |
| 4 | 4 | main-diagonal corner |

Independent local play protects all 60 winning lines contained in those
slices, but its initial scheduling needs justification. If a live local
four exists, it is unique with at most six X marks; block it and begin
that slice's proved continuation. Every other slice then has at most two
X marks. If all six X marks lie in one slice, begin its continuation
immediately instead. In every other case, each slice has at most five X
marks and no live four. O may spend its initial move anywhere legal.
When X next visits a slice whose policy has not started, that slice has
at most six X marks and no completed line, so the square theorem supplies
its reply and continuation. Subsequent moves are answered in the slice
X touches. Existing O marks only help, and the slice supports are disjoint.

This statement concerns the 60 horizontal lines only; it does not permit
interrupting those local policies to answer a transverse threat.

The frame blocks 19 of the 49 transverse lines: three vertical axes,
six xz diagonals, six yz diagonals, and all four body diagonals. The
remaining transverse obligation is exactly 22 vertical axes and eight
coordinate-plane diagonals. These share cells with the local defenses.
There is not yet a proof that O can coordinate the required replies.

This establishes neither the proposed frame's full ordinary-game value
nor a strategy reaching it from every opening.

## Capacity limit for a direct planar handoff

One tempting application of the planar theorem cannot work early by
itself. Fix five parallel coordinate slices. At a proposed simultaneous
handoff, let x and o be the numbers of actual X and O marks. In slice i,
reserve a set R_i of free cells exclusively for transverse defense.
Suppose the argument treats **every** actual X mark and reserved cell
as a virtual X preclaim, using only the uniform six-preclaim theorem.
No X marks are erased, and the actual O arrangement does not increase
that uniform allowance. Write r=Σ|R_i|.

The planar allowance requires x+r≤30. Among the 25 coordinate lines
perpendicular to the slices, at least max(0,25−o) remain O-free, because
each O mark lies on just one of them. Protecting each such line by a
pair reserved exclusively for transverse defense requires

\[
r\ge2\max(0,25-o).
\]

Consequently

\[
2\max(0,25-o)\le30-x,\qquad 2o-x\ge20.
\]

At an equal-turn position x=o=t, this requires t≥20. This is only a
necessary capacity bound, not a construction at turn 20.

If every slice must additionally accommodate its next actual X move
outside R_i before its first local O reply, the required allowance is
|X_i|+|R_i|+1≤6 in each slice. Then x+r≤25, giving 2o−x≥25 and t≥25
at equal turns. This stronger statement presumes that all five slices
still need that initial local reply.

Both bounds concern this specific disjoint handoff. They do not apply
to stronger position-dependent planar policies, X marks erased because
their carriers are already blocked, previously retired slices, shared
components, or proved exchanges of reservations. In particular, they
do not contradict earlier O7 allocations using more specific local
information. The virtual preclaims must also be nonwinning; ignoring
that extra restriction here only weakens the necessary bound.

## Proof boundary

This proof uses the planar hand theorem and elementary incidence geometry.
It imports no computational strategy archive. A quiet preparatory move
can leave the restricted attack class, so the theorem does not determine
the full five-cube outcome.
