# Reuse outer and startup sources after O5=0

This ordinary-game adapter closes **13,094 quiet early interceptions** and
**22 previously pending delayed interceptions** in the main quiet setup.
Every new branch reaches a permanent defensive certificate by **O8**.
It uses the completed [initially-X124 source](../alternate_corner_prefix/README.md)
at exact occupied sets; it does not move that theorem's initial O5 turn.

Write `A={1,120}`, `K={4,33,62,91}`, and suppose actual O5 is `K+{0}`.
The coordinate numbering is `25*x+5*y+z`.

## Quiet early X6=124

The actual six-X position contains `{1,120,124}`, is disjoint from O5,
and has neither an X win nor a current X four. Apply the first applicable row:

| Actual X6 condition | Actual O6 | Complete source |
|---|---:|---|
| X owns 100 and 24 is free | 24 | Outer H7 source through G |
| X owns 20 and 104 is free | 104 | Outer H7 source through J |
| X owns both 24 and 104; 100 is free | 100 | Startup H7 source |
| X owns 24,104,100 | 20 | Startup source with x/y swapped |

Here

```
G(x,y,z) = (x,4-z,4-y)
J(x,y,z) = (y,4-z,4-x).
```

Both maps preserve K and every winning line. In the first two rows, they
send the actual post-O6 board to

```
X6 contains {19,100,120,124},
O6 = {0,4,24,33,62,91}.
```

Every legal X7 is nonwinning because X6 was quiet. The complete outer source
therefore supplies either an immediate O7 certificate or a forced O7 block
with a complete O8 continuation. J is not an involution; the implementation
uses its actual inverse for both replies and every support cell.

Each outer region has 6,555 raw six-X sets. Removing its nine current-four
sets leaves 6,546. Their overlap has 113 sets, so the union contains
**12,979** quiet roots. The startup rows add **115** disjoint roots containing
`{1,24,104,120,124}`. These are the exact post-O5 boards of the published
startup controller, with the X move order exchanged. They yield 12,995 actual
X7 histories onto its 6,441 source entries.

The combined 13,094 roots are disjoint from the nine earlier
[literal-cover roots](opening_transversal_roots.md). Every one also has a
quiet predecessor X5=X6−{124} in the stated main setup.

## Delayed X7=124 after a forced O6 block

Suppose X6 has a unique four with hole h, actual O6=h has blocked it, and
X7=124. If the X7 set lies in either outer region above, choose that region's
corner q and consult its source with virtual O6=q.

When q=h, the source already has the actual O6 board. Otherwise the source's
O7 is forced to h. Actual O7=q then reaches exactly the same final occupied
sets:

```
actual:  O6=h, O7=q
virtual: O6=q, O7=h.
```

An O8 continuation is adopted at those actual post-O7 sets and adds no turn.
The exact source-domain census contains 713 delayed roots. Of these, 694 were
already covered by the complete forced-star controllers; the new contribution
is six corner-star and thirteen nonstar positions.

Twelve small literal O7 certificates additionally cover these four-line
patterns, with three choices of the blocked interior hole in each row:

| Four-line | Hole h | Actual O7 after X7=124 |
|---|---|---:|
| `{20,21,22,23,24}` | 21,22,23 | 104 |
| `{20,40,60,80,100}` | 40,60,80 | 24 |
| `{24,44,64,84,104}` | 44,64,84 | 100 |
| `{100,101,102,103,104}` | 101,102,103 | 24 |

Actual X6 is A together with the four owned points of the displayed line.
The exact X7/O6 sets and certificates are checked afresh. Nine of these
states overlap the outer reduction; the middle startup-only carrier
`{24,44,64,84,104}` contributes three more. Thus the complete delayed API
has 716 roots, of which exactly **22** close prior open obligations.

## Exact remaining quiet-setup obligations

The integration preserves the earlier nine quiet roots, all sixteen early
nonstar fours, and every forced-fifth source route. The remaining domains are:

| Actual pending turn | Remaining positions |
|---|---:|
| O6 after a quiet early X6=124 | 246,643 |
| O7 after a corner-star block and X7=124 | 446 |
| O7 after a nonstar block and X7=124 | 294 |

The delayed total is **740**. These are open obligations of the controller;
no losing-position claim is made. The new branch counts do not by themselves
prove every continuation of all their earlier X5 predecessors.

## Reproducible logical gate

Run from the repository root:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/opening_outer_reuse_verify.py
python3 -B ordinary-5x5x5/strategy_extensions/threat_closure_quiet_setup.py
```

The first gate regenerates all 109 lines and all domains, checks 1,500 support
cell transports, binds every one of the **1,479,622** actual early X7 queries
to a nonwinning source entry, replays every used allocation in each actual
orientation, and checks all 716 delayed replies and every resulting H8 child.
All twelve literal certificates are also checked at their actual boards.

The completed full public source replay is retained verbatim in
`opening_outer_reuse_source.json`. Its exact SHA256 and all 50 source/code
hashes are checked before use. That prior gate freshly checked the published
dependencies and every source allocation and matching; the default logical
gate reports this theorem as a premise, without claiming another full replay.
To repeat the entire source gate too, add `--replay-source`.

The second command exercises the integrated actual controller, including
every new early entry, all 22 newly closed delayed entries, the old nine/16
routes, and explicit rejection of representative remaining obligations.

## Actual interface

With `strategy_extensions` and `ordinary-5x5x5` on the import path:

```python
from opening_outer_reuse import Family, start, advance, delayed_start

family = Family()
o6, node = start(x6)
reply, node = advance(node, next_x_move, family)
```

For a delayed branch, call `delayed_start(x6_before124, h, family)` after
actual O6=h and actual X7=124. It returns the actual O7 and continuation.
All occupied sets and replies use physical coordinates. A `handoff` carries
the permanent certificate. The general `threat_closure_quiet_setup` interface
delegates these same replies and retains `OpenBranch` for every unproved turn.
