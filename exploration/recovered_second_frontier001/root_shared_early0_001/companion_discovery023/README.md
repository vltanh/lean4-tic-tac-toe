# Discovery023: grown-mask retries on the regular residual

This package performs bounded candidate discovery. The output domain has 390 unresolved H8 boards: 290 regular targets are queried and 100 hard targets containing both 20 and 100 remain explicit holdouts. Fresh admissions may incidentally cover holdouts; the unknown partition always follows the current coverage table.

## Exact premises

The preceding union separates 59,975 accepted primary positions from 30 additional candidate hits. Those 30 still require a separate cold Source005 gate. Its exact residual mask is SHA256 c6e08f2a2e693eaf666bf5b24a4c8af6a39559dbe461d4d04999b01671c20c70 in the unchanged 234,136-index colex universe. No earlier coverage rows or selectors are imported.

The worker receives 696 untrusted Finder masks, including four new masks from Discovery022. A bounded sidecar carries 1,849 cumulative query counters for the remaining 290 regular targets. The derivation reconstructs it from the prior 919-counter sidecar and all 1,024 current Discovery022 journal records. Historical UNKNOWN results guide scheduling; they do not exclude future queries or supply validity. Historical records are not copied into the current journal.

## Deliberate query change

Discovery022 made no queries to replies 20 or 100. On each target's first uncovered visit in each current pass, this worker retries a legal 20/100 reply with growth 8 using the new masks. Pass 1 prefers 20 and pass 2 prefers 100. If that endpoint is occupied, the other legal endpoint is used. Later visits resume the inherited untried-reply schedule. Finder seeds are 3011 + 607 * pass.

The first two priorities, 4890 and 114887, receive replies 100 and 20 respectively. Candidate hits there could finish the conditional H5 continuations 39 and 59. The endpoint retry count is committed with its attempt record and is at most min(290, queries_this_pass). An interruption never implies that every planned retry ran.

Every positive still passes the unchanged current-board native/public checks and fsync/nonce commit. The public timer and admission blocks are byte-identical to Discovery022.

## Lifecycle and bounds

Preparation and two counter32 passes run as three isolated managed processes. Each pass retains 512 queries, 1.5 seconds per native query, 200,000 local-call/node limits, 3 seconds per public check, 170 seconds including replay and search, a 210-second watchdog and 245,760 KiB process-group RSS. Preparation retains 120 seconds and 393,216 KiB. Each process group is stopped and reaped before the next process or export. Driver and workflow changes are paths only.

Zero imports, two possible admissions per query and one conservative interrupted query per pass give 2 * 2 * (512 + 1) = 2,052 rows, below 4,096. The current attempt journal has at most 1,024 records of 2,048 bytes each, within 2 MiB. At 512 bytes per positive record, 2,052 records need at most 1,050,624 bytes. Public UNKNOWN and process logs retain 256 KiB caps. Reached limits yield partial or diagnostic results. Export retains the 64-file, 2 MiB/member, 8 MiB raw total, 12 MiB JSON, 4 MiB gzip and 6 MiB base64 bounds. No finite books are expanded.

The author audit checks all 29 runtime pins, 23 immutable checkpoint168 paths, the exact 34-group/35-replacement worker port, path-only driver/workflow changes, 390 quiet targets and 201 XY orbits. It checks cap, only-hard-unknown, all-covered, incidental hard coverage, pass reset and interrupted-attempt accounting. It executes no Python, native code or public certificates. Blind recovery must freeze before original output access.
