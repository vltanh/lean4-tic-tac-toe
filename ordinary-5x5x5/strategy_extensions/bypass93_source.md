# The endpoint-93 source for the earlier O3=0 bypass

This adapter gives an actual ordinary defense from every position

\[
X_6\supseteq B=\{1,4,91,93,120\},\qquad
O_5=\{0,31,33,62,124\}.
\]

The 115 choices for the remaining X mark all reach a permanent defense
at O7. This is the endpoint-93 branch of the interception after playing
O3=0 earlier. It does not claim the earlier third root by itself.

## A single carrier explains the preparatory move

All fixed marks lie in \(P:x=y\). Every winning carrier contained in P
already meets O except

\[
R=\{90,91,92,93,94\}.
\]

R has only two fixed X marks. Every other live carrier meets B at most
once, since a straight carrier outside P meets P in at most one cell.
Therefore every initial X6 has at most three marks on a live carrier:
there is no current four and no X win.

O plays **90**, unless X's variable mark is 90, in which case O plays
**94**. Both moves block R. Afterwards every carrier contained in P is
O-blocked, and every surviving carrier meets the fixed X marks at most
once. The next X move can raise the total to at most three on a live
carrier. Thus the O7 book is entered safely, with no forced exchanges or
delayed counter assumptions.

The two exact book domains are:

| Book | Fixed X7 subset | O6 | Positions |
|---|---|---|---:|
| Normal | {1,4,91,93,120} | {0,31,33,62,90,124} | 6,441 |
| X6 already owns 90 | {1,4,90,91,93,120} | {0,31,33,62,94,124} | 113 |

The first count is \(\binom{114}{2}\). The second fixes six X marks and
has one free variable. The normal book covers both orders of its two
variables, so these are exactly
\(2\cdot6{,}441+113=12{,}995=115\cdot113\) actual X6/X7 histories.

## Literal permanent defenses

Each book row is only `[reply, axis, five masks]`. Each mask reserves a
planar support. The reader reconstructs all live targets and checks their
exact Maker-first games. It then reserves two different actual free cells
for every crossing carrier by a fresh matching, disjoint from all planar
supports. These disjoint local defenses and pairs give continuing ordinary
play, including actual O wins and a full-board draw.

The input contains no saved outcome, selected-row map, or success flag.
The Family constructor checks every local game and every position in both
domains before returning. An uncovered position raises an error. The
discovery used existing local supports and a small offdiagonal planar
kernel; the final proof does not import discovery scripts or catalogs.

The complete literal file is 39,804 bytes: 722 normal allocations and
38 exceptional allocations. Its fresh replay checks 403 distinct local
games, each on at most 15 cells. The recorded full gate passed in
21.4 seconds, including all 12,995 actual ordered handoffs.

## Replay and actual policy

```bash
python bypass93_source.py --report bypass93_source_replay.json
```

The full gate checks all 115 initial O6 responses and executes all 12,995
actual O7 handoffs, including both orders of every normal pair. It also
checks later actual replies and isolation of returned target lists. Input,
reader, and generic permanent-policy bytes are hashed before and after
the replay.

```python
from bypass93_source import Family

source = Family()
state = source.respond(x6)          # actual O6=90, or O6=94
state = source.advance(state, x7)   # actual permanent O7 response
state = source.advance(state, x8)   # continuing ordinary defense
```

The preparatory state has `kind='bypass93_wait'` and records its exact
actual `x`, `o`, and `reply`. Permanent states use the standard
`{kind, reply, x, o, components}` representation. Only actual marks can
produce `OWIN`; the last X move on a drawn board produces `DRAW` with
`reply=None`.
