# Main60 candidate continuation 003

This package continues bounded discovery. It does not issue a source receipt.

## Exact starting point

The immutable continuation checkpoint is
`b0e2c64be5a6921c3cdcffbdfc80ebdbce0a9fe8`. The unchanged candidate worker and
engine come from checkpoint 041. The source proof remains separate and frozen.

The input joins 10,295 original records from 041, 1,429 from the first Actions
run and 3,413 from the second run: **15,137 distinct original rows**. It also
preserves 5,026 original attempts plus 3,828 second-run attempts. Exact combined
byte counts and hashes are in `baseline_inputs.json`.

Before search, each job must reconstruct coverage from these original rows
using the unchanged native matcher. The required baseline is **6,672,833**
candidate states, leaving 483,123 quiet, 4,240 four and 38 fork roots; the
11 genuine X wins remain excluded. No stored bitmap is imported.

## Preflight boundary

The exact successful candidate preflight 002 is authenticated. Its old
`copied_inputs.json` bytes are reproduced in memory; all other available
immutable inputs are checked. The old `fresh_geometry.json` output is
explicitly recorded as a historical artifact and need not be present.
This is not described as a new full source-geometry replay.

The new preflight still freshly rebuilds the native classifications and all
candidate coverage, checks the exact exclusions and remaining counts, and
publicly verifies one actual retained quiet, four and fork certificate.
Every newly admitted worker row retains the unchanged actual-board public
check before journal fsync and native commit. Prior local games are not
silently replayed or adopted as a new theorem.

## Bounded jobs

Two isolated jobs use axes `0,2,1` and `2,1,0` first, with distinct seeds.
Each requests up to 16 rounds, each bounded by 170 search seconds,
600 reconstruction seconds, 1,024 queries and a 900-second outer timeout.
Growth 8, options 256, 300,000 local calls and the one-second query cap are
unchanged. An overall 5,100-second run budget reserves space for a whole worker,
cleanup and export; it may stop before 16 rounds. Each Actions job is capped at
120 minutes.

The copied managed-child helper defers signals only during handle registration
and cleanup. Children are killed/reaped before final journal export. A small
isolated signal preflight tests registration and wait interruption.

## Recovery outputs

After every stopped worker, complete appended positive and attempt records are
written as deterministic gzip files and printed with exact prefix/interval
hashes. A partial last record is retained separately and never accepted.

The final artifact includes both full raw journals, the latest candidate
snapshot, provenance, preflight, run lease and incremental exports. Full
newline-complete journals and exact new suffixes are also gzip/base64 encoded
in the job log. Full raw files remain an always-uploaded backup if normal export
fails. Every output remains candidate-only, with UNKNOWN attempts preserved.

A complete main60 source claim requires the independent cold source gate,
including fresh original local games and every required actual matching.
