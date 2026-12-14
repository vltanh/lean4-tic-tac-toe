# Both inner counter cells owned by X

This package proves a complete ordinary-game continuation when X has just
made its seventh move, with

```
{1,31,93,120} ⊆ X7
O6 = {0,4,33,62,91,124}.
```

The other three X marks may be **any three of the 115 remaining cells**.
All **246,905 positions** have a legal O7 reply establishing a permanent
full-board defense against every later X move. There are no winning-position
exclusions, missing cases, or deferred response books. The domain includes
**56 positions with an immediate four**, whose unique holes are all blocked.

The theorem starts at these occupied sets. It does not establish an earlier
opening controller or determine the empty-board game. The independent
Python/C++ computation is not yet formalized in Lean.

## Why the whole domain is safe to state

Cell indices are `25*x + 5*y + z`, with coordinates from 0 through 4. Every
winning line avoiding O6 contains at most one of the four fixed X marks.
Adding three further marks therefore puts at most four X marks on any live
line. No member of the stated domain is already won by X.

The exact geometry also regenerates the 56 current-four positions. The
certificate lookup returns their forced blocks. All other positions allow
the reply selected by their checked table entry.

In the separate normal-prefix application, 25 extra triples cannot arise
under that earlier policy. This leaves 246,880 reachable positions, including
32 current fours. Those are **prefix exclusions only**: this package also
defends all 25 additional positions, so its theorem has no such restriction.

## Permanent defense and compact proof inputs

Each original certificate gives a slicing axis and five masks of reserved
empty cells. Exact local minimax proves that O can defend every surviving
line within each plane. Every transverse line receives two other empty
cells, with the pairs mutually disjoint and disjoint from the local supports.
O responds within the affected local game or pair. This prevents X from
ever completing a line, even if the game continues beyond round seven.

`table.json.gz` contains 4,881 original support rows. `table.coverage.gz`
contains one little-endian 32-bit support index for every three-cell subset
in colexicographic order. The manifest binds both compressed inputs by
SHA-256. The coverage indices are proof instructions, not trusted outcomes:
the verifier independently checks the actual position at every index.

## Fresh independent verification

From the repository root:

```sh
python3 -B ordinary-5x5x5/both_inner/verify.py
```

The default gate uses only Python's standard library, a C++20 compiler, and
the public independent checkers. It:

1. Checks the exact occupied sets, input schemas, compressed lengths and hashes.
2. Regenerates all 109 winning lines, the complete domain and all 56 fours.
3. Replays every original local game by exact minimax.
4. Freshly compiles the crossing checker and builds a fresh matching at each
   of the 246,905 actual X7/O7 positions. Every table index is checked; zero
   entries and invalid support indices fail.
5. Exercises the actual response interface on all 56 forced roots and twelve
   quiet positions. These interface checks supplement the full native replay.

Assertions must be enabled; running under Python `-O` is rejected. The checker
has a 512 MiB address-space limit. Resource failure, an invalid local game,
failed matching, or changed input rejects the gate. No discovery library,
SAT solver, saved matching or private file is imported. Use `--compiler` to
select a compiler and `--report PATH` to save the checked result.

## Obtain an actual reply

```python
import sys
sys.path.insert(0, 'ordinary-5x5x5')
from both_inner.strategy import Family

family = Family()
reply, certificate = family.find({1,6,11,16,31,93,120})
assert reply == 21
```

Every returned certificate is freshly checked at the supplied actual X set
and final O set. `strategy.respond(x7)` additionally returns a standard
permanent-handoff node containing those exact occupied sets.
