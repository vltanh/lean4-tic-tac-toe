# Partial five-cube research checkpoints

These snapshots preserve unfinished work for PR #3. They do not certify a complete strategy or change the proved opening counts.

The frame is X7 containing `{19,24,120,124}`, O6=`{0,4,33,62,91,100}`, and three additional X cells. Of 246,905 raw positions, three are genuine completed X lines and 246,902 are nonwinning source obligations.

| Snapshot | Retained original allocations | Directly covered nonwinning positions | Direct-table complement |
|---|---:|---:|---:|
| seed02 | 424 | 109,491 | 137,411 |
| fill04 | 835 | 167,302 | 79,600 |
| checkpoint09 | 4,645 | 238,051 | 8,851 |

These columns describe each snapshot's main direct table only. They do not count the additional original allocations, literal continuation books, or shared helper tables included in checkpoint09. Its two frozen direct-table diagnostics leave 6,324 raw gaps before the separate repairs and deferred continuations are applied. The four disjoint quiet-search task manifests select 5,700 positions. This diagnostic partition is not a complete strategy proof.

The seed02 positive subset has a fresh independent local-game and matching replay, recorded in `seed02.positive_verified.json`. The later checkpoints are discovery data awaiting the full combined replay. No uncovered position or solver UNKNOWN is interpreted as a loss.

Checkpoint09 preserves both original-allocation snapshots, all nine individually verified forced-response helper families, four shared late books, fifteen literal continuation books, direct repairs, and the allocation-only quiet-search driver and task manifests. Its manifest binds every archived byte. A final complete gate must still verify every actual parent binding and replay all local games and crossing matchings.

Each archive contains its exact source manifest, original allocations, provenance, bounded discovery driver and resume instructions. Restore its `exploration/` subtree against the repository commit recorded inside the archive, following its README. Seed02 and fill04 use `62bad4b900f35d94c2a842b4a343cfffb9c298dc`; checkpoint09 uses `acf53f0b81e551d2efb6ea4a561f26ed446fe639`. This recovery branch includes that newer proof commit as a parent, preserving its dependencies.

Resume rebuilds coverage from original certificates; archived bitmaps are diagnostic only. Include checkpoint09's additional original-source snapshots when rebuilding, as its README specifies. Archives contain no executable binaries or solver caches.

This branch remains separate from the reviewed proof branch. A complete source and its earlier controller must pass their gates before promotion to PR #3. The empty-board game remains open.
