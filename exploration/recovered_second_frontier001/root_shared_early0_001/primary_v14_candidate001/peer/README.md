# Independent v14 candidate audit

PASS, candidate only. This package independently checks the canonical O8=24 support and its XY/O8=104 image against the exact170-position residual. It does not admit Source010, H6/H5 controllers or the opening.

## Exact new scope

| H7 | Forced H8 | Variables | Token | O8 |
|---|---|---|---|---|
| 121632 | 113711 | 14, 20, 100 | 1 | 24 |
| 122630 | 114616 | 20, 54, 100 | 2 | 104 |
| 123042 | 115012 | 20, 64, 100 | 1 | 24 |
| 123647 | 115597 | 20, 74, 100 | 2 | 104 |
| 191572 | 180784 | 20, 100, 114 | 1 | 24 |

The canonical row is [[4,24,30,31,32,33,62,91],0,[990688,25778204,28410744,21002201,23572982]]. The XY image uses axis1 and O8=104. The first selected public witnesses are token1/H7=121632 and token2/H7=122630.

## Fresh checks

All340 row/board checks use independently implemented BFS augmenting matching. Ten literal local-slice replays cover five distinct games and230136 recurrence calls. All555 actual X8 prefixes pass:550 deviations receive immediate winning O8=34; five forced X8=34 branches receive the selected24/104 live pure certificate. All30 chronological earlier-prefix permutations were checked independently. Both canonical/mirrored anchor H6 indices26382/131300 are rederived, not copied from the previous19/79 candidate.

Each compatible certificate reserves62 local cells, assigns46 distinct cells to23 crossing lines, and leaves one of the109 free cells unused. There are six compatible matchings across five selected boards; first-fit priority is canonical then XY.

## Disjoint union and limits

The five new positions are disjoint from Source009's frozen five candidate positions. Their conditional union has10 positions and leaves160 of the bound170 residual, split70 regular/90 hard. At this immutable input, accepted primary scope remains60225 of60395. The new row alone projects60230; both candidates project60235 only if admitted by their own fresh gates. The source finite handoff rank1→0 is separate from actual free cells111→109.

The touched-H6 list is primary-gap incidence only. Ten touched H6 addresses lose their single residual primary gap under this candidate, while shared H6=131268 changes100→95 (100→90 under the two-candidate union). This is not H6 or H5 controller acceptance.

## Reproduction

Materialize the twelve exact pins in reproduction_refs.json and call reproducePrimary010Row(u, rawInputs, pins) from reproduce.js. It authenticates the inputs, reruns the new audit and the prior candidate audit from literal local recurrence, freshly checks all680 row/board matches and1110 actual X8 prefix timings, and verifies the complete disjoint union masks. The passing result is 1ba128eda4dc969df28000b1d958b9f392ff283c.

No original job/log endpoint was read, no source execution or admission is claimed, and no refs or PR were changed.
