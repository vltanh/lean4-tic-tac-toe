# Four complete fourth-move defenses

This package proves an ordinary nonlosing continuation from each of these
positions, with O to move and `O3={33,62,91}`:

| X4 | Maximum round for an O win or permanent defense |
|---|---:|
| `{1,24,45,120}` | O9 |
| `{1,104,105,120}` | O9 |
| `{1,4,20,105}` | O9 |
| `{1,4,45,100}` | O9 |

Cells are encoded as `25*x+5*y+z`, with coordinates from 0 through 4.
Every later legal X move is included. A permanent defense is an executable
Maker–Breaker policy, so the conclusion continues beyond the displayed round.
The package makes no empty-board claim and does not claim that its finite
certificate checks have been formalized in Lean.

## Verification

From the repository root:

```sh
python3 -B ordinary-5x5x5/fourth_24_45/verify.py
```

The default gate freshly solves every local game in the supplied allocations,
regenerates the 109 lines, and checks all 12,876 direct main positions using
both exact Hall conditions and a fresh full matching. It also replays all six
complete H8 books, all 338 corner certificates, the 113-response both-inner
book, and the complete actual main and corner histories. There is no discovery
library, supplied crossing graph, or cached local-game answer in the proof.

The twelve-member archive is 36,163 bytes compressed. Its exact member names,
lengths, hashes, table domains, and deferred indices are bound by the manifest
and strict loader. Each main table has 6,438 direct entries and exactly three
zeros. Every zero is bound to its unique forced O7 reply and all 111 actual X8
responses. Only these checked roots receive a temporary deferred token in the
independent native checker. There are no X-win exclusions in either main table.
Resource exhaustion rejects the run; the verifier uses a restorable 512 MiB
address-space limit and requires Python assertions to be enabled.

The reused public Python and C++ files are proof primitives and generic response
adapters. The new fourth-root theorem is replayed from its own original masks
and literal books. No older large source archive is a premise for these four
fourth roots.

## Why the controller closes

At the canonical root, O plays **O4=0**. Every X5 is four-free. If X5 is not 124,
O plays **O5=124**, completing the three O marks on the line with free endpoints
31 and 93. The two main source families give opposite virtual completions:

| Fixed X marks in the H7 family | O6 | Positions |
|---|---|---:|
| `{1,24,31,45,120}` | `{0,33,62,91,93,124}` | 6,441 |
| `{1,24,45,93,120}` | `{0,31,33,62,91,124}` | 6,441 |

Each family supplies an ordinary continuation through O8. When an actual
current four requires a common outside block, both virtual policies must make
that same reply: their O-live lines initially have at most two O marks, so a
competing virtual win cannot bypass the block. The exhaustive geometry shows
that the first block leaves every surviving X-live line with at most two X
marks. A second common block is therefore impossible before the counter is
made real. Quiet play and endpoint interceptions adopt the exact source
occupied sets. If X owns both endpoints by X6, O6=4 enters the separately
checked 113-response permanent H7 book.

The sole X5=124 interception uses **O5=20**, normally **O6=104**, and the counter
pair `{41,83}`. Its two 112-position virtual permanent-defense families, the
113 replies after early X6=104/O6=112, and the fixed both-endpoints case are all
provided explicitly. Again, at most one common block occurs. Its complete
physical-history gate reaches an O win or permanent defense by O9.

All four physical roots are obtained by independently checked line
automorphisms fixing O3. The strategy transports both real replies and
certificates, using the actual inverse map for each incoming X move.

## Actual response API

With `ordinary-5x5x5` on `sys.path`:

```python
from fourth_24_45 import strategy

family = strategy.Family()
state = strategy.start({1, 24, 45, 120})
o4 = state["reply"]
state = strategy.advance(state, x5, family)
o5 = state["reply"]
```

Each state exposes the actual `x`, `o`, and `reply`. The four supported roots
share this API. `kind` becomes `handoff`, `permanent`, or `OWIN` when the stated
finite bound is reached. Handoffs include an actual-coordinate certificate;
the same `advance` function can continue the permanent policy afterward.

## Four third-root corollaries

Using the separately proved, byte-bound
[`opening_known_sources`](../strategy_extensions/opening_known_sources.md)
union as an explicit premise, this package also closes
`X3={1,24,45}`, `{1,45,100}`, `{1,20,105}`, and `{1,104,105}` with
`O2={33,62}` and actual **O3=91**, through O10. Each has 118 already proved
fourth children and one new child from the four-root theorem above. The gate
checks all 476 physical bindings and the exact enlarged union: **45,692 fourth
roots and 273 third roots**. It does not replay the older source archives.

`third_start(x3)` returns the actual O3 move. After X4,
`third_advance(state, x4, known_family)` returns either this package's complete
policy or an exact `prior_source` entry. Older theorem-only entries retain the
explicit source-policy boundary documented by `opening_known_sources`; this
package does not invent runtime callbacks for them. The four fourth-root
strategies above are fully executable independently of that boundary.
