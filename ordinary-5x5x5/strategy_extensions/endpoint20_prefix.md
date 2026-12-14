# Two complete endpoint fourth roots

O has a complete ordinary nonloss continuation from

```
X4 = {1,4,20,120}   or   {1,4,100,120}
O3 = {33,62,91}, with O to move.
```

Play **O4=0**. Every continuation obtains an actual O win or permanent
defense by **O9**. The normal branch closes by O8. The
[updated selector](endpoint20_prefix_reuse.md) uses these defenses to close
the final missing fourth child of the third roots `{1,20,120}` and
`{1,100,120}`, against O2=`{33,62}` followed by O3=91. The completed third
union increases from four to six. No entire first-move class or empty-board
outcome is claimed.

## The normal fifth branch

Put `B={1,4,20,120}`, `D={0,33,62,91,124}`, and `Q={31,93}`.
After O4=0, each live line has at most two B marks, so X5 cannot win or
create a four. Unless X5 takes 124, play **O5=124**. This gives 116 normal
fifth roots. Q completes O's line `{0,31,62,93,124}`.

| After X6 | Actual continuation |
|---|---|
| Both endpoints in Q are X-owned | The unique collision gets a permanent O6=100 defense |
| Exactly one endpoint u is X-owned | Take its mate v; after X7 enter the corresponding complete source |
| Neither endpoint is X-owned, and X has a four | Both virtual policies must block its same exterior hole; make that block and keep the counter pair |
| Neither endpoint is X-owned, and X has no four | Take 93, force X7=31, then play the pending virtual response |

For the last two cases, construct both virtual source inputs:

```
virtual X7 = actual X6 union {u}
virtual O6 = D union {v}, where {u,v}=Q.
```

For u=93 the old GQD literal input supplies the restriction with fixed X
`{1,4,20,93,120}` and O6=`D+{31}`. For u=31 the new
[opposite-source reader](endpoint20_opposite_source.md) covers fixed X
`{1,4,20,31,120}` and O6=`D+{93}`. Each has exactly
`choose(114,2)=6,441` positions and supplies a permanent Maker–Breaker
response. The full prefix gate freshly checks **both restrictions**. It
uses the old coverage tokens only to select literal allocations; it does
not assume the larger 246,905-position source theorem.

A real current four has its hole outside Q. Both virtual defenses must
block it, so their post-reply positions are exactly the two opposite ghost
assignments above the actual post-O6 position. The existing permanent
counter-pair composition applies.

If there is no four, O6=93 creates an actual counterthreat. A different X7
cannot win first and allows O7=31 to win. If X7 takes 31, the selected
virtual X marks are entirely real and its pending response produces exactly
its checked occupied sets. No move is skipped, and a virtual O win is never
accepted as an actual win.

The already-owned-endpoint route reaches the corresponding source's exact
six-X/six-O start. Every next X7 belongs to the same complete restriction.
The only double-endpoint state is `X6=B+Q, O5=D`; its direct certificate
plays O6=100.

## Why one block suffices

Only two live carriers contain two B marks:

```
{4,8,12,16,20}
{20,45,70,95,120}.
```

A four after X6 must use both variable marks on one carrier. There are
three choices per carrier: **six distinct forced states**, reached in
twelve ordered histories. Neither counter endpoint lies on either carrier.

After blocking that carrier, each surviving line has at most two X marks.
A line with at most one fixed mark receives at most one variable mark by
linearity. Another line with two fixed marks meets the old carrier only
in fixed X cells and receives neither variable mark. This is the
[separated-carrier reset lemma](../FiveCube/SeparatedCarriers.md), now proved
and compiled in Lean under explicit geometric hypotheses.

The next X7 is therefore quiet. An endpoint move immediately adopts its
permanent policy; an exterior move permits O7 to force an endpoint and O8
to make the pending reply. There is **at most one exterior forced block**,
so the normal fifth branch closes by O8.

## The exceptional fifth branch

If X5=124, the [complete interception controller](endpoint20_interception.md)
plays **O5=24**, normally O6=100, and uses counter pair `{43,81}`.
Early X6=100 instead receives O6=72 and a complete 113-position response
family. The double endpoint interception has a direct certificate.

All 338 canonical source positions are checked from 87 literal allocations
in 4,694 bytes, with local games of at most fourteen cells. Its five
rich carriers have the same separation property, so one block resets the
position. Every continuation closes by O9. This is a supplied complete
strategy, not an exceptional callback assumption.

Exchanging x and y preserves all winning lines and O3, transporting the
whole first fourth-root controller to the second, including every actual
reply and permanent component.

## Full replay and actual play

```sh
python3 -B ordinary-5x5x5/strategy_extensions/endpoint20_prefix.py
```

The [successful full report](endpoint20_prefix_replay.json) records both
6,441-position source restrictions, all 338 exceptional source positions,
and all 234 actual first fifth replies across the two physical roots.
The normal route additionally checks:

- 6,435 actual quiet pending-source handoffs;
- 25,764 exact next-move bindings after an already-owned endpoint, including
  456 actual source replies;
- all 678 next replies after the six forced states: twelve immediate O7
  handoffs and 666 O8 handoffs;
- all 113 next replies after the collision;
- physical and reflected trajectories through direct sources, delayed
  blocks, ordinary wins, and exceptional interceptions.

Unordered variable sets bind all 13,340 ordered normal X5/X6 histories.
All source and dependency digests are checked again before full success.
The embedded geometry report retains its conditional standalone scope;
the outer full report discharges its source premises explicitly.

With `strategy_extensions` on the Python import path:

```python
from endpoint20_prefix import Family, initial, advance

sources = Family()
state = initial({1,4,20,120})       # Actual O4=0.
state = advance(state, 8, sources)  # X5=8; O5=124.
state = advance(state, 12, sources) # X6=12; forced O6=16.
state = advance(state, 5, sources)  # Quiet X7; O7=93.
state = advance(state, 31, sources) # Forced endpoint; permanent O8 handoff.
```

The same `advance` continues permanent play. `--geometry-only` supplies
no source policies; `--normal-only` covers only the 116 normal fifth
continuations. `--report PATH` writes a fresh, explicitly scoped report.
The generic Lean reset theorem does not yet import these Python sources
or establish the corresponding ordinary `XWins` theorem.
