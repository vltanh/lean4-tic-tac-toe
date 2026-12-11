## Goal and status

Resolve ordinary 5 × 5 × 5 tic-tac-toe with independently checked defensive certificates and Lean formalization.

**The empty-board outcome remains unresolved. No entire first-move class is complete.** The exact completed inventory is now **45,827 fourth positions and 409 third positions**. These are specified continuations, not a percentage of the full game. See the [current frontier](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/ordinary-five-cube/ordinary-5x5x5/CURRENT_FRONTIER.md).

## Latest: last4 and two second positions are complete

The [last4 controller](https://github.com/vltanh/lean4-tic-tac-toe/tree/research/ordinary-five-cube/ordinary-5x5x5/last4_controller) defends `X3={0,1,4}` against `O2={33,62}`, playing O3=3. Its full composition gate binds 119 physical fourth replies, 13,923 fourth/fifth histories, 6,902 canonical fifth states and all 6,892 distinct two-endpoint counter roots to completed sources.

Combined with the earlier 120-third O3=4 route, the [second-position adapter](https://github.com/vltanh/lean4-tic-tac-toe/tree/research/ordinary-five-cube/ordinary-5x5x5/second0_openings) proves:

| Fixed first round | X's second choice | O's second reply |
|---|---:|---:|
| X1=1, O1=62 | 0 | 33 |
| X1=1, O1=62 | 4 | 93 |

The adapter checks all **242 third entries and 28,798 fourth interfaces**, including the exact line-preserving symmetry and ordinary terminal handling. The exact census verifies **409 thirds**, preserving all 45,827 fourths and the 289 fixed-O3=91 thirds.

The known completed second choices after X1=1/O1=62 are now **{0,4,37,57,67,87,121}**. The other 116 legal choices remain outside this completed inventory.

## Completed source families

| Source | Freshly checked domain |
|---|---|
| Both last4 primary sources | 493,810 X7 positions; 493,698 direct matchings and 112 H8 books with 12,432 leaves |
| Four compact last4 families | 24,864 H8 positions; twelve H9 books with 1,308 leaves |
| Five isolated last4 sources | Three 113-reply books and two direct certificates; 341 terminal checks |
| Both early104 main sources | 468,268 H8 positions; 467,987 direct defenses and 281 H9 books with 30,629 leaves |
| Both early104 interception guards | Two 6,216-root pair families plus separate owned91 entries; finite books complete through O10 and O13 |
| Both early104 dispatchers | Each binds 114 H6 roots, 12,882 H6/H7 histories and 714,951 H7/H8 histories |

Each source gate checks original certificates, actual occupied-board matchings, finite books and source interfaces. Discovery coverage cannot satisfy a completed source constructor. Source policies continue after virtual O wins.

The ordinary controller also checks all 26,910 waiting X6 and 452 waiting X7 bindings, forced-source interfaces, finite pending policies and complete ordinary-play fixtures. Source contracts, not sample playouts, justify later histories.

## Proof boundary

These concrete archives and opening compositions are **external Python/C++ certificate proofs**, with exact executable and data pins. They are not new kernel-checked Lean theorems of those archives.

Lean already supplies four small corner guards, the take31 post-block book, the counter81 collision source and `FiveCube.CounterDefense.two_endpoint_nonloss_of_books`. The generic theorem handles equal-preview recursion by finite-board rank. Concrete source books remain explicit premises; the ordinary composition makes no uniform early permanent-handoff claim.

## Validation

Current head: `674a0fc1a22e794c22da783d7bd14440086a08f0`.

All new source and composition gates passed locally. Relocation review caught three stale broad-source pins; the complete second-position replay was rerun against the current published dependencies, and the exact inventory was regenerated. All semantic results were unchanged.

The [seven-job workflow](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/ordinary-five-cube/.github/workflows/last4_composition.yml) cold-replays both main sources, both complete guards, both dispatchers and the opening compositions, regenerating and byte-comparing deterministic receipts.

The first CI composition replay exposed unnecessary retention of the completed provider family at its final memory check. The fix releases that family after all checks, pins and call counts are captured; the 240 MiB limit and all semantic checks are unchanged. Full local last4, second-position and inventory replays passed with identical semantic results.

**All 22 CI jobs pass at this exact head**, across five workflows: [Lean and foundation sources](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/48862451145), [both primary sources](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/48862452130), [early104 sources and opening composition](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/48862451202), [four fiber sources](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/48862451252), and [five literal sources](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/48862451248). This includes the Lean build/axiom audits and cold deterministic source/composition replays.

Package READMEs list the full source commands. After their completed sources are present, replay the final compositions with:

```sh
python3 -B -u ordinary-5x5x5/last4_controller/controller_verify.py
python3 -B -u ordinary-5x5x5/second0_openings/verify.py
python3 -B ordinary-5x5x5/second0_openings/inventory.py
```

## Remaining work

The next target is the complementary **6,903 fifth positions containing {1,120,124} against O4={0,33,62,91}**. Some entries reuse completed sources; the whole family remains incomplete. Other second-move and first-move classes, the remaining concrete Lean formalizations and the final opening composition are still required.

Bounded search misses remain **UNKNOWN**. Capacity obstructions exclude only the stated certificate format. The PR remains open; no empty-board solution is claimed.


