# Two complete inner sources without the fixed X4 mark

The completed four-anchor sources can be extended to **three fixed X
marks** by reversing forced replies. The extension covers **7,160,235
nonwinning positions in each orientation**, using ten new small allocations
in **613 bytes**. It adds no large response archive.

Write

\[
D=\{0,33,62,91,124\},\quad Q=\{31,93\},\quad
B_u=\{1,u,120\},\quad O_u=D\cup(Q\setminus\{u\}).
\]

For either \(u=31\) or \(u=93\), it is O's turn after X7, with
\(X_7\supseteq B_u\), \(O_6=O_u\), and no existing X win. Every such
position has an ordinary nonlosing continuation. The controller reaches
an actual O win or a permanent defense by **O8 for u=93**, and **O9 for
u=31**.

The raw domain contains \(\binom{116}{4}=7,160,245\) positions. Exactly ten
already win for X; those are the only exclusions. Earlier opening moves
must reach the stated positions safely. This theorem does not settle an
earlier opening or the empty-board game.

## The four prior theorems

The construction uses these complete published theorems as explicit
dependencies:

| Source | Exact use |
| --- | --- |
| [global_quiet_double_complete](global_quiet_double_complete.md) | All 246,905 X7 inputs containing `{1,4,93,120}`, against O6=`D+31` |
| [opposite_general_source](opposite_general_source.md) | All 246,905 X7 inputs containing `{1,4,31,120}`, against O6=`D+93` |
| [normal_universal](../normal_universal/README.md) | The complete nonwinning X8 family containing `{1,93,120}`, after O has also taken 4 |
| [normal_companion](../normal_companion/README.md) | The corresponding X31 family, transported by the common rank exchange1↔3, with its exact current-double-four exclusions respected |

The new gate does not rerun either large degree-five coverage proof. It
hashes their code, original supports and transitive checking helpers before
and after replay. Every source certificate actually selected by this
extension receives fresh local-game and actual-position matching checks.
The source coverage maps select proof instructions; they are never accepted
as outcomes for a new position.

## Why the large domain has a small boundary

All fixed X and O marks lie in the plane \(P:x=y\). O6 already blocks every
winning carrier contained in P. Every surviving carrier therefore meets
the fixed X set in at most one point. There are 68 live carriers, of which
ten contain a fixed X mark.

A seven-X win needs all four variable marks on one of those ten stars,
giving precisely ten exclusions. Two distinct current fours would require
at least five variable marks, because distinct board lines meet in at most
one cell. Thus there is at most one current four.

If X already owns 4, the appropriate complete four-anchor source applies
immediately. Otherwise the exact route counts are:

| O7 route | u=93 | u=31 |
| --- | ---: | ---: |
| X already owns 4: use the complete direct source | 246,905 | 246,905 |
| Direct quiet-fork guard | 0 | 18 |
| Take 4 immediately, including four finishing holes at 4 | 6,908,620 | 6,908,602 |
| Block a current four at h≠4 | 4,710 | 4,710 |
| **Total nonwinning positions** | **7,160,235** | **7,160,235** |

For a quiet root outside the guarded forks, O7=4 enters the appropriate
complete degree-five source after the next X move. The old seven-X
position has no four, so that move cannot already win. In the companion
orientation, the fork guard also prevents a new double four.

The 4,714 current-four roots with 4 still free consist of:

* **4,440 star roots:** ten stars, four holes per star, and 111 choices
  for the remaining X mark;
* **270 nonstar roots:** 54 carriers avoiding the fixed marks and 4,
  with five choices of hole;
* **four roots with finishing hole 4**, already handled by O7=4.

These are generated from lines and holes. The millions of arbitrary
four-element variable sets are not enumerated.

## One forced block, then X takes 4

Let R be the original four-carrier and h its missing cell. O plays h at
O7. Consider the interception X8=4.

### A star carrier needs no special table

If R meets \(B_u\), the actual position has the form

\[
X_8=B_u\cup\{4\}\cup(R\setminus\{h\})\cup\{a\}.
\]

Temporarily omit the unique nonfixed mark a outside R. The resulting X7
contains the complete four-anchor source base, and still has all four
marks on R. Its permanent source reply is therefore forced to h.

Now feed a to that permanent policy. Its next response is the actual O8
move. Both occupied sets agree exactly: h was already played, and the
newly restored X mark was simply played earlier in the real history.

There are only 40 initial source policies per orientation. Each handles all
111 possible values of a through its continuing policy. This is the main
logical reduction.

### A nonstar carrier has only 270 fixed cases

If R avoids \(B_u\), there is no extra mark outside R:

\[
X_8=B_u\cup\{4\}\cup(R\setminus\{h\}).
\]

Temporarily erase one of the four R marks b. The resulting X7 is in the
complete four-anchor source. Choose an erasure whose source reply q is
not b. The frozen sources supply such a choice in all 270 cases per
orientation, and the new checker freshly verifies every selected
certificate and transition.

