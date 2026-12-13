# Discovery019: residual search with reserved hard queries

This candidate-only continuation targets the exact 1,670 primary H8 boards still unresolved after the fresh018 union. The separate prior premise covers 58,725 of 60,395 targets; the frozen primary source remains at its original 53,262 scope. All 1,670 residuals stay in the output domain, including the 100 triples containing both cells 20 and 100.

## Search schedule

The two passes retain the existing 512-query cap, 170-second worker deadline and 210-second process watchdog. Each pass reserves at most 16 queries for the hard pair. The query order starts with 16 distinct XY orbits chosen from the independently recomputed H6 priorities, then visits the other 1,570 targets in closure order, followed by the remaining hard targets. Once 16 hard attempts have been committed, the selector skips further hard queries for that pass. It terminates when no eligible unresolved target remains, while preserving every unsearched target as unknown.

The reserved representatives can try O8=24 and 104. Their minimum mask growth is 2 in pass one and 4 in pass two. Other search behavior retains the previous growth rule. All calls retain the 1.5-second native limit, 200,000-node limit and 3-second exact public-check budget. Public interruption is UNKNOWN. A changed deterministic Finder seed and 653 mask hints (34 new masks from018) guide proposals. There are **zero imported Coverage rows**: old masks cannot create coverage tokens or validity.

Reports add `hard_queries_this_pass` and `hard_query_cap_per_pass`. The hard count is committed atomically with its attempt journal record. A deadline can interrupt the final query before that commit, leaving the reported count lower by one; the actual selection still cannot exceed 16 in one pass. No report asserts that the reserved budget was exhausted.

## Admission and bounds

The public timer and probe/check/fsync/nonce admission code are byte-identical to018. Every current or replayed proposal receives fresh matching and public admission. Managed-process stop/reap behavior and export bounds are unchanged. Two passes with at most two admissions per query, including one conservative interrupted-query allowance per pass, permit at most `2 × 2 × (512 + 1) = 2,052` rows, below the 4,096 support cap. The attempt history remains at most 1,024 records. Positive records are capped at 512 bytes and attempt records at 2,048 bytes, fitting their existing 2 MiB journals. Public-UNKNOWN and each process log retain their 256 KiB caps.

All 28 runtime input bytes are pinned. The 23 shared runtime inputs and unchanged capacity-hint file were fetched and hash-checked at immutable checkpoint160, `63aec9277d1663a9e802a176516b78697b20453a`. The driver changes only package paths; the workflow changes paths and title. The complete worker delta is 18 explicit edits.

## Review and reproduction

`references.json` gives exact input blobs and both pure V8 APIs. `derive_seeds.js` reproduces the literal target mask, full query order, reserved orbit prefix and hint set. `audit_inputs.js` checks every runtime byte, replays all edits and the full unified diff, independently enumerates all 1,670 quiet boards and 847 XY orbits, and checks four quota/termination scenarios. The H6 priority census supplies 584 individual opportunities that would close 628 predecessor domains, conditionally on the other source premises. Python/native discovery has not been executed by this review.

The frozen blind receiver is prepared separately before any original019 output is accessed. Outputs remain candidate pools and bounded journals; no explicit large finite books are constructed. Saved UNKNOWN results are never permanent exclusions. This package claims no ordinary source completion or concrete Lean instance.
