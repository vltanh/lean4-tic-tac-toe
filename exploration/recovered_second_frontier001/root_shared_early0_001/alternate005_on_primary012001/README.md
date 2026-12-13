# Existing alternate O7=34 rows on the 012 residual

The archived 210-row alternate005 pool covers **zero** of the 10,793 remaining primary012 boards. The scan independently rebuilt the actual alternate boards, tested all occupancy-eligible proposals and performed 23,562 crossing-matching queries. All 10,793 remain unknown.

This is consistent with the earlier adaptive router: 13,131 parents already switched to these alternate rows before the current 60,395-target primary domain was frozen. The current target mask excludes every prior alternate switch, and every current 012 unknown lies in the previous alternate residual.

## Actual alternate geometry

For each current variable triple, the primary continuation has fixed X={0,1,34,60,120}, O7={4,30,31,32,33,62,91}. The alternate continuation instead has fixed X={0,1,32,60,120}, O7={4,30,31,33,34,62,91}. Their union of fixed occupied cells is identical, so the colex variable list and index are identical; no X/O swap is treated as an isometry or validity proof.

Every current alternate board is quiet. Its O7-live maximum-X census is 305 with maximum 1, 8,922 with maximum 2, and 1,566 with maximum 3. There are no current fours or prior X wins. The underlying H7 board is also quiet, permitting the ordinary O7=34 counter route with forced X8=32. Its remaining child policy is still missing for all 10,793 boards in this particular donor pool.

##004 and005 lineage

The old 202-row counter34 corpus used by both 004 and 005 is archived 003 input 8c2d53dc. Its 206-row XY closure is entirely contained in 005's 210 rows. The 210-row pool is itself XY-closed, so adding those old rows or their XY images provides no new proposals.

004's own solved candidate frame is a different H9 continuation: it fixes X90, follows O7=32/X8=34/O8=40, and contains 109 degree-one children. The current primary targets exclude X90 and the requested alternate route plays O7=34. That H9 family is not an immediate H8 provider for these boards. Retargeting its masks would require new candidate work and fresh local checks.

## Reproduce and limits

references.json pins all raw inputs, helpers and two entry points. screen.js reproduces screen_result.json, including exact target lineage, all actual geometry and fresh crossing checks. lineage.js reproduces lineage_result.json and verifies the 202→206→210 inclusion.

Local mini-games, native/public runtime and source validity are not adopted or replayed. No workflow was created, no ref moved, and no original 014 output or new Actions log was read. Existing alternate policies do not reduce the primary workload; any gain from this orientation requires new policies.
