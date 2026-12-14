# Eight owned-124 fifth roots

The exact ordinary-game roots have O4 = `{0,33,62,91}` and
X5 = `{1,120,124}` plus one of these pairs:

`{90,94}`, `{92,94}`, `{52,79}`, `{90,92}`, `{30,90}`, `{24,115}`,
`{12,19}`, `{95,104}`.

Each root reaches an actual O win or a permanent Maker–Breaker defense by
O9. This is a finite fifth-root theorem. It does not assert completion of
the whole already-owned-124 family or an empty-board strategy.

## Actual controller

For the first six canonical pairs, play O5 = 20. If X6 = 104, play
O6 = 4 and use that pair's complete 113-response collision book. Otherwise
play O6 = 104. The last two pairs are the exact x/y reflections of
`{52,79}` and `{24,115}`: their initial replies are 100 and 24, with O6 = 4
when 24 is intercepted. Reflection transports the actual occupied sets, replies, and
every support cell.

The canonical normal O6 set is `{0,20,33,62,91,104}`. Its line
`{20,41,62,83,104}` has three O marks and free endpoints 41 and 83.
For each canonical pair S, the source files supply all 112 pure virtual
completions of each orientation:

- X7 = `{1,120,124}` + S + `{41,v}`, with O7 = 83.
- X7 = `{1,120,124}` + S + `{83,v}`, with O7 = 41.

Here v ranges over the exact 112 legal cells outside the fixed marks,
normal O6 set, and both endpoints. Each completion is a flat, independently
checked Maker–Breaker allocation. A virtual O win is never accepted as a
substitute for such a defense.

If X6 already owns one endpoint, the corresponding completion directly
answers X7. The other endpoint arriving at X7 uses one separately checked
double-endpoint certificate. If X6 owns neither endpoint, the published
pure two-completion response algorithm supplies the ordinary defense:
both virtual policies answer a current four at its common hole; on a
quiet move O starts the real four-mark counter, whose endpoint is then
forced or O wins.

## Safety and round bound

The verifier independently regenerates all 109 board lines. For each pair,
the fixed fifth root has at most two X marks on every O5-live line. Each
fixed virtual six-mark base has at most two X marks on every normal-live
line. These conditions exclude an intervening X win, a first X6 four, and
any current four in the required virtual H7 completions.

The common-block bound is checked on actual states, not inferred from a
sample. Starting at every one of the 112 normal X6 states, the verifier
enumerates every legal next X move and recursively follows every current
four. There is at most one common block in each of the six canonical
fibers. An endpoint arrival aligns with a permanent source; a quiet move
starts the counter and needs at most one further X move. Hence the last
handoff occurs by O9.

For a counter's non-endpoint X move, the live-incidence bound of three
excludes an X win, and the same free endpoint completes the actual O
line. The gate proves this universal branch geometrically and exercises
its actual callback. It separately replays every forced counter response,
every common-block continuation, and all other nonterminal actual branches.

## Replaying the proof

Run `python3 -B verify.py` from any directory. The default gate independently
rechecks all 1,344 virtual leaves, six double leaves, and 678 collision
leaves from their original masks, including exact planar minimax and fresh
crossing matchings. It then checks the finite geometry, all 920 actual X6
prefixes of the eight physical roots, the complete nonterminal ordinary
transition tree, support transport, and continued play after handoff.

No discovery bitmap, native search program, saved game result, or large
source-family coverage receipt is a proof premise. The compact source files contain only their exact domains and original
certificates; the default gate rechecks every exported certificate directly. The manifest binds all
package inputs and public checker/response primitives. Input hashes are
checked again after verification, and solver aliases, verifier counters,
caches, and the address-space limit are restored.

`verified.json` is deterministic. Optional `--report PATH` stores timing and
memory separately. Optimized Python execution is rejected. The verifier
uses at most a 512 MiB address-space limit and enforces a 240 MiB RSS ceiling
between actual-root phases.

## Interface

`strategy.Family().start(x5)` and `.advance(state, xp)` return dictionaries
with actual `kind`, `reply`, `x`, and `o`. A `handoff` contains a flat actual
certificate and remains executable for subsequent play. `OWIN` and `DRAW`
are terminal. Default construction requires the completed deterministic
receipt to match current proof inputs; incomplete source data fail closed.

`strategy.proof_inputs()` uses repository-relative paths, so a fresh clone
at a different absolute path preserves a receipt at the same repository
location. Moving the package to a different repository-relative location
requires its default gate to regenerate that location's receipt.

