# Fourteen own100_123 alternate-reply books

This release proves exactly the fourteen H8 entries below. It does not prove
the complete 6,216-entry pair source, the early104 guard, or an opening.

The frame has fixed X6 `{0,1,4,100,104,123}` and before-O8 set
`{3,20,33,62,63,91,93}`. Parent indices use the colex pairs from the 112
remaining cells. Each listed X8 receives the stated actual O8, followed by an
exhaustive finite strategy ending in a pure five-slice certificate.

| H8 parent index | Actual O8 | Maximum further responses after O8 |
| --- | --- | --- |
| 274 | 52 | 1 |
| 1011 | 52 | 3 |
| 1080 | 26 | 3 |
| 2299 | 52 | 3 |
| 2323 | 52 | 3 |
| 2438 | 52 | 1 |
| 2483 | 52 | 1 |
| 4026 | 52 | 3 |
| 4051 | 26 | 4 |
| 4073 | 52 | 3 |
| 4116 | 52 | 3 |
| 4163 | 52 | 3 |
| 4207 | 52 | 3 |
| 4254 | 52 | 3 |

The four original quiet-fork indices are 274, 2299, 2438, and 2483. The other
ten entries are quiet alternate-reply cases. All 14 initial books contain
exactly 109 legal X9 arrivals, giving 1,526 ordered initial bindings.

The independent cold gate passed 8,754 pure terminal occurrences:
1,499 at H9, 2,848 at H10, 4,304 at H11, and 103 at H12. The deepest entry
is 4051, with four further responses after O8. Pure play continues after the
certificate; no virtual O win replaces a certificate or terminates a branch.

The gate regenerates all 109 board lines and the complete 6,216-pair geometry,
checks the exact fourteen-entry domain, all actual legal/forced replies,
every legal child of every finite node, and every terminal local game and
crossing matching. It imports no discovery engine, coverage bitmap, saved
matching, or earlier truth cache. Runtime aliases and resource limits are
restored, and all proof-input hashes are checked before and after replay.

Recorded run: 88.010275 seconds, peak
41,636 KiB. Timings are observational and are separate
from the deterministic proof receipt.

## Reproduce

From the repository root:

```bash
python3 -B exploration/recovered_opening_global/last4/components_controller/early104_guards/peer_quiet_alternates123/complete001/verify.py \
  --catalog exploration/recovered_opening_global/last4/components_controller/early104_guards/peer_quiet_alternates123/complete001/catalog.json
```

Default execution is read-only. Optional `--report` may write a fresh receipt
or compare byte-for-byte with an existing deterministic receipt;
`--performance` requires a new destination. `assembly.json` records candidate
provenance only; `verified.json` is the independent completeness receipt.
