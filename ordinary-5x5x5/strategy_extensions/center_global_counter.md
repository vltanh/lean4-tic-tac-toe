# A conditional ordinary defense inside the two cores

This calculation identifies a useful distinction between the ordinary
game and its one-sided relaxation. A 24-cell core game that is winning
for X when O's own lines are ignored becomes **O-nonlosing when the actual
O counterthreats are retained**. Two central body-ray pairs can also be
protected inside the same component.

These are conditional local results. They do not establish a strategy
from the center opening, a way to force the required tail colors, or a
defense of all remaining full-board lines.

## A four-move attack with one preclaim tolerated

Take six hubs divided into three pairs. Join hubs from different pairs,
forming the graph `K_{2,2,2}`. Each of its twelve edges `uv` has a distinct
private gate `g_uv`; the game targets are the twelve triples
`{u,v,g_uv}`.

**Maker wins within four moves, even after one opponent preclaim.**
Here is a direct strategy.

If the preclaim is a hub, Maker starts at its partmate. If it is the gate
of edge `ab`, Maker starts at a hub in the third part. With no relevant
preclaim, any hub works. Call the chosen hub `u`.

After the opponent's next move, an entirely available triangle through
`u` still exists. To see this, when the preclaim was a hub, the possible
triangles through `u` correspond to all four edges of a `K_{2,2}` between
the other two parts. When the preclaim was a gate, three of those four
triangles remain. One further hub or gate claim cannot destroy all of
them: removing a hub or a spoke at `u` deletes at most two, and removing
one gate between the other two parts deletes at most one.

Choose a surviving triangle `u,v,w`. Maker takes `v`, forcing the opponent
to occupy `g_uv`. Maker then takes `w`, creating the two distinct threats
`g_uw` and `g_vw`. One survives for Maker's fourth move.

The default checker constructs the triangle and verifies the forced gate
and two final threats in all 324 preclaim/response cases, including an
irrelevant move outside the component. This lemma is one-sided: in an
ordinary game an opponent might instead win first. The next calculation
retains that possibility explicitly.

## The 24-cell ordinary component

Use centered coordinates in `{-1,0,1}³`, omitting the origin and the two
opposite corners `(-1,-1,-1)` and `(1,1,1)`. This leaves 24 cells.

X has twelve triple targets: the axis-parallel three-cell lines with one
fixed coordinate zero and the other fixed coordinate either `-1` or `1`.
Their support consists of the six axis points and twelve face points.

O has the twelve gated-octahedron targets. Its six hubs are the remaining
six corners. Each pair of nonopposite hubs has a unique midpoint, which
serves as that edge's private gate. These twelve midpoints are distinct.

With X to move and all 24 local cells free, exact ordinary play is
O-nonlosing. This conclusion comes from a full nonloss recursion, not from
a bounded search for an early O win. At every position before X's turn,
the checker quantifies every nondominated X move and finds a legal O
reply. It checks an immediate X win before considering an O win, retains
both target families, and stops successfully when O has an independently
verified one-sided defense against the remaining X targets.

The search uses the proved two-color incidence-domination reduction in
`opening_reduction/residual.py`; the sufficient one-sided terminals use
`opening_reduction/local_defender.py`. Both are evaluated from source.
No previously stored outcome or strategy book is loaded. A state cap
raises an explicit inconclusive error rather than returning a game value.

## Embedding in the five-cube

Map a local point `p` to `2+p` for the inner core or `2+2p` for the outer
core, coordinate by coordinate. Each displayed triple lies on a unique
full five-cell winning line. Its two other cells are its tail.

For both embeddings, the twelve X carriers have exactly the same union
of 24 tail cells; the twelve O carriers likewise share a second union of
24 tail cells. The two unions are disjoint. Consequently, if the first
union belongs to X and the second belongs to O, these 24 X carrier lines
and 24 O carrier lines have the local targets just described. Every local
O win then completes an actual full-board O line.

