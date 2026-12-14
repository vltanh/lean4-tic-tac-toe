# Two regular H7 positions: frozen source candidate

This package supplies a candidate ordinary nonlosing continuation for exactly two literal positions. It has passed preoutput review; admission still requires the fresh native source gate and independent recovery.

| H7 index | X7 cells | O6 cells | O7 | Forced live X8 | O8 |
| ---: | --- | --- | ---: | ---: | ---: |
| 2251 | `{0,1,20,24,27,60,120}` | `{4,30,31,33,62,91}` | 32 | 34 | 2 |
| 142514 | `{0,1,7,60,100,104,120}` | `{4,30,31,33,62,91}` | 32 | 34 | 2 |

Cells use `25*x + 5*y + z`. The second board is the x/y transpose of the first. On each board, all 111 X8 choices are checked before O replies. An off-hole X8 permits the actual O8=34 win on `{30,31,32,33,34}`. After X8=34 and O8=2, each of the 109 legal X9 choices receives a pure O9 continuation. The resulting four finite nodes have 440 callbacks: 218 pure leaves, 220 actual OWIN leaves and two live handoffs. The finite ranks 2, 1, 0 describe this decomposition; they do not count the actual free cells 111, 109, 107.

The 41 canonical nine-O certificates and their transposes give 82 actual support rows. Every chosen row, selector and first-fit attempt is reconstructed, including 2,914 first-fit attempts and 99 fresh local games. The frozen 143-position residual excludes both already accepted adaptive sources. These two candidates remain part of the residual until their own gate passes; no complete first-move class or empty-board result is claimed.

## Review and actual acceptance

[Production freeze](review/production_freeze.json) pins the 17 production files, authority, workflow and four prepared outputs against published basis `f604a26a87c16a152aad9d24de93f8b14440c13a`. The 73-input audit and all 27 producer controls passed. [Independent ordinary references](review/ordinary_reference_audit.json) cover 82 complete games, 2,236 actual steps and 82 O wins; every singleton trace is preserved. The five mandatory actual hashes cover both public leaf transcripts, the finite callback/terminal streams and all ordinary play records. A passing synthetic test does not admit a source.

The gate must supply all six phases and 20 exact exports, successful explicit and no-argument constructors, current raw input identities and complete process cleanup. The unchanged resource limits include 245,760 KiB peak RSS and a 3,600-second driver deadline; phase and transport bounds remain enforced. The verified receipt has 42 proof inputs, explicit construction 43 and no-argument construction 44. The source exports `performance.json` as constructor evidence; it does not export a `default_contract.json`. Recovery derives the bare 44-input default boundary by adding `verified.json` and `complete.json` to the accepted 42 inputs.

[Recovery contract](review/recovery_contract.json), [replay APIs](review/replay_api.json), [expected hashes](review/expected_data.json) and [compatibility audit](review/receiver_compatibility.json) specify the exact gate. The [compatibility restoration note](review/compatibility_restoration.json) records the read-only checker reconstruction after a session reset. Frozen producer and receiver bytes are unchanged. This package contains no concrete Lean instance and no source-execution claim.
