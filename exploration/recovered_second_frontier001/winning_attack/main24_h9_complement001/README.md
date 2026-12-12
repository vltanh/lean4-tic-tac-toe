# Main24: the remaining H8 forced boards

This bounded candidate pilot addresses exactly the 33 partial parents left by
the completed H8 fanout. It is not a complete main24 source or an opening
strategy.

## Immutable scope

Checkpoint 096, commit
`37f5201f66404bd2b53d49f5c6fd50a45bec10e1`, supplies every prior file.
The original fanout run is 49006650322, attempt 1, at
`5b03ac0a40b94fb4e6076db4bced7c2a2094015d`.

The H7 frame is X containing {1,91,93}, before O6={0,24,31,33,62,124}.
The seed keeps all 3,612 existing H8 payloads in the 33 partial parents
unchanged. The 51 missing bindings collapse to 27 distinct pre-O8 boards and
15 post-O8 boards. Each missing H8 has its unique forced actual O8 reply.

Three post-O8 boards have an exact flat donor in another completed fanout
parent. The other twelve require 109 legal X9 children apiece: 1,308 distinct
H9 boards in total. The independent geometry confirms these children are
quiet and that no post-O8 board is already an O win. All 51 aliases, including
both O7/O8 orders, remain explicit in seed.json and obligations.json.

The three flat donors are proposals until checked on the actual target
board. Prior receipts identify provenance and completed donor membership;
their old validity is not adopted by this pilot.

## Fresh preparation

The bootstrap authenticates the unchanged checkpoint041 archive and
recreates the existing private main24 candidate kernel. The archive's
selectors are never adopted. Preparation reconstructs only the 17,283
baseline originals plus the 16,005 and 3,051 journal records from the fixed
successful 90/axis2 stream. It requires exactly 36,207 retained originals,
7,075,726 covered candidates, and 2,867 uncovered required four roots, then
checks that all 33 target indices are in that fresh complement.

The generated kernel and thirteen generated files retain their existing
hashes. The full temporary selector is streamed, measured and discarded;
its digest and reconstruction report are exported. The retained original
rows selected for H7 shadows and relevant flat H8 payloads from all 23
recovered repair batches are saved as proposal hints. No local-game
validity is inferred from their original coverage.

## Actual admission and limits

Preflight freshly checks the 3,612 preserved H8 payloads and the three flat
grafts, independently regenerates the scope and compiles the unchanged
native finder. A separate materializer first attempts checked H8-to-H9
shadows, then both orders of H7 two-deletion shadows. The shared
shadow_exchange.py helper checks the donor and every intermediate
certificate and requires exact final O-set equality. The caller checks the
final actual board again before writing a positive record.

Only a freshly checked flat actual H8 graft or flat actual H9 leaf may be
admitted. Every positive is fsynced before installation. Same-board aliases
share the same completed payload. Existing descendants are never modified;
partial new H8 books keep every accepted H9 child and every unresolved child.

The shadow search is bounded to 900 seconds after at most 600 seconds of
setup. Up to three native rounds use the following unchanged finder
profiles:

| Round | Axis order | Growth | Options | Per query |
| --- | --- | --- | --- | --- |
| 0 | 1,0,2 | 0 | 256 | 1.0 s |
| 1 | 2,1,0 | 16 | 512 | 1.5 s |
| 2 | 0,2,1 | 16 | 512 | 1.5 s |

Each round has at most 170 search seconds and 128 durable START records.
Each board/profile has at most eight starts, including resumed starts.
There are at most 384 native starts across the entire pilot. Actual H9
boards only are queried; there is no H10 expansion. Runtime RSS remains
bounded to 240 MiB. Search, time, or resource limits remain UNKNOWN.

The launcher reserves 1,800 seconds for the independent cold phase within
a 6,000-second run budget. Optional native rounds are skipped if a complete
900-second process window would consume that reserve. Bootstrap, preflight,
preparation and materialization run in separate fresh child processes.
All process groups are stopped and reaped before export. A real-signal
registration/wait regression checks the copied lifecycle boundary.

## Independent cold result

verify.py imports the geometry and public verification primitives, not the
candidate preparation or materializer. It checks exact source and seed
bytes, all prior-child identities, every journal chain, every grouped alias,
the persistent query bounds and the journal/candidate bijection. It freshly
replays every known actual flat leaf, including those under partial parents.

A parent is complete only when all its legal X8 replies and every nested
legal X9 reply are complete. The receipt separately records the completed
subset, all known partial admissions, recursive depth and terminal digests.
It also checks pure continuation to a full board and normal/nested exception
restoration. Actual O wins are distinguished from draws; virtual O wins do
not terminate a pure defensive continuation.

If all twelve books and three grafts close, the exact 33-parent result has
8,847 terminal occurrences and 8,895 callbacks. These are expectations
derived from the present shape; the fresh recursive counts are authoritative.
Any incomplete result remains a completed-subset receipt with an explicit
UNKNOWN complement. Whole-main and new-opening claims remain false.

## Commands and recoverability

After exact authority/proposal authentication, run:

```sh
python3 -B -u driver.py run --authority-sha256 AUTHORITY_SHA --output ABSOLUTE_RUNS_OUTPUT
```

The output must be a new directory under this package's runs/. In Actions it
is named actions-RUN_ID-RUN_ATTEMPT. The independent phases use the same
authority digest and output directory. The materializer supports checked
journal resume within an unsealed output; a completed cold output is frozen.

The launcher emits MAIN24_H9_BUNDLE_BEGIN/CHUNK/END containing exact gzip,
JSON and member hashes. The original seed, obligations, hints, manifests,
all journals, partial policies, torn suffixes, reports and full logs are
preserved. The log-completion marker is installed only after END is flushed.
A checksum-gated fallback can repeat the identical envelope after
interruption, and an unconditional artifact preserves raw output.

The workflow has contents:read permission, pinned Actions and narrow code
path triggers. It performs no ref, issue, PR or publication writes. Root owns
launching and any later integration with the completed main24 sources.
