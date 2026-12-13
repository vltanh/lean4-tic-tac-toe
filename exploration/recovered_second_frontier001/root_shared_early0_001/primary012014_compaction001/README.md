# Compact012/014 primary proposal union

This candidate-only input restores the full accumulated012/014 proposal coverage on the unchanged60,395 selected H8 boards. It supplies no local-game, ordinary-source or Lean validity.

The original3,540 and3,290 rows deduplicate to4,367. Exact XY closure adds47 rows. The unchanged primary012 matching kernel freshly scanned all60,395 actual boards against this4,414-row pool:51,812 matched and8,583 remained unknown. This exactly reproduces the union of the two original diagnostic coverage masks.

First-witness usage retained3,685 rows. A second full scan in descending usage order retained3,333; exact XY closure adds55, producing3,388 rows. Every final row is either an unchanged original012/014 value or its exact geometric XY image. The final residual scan checks all10,793 original012 unknowns, finding the same2,210 later successes and8,583 remaining unknowns.

The three retained scan stages record2,201,931 +938,582 +354,970 injective crossing-matching queries. Every positive records a selected row after a fresh actual-board matching check. The compact selector refers to those unchanged selected rows. No saved selector supplied the matching result, and no public local recurrence was replayed here.

The final selected-domain unknown mask is29,267 bytes with SHA256 c7a891930ea8b515c306b0423c0f012ee17513346988cebb51ff046b89379444. The worker-normalized import pool is250,226 bytes with SHA2564fbaa6df747e2c207e5b4a7ece1b1228fd0ee68d9147f3582b2c8595dd7b3b66 and396 distinct plane masks.

To reproduce, load the immutable original012/014 pools, unchanged target file and matching-kernel source from references.json. createPrimary012014Compactor authenticates those bytes and constructs the exact closed union. Run its scan method on the initial ranges. The frequency_order.json indices select the next row order; independently derive them from first-witness usage as finish.js does, then scan those rows on the frequency ranges. Build the final closed pool through finish.js's deterministic row-preserving selection and run scan(0,60395,true) on that pool. Finally call finishPrimary012014Compaction with the three scan results. All fourteen recorded scan files are preserved for exact comparison.

The suggested future160 queries per pass give a conservative support bound3388+2*2*(160+1)=4032 under the existing4096 cap.176 is the absolute maximum under that formula. The separate budget note recommends45-second import slices from the observed014 cursor and measured process times; it retains the170/210-second guards and fresh-public UNKNOWN behavior. This package creates no producer or workflow.
