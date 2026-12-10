# Move a uniform forced-line defense back one round

The six uniform covers in [the double-interception certificate](opening_transport_double.md)
also prove **72 permanent defenses after O6**. They handle every next X
move, including **7,938 distinct quiet X7 positions**, without adding any
support masks or a response archive.

Write

```
B = {1,4,93,120}
C = {0,31,33,62,91,124}.
```

There are 68 winning lines avoiding C. Each contains at most one point of
B. The earlier certificate has six uniform covers, plus their images under
exchange of the first two coordinates. For each of these twelve lines L:

* L contains one point of B and four other cells.
* Its existing components defend all 67 C-live lines other than L.
* Every component uses cells outside the entire set `B union C union L`.

The last two conditions are stronger than a defense for one particular
forced hole. They are checked directly from the literal targets in the
existing certificate.

## The pair-extension argument

Take any two-element subset E of `L minus B`, and consider the equal-turn
position

\[
X_6=B\cup E,\qquad O_6=C.
\]

Exactly two cells of L remain free. Call their pair P. Add P as a new local
defensive component to the existing uniform cover.

The original components still use only free cells. P is disjoint from all
of them because they use no cell of L. Responding to an X move in P with
its mate prevents X from completing L. The original components prevent X
from completing every other live line. All C-blocked lines remain blocked.
Thus this is already a permanent Maker–Breaker defense after O6.

This argument does not require O to claim the later forced hole in
advance. It uses an ordinary disjoint pair while both cells are still free.
The same proof applies to every choice of E: twelve lines times six pairs
give **72 distinct six-round roots**.

## Every third extra X mark is covered

From each six-round root there are 113 legal next X cells. One move affects
at most one of the disjoint components. O uses that component's checked
local reply; if all components remain defensible, an arbitrary additional
O mark is harmless. The resulting components are again disjoint and
defensible, so the policy continues for the rest of the game.

There are **8,136 root/next-move histories**. Some histories reach the same
occupied set. Their union is:

| Seven-X positions | Count |
|---|---:|
| Quiet: no live four | 7,938 |
| A live four, with its block supplied by the pair | 48 |
| Distinct positions in total | 7,986 |

Equivalently, an X7 set is in this theorem whenever it contains B and two
of its three extra marks lie on one of the twelve uniform source lines.
The third extra mark may be any other legal cell. No enumeration of its
future moves is needed for the theorem.

## Independent replay and actual replies

Run from the repository root:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/global_quiet_double.py
```

The gate freshly validates the literal source components, constructs all
72 pair extensions, checks their occupied sets and all 109 line
obligations, and exercises the actual reply for every one of the 8,136
next-move histories. Each returned residual component is checked again by
exact local minimax. The largest local game has 19 cells. The replay adds
no new support archive or saved local outcome.

The executable interface provides:

```python
from global_quiet_double import six_round_handoff, after_next_x, respond

plan = six_round_handoff({1,4,6,11,93,120})
after = after_next_x(plan, 13)
assert set(after['x']) == {1,4,6,11,13,93,120}

# The same actual O7 reply can be requested directly from X7.
after = respond({1,4,6,11,13,93,120})
```

The returned handoff contains the actual occupied sets and literal
remaining component targets. The existing `reply_after_x` adapter in
`opening_transport_double.py` executes their later defensive replies.
Its policy does not rely on a virtual O win; an actual ordinary O win can
simply end the game sooner.

This is a conditional family. It does not cover every quiet
double-interception position, establish the earlier opening, or solve the
empty-board game. The argument and checker are not yet formalized in Lean.
