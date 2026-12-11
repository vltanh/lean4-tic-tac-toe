## Goal and current status

Work toward a complete proof of ordinary 5 × 5 × 5 tic-tac-toe, with reproducible certificates and Lean formalization.

**The empty-board outcome remains unresolved. No entire first-move class is closed.** The exact completed opening inventory is **45,827 fourth positions and 303 third positions**; these are conditional continuations, not a completion percentage for the whole game. The [current proof frontier](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/ordinary-five-cube/ordinary-5x5x5/CURRENT_FRONTIER.md) records the hypotheses and outstanding obligations.

## Latest completed results

The [broad take31 source](https://github.com/vltanh/lean4-tic-tac-toe/tree/research/ordinary-five-cube/ordinary-5x5x5/broad_counter_sources/take31) now completes **all 246,904 required X7 positions** against O6 = {4,20,31,33,43,62}, with X7 containing {0,1,91,104}. Its independent gate passed:

- All 11,240 original local-game allocations and **246,888 fresh actual-board matchings**.
- The remaining **16 complete response books**, with all **1,776 actual X8/O8 leaves** checked.
- All **6,551 quiet X6 starts**, **740,263 X6/X7 histories**, and **742,039 actual controller transitions**.
- Permanent pure defense by O8, with no prior completed-source premise and no discovery code in the verifier.

The full final-path replay passed in 1,260.3 seconds with 130,364 KiB peak RSS. Receipt SHA-256:
`d2ea359bc353a6331633b58f63ac3df1f25de6af7f196a7c8c388f0ba1a05b5e`.


The new [small-interception source](https://github.com/vltanh/lean4-tic-tac-toe/tree/research/ordinary-five-cube/ordinary-5x5x5/broad_counter_sources/small7877) completes every one of **7,877 specified X7 positions** against O6 = {4,20,33,43,62,104}, establishing a permanent pure defense by O8:

- 7,239 positions receive a direct O7 certificate.
- The remaining 638 positions receive a fixed O7 followed by a complete 111-response book.
- Fresh replay checks **54,386 assigned certificates**, **47,147 distinct X8/O7 boards**, and **70,818 actual parent/child bindings**.
- The runtime continues pure defense even past virtual O winning lines and handles the full-board draw boundary.
- The deterministic receipt pins all certificate data, executable proof dependencies, and package initializers. Discovery output and saved coverage markers do not replace verification.

The final local replay passed in 347.6 seconds with 141,308 KiB peak RSS. Receipt SHA-256:
`9118c807558add17f70112c42d30938c32a8eb1c73f2443592f8515a9f858c1e`.

This is a complete executable source proof. It does not add a concrete Lean theorem for this source or close an earlier opening class.

## Other completed work in this PR

- Complete broad primary41 and primary83 sources cover 239,738 and 239,750 admissible positions respectively, by O8.
- The owns31 source covers 6,440 required X7 positions and all 112 quiet initial X6 moves; both 6,216-position forced subfamilies are freshly replayed.
- The marker114 opening controller completes the third positions {0,1,74} and {0,1,114}, retaining the preceding opening policies and the 289 fixed-O3=91 thirds.
- Lean proofs cover the four small corner guards, the take31 post-block book, and the counter81 collision source.
- The general Lean two-endpoint counter theorem derives ordinary nonloss from two finite local books and the actual O counter-line. The source books remain explicit hypotheses.

The broader Python source packages replay exact local games and fresh crossing matchings on the actual occupied boards. The broad83 extension explicitly depends on the separately completed fixed81 source. The detailed frontier and package READMEs distinguish executable certificate proofs from kernel-checked Lean theorems.

## Remaining work

1. Complete the broad controller's actual composition proof, applying the general two-endpoint theorem and the now-complete sources.
2. Bind that controller to the earlier opening routes and resolve the {0,1,4} third-position construction.
3. Supply the remaining concrete Lean source proofs and connect the complete opening strategy to the empty board.

Bounded searches report **UNKNOWN** on unresolved positions; they do not establish impossibility. Candidate research checkpoints are kept separate from completed source receipts.

## Validation

Current head: `8343e6697b21e246975a915ed7d6e5ae799d84c5`.

[CI for the current head](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/48774603178) is running: Lean build and axiom audits, marker114 replay, and five broad-source jobs, including take31. All six jobs at the preceding small-source head passed.

Reproduce the two new source gates from the repository root:

```sh
python3 -B -u ordinary-5x5x5/broad_counter_sources/small7877/verify_combined.py \
  --root ordinary-5x5x5/broad_counter_sources/small7877/complete
python3 -B -u ordinary-5x5x5/broad_counter_sources/take31/verify.py
```

The [broad-source README](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/ordinary-five-cube/ordinary-5x5x5/broad_counter_sources/README.md) lists the remaining source replay commands. CI compares the regenerated deterministic receipts against the checked-in bytes.

