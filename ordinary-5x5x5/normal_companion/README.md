# Complete companion family after X's eighth move

This package proves an ordinary-game nonloss continuation from every position
in the family below. O chooses a legal eighth move and obtains a permanent
Maker–Breaker defense, which also prevents an X win in ordinary play. It is a
conditional position theorem; the moves needed to reach this family are
separate obligations.

Cells are numbered `25*x + 5*y + z`, with each coordinate in `0..4`. The board
has the usual 109 length-five winning lines.

## Exact statement

It is O's turn, after X's eighth move. The occupied cells are

```text
fixed X: B = {3,93,120}
O7:      Q = {0,4,31,33,62,91,124}
X8:      B together with any five distinct cells outside B ∪ Q
```

Assume X does not already own a winning line and has at most one distinct
finishing hole. A finishing hole is the empty fifth cell of an O-free line
whose other four cells belong to X. Under these hypotheses, a checked
defensive handoff exists after O8, for every later legal X play.

The exact domain is:

| Position class | Count |
| --- | ---: |
| All five-element choices from the 115 available cells | 153,476,148 |
| X already owns a winning line | 1,164 |
| Nonwinning X positions with two finishing holes | 18 |
| Positions covered by the theorem | **153,474,966** |

No other positions are excluded. Quiet forks and positions with one current
four are included; O's reply may depend on the full X position. The theorem
does not assert an unrestricted opening strategy or an empty-board result.

## Why the two exclusions are exact

Every Q-free line meets B in at most one cell. A winning line therefore needs
either five additional X cells, or four additional cells together with any
fifth choice. Both the Python and native verifiers regenerate this union and
obtain exactly 1,164 positions.

For two distinct current fours to fit into eight X marks, both lines must
contain a fixed B mark. Otherwise their variable requirements have size at
least six: distinct board lines meet in at most one cell. The verifiers
enumerate every pair of such four-cell subsets, retain the nonwinning
eight-mark unions, and obtain exactly 18 positions with distinct holes.

For example, the excluded X set

```text
{3,8,13,18,43,68,93,120}
```

has finishing holes 23 and 118, on the lines `{3,8,13,18,23}` and
`{18,43,68,93,118}`. O cannot block both on one move. Q's only possible
one-move winning completions are 93 and 120, and both already belong to X.
Consequently these double-four exclusions require an earlier guard in any
opening controller using this theorem.

## Reproduce the proof

From the repository root, run:

```sh
python -B ordinary-5x5x5/normal_companion/verify.py \
  --report /tmp/normal_companion_report.json
```

The verifier requires Python's standard library and a C++20 compiler. It
rejects Python's `-O` mode. It performs the following checks on every run:

1. Read the exact shard list in `supports.json`, checking each compressed
   byte count, SHA256 hash, row count, header, and record length.
2. Validate all **266,608 original support records**, including reply
   legality, axis and mask ranges, absence of occupied support cells, and
   duplicate rejection. Solve every required planar game by exact minimax.
3. Compile `check.cpp` afresh. Regenerate all 109 board lines, the fixed
   position, every crossing graph, and both exact exclusion sets.
4. Build the complete degree-five coverage union from zero. Hall conditions
   are exact for deleting at most five additional X cells. The checker uses
   fresh crossing matching if a Hall expansion is unavailable. No saved
   coverage bitmap, matching, graph, or search checkpoint is accepted.
5. Require precisely **153,474,966 covered positions and zero missing
   positions**. Exercise the actual lookup on 16 positions, including
   forced replies and a quiet fork, and reject all 18 double-four inputs.

The release gate passed all of these checks. All 266,608 rows were feasible;
none needed the larger-component matching fallback. The exact coverage
union proves the full quantifier; the 16 lookup executions separately check
the strategy interface.

The local-game cache contains only completed exact answers. Clearing it
changes resource use, not the result. The verifier restores the caller's
solver wrapper and address-space limit when it returns or raises an error.

## Constructive lookup

With `ordinary-5x5x5` on the Python import path:

```python
from normal_companion.strategy import CompanionFamily

family = CompanionFamily()
x8 = {1, 2, 3, 5, 6, 7, 93, 120}
reply, certificate = family.find(x8)
```

The reply is an actual legal O8 cell. The returned certificate has the form
`[axis, [mask0, mask1, mask2, mask3, mask4]]`; every mask is a 25-bit planar
support. The lookup independently checks the returned local games and
crossing matching at the actual X8/O8 position.

`find(x8, required=h)` restricts the lookup to a particular legal reply. In
a position with a unique current finishing hole h, every defensive handoff
must use that reply. An arbitrary requested reply in a quiet position need
not be available.

The simultaneous coordinate relabeling

```text
0 → 0, 1 → 3, 2 → 2, 3 → 1, 4 → 4
```

preserves all 109 lines. It maps the companion base `{1,31,120}` against
`{0,4,33,62,91,93,124}` to this package's B/Q frame. Replies and support
cells must be transported by the same map. The `inner_seventh` consumer
implements this transport and its earlier guards; those guards are not
premises needed to replay the present fixed-position theorem.

## Proof data and dependencies

The nine `supports_XX.bin.gz` shards contain **266,608 records**, with at
most 30,000 records per shard. Their total compressed size is **1,728,109
bytes**. After decompression and concatenation, the canonical pool has
SHA256:

```text
58ca52e724180fe449830efcf26624a6ab25b2b6dab03fa7db43d4d73048de88
```

The pool header is `D5POOL1\0` followed by a little-endian uint64 record
count. Each 22-byte record is `<BB5I`: reply, slicing axis, and five original
cell masks. The data do not contain precomputed graph witnesses or asserted
local-game truth values.

The checker reuses the public exact planar solver and certificate checker
from `four_round` and `three_round`, the board/matching implementation from
`bulk_verify`, and the degree-five Hall kernel from `normal_universal`.
It does not require any earlier package's support archive, discovery
library, SAT solver, or private exploration file.
