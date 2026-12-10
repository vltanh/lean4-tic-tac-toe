# Reuse a forced reply that O has already played

An extra early O block does not necessarily require a larger permanent
response table. Its original four can force the same O reply in a virtual
eight-X position. Replaying the omitted X marks then gives the actual
continuation of that permanent defense.

This argument covers the complete ordinary route described below for the
20 noncorner early-four roots compatible with the standard set Q. It uses
the existing [universal normal theorem](../normal_universal/README.md),
without a new family of support masks. **Interceptions of the reserved
setup cells remain separate obligations.** This is not full closure of
these 20 roots or a solution of the empty-board game.

## Forced-reply deletion lemma

Let a virtual position have X set S and O set Q, with O to move. Suppose
it has a permanent Maker–Breaker defense, and some winning line contains
four points of S and has only its hole h unoccupied. Every permanent
defensive reply is h: another move would let X take h and win immediately.

Now suppose the actual occupied sets are

\[
 X=S\cup\{q\},\qquad O=Q\cup\{h\},
\]

with O to move and q otherwise free in the virtual position after h.
Use the virtual defense after its forced reply h, feed it the actual mark
q as its next X move, and make its response in reality. The resulting
occupied sets agree exactly, so the permanent defense continues. It does
not matter that actual O played h earlier than the virtual policy did.
The defense also proves that q cannot already be an X win.

The same rule permits several already-played forced replies. Start with
the smaller source position; replay omitted X marks in an order that
forces each already-owned O mark. No actual move is made during this
virtual catch-up. Once the occupied sets agree and a virtual reply is
pending, make that response in reality. This formulation requires an
actual forced reply at every catch-up step; an arbitrary extra O mark
cannot be treated as a prepaid move.

Only Maker–Breaker defenses support this argument. A virtual O win does
not end the simulation and is never reported as an actual O win.

## The 20 compatible roots

Use the cell index `25*x + 5*y + z`, and set

```
B  = {1,120}
O4 = {4,33,62,91}
B3 = {1,93,120}
Q  = {0,4,31,33,62,91,124}.
```

The initial four lies on one of the eight disjoint B-stars from the
[opening prefix](../opening_closure_prefix.md). Call its line L1 and its
forced hole h. After O5=h the position is

\[
 X5=B\cup(L1\setminus\{h\}),\qquad O5=O4\cup\{h\}.
\]

The compatible noncorner holes are exactly

```
{6,11,16,21,26,51,76,101,45,70,95,48,72,96,
 105,110,115,108,112,116}.
```

For each of them, X5 is disjoint from Q and L1 is disjoint from Q.
Thus the original four remains a forced block in any source position
with O7=Q. Two small geometric bounds control all later choices:

1. After O5=h every live line contains at most one point of X5.
2. After adding O at 0 and 124, every live line still contains at most
   one point of `X5 union {93}`.

The first is the disjoint-star reset. The second follows from the
separation of the B3-stars and is checked directly on the 109 lines.
With O7=Q and h temporarily removed from O, the same bound holds for
every line except L1; the checker verifies this version too.
Consequently every set `X5 union {93}` plus two further legal actual X marks
is a nonwinning eight-X source. With O7=Q its unique four is L1, so the
normal-universal reply is forced to be h. This is why no search for a
prescribed response is necessary.

## Complete route when the setup cells remain available

Play O6=0 and O7=124. The first bound makes both turns safe: X6 has at
most two marks on a live line, and X7 at most three. This route has the
following explicit side obligations, which it does not silently omit:

| Moment | Interceptions needing another strategy |
|---|---|
|X6|0, 124, or 31|
|X7|124 or 31|
|X8|31|
|X9, only after the additional forced block below|31|

All other later choices are handled by the following rule. In particular,
93 is allowed at every stage and is treated at its actual time.

### No new four at X8

Play O8=31. If X already owns 93, the actual eight-X set belongs to the
normal source. Its forced reply h is already owned, so the source
certificate gives a permanent defense immediately at the actual occupied
sets, after O8.

