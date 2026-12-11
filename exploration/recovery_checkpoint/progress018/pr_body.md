## Goal and status

Resolve ordinary 5 × 5 × 5 tic-tac-toe with checked defensive certificates and Lean formalization.

**The empty-board outcome remains unresolved. No entire first-move class is complete.** The exact completed inventory is now **52,749 fourth positions and 544 third positions**, including 425 thirds with O3=91. These are specified continuations, not a percentage of the full game. See the [current frontier](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/ordinary-five-cube/ordinary-5x5x5/CURRENT_FRONTIER.md).

## Latest: the complete owned124 family and its opening lifts

The [owned124 controller](https://github.com/vltanh/lean4-tic-tac-toe/tree/research/ordinary-five-cube/ordinary-5x5x5/owned124_controller) defends all **6,903 fifth positions containing {1,120,124} against O4={0,33,62,91}**. This completes the complementary family to the earlier 266,916 fifths with 124 free.

| Component | Complete checked scope |
|---|---|
| Two primary sources | 233,764 pure positions in each source |
| Early104 source | 246,902 nonwinning arrivals, including 55 complete finite books |
| Selected104 and prior-entry adapters | 32 finite sources and exact continuation interfaces for 145 earlier fifths |
| Ordinary fifth composition | All 6,903 starts, 751,755 canonical fifth/sixth histories, 259,977 distinct sixth boards and 41,471 forced continuations; 42,458 fresh distinct actual or virtual pure-certificate checks |
| Opening lifts | 273,819 canonical fifth starts, 902,304 transported fourth/fifth histories, 226,980 histories through earlier fourth sources and 16,065 new third/fourth bindings |

The [opening controller](https://github.com/vltanh/lean4-tic-tac-toe/tree/research/ordinary-five-cube/ordinary-5x5x5/owned124_openings) verifies all 192 line automorphisms and the 24 preserving O3={33,62,91}. Exact symmetry closure adds **6,922 fourths and 135 thirds**, preserving every earlier policy. Both the fifth-family and opening receipts were regenerated in the publication tree; their semantic results exactly match the independent research replays.

The seven known complete second-X choices after X1=1/O1=62 remain **{0,4,37,57,67,87,121}**. No new complete second-position class is claimed by this increment.

## Earlier completed work retained in this PR

The [last4 controller](https://github.com/vltanh/lean4-tic-tac-toe/tree/research/ordinary-five-cube/ordinary-5x5x5/last4_controller) completes X3={0,1,4}, O2={33,62}, with O3=3. Together with the earlier 120-third O3=4 route, the [second-position adapter](https://github.com/vltanh/lean4-tic-tac-toe/tree/research/ordinary-five-cube/ordinary-5x5x5/second0_openings) completes X2=0/O2=33 and X2=4/O2=93 after X1=1/O1=62. Its 242 third entries and 28,798 fourth interfaces remain part of the current union.

The earlier primary, compact, isolated and early104 source packages and their complete ordinary compositions are preserved. Their individual READMEs record their exact domains, finite reply books, handoff bounds where applicable, and full replay commands.

## Proof boundary

These concrete archives and opening compositions are **external Python/C++ certificate proofs**, with exact executable and data pins. They are not new kernel-checked Lean instances of those archives.

Lean supplies four small corner guards, the take31 post-block book, the counter81 collision source and `FiveCube.CounterDefense.two_endpoint_nonloss_of_books`. The generic theorem handles equal-preview recursion by finite-board rank. Concrete source books remain explicit premises. The new ordinary counter compositions make no uniform early permanent-handoff claim.

Default source constructors require completed receipts. Discovery coverage and conditional census output cannot substitute for them. Virtual source policies continue through virtual O lines; ordinary wins are recognized only on the actual board, and draws only on full boards.

## Validation

Current head: `f7232aa80ceda17f7f09c7cc878d995440cc6618`. The proof files are identical to milestone commit `b63275f85c977d9142af619653bf239d17f45e4d`; the follow-up changes only the provider job output path.

All new source, provider, fifth-composition and opening-lift gates passed locally in the canonical publication tree. The opening replay uses fresh subprocesses for large source groups, binds every phase to the same current inputs, and retains the 512 MiB address-space and 384 MiB RSS limits. Saved phase results are never accepted.

The [new seven-job workflow](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/ordinary-five-cube/.github/workflows/owned124_composition.yml) regenerates and byte-compares the primary, early104, selected104, prior-entry, ordinary-provider, full-fifth and opening receipts. The milestone commit triggered 29 CI jobs. The provider proof finished but its final log message rejected the external temporary-file path; the workflow now writes that receipt inside the checkout. All 29 CI jobs are rerunning at the new head. Results are pending; the preceding public head passed all 22 then-existing jobs.

After the completed source receipts are present, replay the final new compositions from the repository root:

```sh
python3 -B -u ordinary-5x5x5/owned124_controller/verify_strategy.py --output /tmp/owned124-composition.json
python3 -B -u ordinary-5x5x5/owned124_openings/verify.py --report /tmp/owned124-openings.json
```

Package READMEs and the workflow list every independent source replay and deterministic receipt comparison.

## Remaining work

The separate third **X3={1,91,120}, O2={33,62}** remains necessary for completing the second-X=120 route. Its source and forced-interception constructions are in progress. The other unresolved second choices, full first-move classes, concrete Lean formalizations and final empty-board composition remain outstanding.

Bounded search misses remain **UNKNOWN**. Capacity obstructions exclude only the stated certificate format. This PR remains open; no empty-board solution is claimed.
