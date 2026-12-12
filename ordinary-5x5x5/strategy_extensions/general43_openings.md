# Two further third positions from the generalized 43 guard

O has an ordinary nonlosing continuation from either

- X3=`{0,1,43}`, O2=`{33,62}`; or
- X3=`{0,1,83}`, O2=`{33,62}`.

O plays4. Every legal continuation reaches an actual O win or a permanent
defense by **O10**. The new guard branch closes by **O8**; the inherited
initially-owned-zero and both-corner branches retain their proved O10
bound. Permanent handoffs support further legal play. Cells are indexed
by `25*x + 5*y + z`, and exchanging x and y exchanges the two roots.

The two policies increase the exact inventory from 299 to **301 third
positions**. The standard O3=`{33,62,91}` fourth inventory remains
**45,827**, including its 289 fixed-O3=91 third continuations. All prior
policies are preserved. No complete second-move class or empty-board
outcome follows. This composition is an external Python proof and does
not add a Lean theorem.

## Opening strategy

In the first orientation, X3 is `{0,1,43}`.

| X continuation | Actual O response | Complete continuation |
| --- | --- | --- |
| X4 differs from 91, and X does not own 120 after X5 | O4=91, O5=120 | The actual line `{4,33,62,91,120}` wins |
| X4 differs from 91, and X owns 120 after X5 | O4=91, followed by the prior fifth strategy | The published [initially-owned0](../initial0_prefix/README.md) or [both-corner](../corner_prefix/README.md) continuation |
| X4=91 | O4=20, followed by the complete 117-root guard | The [generalized43 guard](../general43_guard/README.md) covers every X5 reply by O8 |

The last branch normally plays O5=104. When X5=104, it instead plays41
and uses a separate complete source. This covers the entire fourth
position against O4=`{4,20,33,62}`. The second orientation transports
every actual move and certificate; in particular, its O4 is100.

## Exhaustive bindings

Each third root has 119 legal X4 replies and 13,923 X4/X5 histories:

- 13,572 histories end at an actual O5 win;
- 232 enter the completed initially-owned0 strategy;
- 2 enter the completed both-corner strategy;
- 117 enter the new guard.

Across both roots, the opening gate binds all 238 X4 replies and 27,846
X5 replies. It follows every one of the 702 nonterminal fifth entries to
a terminal cut and checks further responses after permanent handoffs.
The new guard appears in all 117 canonical fifth positions and both
orientations. Boundary traces also exercise the special X5=104,
X6=31, X7=121 route.

The completed gate executes **30,426 actual wrapper calls** and checks **470 continued permanent responses**.

The gate regenerates the 109 winning lines, verifies that coordinate
exchange preserves them, and checks all 375 single-cell allocation basis
images. The complete new guard has separate fresh source, actual-play,
and routing receipts. The older large initially-owned0 and both-corner
archives remain explicit byte-pinned proved premises; this opening gate
does not repeat their full enumeration. The inventory is reconstructed
as an exact set union, so overlapping previous results are not recounted.

## Replay and interface

```sh
python3 -B ordinary-5x5x5/strategy_extensions/general43_openings.py \
  --report ordinary-5x5x5/strategy_extensions/general43_openings_replay.json
```

The default command freshly runs the complete new guard before checking
the opening composition. If that gate already passed at the current exact
bytes, `--reuse-completed-sources` validates its complete receipt and
replays the opening composition. Optional `--metrics PATH` records timing
and memory separately from the deterministic proof receipt. Assertions
must remain enabled.

`Family.start(x3)` returns the actual O3 response. Continue with
`Family.advance(node, x_move)`. Every node states the actual occupied
sets and reply. `permanent`, `OWIN`, and `DRAW` are terminal cuts;
`permanent` continues to answer legal moves. The executable API covers
exactly the two new third roots. Older policies remain explicit premises
of the aggregate inventory, rather than a newly claimed default player.
