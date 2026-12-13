## Goal and current status

Resolve ordinary **5 × 5 × 5 tic-tac-toe** with checked strategies and Lean formalization.

**The empty-board outcome remains unresolved. No entire first-move class or concrete Lean instance is complete.** PR #3 stays open.

The [published opening frontier](https://github.com/vltanh/lean4-tic-tac-toe/blob/e0434aa29996b9a4b6d7f8a09c3a5b4ef21f584b/ordinary-5x5x5/CURRENT_FRONTIER.md) contains 12 complete second-X continuations after X1=1/O1=62, 659 thirds under fixed O2={33,62}, and 52,749 fourths under standard O3={33,62,91}, including 425 complete thirds with O3=91. These are specified continuations, not a percentage of the full game. The public PR head remains `e0434aa29996b9a4b6d7f8a09c3a5b4ef21f584b`; new research evidence is preserved on `research/five-cube-recovery-checkpoint`.

## Accepted local sources

These completed producer gates and independent recoveries concern the exact stated domains. They do not constitute the full opening result or a concrete Lean proof.

| Source | Accepted scope |
| --- | --- |
| Main60 ordinary H7 | 7,160,234 required starts: 7,157,109 direct and 3,125 finite; 3,235 finite nodes and 358,865 callbacks. |
| Main60 ordinary H6 | 253,416 starts and 28,636,008 first interfaces, composed with the completed H7 child. |
| Narrow force30 free-O7 source and H6 controller | 6,441 H7 starts, including the finite exception; 114 H6 starts and 12,882 first interfaces. |
| Narrow90 ordinary H6 controller | 114 starts, 12,882 first interfaces and 222 finite callbacks; all 32 full-play fixtures ended in actual O wins. |
| Broad O6=30 direct ordinary H7 | **186,095 selected starts**, 1,651 retained supports and 45 authenticated default inputs. All 60,810 positions outside the literal domain are rejected. |
| Additional ordinary H6 controller | **341 starts and 38,533 legal first interfaces**, with 55 authenticated default inputs; all 32 full-play fixtures ended in actual O wins. |
| Literal forced H7 source | **26 starts, 28 finite nodes and 3,104 callbacks**, with 65 authenticated default inputs; 757 full-play fixtures ended in 754 O wins and 3 draws. |
| Additional literal forced H7 source | **22 starts, 139 finite nodes and 15,195 callbacks**, with 63 authenticated default inputs; 688 full-play fixtures ended in 685 O wins and 3 draws. |
| Alternate O7=34 counter source | **362 starts and 40,182 interfaces**, with 39,820 immediate O wins, 362 pure handoffs and 41 authenticated default inputs; all 70 ordinary fixtures ended in O wins. |

The [checkpoint 141 record](https://github.com/vltanh/lean4-tic-tac-toe/blob/e04e001fc63aadad89801c7fa9ca359be5f148ed/exploration/recovery_checkpoint/progress141/STATUS.md) preserves the latest accepted narrow90 result and original discovery 007/008 outputs. Earlier accepted-source details and immutable evidence links remain in the [archived progress record](https://github.com/vltanh/lean4-tic-tac-toe/blob/5bc9589fcb2e31be7564d6cdfc93e60d45176288/exploration/recovery_checkpoint/progress142/PR_BODY.md).

## Current work: checkpoint 153

**Both cold sources are accepted.** Their completed scopes are included in the table above.

The [22-book run](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49111088073) completed all 26 managed phases normally in 620.129 seconds. The frozen [independent recovery](https://github.com/vltanh/lean4-tic-tac-toe/blob/6e6d6e4331adbb8773012c6dd7704197a9d64fc4/exploration/recovered_second_frontier001/root_shared_early0_001/forced_h7_finite_source002/recovery001/independent_recovery.json) accepts the exact 22-root domain: **139 finite nodes, 15,195 callbacks and 15,078 terminals**, comprising 2,442 pure leaves and 12,636 actual O wins. All 21 original book values and the whole-tree XY construction of parent 753 are checked. All 688 ordinary full-game fixtures completed: **685 OWIN and three DRAW**. The actual explicit and no-argument default constructors passed with 62 and 63 inputs.

The [362-position run](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49111088063) also completed normally. Its frozen [independent recovery](https://github.com/vltanh/lean4-tic-tac-toe/blob/6e6d6e4331adbb8773012c6dd7704197a9d64fc4/exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_counter362_h7_source001/recovery001/independent_recovery.json) accepts all **40,182 actual X8 interfaces**, including 39,820 immediate O wins and 362 pure handoffs. The cold gate freshly checked all selected matching bindings, all public certificates and all runtime interfaces. Seventy full-board virtual fixtures retained actual ordinary stopping; all 70 ordinary games ended in O wins. The actual no-argument default binds 41 inputs.

Each original log was retrieved once, after the immutable numeric binding and three actual-binding tests. All **77 original files (1,336,454 bytes)** and **77 original gzip objects (243,834 bytes)** are preserved with exact text and staged-base64 readbacks, together with both receipts, manifests and accepted default maps.

**The remaining four forced parents now have complete candidate books.** Their [frozen packet](https://github.com/vltanh/lean4-tic-tac-toe/blob/6e6d6e4331adbb8773012c6dd7704197a9d64fc4/exploration/recovered_second_frontier001/root_shared_early0_001/forced_h7_finite_source003/candidates/delivery.json) covers parents 39460, 122063, 124058 and 169583: 36 nodes, 3,932 callbacks and 3,900 leaves, comprising 444 pure leaves and 3,456 actual O wins. All 148 distinct local rows and 444 actual matchings pass the recorded candidate audit. Every retained H8 row and repaired H9 row has an explicit origin. Their own cold source003 gate is being prepared. Thus 48 of the 52 forced parents have accepted local sources, and the final four have complete candidates awaiting validation.

**The primary candidate union improves to 53,262/60,395, leaving 7,133 unresolved.** The [incremental audit](https://github.com/vltanh/lean4-tic-tac-toe/blob/6e6d6e4331adbb8773012c6dd7704197a9d64fc4/exploration/recovered_second_frontier001/root_shared_early0_001/primary012014016_union001/audit.json) retains the prior checked 51,812-position coverage and adds 1,450 literal matching witnesses from search016. It performs 4,115,869 fresh matching queries on the prior residual. The frozen union has 3,912 rows; source validity is not inherited.

Correction to checkpoint 152: the final016 report's public_check_unknowns=12 is a per-pass counter. Its ten donor timeouts and two query timeouts remain explicit. UNKNOWN results supply no admissions.

## Remaining work

Checkpoint 153 adds **210 files in two commits** and triggers no new workflow. The public PR head and published opening frontier remain unchanged.

The retiming44 core and gate are preserved and reviewed. Root reproduced all 4,972 first interfaces, their exact 4,928/2/20/22 child partition and the 88-fixture plan. The final accepted22 dependency is now available; final authority, restoration, receiver and cold validation are next.

Source003 will validate the final four forced-parent books. Discovery017 is being prepared to search the literal 7,133-position residual using prior masks as untrusted hints, while retaining earlier coverage separately.

No full H6 router, first-move class or concrete Lean instance is complete. **This PR does not claim the ordinary empty-board result.**
