# Conditional 3-or-94 continuation

This package uses the published `normal_universal` theorem and the
published two-completion lemma. It gives an unrestricted ordinary continuation
from the exact domains below. It supplies no earlier opening controller.

Cells are `25*x + 5*y + z`. Write

```
A = {1,120}
C = {0,4,33,62,91,124}
r = 93
s = 31
Q = C + {s}
```

In every domain X has seven marks, contains A, and contains at least one of
3 and 94. The fixed counter line is `{0,31,62,93,124}`.

| Domain | Exact additional conditions | Real O set or move | Count | Bound |
|---|---|---|---:|---:|
| Outside block | r and s empty; X has a four against C whose hole h is outside C, X, r and s | Post-O7: C+{h} | 7,520 | O9 |
| Endpoint block | r and s empty; X has a four against C whose hole is r | Post-O7: C+{r} | 8 | O8 |
| X31 owned | s belongs to X and r is empty | Play O7=r when quiet; otherwise block the unique four | 474,600 | O8 |

All later X moves, including either endpoint interception, are covered. These
domains exclude pre-existing X wins. The exact geometry checker proves this
automatically for the stated roots. An ordinary game may end earlier if O wins.
The O9 bound means that O has won or acquired a permanent Maker–Breaker
defense by then; it does not claim that every game finishes by round 9.

The X31-owned domain includes all 96 positions with a current four. Their
exceptional X8=r continuations have literal permanent-defense certificates
in [collisions.json.gz](collisions.json.gz). The verifier checks all 96 at
their actual occupied sets; no separate collision theorem is assumed.

## Both virtual completions come from one public theorem

The universal theorem says that every nonwinning eight-X position containing
`{1,93,120}`, against O7=Q, has a direct defensive O8 reply. The source has
153,474,984 such nonwinning positions and exactly 1,164 excluded X wins.

For an outside-block root, the first source position is `(X+{r}, Q)`. The
existing four forces the source response h, giving the first virtual defense

```
V_r = (X+{r}, C+{h,s}).
```

The second defense is

```
V_s = (X+{s}, C+{h,r}).
```

Two checked coordinatewise line automorphisms put it in the same universal
family. A rank permutation applies simultaneously to x, y and z.

| Available marker | Coordinate map | Preimage of the universal fixed triple |
|---|---|---|
| 3 | Rank permutation `(0,3,2,1,4)` | `{3,31,120}` |
| 94 | Rank permutation `(1,4,2,0,3)`, followed by z reversal | `{31,94,120}` |

Both maps send C+{r} to Q. The first swaps r and s. The second has order four;
the implementation explicitly uses its inverse for replies and pulls back
every support cell through the forward map. It does not assume an involution.
If both markers belong to X, the first map is selected.

The finite domain check verifies every one of the 15,040 source memberships,
including absence of an excluded X win and the required forced reply. Since
an unblocked four cannot be defended by any other O move, the complete source
theorem supplies both actual completion certificates.

## Ordinary play and the finite bound

The published two-completion lemma applies to `V_r` and `V_s`. The exact
7,520-root census proves a stronger property here: after O7=h, every live
winning line contains at most two X marks. Therefore every X8 move is
nonwinning and creates no four. No further forced-block chain is possible.

If X8 takes an endpoint, O8 takes the other and adopts the matching virtual
defense. For every other X8 move a, O8 takes s and threatens r. Any X9 move
except r allows an actual O win at r: X had no live four after X8 and cannot
complete a line first. If X9 takes r, O9 makes the pending defensive response
to a in `V_r` and adopts its permanent defense. This proves the O9 bound.
The pure response adapter ignores virtual O wins and verifies every returned
certificate at the actual occupied sets.

The general delayed-counter O12 bound also transfers: the Q-stabilizing rank
map `(1,0,2,4,3)` followed by z reversal sends 93 to 120 and maps its 60 eligible
outside lines to the published five-block census. This extension does not
need that longer bound because its exact roots have no remaining live triple.

## The two short routes

For the eight h=r roots, actual O7=r blocks the four and threatens s. The
geometry checks every one of the 888 next X choices: none wins immediately.
If X8 differs from s, O8=s wins. If X8=s, its companion transform belongs to
the universal source family, giving a defensive O8 reply.

For quiet X31 roots, play O7=r. The lack of a live four ensures that X8
cannot win. Whichever cell X chooses, its companion transform contains the
universal fixed triple, so O8 has a certified permanent defense. The two
disjoint labelled domains have 114 and 113 possible extra cells, respectively;
the latter excludes marker 3 to prevent double counting. Their three-extra
subsets number 474,600. Exactly 96 form a current four, leaving 474,504 quiet
roots and 52,669,944 legal X8 choices in that quiet part.

For each of the 96 remaining roots, let h be the unique four's hole. O7=h
blocks it, so no following X8 can win. If X8 differs from r, consult the
companion source as though O7 had been r. This virtual position retains the
four at h. The universal pure defensive response must therefore be h.
Actual O has already occupied h and instead plays O8=r, reaching exactly
the same occupied sets as that source certificate. The checker verifies
all 10,560 such retimings, including their line automorphism, unique forced
hole, legal actual reply, and final O-set equality. It also performs the
actual source lookup and response construction for every one of them.

The sole other choice, X8=r, uses one of the 96 literal certificates. There
are 48 roots with marker 3 and 48 with marker 94, and none has both markers.
All 96 certificates are independently checked by exact local-game minimax
and fresh crossing-line matching. Together the quiet and current-four
routes cover all 474,600 X31-owned roots and 52,680,600 legal X8 choices,
with a permanent defense by O8.

The counts are obtained from complete geometry, not sampled histories.
The supplied adapter execution checks supplement the general proofs and the
complete universal source theorem; they do not replace either quantifier.

## Verification and interface

```
python3 -B ordinary-5x5x5/three_or94/verify.py
python3 -B ordinary-5x5x5/three_or94/verify.py --full-source
```

The source dependency is [normal_universal](../normal_universal/README.md). Its complete gate passed before this extension was verified. The default checks the exact domains, the stronger live-incidence bound, actual
source lookups and response construction, all 96 literal collision defenses,
and every actual retimed response. It explicitly assumes the already
published universal source theorem. `--full-source` also repeats that public
fresh complete gate. Both modes use a 512 MiB address-space cap.

[strategy.py](strategy.py) exports `outside_start` and `advance`,
`endpoint_response`, and the complete X31-owned interface `inner_start`
with `inner_response`. Construct `CollisionFamily()` once and pass it,
along with the public `NormalFamily()`, to `inner_response`. The existing
`quiet_start` and `companion_response` interfaces remain available; the
current-four route also has explicit `four_start` and `four_response`
functions. The package loads only its literal archive, public source masks,
and independent checkers. [domains.py](domains.py)
regenerates all 109 lines and every finite root condition. No discovery code or private file is imported.

The additional marker is necessary for this particular transport argument:
no winning-line automorphism preserves `{1,120}` and swaps 31 with 93. Their
different line incidences force 1 to be fixed, but 1 is collinear with 31 and
not with 93. This does not rule out other certificates without a marker.
