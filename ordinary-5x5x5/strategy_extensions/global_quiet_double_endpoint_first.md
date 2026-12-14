# The first endpoint interception is complete

From

```
X5 = {1,3,4,120,124}
O4 = {0,33,62,91},
```

O5=20 gives an ordinary nonlosing continuation against every later X move.
O either wins or establishes permanent defense by **O9**.

This closes the complete earlier four-round position

```
X4 = {1,3,4,120}
O4 = {0,33,62,91}.
```

Every X5 other than 124 permits O5=124 and enters the proved
[460-root family](global_quiet_double_five.md). The new argument handles
the previously excluded X5=124 interception.

The sibling interception `X5={1,4,120,123,124}` is outside this theorem.
No earlier unrestricted opening or empty-board result is claimed. The
proof is not yet formalized in Lean.

## One counter pair replaces later move enumeration

Write

```
B = {1,3,4,120,124}
E = {0,20,33,62,91}.
```

After the actual O5=20, normally play **O6=104**. O then owns 20,62,104
on the body diagonal `{20,41,62,83,104}`. Its remaining cells 41 and 83 form
a counter pair.

For each actual X6=a outside `{41,83,104}`, there are two virtual
completions:

| Ghost X mark | Ghost O mark | Completed occupied sets |
|---|---|---|
| 41 | 83 | X=B plus a,41; O=E plus 104,83 |
| 83 | 41 | X=B plus a,83; O=E plus 104,41 |

Both completions have permanent Maker–Breaker defenses with X to move.
The common rank swap `(0,3,2,1,4)` fixes B and E and exchanges 41 with 83.
Therefore **one 112-position family** supplies both completions. Its
certificate contains 33 slicing allocations.

The [counter-pair composition theorem](opening_transport.md) turns these
two complete virtual defenses into an ordinary defense from the real
post-O6 position. It applies to full defensive policies, including their
later moves; a virtual O win is never treated as an actual win.

### Actual replies and the pending turn

If X takes a pair endpoint, O takes its mate and adopts the corresponding
permanent policy. Otherwise, both virtual policies receive the actual
outside X move.

An actual four must have its hole outside the pair: assigning a pair hole
to virtual X would otherwise create a forbidden virtual X win. The hole
survives in both virtual positions, so their defensive replies agree on
that forced block. O makes it and retains both policies.

At an outside X move with no four, O may instead take 83. X must take 41
next or O wins there. The selected virtual defense is still waiting for
its response to the earlier outside X move. After actual X41, its ghost
marks have become real, and O makes that pending defensive response.
The real occupied sets now agree exactly with the selected permanent
policy. No virtual move is silently skipped or counted as a real reply.

The reusable implementation is `global_quiet_double_counter_pair.py`.
It also handles the full-board boundary where the pending policy has no
remaining O reply.

## Early interceptions have small complete defenses

Three cases precede the counter-pair controller:

* **X6=104:** Play O6=112, the center of the exposed `x=4` face. All 113
  legal X7 moves have permanent O7 replies, supplied by 26 allocations.
* **X6 is 41 or 83:** Play O6=104. Unless X7 takes the other endpoint, the
  corresponding one-variable completion supplies the actual O7 defense.
* **X6 and X7 take 41 and 83:** One additional allocation supplies a
  permanent defense at O7=64, in either arrival order.

These cases include every interception. The two finite families and the
one fixed row occupy **3,738 bytes**. Their largest local game has
**15 cells**. Each allocation is rechecked by exact local minimax and a
fresh crossing matching; the discovery-time optimizer is not trusted.

## At most one outside forced block

Use cell index `25*x+5*y+z` and let P be the plane `x=y`. All five B marks
lie in P. After O6=104, only two live lines contain two fixed X marks:

```
{120,121,122,123,124}     {4,34,64,94,124}.
```

Every other live line contains at most one B mark. Thus an outside X7
four is possible only when X6 and X7 take two of the three remaining cells
of one displayed line. There are exactly **12 ordered histories**.

O blocks that line. All seven actual X marks then lie in P. The other
displayed line still has only its two original X marks; every line
outside P meets the seven X marks at most once. Consequently X8 cannot
create another four. The pending pair either resolves voluntarily on O8
or is forced on O8 and completed by O9. In all other main-branch histories,
the pair resolves by O8. This proves the O9 bound without searching later
full-board histories.

## Fresh verification and scope

Run from the repository root:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/global_quiet_double_endpoint_first.py
```

The gate replays the 460-root composition, then freshly verifies all
**226 canonical certificates**:112 virtual completions,113 early corner
interceptions, and the fixed double interception. The opposite virtual
completion is checked through the full line-preserving rank map.

It classifies all **12,995 X6/X7 histories** by the proved incidence rule:

| Route after X7 | Histories |
|---|---:|
| Voluntary resolution of the pending pair |224|
| Completion after X6 already took an endpoint |224|
| Double endpoint interception |2|
| Early X6=104 interception |113|
| Quiet initiation of the pair threat |12,420|
| Outside forced block |12|

The actual controller is exercised at every immediate O7 handoff and
at a quiet pending-turn route for each of the 112 main X6 choices. For the
12 outside blocks, it replays every legal X8:24 produce permanent O8
handoffs, and 1,308 reach a checked permanent O9 handoff after the forced
endpoint. The no-four bound proves that refusing that endpoint instead
gives an actual O win. Later permanent replies are exercised as well.

The standalone gate requires assertions and uses a 512 MiB address-space
limit. The complete 246,905-position universal source remains an explicit
dependency of the 460-root theorem; this gate does not repeat that full
source proof.

## Actual moves and reuse

Add `ordinary-5x5x5/strategy_extensions` to the Python import path:

```python
from global_quiet_double_endpoint_first import initial, advance

state = initial()
state = advance(state, 124)  # The exceptional X5; O5=20.
state = advance(state, 2)    # X6 outside the pair; O6=104.
state = advance(state, 41)   # X7 resolves it; O7=83 and permanent defense.
```

The same `advance` call continues actual play. States report actual O
replies and occupied sets. Only real wins return `OWIN`; a full nonwinning
board returns `DRAW`.

Other proofs may use the counter-pair adapter directly:

```python
from global_quiet_double_counter_pair import start_pair, advance

state = start_pair(real_x, real_o, (u,v),
                   {u: policy_with_Xu_Ov, v: policy_with_Xv_Ou},
                   reply=last_real_O_move)
state = advance(state, next_real_X_move)
```

The two supplied policies must include exact virtual occupied sets and
literal permanent defensive components. The constructor checks both
ghost assignments and the real counter line. It accepts arbitrary counter
endpoints; antipodal geometry is not required.