If q=h, replay b and adopt the policy's next reply. If q≠h, replaying b
creates the original four with finishing hole h, so the permanent policy
must reply h. Actual O8=q reverses the order of these two O moves and
reaches precisely the same permanent state.

Across both orientations, 518 cases use this reversal and 22 already have
q=h. No new support allocation is needed for any of them.

## Delaying 4 after the first block

When X8 does not take 4 and makes no new four, O8=4. Temporarily remove
the already-played block h. The original four is restored, and no other
four can appear through h: another line through h meets none of R's
occupied cells and has at most one fixed anchor and two other marks.
The degree-five source has the unique forced reply h. Its certificate
already has the actual occupied sets after O8=4, so it is adopted without
an additional move.

For u=93, the ten fixed-anchor stars are disjoint outside their anchors.
After the first forced block, every surviving carrier has at most two X
marks. Therefore X8 cannot create another four, and all routes finish by
O8.

For u=31, exactly two star pairs intersect outside their anchors:

\[
\{1,6,11,16,21\},\ \{6,31,56,81,106\}
\]

and their x/y-reflections, meeting at 26. These are the entire two-block
boundary.

## The opposite source's second block

After a first four on R, a second four on S can occur only in one of the
two intersecting star pairs. Choosing the first carrier, its two further
marks, and the second carrier's two further marks gives **36 ordered
carrier frames**. They represent 18 physical X8/O8 positions and 72
chronological X7/X8 histories.

Both carriers lie in z=1, and the eight X marks lie in
\(R\cup S\cup\{120\}\). Once R and S are blocked, every other live line
has at most two X marks. A line within z=1 meets R and S at most once
each; a line outside that plane meets it at most once and can also contain
120. Thus no third block can be required at X9.

If X9 does not take 4, omit one of the two second-only R/S marks to obtain
an X8 input to the companion source. The first four survives and forces
the first block. Replaying the omitted mark forces the second block.
Actual O9=4 then gives exactly the same permanent position. The incidence
gate checks all 36×108=3,888 next-move domain bindings; it does not rerun the
large companion theorem for each binding.

Replaying that final X move cannot pass through an earlier virtual O win.
Before the source's eighth move, its only four-O carriers are
`{0,31,62,93,124}` and `{4,33,62,91,120}`. The fixed X marks already block
both, at the owned inner endpoint and at 120 respectively. Consequently no
source O8 reply can already have ended this virtual ordinary game.

If X9=4, start with the four-anchor policy that retains the first four,
then replay the two second-only X marks in a suitable order. The 36 cases
split as follows:

| Construction | Cases |
| --- | ---: |
| Reverse the second source reply and the actual second block | 19 |
| The source already played the second block | 10 |
| Delete one isolated pair component | 7 |

In each of the last seven cases, both replay orders would occupy the
other omitted X mark. The source certificate makes the reason explicit:
the two marks form exactly one independent pair component. Their unique
carrier is S, which the actual second O block has already hit. Delete
that pair, retain all other components, and make any additional legal O9
move. The remaining targets are literal old targets, with some targets
deleted by the extra O marks. Their defense follows by monotonicity;
there is no new local-game classification or search.

## The eighteen quiet forks

Only the same two star intersections can make a quiet fork. Each carrier
needs its fixed anchor and two of its three other available cells, giving
3×3 choices at 6 and 3×3 at 26.

The new [literal file](inner_counter_forks.json) contains ten slice
allocations, each `[reply, axis, five masks]`. O7 occupies the intersection,
6 or 26, and gets a permanent defense immediately. The largest local support
has 13 cells. Every local game, every full-board crossing matching and all
1,998 following X replies are checked afresh.

The file contains no stored outcomes, coverage conclusions or matchings.
The constructor regenerates all 18 positions and rejects the family if
any position lacks a checked allocation.

## Controller and independent replay

From the repository root:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/inner_counter_extension.py \
  --report ordinary-5x5x5/strategy_extensions/inner_counter_extension_replay.json
```

The default gate regenerates the exact domain partition, checks 80 star
source policies, 540 nonstar reversals, 36 two-block bindings and 18 fork
guards. It then executes all 9,420 one-block X8=4 handoffs, all 72 two-block
X9=4 histories, every later fork reply, and actual degree-five source
lookups for the remaining route types. It checks that returned component
lists do not alias stored policies. Source files are hashed before and
after the replay.

With `strategy_extensions` on Python's module path:

```python
from inner_counter_extension import Family

family = Family()
state = family.respond(93, x7)  # actual O7; use 31 for the other source
while state['kind'] not in ('OWIN', 'DRAW'):
    state = family.advance(state, next_actual_x_move)
```

States use `kind`, `reply`, `x`, and `o`; a permanent handoff also contains
continuing defensive components. Pending states are genuine ordinary
controllers, not immediate Maker–Breaker certificates. A caller using a
virtual counter completion must make its ghost marks real before treating
any virtual O win as an actual result.

The complete-game outcome, earlier opening coverage counts and first-move
classes are unchanged by this source theorem alone. Those require a
separate reachability controller. The new result is independently checked
Python certificate composition, not a Lean formalization of these sources.
