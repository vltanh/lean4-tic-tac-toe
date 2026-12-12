# Endpoint-zero fourth-root continuation

**Complete conditional result.** The full default gate has passed, including
fresh original-source replay and every physical setup continuation.

The exact target is ordinary play from

\[
X_4=\{0,1,4,120\},\qquad O_3=\{33,62,91\},
\]

with O to reply. The controller plays O4=3 and reaches an
actual O win or a permanent Maker–Breaker defense by O9. The latter guarantees
that X cannot win thereafter; it does not assert that the ordinary game ends
on move nine. No empty-board strategy or new earlier-prefix theorem is claimed.

## Reproducible gate

Run from the repository root with Python assertions enabled and a C++20
compiler available:

```sh
python ordinary-5x5x5/endpoint0_120/verify.py
```

The default command reloads the original compressed allocations and literal
books, verifies their exact hashes and decoded sizes, solves every local game,
freshly compiles the crossing-line checker, and compares Hall conditions with
a fresh matching at every assigned source position. Every deferred entry is
bound to its actual forced reply and a complete later book before a temporary
deferred token is introduced. It then checks the main ordinary controller and
the physical setup and transports. No discovery code, saved matching, supplied
local-game truth values, private receipt, or trusted coverage shortcut is used.

The coverage files select allocations for every colex entry; they are verified
at every position. They are not accepted as proof that those entries are covered.

`--geometry-only` reports an explicitly partial geometric check. It does not
replay the source data or establish a complete continuation. `--report PATH`
saves the result of whichever mode was run. Optimized Python is rejected.

## Exact construction

Let `B={0,1,4,120}`, `K={3,33,62,91}`, and
`D={3,24,33,62,91,100}`. After O4=3, exchange the first two coordinates if
physical X5 is 24 or 100. The exchange fixes B and K and makes canonical
O5=24 legal. Otherwise use the identity. In physical coordinates O5 is 104
in those two exceptional histories and 24 elsewhere.

The normal O6 reply is 100. A compulsory sixth-round block is played first
and commuted with 100 on the next turn. An early X6=100 uses O6=104, except
for the single canonical 100/104 collision, whose dedicated ordinary book
starts with O6=124.

The main counter line is `{24,43,62,81,100}`. Its two source domains are:

| Fixed X | O before the source reply | Additional X marks | Raw positions |
|---|---|---:|---:|
| B+43 | D+81 | 3 | 234,136 |
| B+81 | D+43 | 3 | 234,136 |
| B+100 | `{3,24,33,62,91,104}` | 2 | 6,441 |

Each main domain has exactly one genuine X-win exclusion, with extra marks
`{30,60,90}`. The early100 domain has no winning exclusion. The ordinary
setup never reaches either excluded main position.

The main post-X7 domain has 246,904 nonwinning positions. There are 376
current-four positions, each with a unique hole outside 43/81. Blocking that
hole leaves at most two X marks on every live line. Consequently at most one
outside block precedes counter completion. Both endpoint adoptions and the
delayed counter use exact actual occupied sets; the four pure H9 source books
fit the same move-order argument. Three small literal H8 certificates handle
the owned-endpoint collisions, and a complete 113-reply H7 book handles both
counter endpoints already occupied by X.

The physical setup consists of 117 fifth moves and 13,455 ordered fifth/sixth
histories. Its dispatcher separates 13,332 normal histories, 115 early100
source histories, two physical collision histories, and six first forced-block
histories. The default gate binds every one of their 1,520,415 legal X7 arrivals.

## Constructive interface

After successful verification, import with `ordinary-5x5x5` on `sys.path`:

```python
from endpoint0_120.strategy import Family, start, advance

family = Family()
state = start()                 # actual O4=3
state = advance(state, x5, family)
```

Every result supplies `reply`, `x`, and `o` in physical coordinates. Continuing
states preserve the exact canonical provider and transport. Terminal states
are `handoff`, `permanent`, or `OWIN`; optional continued permanent play also
handles a full-board `DRAW`. A handoff contains original support masks whose
permanent defense can be reconstructed by the public component-policy engine.

## Recorded full replay

The completed default run checked 8,134 original table allocations and
474,696 direct source positions with fresh local games and fresh matching.
It also replayed all 16 main/early source books, the 113 both-inner replies,
three owned-endpoint collision certificates, and the complete early
100/104 collision book. The main controller received 2,008,959 actual calls.
The physical gate checked all 1,520,415 X7 arrivals and 3,975,773 later
actual replies. Total recorded time was 1,348.167 seconds, with
peak RSS 128,304 KiB.

`receipt.json` is an informational record of that run. The default verifier
does not consume it and repeats every source and binding check.
