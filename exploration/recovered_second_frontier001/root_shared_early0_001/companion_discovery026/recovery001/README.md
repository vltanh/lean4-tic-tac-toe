# Discovery026 independent candidate receiver

The receiver is frozen against producer 80f3e898905f972f1b7d6ea9d4c437792707c19d and authority 4dcdb80d2a818632bdbe60d479dccb4e2e6723fb. It preserves candidate proposals and authenticated original bytes. It does not establish an ordinary source, whole-opening completion, a concrete Lean instance, or fresh native/public certificate validity.

## Exact contract

| Quantity | Required value |
| --- | ---: |
| Residual output targets | 170 |
| Regular query targets | 70 |
| Hard targets required to remain unknown | 100 |
| Committed queries per pass | at most 70 |
| Passes / current attempt records | 2 / at most 140 |
| Positive journal rows and retained support rows | at most 284 |
| Finder hint masks | 1,943 |
| Finder seeds | 1,513 and 2,324 |
| Historical attempts / distinct replies / repeats | 1,513 / 1,111 / 402 |
| Prior Coverage imports | 0 |

The separately accepted primary total is 60,225 of 60,395, including Source008's 34 positions. These are external premises; the receiver imports no old Coverage rows or certificate validity.

Every current query uses the unique legal endpoint 20 or 100, growth 8, once per target per pass. Every retained support adds one of those endpoint O moves. The XY transform swaps those endpoints and preserves the frame. A hard X board already contains both endpoints, so no current support can cover any of the 100 hard targets. Consequently clean intake remains partial_candidate_pools even when all 70 regular targets have candidate coverage. Any hard coverage or complete 170-target claim is rejected.

The consumer parses bounded complete attempt-journal lines and checks strict duplicate-key JSON, sorted outer keys, exact current frame and regular X board, legal endpoint reply, growth, pass ordering and target/pass uniqueness. It also checks the native statistic shape. Python floating-point spellings are preserved. Clean pass-two report counters must match committed current attempts. A budget stop may admit a positive row before its attempt commits; the four-row interrupted allowance across both passes remains available. Positive journal content is byte/row bounded, without game-witness replay.

The original process bounds remain unchanged: 120 seconds and 393,216 KiB for preparation, 210 seconds and 245,760 KiB for each worker process group. Missing files, torn journals, failed or unreaped processes, an unfinished journal replay, and pass-one snapshots remain diagnostic. The decoder rejects a wrong observed numeric source identity before inflation.

## Validation

The final 150-case suite passed in full, plus three synthetic numeric-binding cases. Tests include two genuinely compressed decoder-to-consumer positive paths (0 covered / 170 unknown and 70 covered / 100 unknown), stored-DEFLATE/BOM/timestamp framing, all 140 current attempt slots, 284 retained-row shapes, malformed and duplicated current records, hard-domain rejection, interrupted admission, stale scope and seed values, diagnostics, hash/CRC/length corruption, allocation bounds, and pre-inflate identity rejection.

Synthetic rows use shape-only masks. They are not game witnesses. There was no original discovery026 output read.

The exact production port from receiver025 contains 49 edit groups and 95 replacements over decode.js and consume.js. The fixture/framing/identity helper port contains 24 groups and 29 replacements over three files. Both ports replay exactly. The producer's independent input audit was reproduced byte-exactly from its frozen raw references.

The first receiver freeze was superseded during compatibility review because whole-event JavaScript reserialization can disagree with Python JSON float spelling. The final freeze fbed582dfc19146e73934d0796b16ceccac8e799 records that lineage and precedes the extended 150-case execution. Explicit 1e-05 and 1.0 journal probes pass. Final production bytes were unchanged through those tests.

## Replay and actual source binding

refs.json gives all immutable code, data, utility and helper pins and exact APIs. The only production references are targets, schedule and source_binding. Its default binding is deliberately synthetic and must not be used for an actual source.

Before reading any original discovery026 output, the root must freeze an external binding with exactly four keys: format, inputs, output and source. Its format is COMPANION-DISCOVERY026-RECOVERY-SOURCE-BINDING-V1. inputs is the exact authority bytes/SHA256 pair. source has positive numeric run_id, job_id and run_attempt, the exact forty-hex head_sha, and workflow_path .github/workflows/companion_discovery026.yml. output is the producer prefix followed by /runs/actions-RUN-ATTEMPT. The observed job metadata must match all five source fields and have completed status.

Replace only refs.source_binding with those frozen actual bytes, then run testCompanion026ActualBinding with its externally pinned bytes/SHA256. Its three cases use synthetic outputs; they do not read original data or change production. Root owns actual original retrieval and any subsequent candidate admission.

No workflow, ref or PR was changed. Fresh ordinary-source acceptance remains a separate full gate.
