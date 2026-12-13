# Recovered012 primary H8 proposal compaction

The compact pool has 2,924 rows, down from 3,540, and is closed under the exact first-two-axis swap. It preserves all 49,602 covered boards and the exact 10,793 unknown bits on the same 60,395 targets. No source validity is adopted.

The original full scan freshly checked every positive crossing witness and retained 3,112 rows. A second full scan, ordering those rows by descending selected-witness frequency and then original index, retained 2,884 rows. Adding absent XY images gives 2,924. All 10,793 previous unknown boards were freshly checked against that closed pool; none became covered. Positive witnesses transfer by exact row identity.

candidates.json contains canonical sorted rows and their zero-based original indices plus an XY flag. selector.json has 60,395 uint32 little-endian tokens aligned with ascending set bits of the target mask. Zero means UNKNOWN. These selectors are diagnostic and must not bypass fresh native/public admission.

The 4,096-row cap leaves 1,172 slots. Two passes of 288 queries, two admissions per query, and one extra interrupted query per pass conservatively yield at most 4,080 rows. Keep existing process, public-check and journal bounds.

## Reproduce

Use the pinned helper and raw inputs in references.json. Create the scanner with createPrimary012Compactor(u,poolText,targetText). Scan the listed original_ranges with scan(start,end,false). Decode tokens, count original row uses, and sort used row indices by descending frequency then ascending index.

Create another scanner with those rows as its fourth argument. Scan frequency_ranges. Retain its used rows in frequency order; append absent images using scanner.swapped(row), originals first. Create a third scanner for this closed pool and call scan(0,60395,true), obtaining 10,793 zero tokens.

Pass the original and frequency batch arrays and that last result to finishPrimary012Compaction(u,createPrimary012Compactor,poolText,targetText,originalBatches,frequencyBatches,closedUnknown). Its candidate, selector and audit encode to the delivered files with u.encoded.

No native/public replay, new original Actions log retrieval, or cold source verification occurs here.
