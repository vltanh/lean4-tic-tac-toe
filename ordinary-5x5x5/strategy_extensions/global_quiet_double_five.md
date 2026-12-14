# A complete 460-position five-round continuation

O can avoid losing from every five-round occupied set satisfying

```
O5 = D = {0,33,62,91,124}
{4,120} ⊆ X5
X5 meets {1,121}
X5 meets {3,123}.
```

As usual, X5 has five distinct cells disjoint from O5. There are exactly
**460 such positions**. Every continuation either gives O an actual win
on O7 or reaches a permanent defense by O7. The four positions where both
counter cells become occupied by X already receive permanent defenses
on O6.

This is a conditional ordinary-game theorem. It uses the separately
verified [complete double-interception family](global_quiet_double_complete.md)
as a source. It does not establish an earlier opening, determine the
empty-board game, or constitute a Lean proof.

## The geometric reason O has time

Use cell index `25*x + 5*y + z`, and let P be the 25-cell plane `x=y`.
Every cell of D, `{4,120}`, `{1,121}`, `{3,123}`, and `{31,93}` lies in P.
The five D marks occupy one cell in each row and column of this plane,
and 62 lies on both of its diagonals. They therefore block every winning
line contained in P.

Every other winning line intersects P in at most one cell. Thus every
D-live line contains at most one point of P. At least four X5 marks lie
in P, so after any X6 there are at most two X marks outside P. Consequently
every D-live line contains at most three X marks after X6. In particular,
X6 creates neither a four nor a win, and X7 cannot complete a winning line
before O gets its promised response.

The checker verifies the plane incidence statements against all 109
winning lines. Exactly 72 lines survive D.

## Four transports of one complete source

The source theorem gives a permanent O7 defense for every position

```
{1,4,93,120} ⊆ X7
O6 = D ∪ {31}.
```

Its three additional X marks are arbitrary. Write I for the identity,
A for the antipodal map `p ↦ 124-p`, and R for applying the rank permutation
`(0,3,2,1,4)` to all three coordinates. Let H be their composition `R ∘ A`.
All four maps are involutions, preserve D, and permute the 109 winning
lines. Their source images are:

| Map | Image of source O6 | Required X marker | Required counter cell |
|---|---|---:|---:|
| I | D plus 31 | 1 | 93 |
| H | D plus 31 | 121 | 93 |
| R | D plus 93 | 3 | 31 |
| A | D plus 93 | 123 | 31 |

All images also require X at 4 and 120. The checker verifies these maps
on the full board and line set; it does not assume coordinate-rank
permutations generally preserve this game.

## The ordinary controller

After the actual X6 move:

1. If 31 is free, play O6=31. Use I when X owns 1, otherwise H.
2. Otherwise, if 93 is free, play O6=93. Use R when X owns 3, otherwise A.
3. If X owns both 31 and 93, use the small direct defense below.

In either of the first two cases, call the other cell of `{31,93}` the
counter endpoint. If X already owns it, every legal X7 enters the chosen
source image and receives a permanent O7 defense.

If that endpoint is free, O has four marks on `{0,31,62,93,124}`. X7 at the
endpoint enters the chosen source image. Any other X7 cannot win first,
by the plane bound above, and O7 takes the endpoint for an actual win.
Only the actual O marks are used to claim that win.

### Occupation of both counter cells

Both counter cells can be X-owned after X6 only when

```
X6 = {4,31,93,120,s,t}
s ∈ {1,121}, t ∈ {3,123}.
```

The four possibilities reduce to two representatives. Both representatives
have permanent defenses after O6=20:

| Representative X6 | O6 |
|---|---:|
| `{1,3,4,31,93,120}` | 20 |
| `{1,4,31,93,120,123}` | 20 |

The first representative's antipodal image uses O6=104. The second
representative's R-image uses O6=20.

The two new slicing allocations occupy just **270 bytes** in
`global_quiet_double_five.json`. Each reconstructs five local plane games
and 26 disjoint transverse pairs. The largest local game uses **13 cells**.
The local supports and pairs together occupy all 113 currently free cells.
Exact local minimax and a fresh crossing matching establish each defense;
the discovery-time optimization is not trusted by the verifier.

## Coverage counts

For each of the four choices of `s,t`, the core `{4,120,s,t}` admits 116
choices for the fifth X mark. Four occupied sets occur twice, giving
`4*116-4 = 460` distinct roots. Of these, 452 leave both counter cells free;
the other eight own exactly one.

Every root has 115 legal X6 moves. The geometric case split gives:

| Route after X6 | Histories |
|---|---:|
| Counter endpoint remains free | 51,076 |
| Counter endpoint is already X-owned | 1,816 |
| Both counter cells are X-owned | 8 |
| Total | 52,900 |

The eight collision histories yield four distinct X6 sets. Each actual
X6/O6 state has 113 legal X7 choices. The controller therefore covers
5,977,700 two-move histories: 256,284 source handoffs, 5,720,512 immediate
O7 wins, and 904 collision continuations. These counts describe the
coverage; the proof does not enumerate future full-board game trees.

## Verification and actual moves

From the repository root:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/global_quiet_double_five.py
```

The gate checks all 460 roots and all 52,900 X6 branches against the
geometric and source hypotheses. It freshly verifies both new allocations,
replays all 113 next-X moves from each of the four distinct collision
positions, and exercises all four source transports, later permanent
replies, and actual counter wins. Assertions must be enabled; the
standalone gate uses a 512 MiB address-space limit.

The gate explicitly reports `complete_source_coverage_replayed: false`.
The full 246,905-position source proof remains a separate dependency, whose
independent verifier is `global_quiet_double_complete.py`. This composition
adds no new source-coverage assumption and does not rerun that proof.

Add `ordinary-5x5x5/strategy_extensions` to the Python import path:

```python
from global_quiet_double_five import initial, advance

state = initial({1,2,3,4,120})
state = advance(state, 5)       # Actual X6; returns O6=31.
state = advance(state, 93)      # X blocks; returns a permanent O7 defense.
state = advance(state, 6)       # Continue with an actual later X move.
```

The returned state records the actual reply and occupied sets. Permanent
states carry literal disjoint defensive components and use the same
continuation interface as the complete source. Actual wins are reported
as `OWIN` and full draws as `DRAW`.
