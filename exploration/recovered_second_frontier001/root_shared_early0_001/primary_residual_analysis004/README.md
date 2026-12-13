# Repairs from the original017 donor pool

The frozen 1,752-row union supplies new donor masks for the 3,363-position residual. The planner examines 5,716,776 donor/target pairs, excluding the separate {20, 100} hard family. It ranks 97,032 possible single-cell repair groups by their effect on earlier H6 gaps and freezes the first 1,024 plans.

Eight bounded batches of 128 plans use the unchanged Hall-swap generator from repair002. They produce 16 positive proposals and no local UNKNOWN. The retained set already contains its XY mirrors, so the final pool also has 16 rows.

The separate auditor reconstructs every edit from the exact original donor, checks each row against an actual unresolved board, and freshly checks all five local games. It then scans every one of the 3,363 residual positions. Its 53,639 matching queries and 32,877 local states reproduce 26 new candidate bindings, leaving **3,337 unresolved**. Twenty-six distinct local games are checked.

The resulting candidate total is **57,058/60,395** when combined with the earlier, separate 53,262-position corpus. The new bindings remove the last primary candidate gap from 16 additional H6 starts: 3,687 are conditionally clear and 2,868 remain blocked. These counts do not establish completed earlier controllers.

Run the two APIs in references.json. The planner is deterministic; proposal generation is bounded and its timing records are diagnostic. The auditor uses the frozen proposal values and independently rechecks every positive and the complete residual census. No new native/public checker or original job-log endpoint is used. The primary3800 source, its domain and its producer remain unchanged.
