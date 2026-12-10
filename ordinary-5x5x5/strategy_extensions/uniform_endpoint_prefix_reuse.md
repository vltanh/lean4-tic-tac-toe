# The uniform endpoint family in the cumulative opening selector

The current selector certifies **45,242 fourth-move roots** and **21
third-move roots** in its stated opening frame. It adds the complete
118-root O4=0 family to the published union of the initially-owned-zero and
two endpoint families. Two of the 118 roots were already present, so the
new fourth-root count increases by **116**.

The ordinary empty-board game remains unsolved. These occupied-set counts
are not a fraction of the full game, and this selector does not close a
whole first-move class.

## Starting positions and actual continuation

Use cell index `25*x+5*y+z`. The new fourth roots have

\[
X_4=\{1,4,120,a\},\qquad O_3=\{33,62,91\},
\]

where `a` is any legal fourth X cell except `0`. There are 118 such roots.
The [complete Python controller](uniform_endpoint_prefix.md) plays O4=0.
Every live carrier then contains at most one of the fixed X points
`{1,4,120}`. The two additional X points present at X5 therefore cannot
make a current four, which makes the following O5 choices safe:

| Actual X5 condition | Actual O5 | Complete continuing source |
|---|---:|---|
| X does not own 124 | 124 | [Normal family](opposite_normal_prefix.md), through O8 |
| X owns 124 and does not own 20 | 20 | [Exception family](uniform_endpoint_exception.md), through O10 |
| X owns both 124 and 20 | 24 | Published `endpoint20_interception` continuation, through O9 |

The full 118-root theorem has 13,806 legal fourth-to-fifth histories. They
split into 13,572 normal bindings and 234 exceptional bindings, representing
6,786 distinct normal fifth positions and 117 distinct exceptional fifth
positions. The selector reconstructs each actual X/O poststate and verifies
the legality of its O5 move. It does not reuse a bound from a different
opening frame.

The ordinary policy is supplied by `uniform_endpoint_prefix.Family`.
Constructing that class freshly checks its source families. Its `start(x4)`
method makes O4, and `advance(state, xp)` continues the actual game. The
JavaScript selector returns bindings to that controller; it is not itself
an ordinary-game move engine.

## Union with the current published baseline

The baseline is `opening_prefix_union.cjs`, including the complete
initially-owned-zero source merged in commit `01b598a`. Its fourth family
has 45,126 roots. This module reconstructs that baseline and preserves
every existing selected continuation.

The two previously covered members of the new source family are
`{1,4,20,120}` and `{1,4,100,120}`. Their existing controllers remain
selected. The other 116 roots use the new uniform controller. Their
13,572 legal fifth histories split into 13,340 normal and 232 exceptional
bindings.

| Census domain | Previous union | New additions | Current union |
|---|---:|---:|---:|
| Main fifth roots, with fixed X `{1,120}` and O4 `{4,33,62,91}` | 41,821 | 0 | 41,821 |
| Fourth roots containing 1, with O3 `{33,62,91}` | 45,126 | 116 | 45,242 |
| Third roots containing 1, using O3=91 after O2 `{33,62}` | 18 | 3 | 21 |

The main fifth census is unchanged because its O4 frame differs from the
new source's O4=0 frame. In particular, the new source has X already owning
cell 4.

The complete fourth union now contains 42,525 roots selecting O4=4, 2,599
selecting O4=120, and 118 selecting O4=0. Together they account for 5,293,314
legal fifth histories: 5,147,152 actual O5 wins and 146,162 exact continuing
source entries. The newly added bindings are all continuing entries.

The exact sorted fourth-root set has SHA-256
`5b4d586eb28e786c0183879d05361d5bc67e25ecd099d81a82a570c9495b2b3d`.
An independent Python recount, testing each legal fourth child directly,
agreed with the JavaScript predecessor counts and this set hash.

## Three additional complete third roots

The new third roots are

\[
\{1,37,120\},\qquad \{1,57,120\},\qquad \{1,120,124\}.
\]

For each, O plays 91 after O2=`{33,62}`. Every one of the 119 legal X4
moves enters the complete fourth union. The selector checks all 2,499
actual X4 bindings across the complete set of 21 third roots.

The third root **`{1,4,120}` remains incomplete**: its sole missing child
is X4=0. That child cannot use the new O4=0 source because X already owns
the required reply.

Within this selector, 722 third roots have exactly one missing fourth
child: 697 lack X4=4, 24 lack X4=120, and `{1,4,120}` lacks X4=0. This is
an exact complement of the completed occupied-set family, not a claim
that these are all remaining obligations of the full game.

## Verification and API

Run:

```sh
node ordinary-5x5x5/strategy_extensions/uniform_endpoint_prefix_reuse.cjs
```

`buildUniformEndpointPrefixReuse()` reconstructs the previous union,
independently generates all 109 straight winning carriers, checks all 192
carrier-preserving motions, and verifies the 24-element O3 stabilizer.
The new family is already closed under the relevant images containing
cell 1, so these motions add no further roots.

The exported interfaces are:

- `fourthSource(x4)` and `fifthContinuation(x4, move)` for the cumulative
  fourth family and its exact next-move bindings;
- `uniformFifthBinding(x4, move)` for the full 118-root source family;
- `thirdSource(x3)` and `thirdChildSource(x3, move)` for the 21 completed
  third roots;
- the previous main-frame `fifthSource` selector, unchanged.

The source reader, literal data, compressed archives, independent gates,
proof notes, and completed replay reports are pinned by hash. This command
does not replay the source game archives again; the pinned complete Python
source policies are explicit premises. It reconstructs the opening union
and the occupied-set bindings from those premises. No saved coverage flag
is promoted into a new source theorem.

The actual source-policy bridge and this cumulative census have not been
formalized in Lean. The output explicitly records that no empty-board
solution or new Lean ordinary-game theorem is claimed.
