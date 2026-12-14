# A complete normal source with only two fixed X marks

Let

\[
C=\{1,120\},\qquad D=\{0,33,62,91,124\},\qquad Q=\{31,93\}.
\]

After X6, suppose `C ⊆ X6`, `|X6|=6`, `O5=D`, and X has not already
won. **Every one of the 7,673,829 such positions has an ordinary nonlosing
continuation**, with an actual O win or a permanent defensive handoff by
**O9**. Cell indices are `25*x+5*y+z`.

The raw domain is `choose(118,4)=7,673,835`. Exactly six positions already
win for X, and those are the only exclusions. This is a source theorem
about stated occupied sets, not a claim that earlier play can always reach
them safely.

It also gives **266,892 complete fifth-move roots**: with
`O4={0,33,62,91}`, `C ⊆ X5`, and 124 free, play O5=124 whenever X has no
current four except possibly one whose hole is 124. Of the 266,916 raw
roots with 124 free, exactly 24 require a different immediate block and
are outside this fifth-root corollary. Fifth roots already owning 124 are
also outside it. No complete fourth root, third root, first-move class,
or empty-board outcome is added by this theorem alone.

## Complete source dependencies

The proof composes three already completed source packages:

| Source | Use |
| --- | --- |
| [Generalized inner sources](inner_counter_extension.md) | Every nonwinning X7 containing `{1,u,120}` against `O6=D+(Q−{u})`; bound O8 for u=93 and O9 for u=31 |
| [Both-inner source](../both_inner/README.md) | Every X7 containing `{1,31,93,120}` against `O6=D+{4}`; immediate permanent O7 defense |
| [Fixed-4 collision source](opposite_general_collision.md) | Every X6 containing `{1,4,31,93,120}` against O5=D; immediate permanent O6 defense |

Their complete source theorems remain explicit dependencies. The new gate
hashes their original inputs and checking code, regenerates the new
incidence argument, and executes the new finite boundary interfaces. It
does not repeat their large coverage proofs. Every selected permanent
certificate still receives the original fresh local-game and
actual-position matching checks when its source reader is called.

## One forced block resets the whole position

All fixed marks lie in the plane `x=y`, and D blocks every winning carrier
inside that plane. Every remaining carrier meets C at most once. There
are 72 live carriers, of which six contain a point of C. These six stars
are pairwise disjoint outside C.

X6 has four variable marks. Two current fours would need at least
`3+3−1=5` variable marks, so there can be at most one. An existing X win
must use all four variable marks on one of the six stars, giving the six
excluded positions.

A current four has one of two forms:

* A star contributes three variable marks, and the fourth is outside it:
  `6×4×114=2,736` positions.
* A nonstar contributes all four variable marks: `66×5=330` positions.

Thus there are exactly **3,066 current-four positions**. Once O blocks
the hole h, every surviving line has at most two X marks. For a star
four, another star cannot use one of its nonfixed marks; a nonstar meets
the old four at most once and can contain only the remaining variable
mark. For a nonstar four, linearity and the one-fixed-mark bound give the
same conclusion.

Consequently the next X move is quiet. This reset is what keeps the
ordinary counter composition finite.

## Actual sixth and seventh replies

### A forced hole is already a counter endpoint

There are eight positions whose unique hole h is 31 or 93. O6=h both
blocks X and creates the real four-O body diagonal. If X7 declines the
other endpoint, O takes it and wins. If X takes it, the corresponding
generalized inner source is now an actual position.

No virtual X mark is inserted at h: doing so would manufacture an already
winning X position and invalidate the source premise.

### Both endpoints are X-owned

There are `choose(116,2)=6,670` positions. If X also owns 4, use the
115-position fixed-4 collision source. Otherwise play O6=4. Every legal
X7 then enters the complete both-inner source exactly. The fixed X marks
lie in the blocked plane, so X6 has at most three marks on any live line;
the intervening X7 cannot already win.

### Exactly one endpoint is X-owned

If X6 is quiet, take the other endpoint at O6. Every next X7 is an exact
input to its generalized inner source.

Exactly 80 current-four positions already own one endpoint u. O6 must
instead block h. Cell 4 is necessarily still free. If X7 does not take
the other endpoint v, the inner source for the actual X7 set has the
forced reply h after virtual O6=v. Exchange these O moves: actual O7=v
reaches precisely that source state, with its original pending policy
unchanged.

If X7 takes v, use the both-inner source after virtual O6=4. Its forced
reply is h; actual O7=4 gives the same occupied sets. The implementation
also handles the already-played h=4 boundary directly.

### Neither endpoint is X-owned

When X6 is quiet, play O6=31 and threaten the body diagonal. X7=93 enters
the u=93 inner source; every other X7 permits the actual winning reply
O7=93. A quiet X6 has at most three marks on a live line, so X cannot win
first while declining this counter.

For a nonendpoint four, play O6=h. If X7 takes either endpoint, take its
mate and adopt the corresponding inner source with its forced reply h
already played. Otherwise X7 is quiet by the reset lemma. Play O7=31,
forcing X8=93.

After that forced reply, initialize the inner source at the earlier
virtual `X6+{93}`, `O6=D+{31}`. Its first reply is h. Feed it the actual
seventh X move, then play its pending next reply as actual O8. Both X and
O occupied sets agree exactly at this point.

The virtual source's O7 reply cannot win instead of blocking h: its only
four-O carrier before that move is the body diagonal, already blocked by
the ghost X93. Every other O-live carrier has at most three O marks.
Any later virtual win remains pending until the ghost marks become real.
Only an actual winning O set is reported as `OWIN`.

The default ghost is 93, whose source finishes by O8. Genuine u=31 entries
may require O9, giving the stated uniform bound.

## Replay and continued play

From the repository root:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/general_normal_prefix.py \
  --report ordinary-5x5x5/strategy_extensions/general_normal_prefix_replay.json
```

The finite gate reconstructs every current four and checks all **346,458**
next-move bindings after its block. It executes all 3,066 actual O6 blocks,
all 6,044 endpoint interceptions, all 80 one-endpoint exchanges, and all
6,670 both-owned starts. Quiet-start, delayed-counter, genuine O9, and
last-cell draw checks exercise the remaining interfaces. The last-cell
fixture is an independently checked balanced coloring with every line
already blocked by O; no spurious O reply is added on a full board.

`--geometry-only` is explicitly partial. Assertions must be enabled, and
changed input hashes reject the complete finite replay.

```python
from general_normal_prefix import Family

family = Family()
state = family.start(x5)       # actual O5=124 for the stated fifth domain
# Alternatively: state = family.sixth(x6), which makes actual O6.
state = family.advance(state, next_actual_x_move)
```

States expose `kind`, `reply`, `x`, and `o`. A `delegate` preserves the
source's original inner state; when that state's kind is `permanent`, a
complete continuing defense has been reached. `advance` can continue
that defense through an actual O win or full-board draw.

This is an external computer-assisted composition proof. The generic
[Lean local-defense interface](../FiveCube/LocalDefense.md) does not by
itself formalize these concrete source archives or this ordinary adapter.
