# Complete conditional early-124 continuation through round 8

O can avoid losing from every position

```
X4 = {1, 121, 124, a}
O3 = {0, 31, 62}
```

with O to move and
`a ∉ {0, 1, 31, 62, 120, 121, 124}`. These are exactly **118 roots**.
O first plays 120. Against every subsequent legal X move, the strategy
either wins or reaches a permanent component defense by **O8**.

Equivalently, the package supplies the continuation from every equal-turn
state with the same X4 and `O4={0,31,62,120}`, independently of the order in
which those marks were played. This equivalence lets an earlier controller
reach the same occupied sets in a different move order.

The omitted root with `a=120` and reachability from the empty board are
outside this theorem. No earlier opening controller is assumed here.

## Main route and early interceptions

Cells use the common encoding `25*x+5*y+z`, with coordinates 0 through 4.
Winning sets are the 109 geometric lines of five cells.

After O4=120, the fixed X marks `{1,121,124}` meet every surviving line in
at most one cell. The normal route plays O5=4 and O6=91. These O marks
threaten 33 on `{4,33,62,91,120}`. If X has not already taken 33, X7 must
take it or allow an immediate O win.

The resulting normal family has

```
fixed X = {1, 33, 121, 124}
fixed O7 = {0, 4, 31, 62, 91, 93, 120}.
```

It is an exact symmetry image of the public, complete `pair_1_121` family
in `normal_expansion/`. Let `sigma=(1 3)` on coordinate ranks. The
involution `(x,y,z) -> (sigma(x),sigma(y),4-sigma(z))` maps that family's
fixed marks to the sets above. The default verifier freshly replays the
original support union rather than trusting a saved coverage claim.

Every earlier interception is handled within this package:

- If X takes 4 before O5, O plays 64, or 34 when X already owns 64. This
  blocks the line through fixed X cells 4 and 124. The subsequent 91/93
  interceptions use the early4 tables.
- If X takes 91 before O6, O normally plays 93. If both are already X,
  O first plays 63, or 33 when 63 is occupied. The next move takes the
  first available cell of the carrier line `{90,91,92,93,94}` as specified
  in the constructive adapter. This blocks every possible four on that
  carrier before entering an H8 table.
- If X takes 93 before the normal O7 move, a complete 6,441-position H7
  table supplies the reply.

The two exact early4 collisions use complete H8 tables. One uses a free
corner from `{104,24}`; swapping the first two coordinates normalizes
the second corner to the first. No unproved collision is omitted.

## Forced blocks and move order

There are exactly **32** possible first outside fours at X6. O blocks
their unique hole `h`. A later counter still forces 33. The X7=91
interception uses the completed early91 H7 table with the two O moves
commuted; the verifier binds its virtual reply to `h` and checks equality
of the final occupied sets.

There are exactly **48** normal X7 outside-four roots with 93 still free.
O7 takes `h`. For X8 other than 93, the normal H8 family has the same X
set and must reply at `h`; playing actual O8=93 reaches its exact final O
set. The 48 X8=93 collisions have separate, directly checked certificates.
The package materializes every such component response at the actual
ordinary position. It never treats a win by virtual O marks as an actual
O win.

All immediate-win claims use an actual completed O line. The independent
ordinary census checks that X cannot win before the corresponding O
reply, including every counter and every forced-block commutation.

## Certificate data

The package contains 13 finite tables with **772,466 positions** in total:

| Table family | Number of tables | Positions per table |
|---|---:|---:|
| Early91 and early4 main H7 | 2 | 246,905 |
| Reordered early91 main H8 | 1 | 234,136 |
| Late93 and small early4 H7 | 3 | 6,441 |
| Early91 and early4 H8 guards | 4 | 6,216 |
| Pinned H8 guards | 3 | 111 |

Every table position has a direct handoff except 40 entries in the
early4 main table. Those entries have full H8 response books, covering
all **4,440** later X replies. There are no winning-X exclusions in these
13 tables. The imported normal source has 12 geometric winning-X
exclusions; the controller's ordinary guards exclude them before using
that source.

The 28 compressed data files total 1,216,402 bytes. `manifest.json`
records their sizes and SHA-256 hashes. The hashes preserve the released
data; the mathematical gate still checks every claimed certificate.

## Reproduce the proof

From the repository root:

```sh
python ordinary-5x5x5/early124_121/verify.py
```

Python assertions and a C++20 compiler are required. The default gate:

1. Regenerates the exact geometry and table domains, checks all local
   games, and reconstructs a fresh crossing matching for every direct
   table position.
2. Binds the 40 deferred coverage entries to their exact colex positions
   and independently replays all 4,440 H8 replies.
3. Reconstructs the complete public normal source family from its original
   support masks using `support_union/`.
4. Independently checks all 118 roots, 1,587,690 ordered X4/X5/X6
   histories, 246,905 normal X7 roots, and every later routing condition.
5. Materializes all 8,832 component replies whose O moves are retimed,
   all 48 collision certificates, and every response requiring the corner
   transport.

No discovery library, SAT solver, private research file, saved matching,
or unchecked partial table is used by the verifier.

## Constructive interface

`strategy.start(x4)` returns O4=120 and a state for the stated pre-O4
root. `strategy.after_four(x4)` initializes the equivalent equal-turn
state after the fixed O4 set. `strategy.advance(state, xp, family=None)`
returns the next actual O move and updated state after X plays `xp`.
The optional `family` is a reusable public `NormalFamily` lookup object.

Returned `handoff` states contain a freshly checked permanent component
certificate; `OWIN` states contain an actual winning O line. All other
states continue through `advance`. The adapter stops by round 8.
