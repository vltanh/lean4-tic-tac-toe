## Goal and current status

Work toward a complete proof of ordinary 5 × 5 × 5 tic-tac-toe, with independently checked certificates and Lean formalization.

**The empty-board outcome remains unresolved. No entire first-move class is closed.** The exact completed inventory is now **45,827 fourth positions and 408 third positions**. These are specified continuations, not a percentage of the whole game. The [current frontier](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/ordinary-five-cube/ordinary-5x5x5/CURRENT_FRONTIER.md) records the proof boundaries and remaining obligations.

## Latest: complete broad controller and 120-third route

The [opening adapter](https://github.com/vltanh/lean4-tic-tac-toe/tree/research/ordinary-five-cube/ordinary-5x5x5/broad_counter_openings) completes every third `X3={0,1,t}`, against `O2={33,62}`, except `t=4`, by playing O3=4. Fifteen of these 120 positions were already complete; the other **105** raise the inventory from 303 to **408 thirds**.

Its exhaustive new prefix gate passed:

- **14,280 fourth replies and 1,670,760 fifth replies**, including 1,601,496 actual O5 wins.
- **1,380 forced-reply exchanges** at the exact actual occupied sets.
- **1,686,433 actual calls**, 14,381 distinct source boundaries, and both orientations of the full-board draw.
- All **510 proof-input pins**, including the explicitly completed earlier source theorems.

The [broad counter guard](https://github.com/vltanh/lean4-tic-tac-toe/tree/research/ordinary-five-cube/ordinary-5x5x5/broad_counter_guard) supplies its 6,783 quiet fifth-position roots. Its complete composition gate binds all **260,129 reachable X6 sets** and **780,045 ordered X5/X6 histories**, all forced and one-sided continuations, and every small-source entry. It executes **318,742 actual transitions**, with **zero unresolved source contracts**.

Future two-sided play uses the published Lean theorem `FiveCube.CounterDefense.two_endpoint_nonloss_of_books`: equal preview replies recurse, while unequal replies justify the actual endpoint counter. The finite-board rank proves termination. The concrete external source books remain explicit premises; this does not claim a new concrete Lean formalization of those archives or a uniform early O10 handoff.

| Original completed local gate | Time | Peak RSS | Original receipt SHA-256 |
|---|---:|---:|---|
| Broad guard | 1,358.99 s | 209,348 KiB | `2efd295a5b46c6c2ba85a9750e32a20108a7e501d7b533d8cdc8e34cc9b31670` |
| 120-third opening route | 295.70 s | 186,740 KiB | `808d3f2efcefdb4b17b751569d26f92ff0f9006218163436108b1e2a73d97012` |

## Completed source and Lean foundations

The [broad source package](https://github.com/vltanh/lean4-tic-tac-toe/tree/research/ordinary-five-cube/ordinary-5x5x5/broad_counter_sources) includes primary41 and primary83 (239,738 and 239,750 admissible positions), owns31 (6,440 required positions and both forced subfamilies), small7877 (all 7,877 specified positions), and take31 (all 246,904 required positions). Their gates freshly check local games, actual crossing matchings and required finite response books. Broad83 retains its explicitly pinned completed fixed81 premise.

Lean proofs cover the four small corner guards, the take31 post-block book, the counter81 collision source, and the general two-endpoint counter theorem. The package READMEs distinguish kernel-checked theorems from external Python/C++ certificate proofs.

## Remaining work

1. Complete the separate `{0,1,4}` third-position route, including both primary sources and the early setup/interception guards.
2. Resolve the other second-move and first-move branches needed for an empty-board result.
3. Supply the remaining concrete Lean source proofs and compose the complete opening strategy.

Bounded search misses remain **UNKNOWN**. Candidate checkpoints cannot satisfy a completed source constructor.

## Validation

Current head: `70264708e913b139eea4bfdb0aea2f2ce08203e6`.

All seven checks at the preceding take31 head passed. The first new controller CI run reached its memory limit during first-block replay. The cache-only follow-up bounds the verifier’s independent line filters to 128 O sets and local setups to 2,048 entries; the exact computations, binding digests, source certificates and inventory are unchanged. Only code and dependent receipt pins change.

[CI for this head](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/48784022886) runs all eight jobs, including the complete controller/opening replay, and compares regenerated deterministic receipts with the expected bytes. Validation of the cache revision is pending.

The preceding commit also merges current `main` and resolves the CI conflict, preserving its `lake build Audit` change and all five-cube checks. GitHub reports the PR mergeable.

Reproduce the new composition gates from the repository root:

```sh
python3 -B -u ordinary-5x5x5/broad_counter_guard/verify.py
python3 -B -u ordinary-5x5x5/broad_counter_openings/verify.py
```

The [source README](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/ordinary-five-cube/ordinary-5x5x5/broad_counter_sources/README.md) lists the independent source replay commands.
