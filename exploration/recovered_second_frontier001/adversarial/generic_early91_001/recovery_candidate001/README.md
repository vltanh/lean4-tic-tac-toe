# Shared early91 main24 candidate recovery

This is a new, isolated discovery specialization made from checkpoint
5279888b1570ea6da9961609257b2dcfebdc423f. It is not a recovery of the unavailable
main24 v3/v4 worker bytes and does not change the frozen source proof.

## Durable inputs

The authenticated 72-file archive contains the complete pass048 candidate
snapshot and shadow001's 64 partial parents. The main snapshot has 17,283
original allocation rows and reports 6,555,318 covered states. Rebuilding those
rows from empty must reproduce the same boolean candidate coverage.

The mathematical main24 scope is 7,160,245 raw X7 roots, excluding exactly
123 actual X wins and 18,984 delegated carrier roots. All 7,141,138 other roots,
including 4,770 outside fours and 120 quiet forks, remain source duties.

The five smaller pure sources and their receipts are independently durable.
The later 24,430-original recovery gzip, later quiet journals, and the five
completed fork-policy payloads were not captured by this checkpoint. They must
not be described as recovered.

## Preparation and preflight

Run from the repository root with Python 3.11 and g++ available. Place this
package at:
exploration/recovered_second_frontier001/adversarial/generic_early91_001/recovery_candidate001

No package initializer should be added to its ancestors.

    TASK_MAIN24=exploration/recovered_second_frontier001/adversarial/generic_early91_001/recovery_candidate001
    python3 -B -u "$TASK_MAIN24/prepare.py"
    python3 -B -u "$TASK_MAIN24/preflight.py" --report "$TASK_MAIN24/preflight001.json"

Preparation authenticates every donor Git blob, the frozen independent proof
domain, the archive manifest and every archive member. It only creates missing
exact archived files and a new candidate subdirectory. Existing differing
files are rejected. Python outputs are parsed before writing.

Preflight compiles the specialized native kernel, compares all native flags
against independently regenerated proof-domain flags, rebuilds all original
rows from empty, and compares the resulting boolean coverage diagnostically
with the archived snapshot. It also freshly checks a covered quiet root,
outside-four root and fork root with the public checker.

Neither step turns historical local games or selectors into a source premise.
A separate complete cold source gate remains mandatory.

## One bounded discovery pass

    python3 -B -u "$TASK_MAIN24/run_bounded.py" \
      --preflight "$TASK_MAIN24/preflight001.json" \
      --output "$TASK_MAIN24/quiet001" \
      --export "$TASK_MAIN24/export001" \
      --rounds 3 --queries 1024 --kind quiet \
      --seed 9101 --axes 1 0 2 \
      --preferred 83 43 41 81 119 40 87 120 \
      --per-query 0.75 --options 128 --growth 0 \
      --local-calls 500000 --emit-originals

Each round has at most 1,024 native queries, a separate 600-second original
reconstruction allowance and a 170-second search allowance. New originals are
freshly checked both at the queried board and at a newly matched native
witness before the original journal is fsynced and the native nonce committed.
All failed bounded searches remain UNKNOWN.

The quiet, four and fork scheduling classes are disjoint. Independent remote
jobs can use separate output directories, seeds and axis orders. Reuse the
same output directory only with unchanged input/code pins. Use a new export
directory on every supervisor invocation.

The supervisor exports a lossless archive, exact file hashes and the complete
new-original journal. Optional log output supplies the same compressed journal
as base64 chunks. A partial final line after a killed process is retained in
the archive and omitted explicitly from the text export.

## Actions boundary

A workflow needs only contents: read. It should use immutable checkout/action
references, run preparation and preflight before search, and upload the export
directory even on failure. No script changes a Git ref, pushes a branch,
publishes a source or installs a completed receipt. A first three-round job
fits a 60-minute job ceiling even if every per-round reconstruction and search
allowance is exhausted.

Future source normalization must freshly validate the complete final source
and retain an exact zero/finite partition. Discovery output remains candidate
data until that independent cold gate passes.
