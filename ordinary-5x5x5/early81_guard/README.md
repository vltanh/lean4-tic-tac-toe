# Complete early81 fifth-move guard

For the ordinary 5×5×5 game, let

\[
F=\{0,1,81,91\},\qquad O_4=\{4,33,43,62\}.
\]

This package proves all **116** fifth-move positions
`X5 = F ∪ {a}`, where `a` is outside `F ∪ O4 ∪ {20}`. O plays
**O5 = 20**. The actual controller then wins or establishes a permanent
Maker–Breaker defense by **O10**.

The omitted legal fifth move is exactly `a=20`. This package alone makes
no whole-fourth, whole-third, or empty-board claim. A separate wrapper may
reverse O4=43 and O5=20, provided it preserves the delegate's full state
and checks equality of the actual occupied sets.

## Verification

From the repository root:

```sh
python3 -B ordinary-5x5x5/early81_guard/verify.py
```

The default command reconstructs the geometry, replays all six source
components from the original allocations, and checks the complete finite
controller. It does not import a discovery program, saved matching,
semantic checkpoint, or private receipt. The shared code dependencies are
the existing exact local-game, matching, and permanent-response primitives;
their executable bytes are pinned in `manifest.json`.

Every run checks the same inputs and writes the same `verified.json`.
Elapsed time and peak memory are printed only. The process uses a
restorable 512 MiB address-space limit, a bounded exact minimax cache,
and a 240 MiB resident-memory check in the actual controller gates.
Assertions must remain enabled; optimized Python is rejected.

```sh
python3 -B ordinary-5x5x5/early81_guard/verify.py --reuse-completed
```

The second command checks the already-completed receipt and every pinned
input. It is an explicit reuse of that completed proof, not a new source
replay. It does not rewrite the receipt.

## Sources and exact domains

The archive has twelve fixed members. Its size, member set, individual
sizes and SHA256 hashes are checked before loading. JSON duplicate keys,
nonfinite constants, unknown archive members, links, and oversized data
are rejected. Coverage values are unsigned little-endian 32-bit indices;
every zero, projection and winning sentinel is independently bound.

| Source | Complete scope | Fresh source check |
|---|---:|---|
| Selected ghost41 | 6,312 safe X7/O7 positions | Pure post-O7 defense at every position; exactly 12 current-four and 4 quiet-fork exclusions |
| Selected ghost83 | 6,316 safe X7/O7 positions | 4,663 pure pair seeds; complete one-move extension with 221,785 projections, 12,347 direct H8 replies, and 4 genuine X-win exclusions |
| Selected ghost104 | 16 exact positions | 1 pure defense and 15 complete 111-reply H8 books |
| Small interceptions | 141 exact X7/O6 positions | 127 direct H7 replies and 14 complete 111-reply H8 books |
| Owned31 fallback | 113 X7 replies from one X6/O6 root | 105 direct H7 replies and 8 complete 111-reply H8 books |
| Take31 source | 6,441 X7/O6 positions | 6,439 direct H7 replies and 2 complete 111-reply H8 books |

For a projection in the ghost83 extension, the verifier reconstructs an
actually checked pure pair certificate. The runtime deletes the remaining
variable and applies the permanent defensive response when that same
variable is reinserted. The four excluded winning X8 sets cannot follow
a safe source X7: a winning next move would require a current four.
Virtual ordinary wins are never used in place of the required pure
responses.

## Actual timing and round bound

The first 112 starts use the adaptive pair among `{41,83,104}`. A current
four is blocked first. Interceptions use the checked small sources, and
the finite two-completion step consumes each ordinary one-response source
once. After that step both virtual continuations are pure permanent
defenses. Every forced exchange verifies the same final actual X/O sets.

The actual gate checks all 12,880 initial X5/X6 histories and all 38,646
distinct guard X7 calls. It enumerates 7,035 reachable counter boards,
executes all endpoint and compulsory-block transitions, and checks the
geometry of all 777,929 quiet arrivals. The queue contains no counter
board after O8, which gives the O10 bound.

Quiet counter arrivals use the permanent two-completion theorem for every
legal insertion. One actual settlement and one declining move are exercised
per counter board. The report therefore explicitly records
`all_quiet_counter_callbacks_replayed: false`; it does not claim to execute
all 777,929 callbacks. The proof covers them through their checked source
domains, exact occupied-set equalities, and exhaustive geometric bounds.

The four additional starts `{41,83,104,112}` have 460 setup histories.
Of these, 448 adopt unchanged previously checked states; the remaining
12 ordered histories give six exact X6 states and all 678 X7 replies.
The complete two-stage gate executes **95,341** actual controller calls.

## Executable interface

Add `ordinary-5x5x5` to Python's import path, then:

```python
from early81_guard.strategy import Family, proof_inputs

family = Family()                 # requires the complete byte-bound receipt
node = family.start([0, 1, 2, 81, 91])  # actual O5=20
node = family.advance(node, xp)   # one legal actual X move and O's reply
```

Every node carries actual `x`, `o`, `reply`, and `kind`. A `handoff` contains
an executable permanent certificate and remains playable with `advance`;
`OWIN` is an actual O winning line. `proof_inputs()` returns portable
repository-relative executable/data pins. A wrapper that changes the
historical order of O4/O5 must retain the original delegate node and expose
the new actual reply separately.
