# Owned124 early104 source boundary

This package is an independent verifier and runtime for the following source:

```
X7 contains {1,104,120,124}
before O7: O6 = {0,4,20,33,62,91}
```

Three additional X marks are chosen from the exact 115 free variables. The
246,905 colex positions comprise 245,856 quiet positions, 1,040 single fours,
six quiet forks and three genuine X wins. The full source contract covers
**all 246,902 nonwinning positions**. Only indices209612,227481 and246904
are excluded. Every current four requires its actual unique-hole reply.

The opening route requires246,901 of these positions. It omits quiet
index109649, X7={1,90,92,94,104,120,124}; this package proves that position
as well. The independent route census checks6531 declared quiet H6
predecessors and738003 ordered H6/H7 bindings. Its fifteen explicit
other-entry H6 pairs specify the earlier routing split; their earlier
defenses are not premises of this larger H7 source proof.

## Runtime and data

The completed API is:

```python
from source_proof.source import Family
source = Family()
q7, policy = source.reply(x7)
q, child = source.step(policy, xp)
```

The module exports BASE, BEFORE, completed_receipt(root=None), and
proof_inputs(root=None). The family exposes its receipt, proof_inputs()
and pin_check(). The default data directory is complete/. Construction
requires the exact completed receipt and all current proof-input bytes.

source.json contains trimmed original rows [sorted final O7,axis,masks].
source.coverage is an exact246905-entry little-endian uint32 array of
one-based direct row selectors. A zero is either one of the three genuine
X wins or an entry in late.json. The finite registry has the form:

```json
{"format":"OWNED124-EARLY104-FINITE-V1","entries":{
  "INDEX":{"reply":7,"node":{"x":[],"o":[],"book":{},"unknown":[]}}
}}
```

Here the displayed reply and empty arrays are schema placeholders only.
Every real node must contain the exact actual X/O sets and all legal next
X choices. Each entry is [actual O reply,flat certificate or another node].
All terminal leaves are pure flat certificates. A finite node cannot hide
a winning X insertion, an illegal or nonforced O reply, an unknown child,
or a missing response. The registry is empty unless a concrete finite
repair is supplied.

Policies have mode pure, book, or DRAW and an exact remaining depth.
Finite policies retain source_index/path handles; callers preserve these
payloads and delegate their next response. The depth strictly decreases
until a pure policy is reached. Pure continuation ignores virtual O wins;
its only no-reply outcome is the exact full board with63 X/62 O and no X
win. max_reply_remaining is derived from the actual finite trees. This
source does not assert an ordinary early-handoff bound or a whole-fifth
or earlier opening theorem.

## Verification

Normalization is candidate-only. It trims/remaps originals, preserves the
exact finite complement and stages all files before making the output
directory visible. It does not create a completed receipt.

```sh
python3 -B finalize.py --table IMMUTABLE/table.json \
  --coverage IMMUTABLE/table.coverage
python3 -B -u verify.py
```

Supply --late FINITE.json only when exact finite repairs are needed. That
input has entries[index]={reply,node}. Optional --root selects a separate
normalized directory. No existing normalized directory is overwritten.

The default cold gate freshly solves every retained original's actual
planar games. An independently compiled C++ checker regenerates every
position and its geometry, requires the exact direct/finite/win partition,
and computes a fresh crossing matching for every direct position. Supported
Hall tests are compared with that fresh matching, never substituted for it.
Python independently agrees on every classification byte, replays every
finite terminal and every finite runtime response, then binds every
nonwinning public reply and rejects all three X wins. Continued pure and
deepest finite fixtures run to the full-board DRAW boundary. Existing
source archives and discovery truth caches are not premises.

The published literal recurrence runs under its existing bounded runtime:
512MiB address-space ceiling, bounded recurrence/setup caches, explicit
alias/counter restoration, and a240MiB current-RSS check. Actual timing and
peak memory are diagnostics, not deterministic proof-receipt fields.

```sh
python3 -B verify.py --geometry-only --report geometry.json
python3 -B boundary_check.py --partial IMMUTABLE --report readiness.json
```

These readiness checks cannot issue a completed source receipt. Full
completion remains unavailable until every required source entry passes
the default cold gate.
