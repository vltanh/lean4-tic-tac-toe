# Adding the completed endpoint20 prefix to the selector

`endpoint20_prefix_reuse.cjs` extends `initial0_square_reuse.cjs` with the
two complete fourth-round continuations

\[
X_4=\{1,4,20,120\}\quad\text{or}\quad\{1,4,100,120\},
\qquad O_3=\{33,62,91\}.
\]

Both play O4=0. The complete ordinary policy is the Python
`endpoint20_prefix` controller. Its normal fifth-move branch reaches a
permanent defense or an actual O win by O8; the exceptional X5=124 branch
does so by O9. The 100 orientation is obtained by exchanging the first
two coordinates.

This JavaScript module selects proof sources and checks their composition.
It does not implement an empty-board game policy or replace the Python
component controllers.

## Exact change in the cumulative proof

| Occupied-set layer | Previous | Added | Combined |
|---|---:|---:|---:|
| Fifth roots in the standard O4 frame |35,083|0|35,083|
| Fourth roots after O3={33,62,91} |38,941|2|38,943|
| Third roots completed by every X4 reply |4|2|6|

The fifth-root selector is unchanged. The new proofs start at the earlier
fourth roots with O4=0, rather than adding fifth roots to the standard
O4={4,33,62,91} frame.

The new complete third roots are exactly

\[
\{1,20,120\},\qquad \{1,100,120\}.
\]

Each already had 118 of its 119 possible fourth children. Its missing
child was X4=4. The four previously complete third roots remain
`{1,37,115}`, `{1,37,121}`, `{1,57,121}`, and `{1,57,95}`.

This does not complete `{1,4,20}` or `{1,4,100}`. In the previous cumulative
selector, both lacked all 119 fourth children. Each now has one completed
child, X4=120, and 118 unresolved children. The root `{1,4,120}` gains the
two children 20 and 100 and retains 117 unresolved children.

## Symmetry and actual fifth-move bindings

The selector independently regenerates all 109 winning carriers and all
192 line-preserving common-rank motions. Exactly 24 motions preserve O3.
It checks each motion against every carrier before using it.

Transporting both endpoint seeds through those 24 motions gives exactly
two distinct occupied sets containing the fixed first mark 1. For each
result, O4=0 is legal and leaves no current X four. Their source maps and
inverse maps are retained in the returned entries.

Every one of the 117 actual X5 choices is then bound to the complete
prefix, giving 234 checked physical histories:

| Binding | Histories |
|---|---:|
| Normal O5=124 continuation |232|
| Exceptional X5=124 continuation |2|

The canonical exception plays O5=24; its coordinate-swapped counterpart
plays O5=104. Every binding checks the legal O5 move, the exact occupied X/O
sets under the recorded map, and the absence of an ignored X5 win. None of
these bindings is counted as an immediate O5 win.

Only a predecessor of a new fourth root can become newly complete. The
selector checks all 119 children of each affected third root, then checks
all 119 concrete child entries again for each of the six final third
roots. No missing child is interpreted as a solved position.

## Source entries and executable policies

```javascript
const {buildEndpoint20PrefixReuse} = require("./endpoint20_prefix_reuse.cjs");
const proof = buildEndpoint20PrefixReuse();

proof.fifthSource([/* five marks in the standard frame */]);
proof.fourthSource([1,4,20,120]);
proof.endpointFifthBinding([1,4,20,120],124);

proof.thirdSource([1,20,120]);
proof.thirdChildSource([1,20,120],4);
proof.thirdRoots;       // Six exact occupied sets.
proof.thirdEntries;     // Their concrete source-entry records.
```

A third source entry records actual O3=91, the prior O marks `{33,62}`,
the resulting O frame, and its 119-child obligation. `thirdChildSource`
selects the completed fourth source for a specified legal actual X4 move.
These are proof-source entries, with `actual_game_policy:false`; they are
not purported late-game component policies.

For a new endpoint fourth source, use the named Python controller to play
the game. Its entry is `initial(source_x4)`, followed by `advance`. The
JavaScript record includes the board map and its inverse when transport
is needed. `endpointFifthBinding` makes the first continuation concrete by
recording the actual O5 move and both actual and source occupied sets.

## Proof prerequisites and replay

The helper `checkedSourcePins` binds the completed Python prefix,
its opposite source and interception data, its counter-pair adapter, and
the earlier cumulative selector to exact SHA-256 bytes. Pins are finalized
only after the complete Python proof gate passes. Unfinalized or mismatched
pins stop the selector. File digests are checked both before and after the
census.

The selector does not treat JSON completion flags or discovery outcomes as
proofs. The complete source policies remain explicit mathematical premises,
supplied by their separate fresh Python replays. For the left counter
orientation, the prefix gate replays only the needed 6,441-position
restriction of the existing literal archive; it does not assume the whole
246,905-position source theorem.

Run from the repository root after the proof pins are finalized:

```sh
node ordinary-5x5x5/strategy_extensions/endpoint20_prefix_reuse.cjs
```

The cumulative ordinary handoff bound stays O10 because earlier sources
already use that bound. These two newly added prefixes have the stronger
O9 bound. An empty-board solution and a Lean source-policy bridge remain
outside this census's claim.
