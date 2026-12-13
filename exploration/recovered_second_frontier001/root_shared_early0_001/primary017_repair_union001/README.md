# Original017 and Hall repair union

The recovered discovery017 candidates and the two separate repair pools form 1,752 distinct rows, already closed under XY symmetry. Fresh matching across every one of the frozen 7,133 targets gives:

| Candidate evidence | Covered targets |
|---|---:|
| Original017 | 3,251 |
| Original50 plus cumulative508 repair rows | 1,196 |
| Overlap | 677 |
| Additional repairs beyond017 | 519 |
| Combined union | 3,770 |
| Remaining | 3,363 |

The independent derivation reproduces original017's entire saved residual mask exactly. It performs 10,065,844 matching queries. The cumulative508 repairs cover 1,098 of the original 7,133 targets, including 12 also covered by the original50; this agrees with their prior 1,086 gains on the smaller 7,023-target domain.

The new residual has 1,701 XY orbits and remains quiet: its live-X maxima are 74 boards at 1, 2,592 at 2, and 697 at 3. Its 29,267-byte mask SHA256 is `7babdb66569fb44164c4d6aef17116721361f29b357f4380558a7fa5f486bd5b`.

Use `derivePrimary017RepairUnion(u,refs)` with the exact raw inputs in `references.json`. The union retains original source-row ordinals and XY provenance. Saved discovery selectors supply no validity; all selected targets are freshly matched. No new native/public certificate checker was executed.

Adding these 3,770 candidate targets to the separate prior 53,262-board corpus gives 57,032 of 60,395 candidate-covered boards. This arithmetic does not validate either corpus. The existing primary3800 cold source and discovery017's frozen producer/receiver remain unchanged. The original017 candidate file was read from its immutable Git blob; no job-log endpoint was retrieved.
