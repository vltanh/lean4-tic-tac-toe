# Bounded primary H8 continuation from compact012

This proposal-only run keeps the exact 60,395 H8 targets used by discovery012. It imports 2,924 compact rows, then makes at most two passes of 288 Finder queries. Every admitted row is freshly checked against a current board through the public certificate checker and the nonce-bound coverage transaction. No prior selector or coverage bit is used for admission.

The actual frame is X8 containing {0,1,34,60,120}, O7={4,30,31,32,33,62,91}, with three variable X marks. Its full colex space has 234,136 boards. The literal 29,267-byte target mask is unchanged from012 (SHA256 474acb343879fb95b700883328a5263c6fc3f1c1b9ac088fdfeca8ceeb5aa829). The fixed X marks meet every O7-live line at most once, so none of these degree-three boards already wins.

## Compact input

The seed is the exact primary012_compaction001/candidates.json artifact, copied into seeds/compact_candidates.json. It contains 2,884 original012 rows and 40 additional XY images. The complete pool is closed under the first-two-axis swap. That map preserves all 109 winning lines and both fixed occupied sets.

The prior compaction performed fresh crossing-matching scans on the selected domain and preserved all 49,602 candidate-covered boards and the exact 10,793 unknown bits. Those are proposal diagnostics. This producer discards prior selectors and freshly replays all admissions. Its population-then-numeric-lexicographic import ordering has 2,924 rows, 377 distinct masks, and SHA256 89971c908b4d800ea8342ef083db10e1faceee5ff7f9a912090bed37ef53fa2c.

## Exact changes from012

review/worker_edits.json reconstructs the worker with six literal edits: description, seed path, unchanged-frame comment, compact seed loader, history cap 768 to 576, and query cap 384 to 288. The loader checks the exact frame, original pool identity, target-file identity, noncompletion flags and actual XY closure. It does not read diagnostic selector or unknown-bit data.

The public-check timer, nonce admission, fsynced journals, search loop, native options and process finalization are byte-identical to012. The driver changes only its workflow path. The workflow changes only014 identities and its description. changes_from012.diff exposes those exact changes. The search priorities remain 20/100/24/104, then 100/20/24/104.

## Bounds and diagnostics

The support cap remains 4,096. Starting with 2,924 imports, two passes of 288 queries, at most two admissions per query, and one conservative interrupted-query allowance per pass give at most 4,080 retained rows. The independent input audit bounds each positive journal event by 365 bytes and all positive events by 1,489,200 bytes, below its 2 MiB cap. Attempts retain at most 576 complete query records; an interrupted query may have fsynced a positive row before its attempt record.

Each worker has a 170-second outer deadline and a 3-second nested public-check limit, with a 30-second import slice. Finder calls use at most 1.5 seconds, 200,000 nodes, 200,000 local calls and 128 options. The driver allows 120 seconds / 384 MiB RSS for preparation and 210 seconds / 240 MiB process-group RSS for each worker. Process logs are capped at 256 KiB. The exporter retains at most 8 MiB of member bytes, 12 MiB of JSON and 4 MiB of gzip, using the unchanged diagnostic protocol.

Timeouts, unknown checks, failed imports and partial snapshots remain diagnostic. A completed candidate pool still requires a later cold source gate; this run supplies no complete source, ordinary opening or concrete Lean theorem.

## Reproduce the input audit

Load the exact raw texts identified by audit_refs.json and call auditCompanion014Inputs(u, refs) from audit_inputs.js with the pinned helpers. It independently checks the actual origin of all 2,924 rows, exact import ordering, target geometry, XY symmetry, all six worker edits, unchanged timer/admission blocks, resource arithmetic and the 28-file input roster. Its result is input_audit.json. The separate frozen compaction audit records the completed matching scans; this input audit performs no new local, public or native replay.

All 23 inherited runtime files were fetched at checkpoint147 and their actual bytes, SHA256 and Git blob identities matched the roster. review/basis_inputs.json records those reads. The five new runtime paths are worker.py, driver.py and the three seed files. The basis is b403faca1de5fb0ae5f719c560c620ca82d9d4b4. This package has not been launched by its author.
