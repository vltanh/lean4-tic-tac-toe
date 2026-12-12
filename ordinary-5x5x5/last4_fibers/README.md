# Four complete last4 fiber sources

These four finite families supply permanent pure defenses for the stated H7
positions in the remaining `{0,1,4}` opening route. Each starts with six fixed
X marks, one arbitrary further X mark, and seven fixed O marks. They do not
close that earlier third position or change the completed opening inventory.
The ordinary empty-board game remains unresolved.

Cell indices are `25*x+5*y+z`. An H7 parent is an equal-turn position after O7.

| Frame | Fixed X6 | Fixed O7 |
|---|---|---|
| `both_primary_63` | `{0,1,4,41,63,83}` | `{3,20,33,62,93,104,123}` |
| `both_primary_123` | `{0,1,4,41,83,123}` | `{3,20,33,62,63,93,104}` |
| `early93_43` | `{0,1,4,43,93,104}` | `{3,20,24,33,62,81,100}` |
| `early93_81` | `{0,1,4,81,93,104}` | `{3,20,24,33,43,62,100}` |

There are 112 possible H7 parents per frame. Every legal next X move is
covered: each unordered H8 set occurs in exactly two ordered histories.

| Frame | H8 states | Direct pure H8 certificates | Complete H9 books | Pure H9 leaves | Source handoff |
|---|---:|---:|---:|---:|---|
| `both_primary_63` | 6,216 | 6,214 | 2 | 218 | By O9 |
| `both_primary_123` | 6,216 | 6,216 | 0 | 0 | By O8 |
| `early93_43` | 6,216 | 6,210 | 6 | 654 | By O9 |
| `early93_81` | 6,216 | 6,212 | 4 | 436 | By O9 |
| **Total** | **24,864** | **24,852** | **12** | **1,308** | |

Each late H8 entry supplies its uniquely forced O8 reply and a complete book
of 109 subsequent replies. All terminal certificates are pure five-slice
defenses. Virtual O winning lines do not terminate these sources: their
defensive policies continue until the board is full, while preventing X from
winning. An ordinary controller can separately stop on an actual O win.

## Independent proof gate

The verifier regenerates the 109 winning lines and every occupied-board
position. It freshly checks the local games and actual transverse matchings,
then binds all 49,728 ordered H7-to-H8 calls and 2,616 ordered H8-to-H9 calls.
Across the four families it executes 78,340 source API calls, including twelve
full-board continuations. The sampled continuations exercise the executable
pure response; arbitrary future X play is justified by the checked pure
defense theorem, not by those samples alone.

Each deterministic receipt pins all proof code and normalized source data.
Candidate coverage arrays provide selectors only: the checker proves each
selected certificate against the actual occupied cells. Discovery engines,
mask pools, journals, saved local-game answers and previous source receipts
are not proof premises. The exact public recurrence uses bounded caches, and
the gate checks restoration of runtime state after normal and exceptional
exits. These are external Python certificate proofs, not new concrete Lean
theorems for the four archives.

From the repository root, replay a frame with:

```sh
python3 -B -u ordinary-5x5x5/last4_fibers/fiber_verify.py --frame both_primary_123
```

Use any frame name from the tables. The command creates a missing receipt or
requires byte-for-byte agreement with the existing `verified.json`. CI replays
all four frames independently and compares their deterministic receipts.

## Source interface

Import `fiber_source` and construct `Family(frame)`. Construction requires an
exact completed receipt. The normalized data live in
`extensions/FRAME/complete/source.json`.

- `start(x7)` returns an equal-turn policy. Ordinary H7 parents use
  `book` with `remaining=1`; parents incident to a late H8 entry use
  `dispatch` with `remaining=2`.
- `step(policy, xp)` returns the actual O reply and child policy. Every finite
  step lowers the remaining depth; every final child is pure.
- `reply(x8)` supplies the same O8 response directly.
- `completed_receipt(frame)` and `proof_inputs(frame)` expose the completed
  contract. `Family.proof_inputs()` additionally pins the receipt.

`None` is returned only at the full-board `DRAW` boundary. The O8/O9 handoff
bounds apply to these source families. A larger ordinary counter construction
still needs its own completed providers and composition proof; no early
handoff bound for that controller follows automatically.
