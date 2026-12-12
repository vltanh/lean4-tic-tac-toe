## Goal and status

Resolve ordinary 5 × 5 × 5 tic-tac-toe with checked defensive certificates and Lean formalization.

**The empty-board outcome remains unresolved. No entire first-move class is complete.** The completed fixed-O2={33,62} inventory now contains **545 thirds**, including 425 with O3=91. The standard-O3={33,62,91} inventory remains **52,749 fourths**. These are specified continuations, not a percentage of the full game. See the [current frontier](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/ordinary-five-cube/ordinary-5x5x5/CURRENT_FRONTIER.md).

## Latest: third {1,91,120} and second choices 120 and 124

The [new ordinary controller](https://github.com/vltanh/lean4-tic-tac-toe/tree/research/ordinary-five-cube/ordinary-5x5x5/recovered_third_1_91_120) completes X3={1,91,120}, O2={33,62}, with **O3=31**. It plays O4=124 if X4=0 and O4=0 otherwise, then enters one of three completed ordinary continuations.

| Component | Complete checked scope |
|---|---|
| Normal prefix | 6,786 fifth starts; 780,390 sixth calls, 753,710 seventh bindings and 4,662 finite callbacks |
| Owned124 and early0 | All 117 fifth starts in each exceptional branch |
| Third composition | All 119 fourth entries, 13,923 fourth/fifth histories and 7,020 distinct source fifths |
| Earlier fourth interfaces | All 7,140 fourths containing {1,120}, against O3={33,62,91}, using completed public source theorems |
| Second composition | All 242 third entries and 28,798 fourth interfaces in the two orientations; six fresh paired full-board draws |

This completes **X2=120/O2=33** and **X2=124/O2=93**, after X1=1/O1=62. The nine known complete second-X choices are now **{0,4,37,57,67,87,120,121,124}**. The 114 other legal second choices remain outside this complete inventory.

The earlier owned124, last4, second0, primary and compact source results are retained. Their package READMEs and the frontier record their exact scopes.

## Proof boundary

The concrete source archives and compositions are **external Python/C++ certificate proofs**, with exact executable and data hashes. They are not newly kernel-checked Lean instances. Lean supplies the existing small guards and the generic theorem `FiveCube.CounterDefense.two_endpoint_nonloss_of_books`; the concrete source contracts remain explicit premises.

Default constructors require completed receipts and current input hashes. Every ordinary win is checked on the actual board; virtual source wins do not terminate actual play, and draws require a full board. Ordinary counter compositions make no uniform early permanent-handoff claim. Search misses remain **UNKNOWN** and method-specific obstructions apply only to the stated certificate format.

## Validation

Head: `9619aef47cacd25137b1a13f568d0e3023c66b22`.

All **20 source and composition gates passed freshly in the canonical publication tree**. All 20 receipts agree with their research references except for explicitly recorded path/import metadata and the corrected theorem namespace. Every runtime proof input is public and hash-checked. The [release manifest](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/ordinary-five-cube/ordinary-5x5x5/recovered_third_1_91_120/release.json) records the exact changes and comparisons.

The [new 20-job workflow](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/ordinary-five-cube/.github/workflows/third31_composition.yml) reruns each full gate in a fresh process and byte-compares its deterministic receipt. The two distinct module-output modes also passed local CI-wrapper smoke replays. **All 49 CI jobs at this head passed**, including all 20 new source and composition jobs and the Lean build.

Replay the new complete opening gates from the repository root:

```sh
python3 -B -u ordinary-5x5x5/recovered_third_1_91_120/ci.py third
python3 -B -u ordinary-5x5x5/recovered_third_1_91_120/ci.py seconds
```

## Remaining work

The separate [research checkpoint](https://github.com/vltanh/lean4-tic-tac-toe/tree/99c73aaf4c3cfc9dada65033abebb178c1456e94) contains complete external defenses for **X2=123/O2=31, X2=30/O2=31 and X2=94/O2=91**, after X1=1/O1=62. Each opening composition checks all **121 third entries and 14,399 fourth interfaces**. The completed research inventory has **659 thirds** under the fixed O2={33,62} convention and **12 complete second choices**: {0,4,30,37,57,67,87,94,120,121,123,124}. These results await their separate canonical publication replays; the published inventory above remains unchanged until those replays pass.

The [second-30 release](https://github.com/vltanh/lean4-tic-tac-toe/blob/99c73aaf4c3cfc9dada65033abebb178c1456e94/exploration/recovered_second_frontier001/b30/root_opening30/release001.json), [second-94 release](https://github.com/vltanh/lean4-tic-tac-toe/blob/99c73aaf4c3cfc9dada65033abebb178c1456e94/exploration/recovered_second_frontier001/b30/root_second94/complete_release001.json), and [659-third inventory release](https://github.com/vltanh/lean4-tic-tac-toe/blob/99c73aaf4c3cfc9dada65033abebb178c1456e94/exploration/recovered_second_frontier001/b30/inventory_closure001/release.json) bind the exact completed research inputs. The second-123 package has passed all **32 canonical source and composition gates**; its separate inventory gate is running. A hash-checked recovery snapshot preserves that completed replay. The following second-30/94 publication plan has all 39 research source and composition gates complete.

Work is extending a shared normal continuation across second choices. Independent full gates have now completed the [common-left H8 source](https://github.com/vltanh/lean4-tic-tac-toe/blob/99c73aaf4c3cfc9dada65033abebb178c1456e94/exploration/recovered_second_frontier001/adversarial/generic_left_source001/release001.json) for **153,474,966 admissible positions**, the [both-endpoint H7 source](https://github.com/vltanh/lean4-tic-tac-toe/blob/99c73aaf4c3cfc9dada65033abebb178c1456e94/exploration/recovered_second_frontier001/winning_attack/generic_double001/source_proof/release.json) for **246,905 positions**, and the [270 exact H8 interceptions](https://github.com/vltanh/lean4-tic-tac-toe/blob/99c73aaf4c3cfc9dada65033abebb178c1456e94/exploration/recovered_second_frontier001/root_generic_intercepts001/source_proof/release001.json). The previously completed 72 H7 guards are retained. These are complete external source theorems; the earlier arrival and controller obligations remain to be discharged.

One exceptional earlier fifth, **X5={1,3,33,63,93}**, now has a completed ordinary controller with forced O5=123. Its gate checks all **115 sixth replies and 12,995 seventh bindings**, backed by **6,554 freshly checked pure-source positions**. The exact retiming reductions for the other earlier guards remain conditional on the shared early-response controllers.

Other second choices, full first-move classes, concrete Lean instances and the final empty-board composition remain outstanding. This PR remains open.
