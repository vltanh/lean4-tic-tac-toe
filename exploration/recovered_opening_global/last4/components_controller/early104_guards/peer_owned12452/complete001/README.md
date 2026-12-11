# Twenty-four own124/O8=52 repairs

This release proves exactly the 24 H9 positions listed below. It does not
claim the complete own124 source, the 6,216-entry own100 pair source, the
early104 guard, or an opening.

The fixed X7 set is `{0,1,4,100,104,123,124}`; before O9 the O8 set is
`{3,20,33,52,62,63,91,93}`. The 110 free cells give 5,995 colex pairs.
All listed roots exclude cell112, whose separate source remains outside
this release. Six roots are quiet and eighteen have one forced O9 reply.

`catalog.json` exposes `entries[index] = [reply, certificate_or_node]`.
A flat certificate is `[axis, five_masks]`. A finite node is exactly
`{x,o,book,unknown:[]}` at the actual equal-turn board after that reply.

| H9 index | Actual O9 | Further responses after O9 |
| --- | --- | --- |
| 181 | 64 | 0 |
| 319 | 64 | 0 |
| 966 | 75 | 1 |
| 1100 | 64 | 0 |
| 1105 | 79 | 1 |
| 1504 | 101 | 0 |
| 1513 | 94 | 1 |
| 2099 | 64 | 0 |
| 2165 | 50 | 1 |
| 2189 | 25 | 1 |
| 2439 | 54 | 1 |
| 2462 | 29 | 1 |
| 3431 | 64 | 1 |
| 3458 | 34 | 1 |
| 4094 | 103 | 1 |
| 4184 | 102 | 1 |
| 4185 | 101 | 1 |
| 5069 | 64 | 0 |
| 5146 | 119 | 1 |
| 5661 | 114 | 1 |
| 5666 | 109 | 1 |
| 5885 | 122 | 1 |
| 5993 | 121 | 1 |
| 5994 | 120 | 1 |

All six quiet roots have direct pure H9 certificates. Each forced root has
a complete 107-child book whose responses end in pure H10 certificates.
The independent cold gate freshly checked all 1,932 terminal occurrences
(6 H9 plus 1,926 H10), including every actual forced reply and every
local game and crossing matching. No deeper tree or virtual O-win shortcut
is used; pure certificate play continues after the finite source.

The checker independently regenerates the 109 winning lines, the 110 free
cells, all 5,995 colex root indices, and every exact legal child of each
listed node. It pins all public proof inputs, restores the bounded runtime,
and accepts no discovery bitmap, saved matching, or source theorem as a
terminal substitute.

Recorded cold replay: 44.666564 seconds, peak
37,232 KiB. Performance data is separate from the
deterministic completeness receipt.

## Reproduce

From the repository root:

```bash
python3 -B exploration/recovered_opening_global/last4/components_controller/early104_guards/peer_owned12452/complete001/verify.py \
  --catalog exploration/recovered_opening_global/last4/components_controller/early104_guards/peer_owned12452/complete001/catalog.json
```

Default execution is read-only. `--report` writes a new deterministic receipt
or requires exact equality with an existing one. `--performance` requires a
new destination. `assembly.json` records candidate provenance;
`verified.json` records the independent fresh proof.
