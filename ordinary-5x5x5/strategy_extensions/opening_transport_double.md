# The forced part of the double interception

This result concerns the ordinary 5×5×5 game at the following **conditional
position**, immediately after X's seventh move:

\[
 B=\{1,4,93,120\}\subseteq X_7,\qquad
 O_6=C=\{0,31,33,62,91,124\},\qquad |X_7|=7.
\]

Cells are numbered by \(25x+5y+z\), with each coordinate in \(\{0,1,2,3,4\}\).
Assume X has a live four: a winning line with four X marks and no O mark.
Then O can block its unique empty cell and immediately obtain a permanent
Maker–Breaker defense. Consequently O cannot lose the ordinary game from
this position. There are exactly **56** positions satisfying the hypothesis.

This does not claim the remaining quiet positions of this family, an earlier
opening controller, or the game from an empty board.

## Why only 56 cases arise

There are 68 winning lines avoiding C. Every one contains at most one point
of B, and exactly 14 contain a point of B. These facts are checked directly
from an independent construction of all 109 ordinary winning lines.

Write \(X_7=B\cup A\), where \(|A|=3\). A live four must contain one point of
B and all three points of A. Thus it has the form

\[
 X_7=B\cup(L\setminus\{h\}),\qquad h\in L\setminus B,
\]

where L is one of the 14 lines meeting B. There are four choices of h for
each line. Two different live fours would both contain A, contradicting the
fact that two different winning lines intersect in at most one point. In
particular, h is the unique forced blocking cell. After O plays h, every
other live line contains at most two X marks: it meets L at most once and
contains at most one fixed mark from B.

This geometric argument replaces an enumeration of all
\(\binom{115}{3}=246{,}905\) sets of three extra X marks.

## One cover handles all four blocking cells

For a fixed L, the four possible post-block positions have the **same
occupied cells**:

\[
 X_7\cup O_7=B\cup C\cup L.
\]

Their ownership differs only in which point of \(L\setminus B\) is O's
blocking mark. Construct a single defense on the common free cells

\[
 F_L=\{0,\ldots,124\}\setminus(B\cup C\cup L)
\]

which protects every C-live carrier except L. There are 67 such carriers.
For every choice of h, each line still live after O plays h belongs to this
protected set. The same certificate therefore works for all four choices.

Exchanging the first two coordinates preserves B, C, and the full winning
line set. It pairs the 14 possible L's, leaving these seven representatives:

| Representative | Threatened line L | Certificates |
|---|---|---|
| 0 | {1, 6, 11, 16, 21} | One uniform cover |
| 1 | {4, 8, 12, 16, 20} | One uniform cover |
| 2 | {4, 9, 14, 19, 24} | One uniform cover |
| 3 | {15, 41, 67, 93, 119} | Four covers, for holes 15, 41, 67, 119 |
| 4 | {18, 43, 68, 93, 118} | One uniform cover |
| 5 | {20, 45, 70, 95, 120} | One uniform cover |
| 6 | {24, 48, 72, 96, 120} | One uniform cover |

Six representatives admit the common 67-carrier cover. For representative 3,
the four certificates use the actual blocking hole, protecting the 65
carriers still live after that block. Each uniform cover handles eight roots
after symmetry; each specified-hole cover handles two. Thus **ten literal
covers handle all \(6\cdot8+4\cdot2=56\) roots**.

## Why the literal component covers are strategies

A component contains a finite collection of targets. Each target is a set
of currently free cells contained in a full winning line. Its local game
lets Maker move first and asks Breaker to prevent Maker from completing any
target. All targets of every selected component are checked by exact minimax.
The largest selected component has 19 cells. A constructive terminal rule
can finish a local game by reserving two distinct cells per remaining target;
the verifier checks the actual disjoint-pair witness whenever it uses this
rule.

The selected components use pairwise disjoint cell sets. When X plays in an
active component, O follows its local defensive strategy. An extra O claim
can only remove targets and cannot hurt a defense; a move outside all active
components changes none of their games. Thus the local strategies combine
into a global defense. Since every live full line contains a protected
target, completing a full line would require completing one of those
targets, which the combined strategy prevents.

The local games ignore O's own possible wins. Their conclusion is therefore
a permanent Maker–Breaker defense, which also suffices for ordinary play.
An ordinary O win can end the game earlier.

The covers also admit a useful repair principle. Keep every component from
a nearby cover whose support is still free. For each carrier left uncovered,
take its intersection with the remaining free cells. If the game on these
residual targets is defensible, it forms one additional component. Releasing
a few neighboring components enlarges this residual game when necessary.
This repairs a small local game while preserving the rest of the cover.

## Independent verification

From the repository root, run:

```sh
python3 ordinary-5x5x5/strategy_extensions/opening_transport_double.py
```

The accompanying JSON contains only B, C, the threatened lines, any specified
blocking hole, and literal target sets. There are no saved local outcomes, optimizer objects,
carrier indices, source-book references, or cached coverage decisions.

The standard-library verifier constructs all winning lines independently,
checks the geometric reduction and all 56 roots, solves every local game
from its literal targets, checks free and disjoint supports, and verifies
every required carrier incidence. It also transforms and checks each
coordinate-swapped cover. The actual block choices are checked against their
selected supports. Run Python with assertions enabled.

Two functions make the certificate usable by an ordinary-game controller:

```python
plan = forced_block_and_handoff(x7, o6)
# Play plan['reply']; plan['o'] now includes the actual O7 block.

q = reply_after_x(x_after_a_later_move, current_o, plan['components'])
# Play q. None means the full board has been reached without an X win.
```

`forced_block_and_handoff` checks the promised family and selects the correct
literal cover in the actual board orientation. `reply_after_x` maintains the
component invariant after each subsequent X move. The default replay checks
the adapter on all 56 actual handoffs and all 111 possible next X moves from
each, for 6,216 legal-reply checks. The local-game invariant supplies the
permanent guarantee for later play as well.
