# Four pair-24 fifth roots

The exact ordinary-game roots have O4 = `{0,33,62,91}` and
X5 = `{1,120,124}` plus one of these four pairs:

`{24,95}`, `{24,105}`, `{104,115}`, `{45,104}`.

Each root reaches an actual O win or a permanent Maker–Breaker defense by
O9. This finite theorem concerns these four fifth roots. Earlier opening
consequences require their own complete predecessor bindings.

## Actual replies and source domains

For the two canonical pairs `{24,95}` and `{24,105}`, play O5 = 20.
If X6 = 104, play O6 = 4 and use the complete 113-response collision book.
Otherwise play O6 = 104. The other two pairs are the exact x/y reflections:
their first replies are O5 = 100 and O6 = 24, with O6 = 4 when X6 = 24.
Reflection transports actual occupied sets, replies, and every support cell.

The canonical normal O6 set is `{0,20,33,62,91,104}`. Its line
`{20,41,62,83,104}` has three O marks and free endpoints 41 and 83.
For each canonical pair S, the source supplies all 112 pure completions
in each orientation:

- X7 = `{1,120,124}` + S + `{41,v}`, with O7 = 83.
- X7 = `{1,120,124}` + S + `{83,v}`, with O7 = 41.

The variable v ranges over the exact legal cells outside the fixed marks,
the normal O6 set, and both endpoints. These are flat original certificates;
the verifier reconstructs their local games and actual crossing matchings.
A virtual O win is never accepted in place of a permanent defense.

If X6 already owns an endpoint, its source directly answers X7. An X7 move
at the other endpoint uses the separately checked double-endpoint
certificate. When neither endpoint is owned, the published two-completion
response algorithm blocks a current four at the common forced hole. On a
quiet move it starts a real four-mark O counter, after which X must occupy
its free endpoint or O wins.

## Safety and the O9 bound

The gate regenerates all 109 board lines. The fixed fifth roots and each
fixed virtual six-mark base have at most two X marks on every relevant
live line. Thus X6 cannot form a four, and the required virtual H7 source
states are nonwinning and have no current four.

The common-block bound is exhaustive: the gate starts from every normal
X6 state, checks every next X move, and recursively follows every current
four. Each canonical pair permits at most one such block. The independent
source censuses give nine distinct first blocks for `{24,95}` and twelve
for `{24,105}`; every post-block live line has at most two X marks.
After a block, an endpoint move aligns with a pure source; a quiet move
starts the real counter and needs at most one further X move. The last
handoff is therefore at O9.

For non-endpoint moves during that real counter, live-X incidence at most
three excludes an intervening X win. The same free endpoint then completes
the actual O line. This universal branch is checked geometrically, with an
actual callback witness. Every forced counter response and all remaining
nonterminal branches are replayed individually.

## Fresh default gate

Run `python3 -B verify.py` from any directory. It freshly checks all
448 virtual certificates, two double certificates, and 226 collision
certificates. It then checks all 460 actual X6 prefixes of the four roots,
every nonterminal ordinary continuation, the finite common-block bound,
and one continued permanent-defense reply for each physical root.

No discovery coverage or large-family source receipt is a proof premise.
The manifest binds the compact original source files and the public
checker and response primitives. All hashes are checked again after the
gate. Solver aliases, counters, caches, and the prior address-space limit
are restored. The verifier uses a 512 MiB address-space ceiling and checks
a 240 MiB RSS ceiling between physical-root phases. Optimized Python
execution is rejected.

`verified.json` is deterministic. Optional `--report PATH` keeps timing
and peak memory separate. Moving the package to a new repository-relative
location requires running its default gate there to bind the new paths.

## Constructive interface

`strategy.Family().start(x5)` and `.advance(state, xp)` return dictionaries
with actual `kind`, `reply`, `x`, and `o`. A `handoff` includes a flat actual
certificate and remains executable for later moves. `OWIN` and `DRAW`
are terminal. Default construction requires the completed receipt to match
the current inputs. `strategy.proof_inputs()` returns repository-relative
pins. The two helper modules have distinct names so this package can be
imported alongside the earlier compact-fiber package.