Otherwise O threatens 93 on `{0,31,62,93,124}`. The preceding position
has no X four, so X9 cannot win before responding. An X9 move elsewhere
lets O9=93 win. If X9=93, remove any one of the three arbitrary extra X
marks q. The remaining eight-X set contains B3 and the original four.
Its forced source reply is h. Replay q and make the resulting actual O9
response. The deletion lemma supplies permanent defense.

### A new four at X8

Let its line be L2 and its hole k. The three marks added at X6, X7, X8
must all lie on L2: the old five-X set contributes at most one live mark.
The new four is unique, because two distinct lines cannot share those
three new points. O8=k blocks it.

After the block, each remaining live line meets X5 at most once and the
three new marks at most once. Hence it contains at most two X marks.
X9 is quiet: even after its move every live line has at most three.

There are only **862** possible labelled new-four sets across the 20
roots, obtained by choosing a live line, its one old X mark, and its hole.
Of these, 856 have `k outside {31,93}`, and six have `k=31`. None has
`k=93`, and none already contains X93. These facts follow from line
incidence, not a tree search. In particular, a new four cannot destroy
the intended X93 anchor by forcing O onto 93.

If k=31, the forced block itself completes Q. The same one-block
counter and deletion argument applies, ending by O9.

For every other k, play O9=31. Let T be the three new points of L2 and
choose any `e in T`. It is outside the original four and is not 93.

If the quiet ninth X move q is 93, remove e from the actual X9 set.
This produces a nonwinning eight-X source containing B3 and the original
four. Its first reply is h. Replaying e completes the four on L2 and
forces its next reply to be k. Both marks are already present in the
actual O set. The occupied sets now agree exactly after actual O9, so
the permanent policy can be adopted without inventing another move.

If q is not 93, O9=31 threatens 93. The quiet bound ensures X10 cannot
win first. A move other than 93 gives an actual O10 win. If X10=93,
take the source set

\[
 S=X10\setminus\{e,q\}
   =X5\cup(T\setminus\{e\})\cup\{93\}.
\]

It has eight marks, includes B3, and has exactly the original four with
hole h. Invoke its permanent normal defense and perform this catch-up:

| Virtual action | Why it is valid | Corresponding actual action |
|---|---|---|
|O8=h|The original four forces h.|Already played at O5.|
|X9=e, O9=k|e completes the new four on L2.|k was already played at O8.|
|X10=q, O10=r|The permanent policy supplies r.|Play r now at actual O10.|

Every virtual cell is free when used, and the final X and O sets are
identical to the actual ones. The actual route therefore reaches an O
win or permanent defense by **O10**.

## Executable replay and proof boundary

Run:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/threat_closure_replay.py
```

The default gate checks the two geometric bounds for all 20 roots,
reconstructs all 862 possible new-four sets, and checks each forced-reply
source and its second block. It does not enumerate arbitrary move
histories or produce a new support table.

The module also reconstructs a permanent move policy from an actual slice
certificate. It solves the local games exactly, builds a fresh crossing
matching, and thereafter updates each component at actual occupied cells.
Each response rechecks disjointness, exact local defensibility, and all
109 global line obligations. Three small independently checked fixtures
exercise 434 genuine policy responses, five complete timing variants,
two actual O wins, and every explicit interception guard.

Use `start(h)` and `advance(state, xp)` to run the conditional controller.
Once a permanent policy is returned, the same interface continues it.
The default source lookup calls `normal_universal.strategy.NormalFamily`;
its existing complete coverage theorem is a proof dependency. The new
gate checks its source hypotheses but does not claim to replay that large
coverage proof. The fixture certificates are sufficient only to test the
catch-up implementation, not to establish universal coverage by themselves.

`SetupInterception` is an explicit unresolved side branch. It is not a
terminal draw or a completed defense. Closing those side branches is
still necessary before claiming any of these 20 root positions fully
solved. These arguments and checks are not yet Lean formalized.
