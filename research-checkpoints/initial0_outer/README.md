# Partial five-cube research checkpoints

These snapshots preserve unfinished work for PR #3. They do not certify a complete strategy or change the proved opening counts.

The frame is X7 containing `{19,24,120,124}`, O6=`{0,4,33,62,91,100}`, and three additional X cells. Of 246,905 raw positions, three are genuine completed X lines and 246,902 are nonwinning source obligations.

| Snapshot | Original allocations | Claimed nonwinning positions | Unresolved positions |
|---|---:|---:|---:|
| seed02 | 424 | 109,491 | 137,411 |
| fill04 | 835 | 167,302 | 79,600 |

The seed02 positive subset has a fresh independent local-game and matching replay, recorded in `seed02.positive_verified.json`. The newer fill04 snapshot is discovery data awaiting its full final replay. No uncovered position or solver UNKNOWN is interpreted as a loss.

Each archive contains its exact source manifest, original allocations, provenance, bounded discovery driver and resume instructions. Restore its `exploration/` subtree against the recorded base commit `62bad4b900f35d94c2a842b4a343cfffb9c298dc`, following the archived README. The driver regenerates coverage from original certificates; the archived bitmap is diagnostic only. Archives contain no executable binaries or solver caches.

This branch is a recovery checkpoint, separate from the reviewed proof branch. A complete source and its earlier controller must pass their gates before promotion to PR #3.
