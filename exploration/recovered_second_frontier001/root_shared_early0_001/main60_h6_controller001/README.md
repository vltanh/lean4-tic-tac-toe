# Main60 ordinary H6 wrapper

This package covers the restricted H6 branch that plays O at cell 60. Its default
source requires both the completed main60 H7 source and its own fresh verified
receipt. A draft package or a numeric coverage count is insufficient.

## Starting positions

Coordinates use the existing cell numbering. X has six distinct cells containing
{0,1,120}. O has {4,31,33,62,91}. X and O are disjoint, X has no completed winning
line, cell 60 is free, and every current X winning hole is 60. An empty set of
winning holes is allowed.

There are exactly 253,416 such positions, including 114 where blocking 60 is
forced. The wrapper plays O6=60 and waits for the next legal X move. Each start
has 113 legal next X moves, giving 28,636,008 interfaces to the completed H7
source.

If a legal next X move completed a line, that move would have been a current X
winning hole before O6. Every such hole has just been occupied by O at 60.
Consequently, every legal X7 is nonwinning and lies in the completed child domain.

The independent compiled gate checks all interfaces directly. A second check
reconstructs the child multiplicities by removing the 44 retiming predecessors
from the four possible H6 predecessors of each H7 board:

| Admitted H6 predecessors per H7 board | H7 boards |
| --- | ---: |
| 0 | 11 excluded X wins |
| 3 | 4,928 |
| 4 | 7,155,306 |

The 44 retiming roots, 6,555 force90 roots and 114 force30 roots are outside this
wrapper. Completing this package does not complete the whole H6 router, an
earlier opening, a first-move class, or the empty board.

## Runtime boundary

`Family()` requires the new `verified.json` and the exact completed child
boundary. `Family._for_verifier()` may omit only the wrapper receipt; it still
requires the completed child.

`start(x6)` returns `(60, wait_state)`, whose finite remaining measure is 3.
The next `step(wait_state, xp)` calls the completed child's `reply(x6 | {xp})`.
The returned child object and its owner are preserved exactly. Later `step`
calls pass that same opaque object back to the child's inherited `step` method.
Finite remaining values decrease through 2, 1 and 0; pure continuation stays 0.

The ordinary wrapper stops when the actual O board contains a winning line.
It accepts a draw only after the final legal X move fills the board with 63 X
and 62 O cells. Terminal reuse, foreign or fabricated states, malformed moves,
occupied moves and calls on a closed instance are rejected.

The child subclass overrides only its loaded-module boundary check. It keeps
the frozen policy, reply, step, state, owner and receipt implementations. The
override checks the exact union of child and wrapper input pins on both initial
and cached public-runtime access. It neither removes nor hides loaded modules.
The child's own completed receipt and proof input map are unchanged.

## Fresh verification

`verify.py` combines an independent 109-line enumeration, compiled exhaustive
interfaces, the omitted-predecessor multiplicity check and all 253,416 actual
runtime starts. It exercises an actual wrapper handoff for every retained direct
allocation and all 3,125 finite child roots. The gate checks child object identity,
an actual nested 2→1→0 path, ordinary continuations, invalid states, inherited
method identity and runtime restoration after nested exceptions.

The child archives are accepted through their exact completed source receipt;
this wrapper does not report them as freshly replayed. The driver invokes the
frozen child restoration in a separate process before running the new gate.
The successful gate installs the wrapper receipt, then tests the real
no-argument `Family()` constructor.

No concrete Lean `LocalBook` instance is asserted by this Python/native gate.

## Permanent restoration and bounded outputs

The authority pins the accepted child restore manifest and every gzip object.
The child is restored at its original paths with its unchanged `durable.py`.
The adapter dependency pins the child's original `complete.json`, verified
receipt and complete default `proof_inputs()` map.

Wrapper outputs are exported as independent gzip parts of at most 1 MiB raw.
Each part and complete file has a byte count and SHA-256 hash. Bounds are
16 MiB per file, 32 MiB total raw, 8 MiB compressed and 12 MiB application log
framing, with at most 64 distinct objects. Partial exports never install the
default wrapper receipt. The driver records that every managed child has been
stopped and reaped before export.

Restoration requires the pinned child restoration first, followed by
`delivery.py restore --authority-sha256 HASH --manifest PATH --manifest-sha256 HASH`.
Both manifests and their objects are permanent repository material; Actions
artifacts are optional transport copies. Existing files must already match
their complete hashes, and reconstruction refuses overwrites.

The authority and workflow are finalized only after the child result has been
independently accepted. Completion is determined by the checked receipts, not
by this README.
