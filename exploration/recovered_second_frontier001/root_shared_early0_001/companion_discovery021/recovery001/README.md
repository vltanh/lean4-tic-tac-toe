# Blind recovery for discovery021

This receiver is frozen before any original discovery021 output is accessed. It is a narrow port of the reviewed discovery020 receiver: the input roster, source paths, target mask and counts change, while framing, byte bounds, process accounting, current-candidate metadata and diagnostic classifications remain unchanged.

The exact output scope is 476 selected H8 boards: 376 regular query targets and 100 held-out hard targets. Both query masks are recomputed from actual colex boards. The hard query cap remains zero, but incidental hard coverage from a current regular admission is preserved. The 59,919 prior candidate-covered boards remain separate and supply no current validity. The 684 Finder masks are hints only; import count and cursor must remain zero.

## Source binding and API

Before one original-log read, root must freeze an external JSON binding with exactly format, inputs, output and source keys. Its format is COMPANION-DISCOVERY021-RECOVERY-SOURCE-BINDING-V1. The inputs pin is the exact 8,266-byte producer roster with SHA256 8a92676c61ca726d57deb4431f7b2237413e9d5837d5bd30ce948c3074e85179. The source has positive numeric run_id, job_id and run_attempt, the exact head_sha and workflow_path. The output is the original companion_discovery021/runs/actions-RUN-ATTEMPT path.

Raw refs are exactly {source_binding, targets}. Evaluate decodeCompanion021(log,u,refs,observed), then pass its unchanged result to checkCompanion021Candidates(decoded,u,refs,observed). Observed metadata must include the exact source fields and a completed job status/conclusion. The decoder returns the external binding pin. The synthetic binding in this packet is test data only and must be replaced with the independently frozen original binding.

The external-binding helper runs three synthetic cases against whichever binding root supplies: complete metadata, all unknown, and wrong job rejected before inflate. It does not access Actions.

## Bounds and meaning

Original limits remain 8 MiB log, 4 MiB gzip, 12 MiB envelope, 8 MiB members, 2 MiB per member and at most 64 transport members. The candidate consumer admits only the 13 documented names, at most 2,052 retained rows and bounded journals. It checks exact process limits and stopped-child accounting. Interrupted, missing, skipped, failed-process or torn-journal evidence stays diagnostic.

A candidate-pool classification authenticates original bytes and producer metadata. It never certifies local games, matching, an ordinary strategy, an opening result or a Lean theorem. The consumer explicitly records that query journals and native/public certificates are not replayed.

## Reproduction evidence

The exact seven-file port has 44 substitution groups and 73 replacements. All 71 inherited and repair-focused synthetic cases passed, including a full stored-gzip decode/consumer pipeline, empty-member handling, preinflate bounds, hard-query exclusion, truthful unknown partitions and stale discovery020 counts. The separate three-case binding helper also passed on synthetic numeric IDs. No original discovery021 output was read, and no Python/native execution is claimed.
