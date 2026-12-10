# A complete inner-body source from the screened companion family

The inner completion of a body-diagonal counter has a complete
Maker–Breaker continuation, using the already proved
[normal companion theorem](../normal_companion/README.md).

The direct source is the following position after seven marks per player:

```
fixed X: {1,31,120}
O7:      {0,4,33,62,91,93,124}
X7:      the fixed X marks and any four other legal marks.
```

Require the same tactical screen used by the
[screened counter selector](opening_transversal_screened.md): X7 has no
current four, and no two live X triples meet at an empty cell. **Every
such source has a permanent defense at its next O move.** This is a full
Maker–Breaker source, so virtual O wins are ignored when its policy is
used inside an ordinary-game counter composition.

There is also an immediate adoption theorem for the delayed source:
when an exterior forced block h is already present, the corresponding
companion response can be adopted without playing h again.

These statements settle the inner ghost31 source. The outer ghost0 and
ghost124 source families still require their own complete continuations.
No entire opening or empty-board outcome is claimed here.

## The rank symmetry gives the exact source frame

Apply the same rank permutation to all three coordinates:

```
0 -> 0, 1 -> 3, 2 -> 2, 3 -> 1, 4 -> 4.
```

It preserves all109 winning lines and is its own inverse. It sends

```
{1,31,120}                 to {3,93,120}
{0,4,33,62,91,93,124}       to {0,4,31,33,62,91,124}.
```

The right-hand side is exactly the complete companion frame. That source
covers every nonwinning X8 containing its fixed base with at most one
finishing hole:153,474,966 positions. Its only exclusions are1,164
already-winning X sets and18 double-four positions.

The adapter transports both the chosen reply and every support cell back
through the same permutation. It checks the resulting actual certificate
again, then constructs fresh crossing pairs for the permanent policy.

## Why every next X move is in the companion domain

This is a general one-move argument, independent of the stored support
catalogue.

If the next X move completed a five, X7 already contained its other four
marks, contrary to the screen. If it created two distinct current fours,
both new fours would contain the just-played cell: an older four is also
excluded by the screen. Before the move, their two carriers therefore
contained live X triples meeting at that empty cell. The screen excludes
this as well.

Thus every legal next X move is nonwinning and has at most one finishing
hole. The complete companion theorem applies, including when that move
creates a unique four or a new quiet fork. The adapter does not require
the eight-mark position to pass the seven-mark tactical screen again.

The gate checks this domain reduction against the exact small complement
of the source theorem. Each of its1,182 excluded X8 sets has five possible
last moves outside the fixed base. All5,910 predecessor bindings fail the
screen. They represent4,738 distinct seven-mark predecessors, including
the18 quiet-fork predecessors. This replaces an enumeration of all
6,913,340 possible seven-mark roots and their next moves. The general
argument explains why the complement check succeeds.

## Delayed sources adopt the already-played block

Let B={1,120}, and suppose an earlier four on L forced O to play h. The
delayed virtual source has eight X marks and

```
actual O8 = {0,4,33,62,91,93,124,h}.
```

Assume it contains the original four and has no current four after h is
blocked. Delete h from O temporarily. Only lines through h become live.
The original L still has its four X marks and hole h. No other newly
unblocked line can have four:

- If L contains a B mark, `F = B union (L minus h)` has five marks.
  Another O4-live line through h contains none of F. It cannot contain
  the B mark on L by uniqueness of the carrier through two points, or
  the other B mark because the live B-stars are disjoint outside B.
  Only the three marks outside F can lie on that line.
- If L contains no B mark, F has six marks. Another line through h
  meets the occupied part of L nowhere and contains at most one B mark.
  The two remaining X marks can raise its total only to three.

All lines not through h remain four-free by the actual source premise.
Consequently the temporary seven-O position has exactly one finishing
hole, h. It lies in the companion domain. Every permanent response must
be h, and `find(required=R(h))` returns that response and its certificate.

After transport, this certificate has exactly the already-present X8/O8
sets. The adapter adopts it without an additional O move. The gate checks
the incidence inequality for all382 symbolic original-four frames:
32 star frames and350 nonstar frames. This delayed adoption needs only
the current-four part of the screen; it does not require another
next-move-fork test.

## Interfaces and composition boundary

The [implementation](threat_closure_inner_body.py) provides:

| API | Meaning |
|---|---|
|`start(x7)`|Adopt a screened direct source without playing a move.|
|`mb_reply(node,xp,family)`|Consume one X move and return the MB response; ignore virtual O wins.|
|`advance(node,xp,family)`|The same continuation in actual ordinary play, reporting actual O wins.|
|`adopt_delayed(x8,h,family)`|Return a permanent policy at the already-present delayed O8 state.|
|`bind_body_endpoint(actual_x,actual_o,pair,h=None,family=None)`|Bind the inner ghost31 completion of a real pair `{0,31}` or `{31,124}`; include h for a delayed counter.|

The direct `inner_body_pending` state is a complete one-round policy. It
is not an immediate disjoint-component certificate and must be advanced
through its policy interface. The delayed adapter already returns a
permanent component policy. A counter composition still needs a complete
source for its opposite, outer endpoint.

## Reproduction and explicit dependency

Run from the repository root:

```bash
python3 -B ordinary-5x5x5/strategy_extensions/threat_closure_inner_body.py
```

The gate verifies the symmetry, all5,910 excluded-source predecessor
bindings, all18 quiet-fork API rejections,382 delayed incidence frames,
16 direct counter-endpoint bindings, eight real `CompanionFamily.find`
calls, eight later MB replies, and two delayed endpoint adoptions.
Three of the actual source calls have a forced reply.

For its interface checks it builds a temporary two-row fixture pool from
literal masks and uses the real source lookup, exact local-game checker,
and fresh crossing matching. The fixture pool is not offered as the proof
of the entire source theorem. **The complete normal companion replay is
a separately proved dependency**, and this small adapter gate reports
that it has not repeated that large replay. Runtime default lookup uses
the original published companion shards. No new response book or search
solver is needed.
