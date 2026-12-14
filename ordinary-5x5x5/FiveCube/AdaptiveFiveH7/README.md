# Five adaptive ordinary H7 positions

`FiveCube.AdaptiveFiveH7.family_before_O7` proves ordinary nonloss for every finite horizon at the five literal positions below. The theorem is before O's seventh move; `family_after_O7` gives the corresponding result after O7=32.

Cells use `25*x + 5*y + z`, with coordinates from 0 through 4. In every row,

- X7 = `{0,1,20,60,100,120,v}`.
- O6 = `{4,30,31,33,62,91}`.
- O7 = 32; the only live counter response is X8=34.

| v | H7 index | Live O8 reply | Complete X9/O9 replies |
| ---: | ---: | ---: | ---: |
| 67 | 123213 | 24 | 109 |
| 87 | 124583 | 104 | 109 |
| 92 | 124905 | 24 | 109 |
| 99 | 125507 | 104 | 109 |
| 119 | 219932 | 24 | 109 |

These five boards are disjoint from the [150-position family](../Primary006H7/README.md) and the [ten-position family](../Primary009010H7/README.md). Together the three families give 165 literal H7 instances. No complete first-move class or empty-board outcome follows.

## Proof

The 545 explicit leaf embeddings compose disjoint local defenses using 14,665 components and 11,940 crossing pairs. Eleven `Local` modules supply 1,188 explicit local proofs; eighteen `Leaves` modules supply the literal nine-X/nine-O books. [Books.lean](Books.lean) combines each complete 109-entry reply table with `LocalFamilies.with_moves` and `BitboardDefense.moves_book`.

[Strategy.lean](Strategy.lean) applies the unchanged `CounterDefense.one_endpoint_nonloss_of_book`, including the explicit safe-X-at-O8 obligation, then `reply_nonloss` for O7=32. If X8 is not 34, O8=34 wins on the actual line `{30,31,32,33,34}`. The live branch uses O8=24 or104 and an O9 reply chosen from the complete book. The proof preserves X-before-O timing.

All 23 foundations are unchanged. The generated terms use `decide +kernel`; external search answers and native replay receipts are not Lean premises. The axiom audit checked 10,552 declarations and all eight required entries, permitting only `propext`, `Classical.choice` and `Quot.sound`.

## Reproduce

Use the repository's pinned Lean 4.36.0 toolchain. From the repository root:

```sh
cd ordinary-5x5x5
LEAN_NUM_THREADS=1 lake build FiveCube.AdaptiveFiveH7.Strategy
LEAN_NUM_THREADS=1 lake env lean scripts/AuditAdaptiveFiveH7.lean
```

The [fresh isolated kernel run](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49327165168) compiled all 33 required modules. Every promoted Lean file is byte-identical to the independently accepted original archive. The original compressed envelope was preserved and read back exactly. [Provenance and exact source pins](provenance.json) · [Generation census](generation.json) · [Literal positions](Positions.lean).
