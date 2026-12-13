# One ordinary H6 controller using early O6=24

This package defines a cold verifier and ordinary controller for the X6 position
{0,1,20,60,100,120} against O5={4,31,33,62,91}. It first plays 24.

The 105 proposed flat supports supply 112 direct X7 replies and two complete
109-entry pure virtual endpoint books. The exceptional X7=90 forces O7=30.
At that state, endpoints 32 and34 complete an actual O line. Each virtual
book owns one endpoint for X and the opposite endpoint for O.

## Ordinary counter

An X endpoint move adopts the corresponding exact virtual book. Otherwise
the controller previews both books. Equal replies are played immediately and
preserve both virtual completions. Unequal replies permit O34: X32 then
adopts the saved left child and its saved reply; any other X move permits an
actual O32 win. Two virtual full-board passes leave only the real endpoint
completion and a full-board draw.

Virtual O wins never stop a pure book. Ordinary play stops at the first actual
O win or a full actual draw. The progress measure is the number of actual
free cells, initially 113. There is no fixed number of equal-preview rounds.
Every issued state and mutable descendant is sealed by identity and value;
virtual weak-key records do not retain their own keys.

The generic Lean theorem is
`FiveCube.CounterDefense.two_endpoint_nonloss_of_books`, defined in
`FiveCube.CounterDefenseGeneral`. Its concrete premise is two Lean
`LocalBook`s. This cold gate does not generate or claim those concrete Lean
instances, or a complete ordinary opening. Its descriptive
`theorem_semantics` field uses the module/file shorthand.

## Fresh admission and checks

The six phases are assemble, native, public, runtime, guards and aggregate.
They replay local games for all 105 rows and freshly match every 330 selected
leaf plus a witness for every row. Archived selectors, receipts and UNKNOWN
queries supply no validity.

The normalized ordering gives 2 initial endpoint adoptions, 79 equal previews
and 30 unequal previews. The gate checks all 113 initial X7 interfaces, 111
initial counter interfaces, 3,300 safe-next cases and 3,270 pending callbacks.
It runs 105 complete virtual fixtures (5,738 steps) and 111 actual ordinary
counter fixtures. A synthetic near-full 3→1→0 guard tests the full-pass
transition; its placeholder policies are explicitly excluded from the
certificate premises. Later histories follow the counter invariant, rather
than an exhaustive transcript of every possible future play.

Verifier-only API caching is confined to authenticated bounded phases.
Normal source hooks and both actual completed constructors use strict
authentication. The immutable closure is 32 static inputs, 33 initial,
37 prepared, 41 receipt, 42 explicit-constructor and 43 default-constructor
inputs.

## Reproduction and status

[authority.json](authority.json) pins all production inputs.
[review/references.json](review/references.json) specifies the reproducible
binding, data and input-audit APIs.
[review/input_audit.json](review/input_audit.json) records the exact static
replay; [review/independent_core_review.json](review/independent_core_review.json)
is the separate source/gate review.

At package freeze, no Python/native cold-source execution or original source
output had been read. Completion requires the exact successful source run,
all six phases, 22 authenticated output files and the actual default boundary.
Partial exports remain diagnostic. The separate blind receiver and numeric
source binding must be frozen before original output retrieval.
