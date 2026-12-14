# A complete third position by changing the setup order

**From X3=`{1,4,120}`, O2=`{33,62}`, O has a complete ordinary nonlosing
strategy.** Every continuation reaches an O win or a permanent defense
by O10. The strategy starts with **O3=0**.

This closes an earlier position without requiring a defense of the
unresolved X4=0 child in the old O3=91 opening. The new move order makes
that child unavailable and leaves one different exceptional reply.

## 1. Transpose 118 fourth moves

If X4 is any legal cell except 91, play O4=91. The resulting occupied sets
are exactly

\[
X_4=\{1,4,120,a\},\qquad O_4=\{0,33,62,91\},\quad a\ne0.
\]

They belong to the [complete uniform endpoint family](uniform_endpoint_prefix.md).
That source played the same O marks in the order O3=91, O4=0. No player
could already have completed a five-cell line during the exchange: each
has at most four marks. All future play depends on the occupied sets and
the player to move, so the source policy applies with its unchanged O10
bound.

The actual controller preserves the source's exact internal state, which
records its historical reply as 0. A wrapper records the actual reply 91.
The wrapper disappears on the next move. This keeps both the physical
game history and the source API's state-equality contract exact.

## 2. Resolve the sole exceptional fourth move

If X4=91, play O4=124. Now

\[
X_4=\{1,4,91,120\},\qquad O_4=\{0,33,62,124\}.
\]

The only live carrier containing two fixed X marks is
`{1,31,61,91,121}`. Every other live carrier contains at most one. Hence
X5 cannot create a four, and O has a safe turn to complete a counter on
the body diagonal `{0,31,62,93,124}`.

| Actual X5 move | O5 reply | Subsequent continuation |
|---|---:|---|
| 31 | 93 | Every X6 enters the complete endpoint-31 source |
| 93 | 31 | Every X6 enters the complete endpoint-93 source |
| Any other legal cell | 31 | X6=93 enters the endpoint-93 source; otherwise O6=93 wins |

When O5=31, the sole rich X carrier is blocked. When X5=31 instead,
that carrier has only three X marks, so the next X move can at most
create a four. Thus an X6 win cannot interrupt the counter response.

This routing checks all **117 × 115 = 13,455** actual X5/X6 histories:

- 13,110 end with a real O6 win;
- 115 enter the [endpoint-31 source](bypass31_source.md);
- 230 enter the [endpoint-93 source](bypass93_source.md), representing
  its 115 occupied sets twice.

All endpoint source positions are actual six-X/five-O positions. No
virtual winning move is used.

## 3. One block and one permanent reply

Both sources have the same structure. O6 blocks the sole live carrier
containing several fixed X marks. Every surviving carrier then has at
most two actual X marks. The next X move is quiet, allowing O7 to
establish the checked permanent defense.

| Source | Fixed X marks | O5 marks | O6 block |
|---|---|---|---|
| Endpoint 31 | `{1,4,31,91,120}` | `{0,33,62,93,124}` | 61, or 121 if X already owns 61 |
| Endpoint 93 | `{1,4,91,93,120}` | `{0,31,33,62,124}` | 90, or 94 if X already owns 90 |

Each source has one complete 6,441-position normal book and one
113-position exceptional book. Their fresh gates check all 12,995 actual
O7 handoffs per source. Their literal inputs total **87,961 bytes**;
the largest new local game has fifteen cells. The exceptional X4=91
branch therefore closes by **O7**, while the other 118 branches inherit
the uniform source's **O10** bound.

## Verification and actual policy

```sh
python3 -B ordinary-5x5x5/strategy_extensions/endpoint_third_bypass.py
```

The complete gate freshly constructs the uniform family and both delayed
sources. It checks every legal X4 move, all 13,806 retimed fifth-move
bindings, all 13,455 exceptional X5/X6 histories, and all 25,990 actual
O7 source handoffs. Actual traces exercise the two forced endpoint-31
blocks, the endpoint-93 early interception, an O6 counterwin, and an O10
handoff inherited from the uniform family. Direct and transitive source
inputs are hash-bound in the replay report.

The complete gate passed in **321.670 seconds**. Both source gates and
the move-order/controller contracts also passed independent checks.

```python
family = endpoint_third_bypass.Family()
state = family.start()              # Actual O3=0.
state = family.advance(state, x4)   # Actual O4=91 or 124.
```

Continue calling `advance` with each legal X move until `OWIN` or `DRAW`.
A `permanent` state has a complete continuing policy; it is a defensive
handoff rather than a claim that the ordinary game has already ended.

This is one complete third-position strategy. It neither closes an
entire first-move class nor solves the empty-board game. Its external
source certificates and actual policy are not yet formalized in Lean.
