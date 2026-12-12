# Several simultaneous counter pairs

The two-defensive-completions argument extends to any number of disjoint
counter pairs.  This gives a logical composition rule: a collection of
Maker–Breaker defenses can replace an ordinary-game move tree.  The rule
does not assume that the virtual policies agree on optional replies.

As a concrete application, the existing complete normal pair-1,121 theorem
supplies an ordinary defense from all **112** positions

```
X5 = {1,3,121,123,a}
O5 = {0,33,62,91,124},
```

where a is outside the displayed occupied sets and `{4,120,31,93}`.  O wins
or reaches a permanent defense by **O8**.  This is a conditional position
theorem.  It neither forces these positions from an opening nor closes a
first-move class, and it does not solve the empty-board game.

## General composition theorem

Consider a nonterminal finite positional game just before X moves.  Suppose
there are k pairwise disjoint pairs `{r_i,s_i}` of empty cells.  For each i,
a winning line consists of that pair and cells already owned by O.  For
every choice of one endpoint from each pair, make a virtual position by
giving the chosen endpoints to X and their mates to O.

**If every one of these 2^k virtual positions admits a Maker–Breaker defense
with X to move, then O has an ordinary nonlosing strategy in the real game.**

Here a Maker–Breaker defense prevents every X win even when virtual O has
already completed a line.  A virtual O win never counts as an actual O win.
The hypothesis concerns full defenses, not a bound on the next few moves.

### Keep every unresolved completion

Maintain all virtual policies simultaneously.  Each virtual state contains
the actual marks and one X/O assignment on every unresolved pair.

If X voluntarily takes an endpoint, keep only the completions giving it to
X, take its mate with O, and remove the pair.  This leaves the retained
virtual states unchanged: their two ghost marks have just become real.
The X endpoint cannot already win, since the retained virtual positions
were defensible.  The mate is a legal response and the retained virtual
policies are still just before an X turn.

Otherwise, feed the actual X move to every virtual policy.  None can permit
an actual X win.  If an actual one-cell threat has an unresolved endpoint
as its hole, a completion assigning that endpoint to X would already have
an X win.  This is impossible.  Thus every actual threat has a hole outside
all unresolved pairs.  It survives in every virtual game, so every virtual
defense must make the same forced block.  Two different holes would make
every virtual defense impossible.  Make the common block in reality and
in every virtual game.

### Force pairs while a virtual reply is pending

At the first actual X move leaving no threat, O may take s from one
unresolved pair `{r,s}`.  If X does not take r next, X cannot win first:
its preceding position had no threat, and an O move cannot create an X
threat.  O wins at r.  If X takes r, discard the completions with the
opposite assignment and remove this pair.

The retained virtual policies are **still awaiting their response to the
earlier off-pair X move**.  No virtual reply has been made while the counter
was forced.  This timing matters: merely applying the one-pair theorem
inductively would not justify it.

Now inspect the actual position again.  An actual threat still has a common
hole outside all unresolved pairs, by the same completion argument.  If
there is one, make that common virtual response.  If there is none, force
another pair in the same way, retaining the pending virtual turn.  When no
pair remains, the actual occupied sets equal the single retained virtual
position exactly.  Make its pending defensive response and adopt that
defense permanently.

Every step either advances the finite actual game or removes a pair.  The
full-board boundary causes no difficulty.  If a virtual pending position
has no free cell, the remaining actual cells are exactly unresolved pairs.
Forcing them either wins for O or ends in the same nonwinning full board;
no nonexistent O reply is requested.

The proof uses no geometry and no bound on the number of pairs.  It can be
used on arbitrary finite hypergraph games with the stated counter lines.

## Four symmetry bindings for the cube

Use cell number `25*x+5*y+z`.  The two actual counter lines are

```
{4,33,62,91,120},     {0,31,62,93,124}.
```

After the displayed O5, their unresolved pairs are `{4,120}` and `{31,93}`.
Let `S={1,3,121,123}`.  For each of the four assignments, put the two virtual
X endpoints into S and the two virtual O endpoints into O5.  Each resulting
seven-O set is carried by a line-preserving board symmetry to

```
Q = {0,4,31,33,62,91,124},
```

and the six fixed virtual X marks contain the inverse image of
`{1,93,120,121}`.  The checker constructs all four symmetries independently
from the 192-element line-preserving group and verifies their images on
all 109 winning lines.

More strongly, **every virtual live line meets its six fixed X marks at
most once**.  Adding the arbitrary a and one later X move leaves at most
three X marks on each such line.  The virtual seventh-round position is
therefore safe until its next reply, and every possible eighth X move is
a nonwinning member of the complete
[normal pair-1,121 family](../normal_expansion/README.md).  That theorem
supplies a permanent Maker–Breaker handoff after O's reply.  The four
virtual defenses required by the composition theorem follow.

This is an incidence proof for the entire 112-root family.  It does not
enumerate the sixth, seventh, or eighth X histories.  There are no forced
blocks before the final normal-family reply: any such actual threat would
survive in a virtual completion, whereas the preceding bound is at most
three.  O either wins while forcing the two pairs, completes both pairs
voluntarily by O7, or makes the one pending defensive response by O8.

## Independent checks and exact scope

### Extension using the universal normal theorem

The later [universal normal theorem](../normal_universal/README.md) requires
only `{1,93,120}` among its eight X marks.  It extends the two-counter
application to exactly **1,760** fifth-round positions.  Keep
`O5={0,33,62,91,124}` and the four counter endpoints empty, and require X5
to meet each of the following four disjoint groups:

```
{90,123},  {30,121},  {3,94},  {1,34}.
```

For ghost-X assignments `(4,31)`, `(4,93)`, `(120,31)`, and `(120,93)`,
respectively, these are exactly the possible additional anchors obtained
by all line symmetries taking virtual O7 to Q.  Taking one anchor from each
group gives sixteen four-mark bases.  For each base and each completion,
the six fixed virtual X marks still meet every virtual live line at most
once.  Thus the arbitrary fifth X mark and one subsequent X move are safe,
and the universal normal theorem supplies each virtual defense.  The same
two-counter argument reaches permanent defense or an O win by O8.

There are 108 ordinary cells outside O5, the counter endpoints, and all
eight anchors.  A five-X set either has one point in each group and one
ordinary point (`16*108` choices), or has both points of one group and one
from each other group (`4*8` choices).  The total is 1,760, with no duplicated
position.  The checker verifies all 64 base/completion incidence bindings;
it does not enumerate later move histories.

The four groups are disjoint, so this particular source-transport argument
still needs four actual anchor marks.  It does not supply a jump from an
arbitrary first- or second-round position.  In particular, the stronger
universal normal source does not itself close the earlier interceptions.

Run

```sh
python3 -B ordinary-5x5x5/strategy_extensions/opening_transport.py
```

Besides the four geometric bindings, the command checks the actual policy
on all 1,486 eight-cell three-uniform hypergraphs consisting of two fixed
counter triples and at most two additional triples.  Whenever all four
virtual completions have a defense, the checker explores every legal real
X move through the composition.  It checks both virtual turn phases and
includes cases where virtual O has won but real O has not.  These tests
exercise the implementation; the unrestricted theorem is the argument
above, not a generalization inferred from the tests.

The command checks the new composition and source-family bindings only.
It does **not** replay the normal pair-1,121 support book.  The conditional
cube theorem uses that previously completed source theorem, whose original
independent replay remains its proof dependency.  No new support table is
required, and neither this composition nor the source book is yet Lean
formalized.
