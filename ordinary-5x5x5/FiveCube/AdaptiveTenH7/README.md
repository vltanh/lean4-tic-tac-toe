# Ten adaptive ordinary H7 positions

`FiveCube.AdaptiveTenH7.family_before_O7` proves ordinary nonloss for every finite horizon at the ten literal positions below. The theorem is before O's seventh move; `family_after_O7` gives the corresponding result after O7=32.

Cells use `25*x + 5*y + z`, with coordinates from 0 through 4. In every row,

- X7 = `{0,1,20,60,100,120,v}`.
- O6 = `{4,30,31,33,62,91}`.
- O7 = 32; the only live counter response is X8=34.

| v | H7 index | Live O8 reply | Complete X9/O9 replies |
| ---: | ---: | ---: | ---: |
| 23 | 121692 | 24 | 109 |
| 38 | 121998 | 24 | 109 |
| 43 | 122168 | 24 | 109 |
| 58 | 122828 | 104 | 109 |
| 63 | 122987 | 24 | 109 |
| 68 | 123272 | 104 | 109 |
| 83 | 124277 | 104 | 109 |
| 88 | 124662 | 24 | 109 |
| 93 | 124988 | 24 | 109 |
| 103 | 138156 | 104 | 109 |

These ten boards are disjoint from the [150-position family](../Primary006H7/README.md), the [Primary009010 ten-position family](../Primary009010H7/README.md), and the [five adaptive positions](../AdaptiveFiveH7/README.md). Literal-board comparison gives 175 distinct H7 instances across the four families. No complete first-move class or empty-board outcome follows.

## Proof

The 1,090 explicit leaf embeddings compose disjoint local defenses using 29,292 components and 23,842 crossing pairs. Twelve `Local` modules supply 1,267 explicit local proofs; thirty-five `Leaves` modules supply the literal nine-X/nine-O books. [Books.lean](Books.lean) combines each complete 109-entry reply table with `LocalFamilies.with_moves` and `BitboardDefense.moves_book`.

[Strategy.lean](Strategy.lean) applies the unchanged `CounterDefense.one_endpoint_nonloss_of_book`, including the explicit safe-X-at-O8 obligation, then `reply_nonloss` for O7=32. If X8 is not 34, O8=34 wins on the actual line `{30,31,32,33,34}`. The live branch uses the listed O8 reply and an O9 reply chosen from the complete book. The proof preserves X-before-O timing.

All 23 foundations and the 33 previously promoted AdaptiveFiveH7 Lean files are unchanged. The generated terms use `decide +kernel`; external search answers and native replay receipts are not Lean premises. The axiom audit checked 13,199 declarations and all eight required entries, permitting only `propext`, `Classical.choice` and `Quot.sound`.

## Reproduce

Use the repository's pinned Lean 4.36.0 toolchain. From the repository root:

```sh
cd ordinary-5x5x5
LEAN_NUM_THREADS=1 lake build FiveCube.AdaptiveTenH7.Strategy
LEAN_NUM_THREADS=1 lake env lean -j1 -s65536 scripts/AuditAdaptiveTenH7.lean
```

The [fresh isolated kernel run](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49357813076) checked all 51 generated Lean files. The build produced 50 generated family `.olean` files and the unchanged `OneEndpointDefense.olean`; the audit script has no `.olean` in that 51-file compiled census. Every promoted Lean file is byte-identical to the independently accepted original archive. The original compressed envelope was preserved and read back exactly. The public aggregate build and its CI audit are separate integration checks. [Provenance and exact source pins](provenance.json) · [Generation census](generation.json) · [Literal positions](Positions.lean).
