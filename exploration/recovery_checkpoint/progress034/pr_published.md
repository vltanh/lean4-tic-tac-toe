## Goal and status

Resolve ordinary 5 × 5 × 5 tic-tac-toe with checked defensive certificates and Lean formalization.

**The empty-board outcome remains unresolved. No entire first-move class is complete.** The completed fixed-O2={33,62} inventory now contains **654 thirds**, including 425 with O3=91. The standard-O3={33,62,91} inventory remains **52,749 fourths**. These are specified continuations, not a percentage of the full game. See the [current frontier](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/ordinary-five-cube/ordinary-5x5x5/CURRENT_FRONTIER.md).

## Latest: second choice 123 and 109 additional thirds

The [completed ordinary controller](https://github.com/vltanh/lean4-tic-tac-toe/tree/c7c2b073bb0961c805b8a913c720519af96573ab/ordinary-5x5x5/recovered_second_1_123) defends **X2={1,123}, O2={31,62}**, after X1=1/O1=62.

For X3=0,120,124 it transports three previously completed ordinary policies. Otherwise it plays O3=0, followed by O4=120 when X4=124 and O4=124 otherwise. Four completed source families cover the normal, early33, early91 and early124 continuations.

| Checked interface | Complete scope |
|---|---:|
| Opening composition | All 121 third entries and 14,399 fourth interfaces |
| Normal fourth/fifth histories | 821,457, including 800,748 actual O5 wins |
| Early91 continuation | 6,670 sixth starts, 753,710 seventh histories and 37,629 eighth callbacks |
| Early124 continuation | 6,903 fifth starts and 793,845 fifth/sixth histories |
| Independent inventory transport | 109 new thirds and 12,971 fourth interfaces |
| Fresh full-game fixtures | Eight full-board draws and two actual O wins |

The fixed-O2={33,62} inventory grows from **545 to 654 thirds**. The standard-O3={33,62,91} inventory remains **52,749 fourths**, with 425 thirds using O3=91.

The ten published complete second-X choices after X1=1/O1=62 are now **{0,4,37,57,67,87,120,121,123,124}**. The other 113 legal second choices remain outside this completed inventory. These continuations do not complete a first-move class.

The earlier third31, owned124, last4, second0, primary and compact source results are retained.

## Proof boundary

The concrete source archives and compositions are **external Python/C++ certificate proofs**, with exact executable and data hashes. They are not newly kernel-checked Lean instances. Lean supplies the existing small guards and the generic theorem `FiveCube.CounterDefense.two_endpoint_nonloss_of_books`; the concrete source contracts remain explicit premises.

Default constructors require completed receipts and current input hashes. Every ordinary win is checked on the actual board; virtual source wins do not terminate actual play, and draws require a full board. Ordinary counter compositions make no uniform early permanent-handoff claim. Search misses remain **UNKNOWN** and method-specific obstructions apply only to the stated certificate format.

## Validation

Head: `c7c2b073bb0961c805b8a913c720519af96573ab`.

All **32 source and composition gates plus the separate inventory gate passed freshly in the canonical publication tree**. The 32 receipts agree with their research references apart from explicitly recorded path/import metadata and theorem-namespace corrections. The inventory receipt agrees in every semantic field. All **1,718 runtime proof inputs** are public and hash-checked.

The [source release](https://github.com/vltanh/lean4-tic-tac-toe/blob/c7c2b073bb0961c805b8a913c720519af96573ab/ordinary-5x5x5/recovered_second_1_123/release.json) and [inventory release](https://github.com/vltanh/lean4-tic-tac-toe/blob/c7c2b073bb0961c805b8a913c720519af96573ab/ordinary-5x5x5/recovered_second_1_123/inventory_release.json) bind the exact canonical bytes and comparisons.

The [new 33-job workflow](https://github.com/vltanh/lean4-tic-tac-toe/blob/c7c2b073bb0961c805b8a913c720519af96573ab/.github/workflows/second123_composition.yml) reconstructs every result and compares it with its committed deterministic receipt. New-head CI is pending; the previous head passed all 49 existing jobs. The new head is expected to run 82 jobs, including the Lean build.

Replay the opening and inventory gates from the repository root:

```sh
python3 -B -u ordinary-5x5x5/recovered_second_1_123/ci.py second123
python3 -B -u ordinary-5x5x5/recovered_second_1_123/winning_attack/inventory_closure001/verify.py
```

## Remaining work

The separate [research checkpoint](https://github.com/vltanh/lean4-tic-tac-toe/tree/99c73aaf4c3cfc9dada65033abebb178c1456e94) contains the additional complete external defenses for **X2=30/O2=31 and X2=94/O2=91**, after X1=1/O1=62. Each opening composition checks all **121 third entries and 14,399 fourth interfaces**. The completed research inventory has **659 thirds** under the fixed O2={33,62} convention and **12 complete second choices**: {0,4,30,37,57,67,87,94,120,121,123,124}. The second-30/94 results and five additional thirds await their own canonical publication replays. The published inventory above remains at 654 thirds and ten second choices until those checks pass.

The [second-30 release](https://github.com/vltanh/lean4-tic-tac-toe/blob/99c73aaf4c3cfc9dada65033abebb178c1456e94/exploration/recovered_second_frontier001/b30/root_opening30/release001.json), [second-94 release](https://github.com/vltanh/lean4-tic-tac-toe/blob/99c73aaf4c3cfc9dada65033abebb178c1456e94/exploration/recovered_second_frontier001/b30/root_second94/complete_release001.json), and [659-third inventory release](https://github.com/vltanh/lean4-tic-tac-toe/blob/99c73aaf4c3cfc9dada65033abebb178c1456e94/exploration/recovered_second_frontier001/b30/inventory_closure001/release.json) bind the exact completed research inputs. The next second-30/94 publication plan has all **39 research source and composition gates complete**. Its canonical replay will use this newly published second-123 package and completed 654-third inventory as explicit premises.

Work is extending a shared normal continuation across second choices. Independent full gates have now completed the [common-left H8 source](https://github.com/vltanh/lean4-tic-tac-toe/blob/99c73aaf4c3cfc9dada65033abebb178c1456e94/exploration/recovered_second_frontier001/adversarial/generic_left_source001/release001.json) for **153,474,966 admissible positions**, the [both-endpoint H7 source](https://github.com/vltanh/lean4-tic-tac-toe/blob/99c73aaf4c3cfc9dada65033abebb178c1456e94/exploration/recovered_second_frontier001/winning_attack/generic_double001/source_proof/release.json) for **246,905 positions**, and the [270 exact H8 interceptions](https://github.com/vltanh/lean4-tic-tac-toe/blob/99c73aaf4c3cfc9dada65033abebb178c1456e94/exploration/recovered_second_frontier001/root_generic_intercepts001/source_proof/release001.json). The previously completed 72 H7 guards are retained. These are complete external source theorems; the earlier arrival and controller obligations remain to be discharged.

One exceptional earlier fifth, **X5={1,3,33,63,93}**, now has a completed ordinary controller with forced O5=123. Its gate checks all **115 sixth replies and 12,995 seventh bindings**, backed by **6,554 freshly checked pure-source positions**. The exact retiming reductions for the other earlier guards remain conditional on the shared early-response controllers.

Other second choices, full first-move classes, concrete Lean instances and the final empty-board composition remain outstanding. This PR remains open.
