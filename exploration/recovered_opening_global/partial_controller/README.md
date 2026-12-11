# Partial broad counter controller

This package implements actual play from the fixed frame
F={0,1,91}, D={4,20,33,43,62}, with counter endpoints drawn from
{41,83,104}. It is a partial controller and a binding verifier. It does
not assert a complete guard, third root, second move, or empty-board result.

## Status and source boundary

The default primary providers are the separately completed packages:

- broad_counter_sources.ghost41.extension.source.Family
- broad_counter_sources.ghost83.extension.source.Family
- broad_counter_sources.owns31.source.Family

Their normal constructors must accept their exact completed receipts. No
unverified constructor path or candidate table is used. Their source archives
are not replayed by this binding verifier.

Two additional contracts remain required for a complete controller:

| Contract | X7 domain | Before O6 |
|---|---|---|
| small7877 | The exact 7,877 small roots containing{0,1,91} | {4,20,33,43,62,104} |
| take31 | All nonwinning X7 containing{0,1,91,104} | {4,20,31,33,43,62} |

They are absent by default. A requested absent source raises
MissingSourceContract with the exact source X/O state. An explicitly supplied
module must expose a byte-bound completed_receipt(), proof_inputs(), BASE,
BEFORE and Family().reply(x7). Its response must be a legal O7 move and either
a flat pure policy or a complete 111-response book with flat pure O8 leaves.
The source bound must be at most O8. Candidate coverage is not accepted as
that contract.

The small-source compatibility layer may normalize its checked
complete_source / maximum_handoff_round receipt fields into complete /
maximum_source_round. It must retain all original checks and must not bypass
its receipt requirement.

## Actual API

Family.start(x5) plays O5=43 from the quiet five-X subdomain against
D-{43}. The three earlier fifth fours are deliberately rejected; their earlier
dispatch lies outside this module.

Family.after_sixth(x6) returns the actual O6 reply at a nonwinning six-X
state against D. Family.advance(state,xp) accepts the next legal actual X
move. Results contain kind, reply, x and o. Every returned move is checked
against the previous actual occupied sets.

A setup node can name a required later contract even when that contract is
absent. Such a node is a conditional prefix, not a completed defensive promise.
The subsequent source call fails explicitly. The one-sided state's fallback
field likewise identifies its required small or take31 continuation.

Internally, pure policies have remaining=0. Completed primary projection or
published81 policies are normalized to deferred nodes with remaining=1.
Standard source books also have remaining=1. A step through either finite
form must return a flat pure policy. No virtual O win terminates a shadow.

Actual wins are recognized only after the actual O move. A draw is accepted
only at the full 125-cell boundary with 63 X marks and 62 O marks.

## Implemented routes

The two-sided state stores both exact virtual completions. An endpoint
insertion adopts the corresponding completion. A current four produces the
same forced reply in both completions and updates the two shadows. Otherwise,
the actual endpoint counter retains one already-computed pure response until
X takes the forced endpoint. Declining it yields an actual O win. Repeated
common replies are permitted; no uniform handoff-round bound is claimed.

The one-sided state stores only the safe primary completion. It plays the
unsafe endpoint immediately after a quiet insertion, or when that endpoint
is itself the forced block. An outside common block advances the pure shadow;
the finite geometry permits at most one such block. An unsafe endpoint
interception enters small7877 directly or by an exact deleted-X/forced-reply
exchange. This subroute has the conditional O9 bound established by the
separate exhaustive geometry checker.

Initial forced blocks preserve exact source timing:

- Owned41/83 uses the small source's forced reply in exchange for actual104.
- Owned104 uses take31, owns31, or the exact published counter81 exchange.
- R-free histories delete an earlier X mark, use a safe primary, and consume
  that mark to obtain the already-played forced block.
- For the initial forced holes41 and83, a later X7=104 exchanges the forced
  take31 reply for actual31. All other nonendpoint X7 moves receive actual104
  immediately; no later X8=104 remains legal.
- The forced hole104 uses the two completed inner primaries.

The counter81 helper is reconstructed from its two published flat
certificates, freshly checked at their exact boards. Its two common-block
carriers are retained; no live-incidence-two assumption is imposed.

## Binding gate

Run the smoke pass first, then the full available-interface binding pass:

    python3 -B verify.py --mode smoke --report /tmp/broad_controller_smoke.json
    python3 -B verify.py --mode bindings --report /tmp/broad_controller_bindings.json

Use --ghost41-module, --ghost83-module and --owns31-module to select the exact
completed private packages if public-path receipts are not yet available.
Use --small-module and --take31-module only after those interfaces have
independently completed source receipts.

The full binding pass regenerates 109 lines independently. It checks all
260,129 nonwinning X6 entries, all 113 next insertions after each of 379 outside
initial blocks, all 339 histories for the three initial holes in R, the full one-sided finite graph, and one legal actual
predecessor for each of 7,877 small roots. Every unavailable source call remains
in the report. Such a call is never counted as a successful transition.

It executes the generic two-sided cases for every observed source-policy
mode, the counter81 common-block closure, and a separately checked near-full
board fixture that reaches the pending-None draw boundary. It does not
enumerate all X7 replies of every ordinary two-sided broad entry. Its report
states that limitation explicitly. For every counted counter decline it
checks the exact no-four condition and real winning carrier, and additionally
executes one actual decline per counter.

Used terminal policies receive the public exact local-game and matching
checks. Inputs are hashed before and after. Caches, verifier aliases/counters
and the inherited address-space limit are restored. The recursive cache and
top-level memoization are bounded by the existing public runtime, with an
additional 8,192-entry local-setup cache. The process retains the 512MiB address
limit and checks the 240MiB RSS target between phases.

The verifier always reports complete_guard=false. A successful binding
report is not a source-archive replay or a complete ordinary-game theorem.
Only its explicitly enumerated successful calls and geometric bindings are
claimed.

## Independent conditional geometry reference

The offline exhaustive v2 artifacts remain available as unreferenced Git
blobs in vltanh/lean4-tic-tac-toe:

- checker: d49036ca821f18c115bbc23bf500f35c7af6c50c
- deterministic report: 9e1fe386fae06e89155e02d5e20c7066beb6714f
- argument: 59e7e233fed1f726e51f97cc06ae31c1feb6d749

Those artifacts include the full 339-history initial-hole-in-R census. They
are explanatory references, not hidden inputs or substitute source proofs.

## Execution status of this bundle

The code was prepared while the native workspace was offline. No Python
smoke or binding receipt is included or claimed. The supplied commands must
run against completed source receipts before any executable-binding result
is published. No existing public source bytes were edited.
