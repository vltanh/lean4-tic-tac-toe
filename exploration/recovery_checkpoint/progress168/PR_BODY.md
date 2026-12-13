## Goal and current status

Resolve ordinary **5 × 5 × 5 tic-tac-toe** with checked strategies and Lean formalization.

**The empty-board outcome remains unresolved, and no full first-move class is complete. PR #3 remains open.** The public branch contains a compiled, axiom-audited Lean nonloss theorem for one difficult H6 position, at [82ac553e](https://github.com/vltanh/lean4-tic-tac-toe/commit/82ac553eb4abf36be4be70161c848879faa3a5ce).

The [published opening frontier](https://github.com/vltanh/lean4-tic-tac-toe/blob/82ac553eb4abf36be4be70161c848879faa3a5ce/ordinary-5x5x5/CURRENT_FRONTIER.md) remains **12 complete second-X continuations** after X1=1/O1=62, 659 thirds with fixed O2={33,62}, and 52,749 fourths under the standard third-O choices, including 425 complete thirds with O3=91. The new local results do not yet increase those opening counts.

## Checkpoint 168: accepted ordinary sources

Both new ordinary source jobs passed their frozen, independently tested recovery checkers. Their original logs were each retrieved once, after the actual run, job, attempt and head were bound.

| Accepted source | Exact scope |
| --- | --- |
| [Primary source004](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49158276558) | **525 new H7 starts**, disjoint from the previous 59,450. It retained 418 supports, checked 58,275 native interfaces including 57,750 actual O-win deviations, and exercised 525 pure handoffs plus 525 O-win samples. All nine phases and 28 original exports were recovered; the default boundary has 47 inputs. |
| [Additional O6=30 H6 controller](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49158276477) | **3,100 roots**, disjoint from the accepted 2,552, with **350,300 first replies**. It checked 101,259 forced-counter handoffs and corresponding O-win samples, 34 finite entries, 82 ordinary fixtures and 35 mutations. All 24 phases and 53 original exports were recovered; the default boundary has 391 inputs. |

This gives **59,975 accepted primary H7 starts** and **5,652 accepted H6 controllers in the scoped O6=30 family**. The separate early-O6 controllers retain their own domains.

The [Source004 recovery](https://github.com/vltanh/lean4-tic-tac-toe/blob/87eb8056e2b03d7108106d6d214d7c42bbec168c/exploration/recovered_second_frontier001/root_shared_early0_001/primary32_counter_h7_source004/recovery001/recovered_receipt.json) and [3,100-root recovery](https://github.com/vltanh/lean4-tic-tac-toe/blob/87eb8056e2b03d7108106d6d214d7c42bbec168c/exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_h6_additional3100_controller001/recovery001/recovered_receipt.json) preserve the exact source identities and default boundaries. These are accepted ordinary-game source results; the local Lean theorem below is the concrete formalized result currently published.

## Completed searches and residual search

| Search | Recovered result | Remaining obligation |
| --- | --- | --- |
| [Parent92](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49158276434) | **330/330 candidate bindings**, zero unknowns, 104 retained support rows. Canonical H6 index 100272 and XY index 133391. | Execute and recover the separate ordinary controller and counter gate. |
| [Parent94](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49158276491) | **330/330 candidate bindings**, zero unknowns, 111 retained support rows. Canonical H6 index 107497 and XY index 133562. | Execute and recover the separate ordinary controller and counter gate. |
| [Discovery022](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49158276470) | **30 new candidate hits** from 420 targets; **390 remain unknown**. No prior coverage was imported. | Fresh certificate validation for the 30 hits; continued work on the residual positions. |

The primary search domain now partitions as **59,975 accepted + 30 unaccepted candidates + 390 unknown = 60,395**. The priority positions 4890 and 114887 remain unknown. Search success alone is not an accepted ordinary controller.

Parent116's earlier discovery also completed all 330 candidate obligations with 102 rows. Its ordinary source is one of the two launches below.

## Two frozen ordinary-game launches

| Launch | Scope and checks frozen before execution |
| --- | --- |
| Parent116 and its XY image | Canonical H6 **211436**, X6={0,1,20,60,116,120}, O6=104; XY H6 **133737**, X6={0,1,60,96,100,120}, O6=24. Both use O5={4,31,33,62,91}. The gate binds 102 support rows and 330 continuations per orientation, six phases, 22 exports and 43 default inputs. A stale launcher index assertion was corrected before launch and the authority/workflow scope was explicitly rechecked. |
| H5 endpoints X5=32/34 | X5={0,1,60,120,v}, v∈{32,34}, O4={4,31,33,62}, with O5=91. Each root routes all **115 legal X6 replies** to accepted H6 children: 114 O6=30 handoffs and one narrow90 handoff. The gate has 230 runtime first interfaces, **25,990 separately enumerated next-move geometric interfaces**, five phases, 15 exports and 372 default inputs. |

The H5 gate composes the already accepted 2,552-root and narrow90 sources. It does not depend on the new 3,100-root batch. Its 25,990 geometric checks are distinct from its 230 runtime first-interface checks.

Root reproduced both producer input audits and receiver ports, then passed eight focused recovery cases and three synthetic identity cases for each launch. The full receiver suites passed **94 Parent116 cases** and **74 H5 cases**. Core, launcher and producer/receiver compatibility reviews are retained. Actual numeric source bindings and actual-ID synthetic tests are still required before reading the new original outputs. Neither new launch is accepted at publication.

## Next compositions

A [fresh 362-root plan](https://github.com/vltanh/lean4-tic-tac-toe/blob/87eb8056e2b03d7108106d6d214d7c42bbec168c/exploration/recovered_second_frontier001/root_shared_early0_001/o30_h6_additional362_plan001/fresh_census.json) re-enumerates all 6,555 O6=30 predecessors against the accepted H7 domains and checks all **40,906** interfaces in the additional domain. Root independently reproduced its roster, projected census and H5 incidence plan.

The 362 roots are disjoint from the accepted 5,652. Their child premises are available, but a new ordinary H6 wrapper must execute before they can be counted as accepted. Thus **6,014/6,555 is still a conditional composition count**.

Parents37/57 now have their required H6 child domains available through the accepted 3,100-root batch. Parents92/94 additionally need the two respective earlier-defense branches above. Parents9/29 each need four roots from the proposed 362 extension. Every new H5 composition still needs its own gate.

Fresh Parent116 and Parent106+116 transfer packets are preserved as research evidence; their broader census is not a completed ordinary source. The parent61 discovery preparation is explicitly paused while the completed parent92/94 candidates proceed to validation.

## Concrete Lean theorem already on the public branch

`FiveCube.Hard131268Early24.nonloss_before_O6` proves nonloss for **X={0,1,20,60,100,120}, O={4,31,33,62,91}, with O to move**, using O6=24. It covers all 113 first replies through 330 certified leaf continuations and proves that X cannot force a win at any finite horizon.

The [fresh public validation](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49154036144) built the whole public `FiveCube` library and audited all five required declarations before publication. The 51 generated Lean files include 2,964 local proofs. All 22 existing foundation modules were preserved; the only allowed axioms are `propext`, `Classical.choice` and `Quot.sound`. The independent validation and the public Lean Action CI both succeeded. One other pre-existing public composition CI job was still running at this checkpoint.

## Publication evidence

Checkpoint168 adds **479 files in three research commits**, with no changes to pre-existing research paths. It preserves all five newly recovered original runs. All **84 original gzip objects, 772,055 bytes**, were read back from the staged tree and checked against exact bytes, SHA256 and Git identities.

All **149 existing workflows** were checked against the full change set; none is triggered by this research push. The two new workflow paths are the first two changed paths. The public PR code head remains 82ac553e; this checkpoint publishes research evidence and the two new validation launches.
