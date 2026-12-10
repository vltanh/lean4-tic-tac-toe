# One-block reset for separated rich carriers

`SeparatedCarriers.lean` proves a generic geometric reset theorem using only
Lean's standard library. It contains no finite board enumeration and no
assumed game certificate.

Let `B` be the fixed X points and let the initially live carriers satisfy:

1. Distinct carriers meet in at most one point.
2. Every carrier contains at most two points of `B`.
3. Carriers containing two distinct points of `B` intersect one another only
   inside `B`.

Call the carriers in condition 3 *rich*. Suppose additional X points `a,b`
are outside `B` and lie on a rich carrier `L`. The theorem
`reset_away_from_rich_carrier` proves that every other initially live carrier
contains at most two points of `B ∪ {a,b}`.

The proof has two cases. Another rich carrier contains neither new point,
by condition 3, so its original bound still applies. A nonrich carrier has
at most one fixed point and, by linearity, at most one of the added points.
The helper `atMostTwo_union` proves that the union of two predicates each
having at most one member has at most two members.

`reset_after_block` is the operational corollary: if O now occupies a point
of `L`, every carrier that remains free of O marks is different from `L`
and therefore has at most two X marks. One further X move can raise this
number only to three; another exterior four cannot arise on that next move.

## Formal interfaces

Sets are predicates. `AtMostOne P` says any two members are equal;
`AtMostTwo P` says any three members contain an equal pair. `Rich P`
supplies two distinct members. The formal statements work for arbitrary
point and carrier types and do not require a finite-set library.

`Linear`, `FixedBound`, and `RichSeparated` expose the three hypotheses.
`AddedTwo` represents `B ∪ {a,b}`. The new points need not be distinct for
the geometric theorem; an actual legal game prefix supplies distinctness
separately. The blocked predicate can include all previous O marks as well
as the new blocking point.

## Application and remaining bridge

The endpoint20 prefix uses `B={1,4,20,120}` with two rich carriers. Its
exceptional fifth root uses `B={1,4,20,120,124}` with five rich carriers.
The corresponding Python geometry gates establish the finite incidence
hypotheses and identify the forced line. This generic Lean module does not
yet instantiate those numerical boards.

A full ordinary-game theorem must still supply the concrete incidence
instances, the legal O block, the counterthreat and retiming conditions,
and the continuing source defense. In particular, this file does not turn
the separately checked Python source into a Lean `XWins` result.

To check this module alone from `ordinary-5x5x5`:

```sh
lake env lean FiveCube/SeparatedCarriers.lean
```
