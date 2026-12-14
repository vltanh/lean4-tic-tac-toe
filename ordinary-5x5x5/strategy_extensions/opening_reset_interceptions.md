# Reuse fixed prefixes when X takes 31

This package extends the conditional controller in
[threat_closure_replay.md](threat_closure_replay.md). It covers **6,600 stated
X8 positions** across its 20 compatible early-reset roots, including every
position in which X owns both 31 and 93. The result is conditional on those
reset positions. Other X31 interceptions and X9=31 after a second block
remain open in this controller.

Let

\[
 B=\{1,120\},\quad O_4=\{4,33,62,91\},\quad
 C=O_4\cup\{0,124\},\quad
 Q=\{0,4,31,33,62,91,124\}.
\]

For a compatible early four on L with hole h, the initial reset is

\[
 X_5=B\cup(L\setminus\{h\}),\qquad O_5=O_4\cup\{h\}.
\]

The controller plays O6=0 and O7=124 when those cells remain available.
Suppose X has taken 31 by its eighth move. Every resulting position has

\[
 X_8=X_5\cup\{31,a,b\},\qquad O_7=C\cup\{h\}.
\]

There are 112 available choices before selecting the unordered pair
\(\{a,b\}\). This description merges all three timings X6=31, X7=31 and
X8=31. The disjoint-star reset makes the two setup replies safe: every live
line has at most one X mark after O5, so neither X6 nor X7 can win.

## All collisions with X93

If one of a,b is 93, use the fixed virtual position

\[
 S_h=X_5\cup\{31,93\},\qquad O_7=C\cup\{h\}.
\]

It has seven X marks. It is also the forced-four specialization of the
[both-inner theorem](../both_inner/README.md): before its O7 reply, the
source has O6=C and the four fixed X marks `{1,31,93,120}`. The old four on
L forces that reply to be h.

Only these **20 fixed source positions** are needed here. The accompanying
JSON stores ten original slicing-axis/five-mask certificates, one for each
pair under exchange of the first two coordinates. The verifier checks them
at their actual positions, solves their local games, constructs fresh
crossing matchings, and checks the transformed policies. This establishes
the 20 permanent defenses independently; the large both-inner coverage
table is not a proof dependency of this replay.

Now write the actual X8 set as \(S_h\cup\{a\}\). Feed a to the permanent
policy for \(S_h,O_7\), and make its returned reply as actual O8. Its occupied
sets now agree with the actual game. The source policy ignores O's own
possible wins, so this is a permanent Maker–Breaker defense and consequently
an ordinary-game nonloss.

There are 111 choices of a for each h, giving **20×111=2,220 collision
positions**. The argument also applies when the real history acquired 31
or 93 only at X8: the virtual fixed position is chosen after observing X8,
and only its legal pending reply is played in reality.

## The two marker transports when 93 is free

Suppose 93 is unoccupied and at least one of a,b is 3 or 94. Apply the
following line-preserving coordinate map for the selected marker:

| Marker | Coordinate map |
|---|---|
| 3 | Apply `(0,3,2,1,4)` to each coordinate. |
| 94 | Apply `(1,4,2,0,3)` to each coordinate, then replace the third coordinate z by 4−z. |

Both maps send \(C\cup\{93\}\) to Q and send `{31,120,marker}` to
`{1,93,120}`. The second map is not an involution; the implementation uses
its actual inverse.

In the transformed source, the old four still has the unique hole given
by the image of h. The [universal normal theorem](../normal_universal/README.md)
therefore returns that forced block and a permanent defense. Playing actual
O8=93 makes the actual O set equal to the source O set after its forced
block. The X sets already agree, so the transformed permanent policy can
be adopted immediately.

The source hypotheses require only **40 fixed-seven-mark incidence checks**:
one per reset root and marker. The fixed seven marks have the original four,
and every other source-live line contains at most two of them. Any one
additional legal X mark therefore preserves the unique four and cannot win.
This proves the entire family without enumerating move histories.

Among the 111 cells other than 93, an unordered pair meets the two markers
in \(2\cdot110-1=219\) ways. The 20 roots therefore contribute **4,380 marker
positions**. These exclude X93 and are disjoint from the 2,220 collision
positions above.

## Executable controller and independent gate

Run from the repository root, with assertions enabled:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/opening_reset_interceptions.py
```

The gate checks the geometric reductions, all 20 fixed collision sources,
and all 2,220 actual collision replies. Two additional original source
certificates exercise the marker transports, their actual inverse maps,
six X31 timing variants, and 218 genuine subsequent responses. The full
normal-universal coverage theorem remains the dependency for the complete
4,380-position marker family; these two fixtures only exercise its adapter.

Use `advance(state, xp)` with the states returned by `start(h)`. It extends
the existing conditional controller, permits X31 through the two safe setup
moves, and invokes the appropriate proved handoff at X8. A permanent policy
continues through the existing actual-move interface.

All other branches retain an explicit `SetupInterception`. In particular,
the new module does not claim all \(20\binom{112}{2}=124,320\) X31 positions,
the X9=31 side branch after a second block, complete early-root closure,
or the empty-board game. No new Lean formalization is claimed.
