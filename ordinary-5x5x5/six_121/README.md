# Six-round continuation for pair 1,121

This package proves an ordinary nonlosing continuation from each of the
three exact domains below. O wins or obtains a permanent full-board defense
by **O10**, against unrestricted later play. The game need not end by O10.

Set

```
A  = {1,93,121}
O5 = {0,31,33,62,124}
O6 = {0,31,33,62,91,124}
r  = 120
s  = 4
Q  = O6 ∪ {s}
```

Cells use `25*x + 5*y + z` for coordinates from 0 through 4. A **live four**
is four X marks on one of the 109 winning lines, whose fifth cell is empty
and whose line contains no O mark.

| Starting turn | Exact X condition | O marks | Positions |
|---|---|---|---:|
| After X7, O moves next | Seven X marks contain A, avoid O6, and do not already form a winning line | O6 |7,160,237|
| After O6, X moves next | Six X marks contain A, avoid O6, and have no live four | O6 |253,428|
| After X6, O moves next | Six X marks contain A and avoid `O5∪{91}` | O5 |253,460|

The last row includes all 32 first-block cases. It excludes positions where
X already owns 91. These are conditional occupied-set theorems: no earlier
controller reaching A or the stated O sets is assumed. In particular, the
earlier interceptions of 124, 33 and 91 are not solved by this package. The
verification is Python/C++ and is not yet formalized in Lean.

## Verify

From the repository root:

```sh
python3 ordinary-5x5x5/six_121/verify.py
```

The requirements are Python's standard library, a C++20 compiler, and the
public dependencies already in this repository. `--compiler` selects the
compiler; `--report PATH` saves freshly checked counts. Assertions must stay
enabled.

The default gate performs a full replay:

1. Checks the new 570-support direct H7 table with fresh local-game solutions
   and a new crossing matching for every one of its 6,441 positions.
2. Regenerates all 32 first-block roots, all 3,616 subsequent X7 choices,
   and the exact destinations in the public delayed-counter domains. It
   replays all 32 direct collision certificates independently.
3. Runs the complete [delayed_counter](../delayed_counter/README.md) gate.
   This rebuilds the coverage of the hash-bound normal pair 1,121 family
   from its original masks, checks its exact 12 winning exclusions, replays
   the 48 occupied-endpoint repairs, and checks the geometric round 10 bound.
4. Freshly compiles [routing.cpp](routing.cpp), which regenerates all 109
   lines and enumerates all 253,460 six-X sets and all 7,160,245 seven-X sets.
   It checks every route, all eight genuine X-win exclusions, and all exact
   counts in the theorem.
5. Exercises the constructive response functions on every new collision
   leaf and representatives of all ordinary route types. These execution
   checks supplement the complete finite domains and the general proofs;
   they do not replace the universal quantifiers.

No discovery library, private exploration file, or saved symbolic coverage
graph is imported. The small binary table contains only support indices;
every index is checked against a freshly reconstructed matching.

## Complete seven-X partition

The five fixed cells `A∪{r,s}` meet every O6-live line at most once. Thus any
X7 set containing both endpoints belongs to the new direct table: its two
extra marks cannot produce a live four.

Every other nonwinning X7 set has at most one live four. Each such four needs
at least three of the four X marks outside A. Two fours would therefore
share at least two cells, whereas distinct board lines meet in at most one.

| Route from X7 | Positions | O7 and continuation |
|---|---:|---|
| Both r and s present |6,441|Use the direct H7 table.|
| Neither endpoint; outside four with hole h |3,780|Block h and use the main delayed-counter theorem.|
| Neither endpoint; four with hole r |4|Block r and use the delayed-counter endpoint extension.|
| r present; outside four with hole h |48|Block h and use the occupied-endpoint extension.|
| s present; outside four with hole h |48|Use the reflected occupied-endpoint extension.|
| r present; no four |240,416|Play s, then use the complete normal H8 family.|
| s present; no four |240,416|Use the reflected normal H8 family.|
| Neither endpoint; no four or hole s |6,669,084|Play s, force X8=r or win, then use normal H8.|
| **Total** |**7,160,237**| |

Here an outside line is disjoint from Q. With r present and s absent, a
four's hole cannot be s: such a line would contain no fixed point of
`A∪{r,s}` among its four X marks and would require four extra marks, but only
three are available. Its hole is therefore outside Q, exactly as required
by the 48-root occupied-endpoint theorem.

The published involution `g(x,y,z)=(rho(y),rho(x),rho(z))`, where rho swaps
ranks 0 and 4, preserves all lines, fixes A and O6, and exchanges r and s.
It gives both reflected routes without additional certificate data.

For either quiet single-endpoint route, no X8 move can win before O's next
reply. The X8 set is a nonwinning member of the complete normal family,
directly or after applying g. In the final route, taking s blocks the only
possible four and makes the actual O counter on `{4,33,62,91,120}`. Every
X8 move other than r permits O8=r to win; X8=r belongs to the same complete
normal family. These statements allow every legal ordinary X reply.

## The earlier six-X domains

There are `C(116,3)=253,460` six-X sets containing A and avoiding O6. None
already wins, because A is independent on live lines and only three further
X marks are present. Exactly 32 have a live four. After O6 these 32 must be
excluded: X could win immediately. From each of the remaining 253,428
positions, every legal X7 is nonwinning, so the complete seven-X controller
applies.

Before O6, those same 253,460 X sets face O5 instead. If no four survives
the planned move O6=91, play 91 and enter the preceding domain. This includes
the one four whose hole is 91. Otherwise there is a unique outside four
with hole h; these are exactly the 32 first-block roots in
[domains.py](domains.py). Play O6=h.

That four used one point of A and all three other X marks. Every remaining
live line has at most two X marks, so the next X7 cannot win or create a
four. If X7=91, use the corresponding independently checked direct O7
certificate from [first_block.json](first_block.json). For every other X7,
play O7=91. If X7 took r or s, the position is one of the occupied-endpoint
roots, directly or under g. Otherwise it is a main delayed-counter root.
The exact 3,616 responses split into 32 direct collision leaves, 32 occupied
roots, 32 reflected occupied roots, and 3,520 main delayed roots.

The delayed-counter theorem already includes every later endpoint
interception and any chain of forced outside blocks. Its bound is O10,
so all three starting domains inherit the same bound.

## Constructive interface

[strategy.py](strategy.py) provides `six_reply` before O6 and `seven_reply`
before O7. Each returns an actual O move and a continuation node. `advance`
consumes the next legal X move while that controller is active. A `handoff`
node contains an independently checked permanent defensive certificate; an
`OWIN` node records an actual O win. The dual-completion portion delegates
to the public delayed-counter adapter, which ignores virtual O wins and
handles the full-board boundary.

The remaining opening work is earlier: these proofs do not justify the
planned O moves if X has already intercepted them before the stated roots.
