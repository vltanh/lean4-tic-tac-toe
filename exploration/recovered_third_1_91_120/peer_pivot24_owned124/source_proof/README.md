# Pivot24 owned124 quiet sources

These are three exact equal-turn sources after O7. They supply a pure permanent
certificate, or a complete finite tree whose terminals have pure permanent
certificates. A source is available only when its own `verified.json` exists and
matches every current proof input. The separate discovery folders and their
coverage selectors are not proof premises.

| Marker | Fixed X subset | Fixed O7 set | Quiet X7 roots | Excluded current fours |
| --- | --- | --- | ---: | ---: |
| 43 | {1,43,91,120,124} | {0,24,31,33,62,81,100} | 6,322 | 6 |
| 81 | {1,81,91,120,124} | {0,24,31,33,43,62,100} | 6,322 | 6 |
| 100 | {1,91,100,120,124} | {0,24,31,33,43,62,81} | 6,319 | 9 |

Each raw domain adds two distinct cells from its 113 legal variables. The raw
domain has 6,328 positions and no X wins, quiet forks, or multiple current holes.
All current-four positions are explicitly outside these source contracts.

## Runtime

`source.Family(marker).policy(x7)` (also `lookup(x7)`) returns a policy at the
exact actual X7/O7 sets. `Family.step(policy, xp)` returns the legal O response
and its child policy. Pure policies have `remaining=0`; finite policies carry
their exact derived maximum remaining depth, which strictly decreases on every
finite response. The public `completed_receipt(marker)` and `proof_inputs(marker)`
bind the completed source and its dependencies.

The source adapter preserves pure Maker–Breaker play when a virtual O set
already contains a winning line. It never returns a virtual `OWIN`. It returns
`DRAW` only after the final legal X insertion fills the board. An ordinary
controller must check wins using its actual occupied sets. A consumer with its
own finite-depth cap must check the completed receipt's actual `max_remaining`;
the generic source schema supports larger finite trees than some consumers.

## Independent replay

From the repository root, for each supplied marker:

```sh
python3 -B exploration/recovered_third_1_91_120/peer_pivot24_owned124/source_proof/verify.py --marker 43
python3 -B exploration/recovered_third_1_91_120/peer_pivot24_owned124/source_proof/verify.py --marker 81
python3 -B exploration/recovered_third_1_91_120/peer_pivot24_owned124/source_proof/verify.py --marker 100
```

The gate regenerates all 109 winning lines and every raw X7 board, independently
checks the exact quiet/excluded partition, and checks a fresh actual certificate
at every pure root and every finite terminal. Finite nodes must contain exactly
every legal next X move, obey any forced block, preserve the exact occupied sets,
and have the stated decreasing depth. The gate also checks every excluded
lookup, continued pure play through full-board draws, input pins, and runtime
restoration. Elapsed time and memory are log output, not deterministic receipt
fields.

`finalize.py` only expands an immutable candidate selector file into explicit
actual entries. It cannot issue a completed receipt. The final source contains
no discovery-table import or saved coverage theorem.

These checked Python source contracts do not by themselves close an ordinary
fifth, third, or earlier opening. Ordinary setup, tactical guards, counter
composition, and any Lean kernel claim require their own exact proof.
