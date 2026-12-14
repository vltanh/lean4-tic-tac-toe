# Two regular H7 positions: kernel-checked nonloss

This module proves nonloss at two literal seventh-X positions on the ordinary
5 × 5 × 5 board. The two boards are disjoint from the previously formalized
175-position union, bringing the five H7 families to **177 literal positions**.
The empty-board outcome and earlier opening counts remain unchanged.

## Exact scope

Cell numbers use the repository's fixed numbering from 0 to 124. Both boards
contain X cells `{0,1,60,120}`, with the three additional cells below.
Before O's seventh move, O occupies `{4,30,31,33,62,91}`.

| Extra X cells | H7 index | H8 index after X8=34 | O8 | X9 replies |
|---|---:|---:|---:|---:|
| `{20,24,27}` | 2251 | 2251 | 2 | 109 |
| `{7,100,104}` | 142514 | 133686 | 2 | 109 |

The literal masks and their index roster are in [Positions.lean](Positions.lean).
The labels use the corresponding fixed colex domains; the literal masks define
the admitted boards.

O7=32 creates the one-endpoint counter on cells 30–34. X8=34 is the only
continuation that prevents O from immediately winning there. On that branch,
O8=2 leads to a complete book for all 109 legal X9 moves. The two books have
218 explicit leaf embeddings, using 82 actual support certificates. The leaf
proofs combine planar local defenses with disjoint pairs for crossing lines.

[Strategy.lean](Strategy.lean) proves `family_before_O7` and `family_after_O7`
for every finite horizon. The theorem has no external source-policy premise.
[Books.lean](Books.lean) binds every legal X9 move to its concrete leaf proof.

## Kernel evidence

The accepted isolated run checked **29 generated Lean files**, containing
1,928 explicit local proofs, seven leaf files, and the two complete books.
The largest local game has 17 cells. This is this family's emitted dimension
census; the foundational lemmas and resource limits are unchanged.

The compilation receipt records **28 generated family modules** plus the
unchanged `OneEndpointDefense` module, for 29 required `.olean` files.
The audit script has no required `.olean` entry. Its source is included in
the 29 generated Lean files, so the source and compiled-artifact sets differ.

The axiom audit checked 13,597 declarations and all eight required entries.
Only `propext`, `Classical.choice`, and `Quot.sound` are allowed.
The generated certificates use explicit proof terms and `decide +kernel`;
they do not use `native_decide`. All 23 foundation files and all existing
formal families remain unchanged.

The generation report is preserved byte for byte in
[generation.json](generation.json). It was emitted before compilation.
[provenance.json](provenance.json) binds those exact sources to the successful
build, audit, accepted archive, and public integration.

## Recheck

From `ordinary-5x5x5/`, run:

```sh
lake build FiveCube.RegularTwoH7.Strategy
lake env lean -j1 -s65536 scripts/AuditRegularTwoH7.lean
```

The public aggregate imports this strategy, and the standard Lean CI runs its
audit. The accepted isolated build used the public proof premises at
`c25e1dc94b30fa4d6bcf3ee89fa85c52475c43e2`. This promotion is based on
`5f6d651e533919a5211c7e12a5342cb3c76c57c7` and preserves its allocator setting.

The proof closes these two later positions. It does not close a complete
first-move class or determine the perfect-play empty-board outcome.