The checker also audits **all 109 full winning lines**. A balanced witness
position is obtained by adding X marks `31,62` to the first tail union and
O marks `0,124` to the second. Both players then have 26 marks; their sets
are disjoint and neither has completed a line. All earlier subsets are
nonwinning too, so the sets describe a legal prefix, including a center
opening if desired. This is an existence statement, not a forced opening
continuation.

Exactly 48 lines remain open to X:

| Remaining family | Lines | Defensive support |
|---|---:|---|
| Shell axis lines | 24 | The two 24-cell ordinary components |
| Central rays | 12 | Three body rays and nine axis/face rays |
| Other inner-core lines | 12 | Twelve disjoint free tail pairs |

The last family's 24 pair cells are disjoint from both ordinary components.
The excluded inner points `31,93` occur only in these separately paired
lines and the central body ray already blocked by O's outer corners. Thus
the balancing X mark at `31` does not change either local game, any of the
twelve free pairs, or any surviving central target. The nine central
axis/face rays are explicitly left unresolved below; no X-live family is
silently discarded.

This explains why the earlier one-sided core obstruction does not itself
refute an ordinary-game defense. It also explains the remaining condition:
the coloring and the freedom of the local support have to be justified
by a global controller. The checker does not assume they arise from
unrestricted opening play.

## Exactly which central pairs can be added

The 24 cells form twelve antipodal pairs. Adding an X target consisting
of one such pair would protect the corresponding full central ray through
this shell. Coordinate permutations and global sign reversal give four
pair types, with three pairs of each type.

| Additional X targets | Ordinary component outcome |
|---|---|
| Any one axis pair | X wins |
| Any one same-sign face pair | X wins |
| Any one opposite-sign face pair | X wins |
| Any two of the three body pairs | O is nonlosing |
| All three body pairs | X wins |

These representative checks completely classify the 4,096 subsets of
antipodal pairs. Adding X targets can only make O's task harder. Therefore
the admissible sets are **exactly the subsets of at most two body pairs**.
The maximal admissible sets are the three choices of two body pairs.
No enumeration of all subsets is needed.

In the fixed-tail setting, assigning two of the three remaining body rays
to one shell and the third to the other therefore protects those rays by
disjoint ordinary components. If O already occupies the opposite outer
corners, the fourth body diagonal is blocked. The nine central axis/face
rays require an additional mechanism: assigning their antipodal pair to
either unchanged local component fails.

## A transferable-reply test

Failure after adding a pair target does not itself rule out spending a
local reply elsewhere when X completes that pair. The latter promise is
weaker: the pair is not a winning X target, and O may continue defending
after the transferred turn.

`center_global_pass.py` separately checks that promise for one fixed axis
pair. On its first completion by X, O must either win immediately or omit
its local response, leaving X to move again locally. O may instead prevent
the trigger by claiming one endpoint earlier. Even with these choices,
the unchanged 24-cell game becomes X-winning. Coordinate symmetry gives
the same conclusion for all three axis pairs.

This check enumerates every active pre-trigger move and retains the pair's
endpoints even if they become irrelevant to both ordinary target families.
It uses the ordinary reduction only after the special event is consumed
or prevented. The result excludes this particular transferable-reply
promise, not all coordination between the two cores.

## Replay

From `ordinary-5x5x5`:

```sh
# Constructive attack lemma and both geometric embeddings.
python3 strategy_extensions/center_global_counter.py

# Recompute the two positive ordinary component results.
python3 strategy_extensions/center_global_counter.py --ordinary-core

# Also recompute the symmetry representatives for the pair classification.
python3 strategy_extensions/center_global_counter.py --central-pairs

# Optional, separate fixed-axis completion-pass test.
python3 strategy_extensions/center_global_pass.py
```

The optional ordinary computations are local, on 24 cells. Their output
reports completed state counts and successful one-sided defensive
terminals. They are separate from the production full-board replay and
do not alter its claims.
