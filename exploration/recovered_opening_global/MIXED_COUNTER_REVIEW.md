# Independent review: broad mixed-source counter composition

## Scope

This is a pre-implementation mathematical review. It does not replay source archives, certify a new controller, or establish a new O10 bound.

The concrete setup is F = {0,1,91}, O5 = {4,20,33,43,62}, and the live line {20,41,62,83,104}. After a legal actual O6=c, where c is in R={41,83,104}, the remaining two endpoints a,b can support the lemma below only when both are free.

Primary code reference: [delayed_counter/response.py at 6717d1e](https://github.com/vltanh/lean4-tic-tac-toe/blob/6717d1e/ordinary-5x5x5/delayed_counter/response.py), Git blob 6de92fbacedeb676febd62e1ddd0ba8e3383adc9. Its existing dual wrapper accepts flat certificates only. A mixed-source wrapper must explicitly retain finite policies until their response is consumed.

## Required source meaning

At an equal-turn state (M,B), a pure policy prevents every subsequent Maker win, ignoring any virtual O win. Its legal response either retains that property or returns DRAW on the exact full board.

A one-response source is stronger than a collection of ordinary wins: every legal next Maker insertion must be safe and receive a legal O reply leading to a flat pure policy. A virtual OWIN branch is not a substitute. Its domain must include every legal insertion, with exact occupied sets. The published defensive_response receives the X set after insertion and the identity of the inserted mark.

## Two-completion invariant

Let the actual equal-turn state be (X,O), with distinct free a,b and a winning line contained in O union {a,b}. Maintain certified policies at both virtual states:

- P_a: (X union {a}, O union {b});
- P_b: (X union {b}, O union {a}).

Each policy is pure or has exactly one response left before becoming pure. The actual board and each virtual board must be stored separately.

For the next actual X move p:

1. **Endpoint interception.** If p=a, play b and adopt P_a at identical actual occupied sets; exchange a and b for the other case. A one-response policy must remain a one-response node after this adoption. It has not yet consumed its next insertion.

2. **Outside move and current four.** For p outside {a,b}, preview the response to p in both virtual policies. Neither virtual policy can permit an immediate X win. Any actual current-four hole must therefore lie outside {a,b}: a hole at either endpoint would already win in the completion owning that endpoint. There cannot be two distinct actual holes, because neither virtual O endpoint blocks them and a single pure response cannot defend both.

   If the unique actual hole is h, both previews must reply h. Play actual O=h. The resulting virtual states are exactly (X+p+a,O+h+b) and (X+p+b,O+h+a). Both preview children are now pure, including when the parents were one-response sources. Thus the same dual invariant is restored. Further common blocks require no new source table: the published pure response primitive constructs the updated certificates.

3. **Outside move without a current four.** Play actual O=b and retain the already-previewed P_a child and its pending reply q. This creates a real four-O threat at a. If the next X move is a, play q and adopt the preview child at identical occupied sets. If X plays elsewhere, play a and win on the actual board. The decline cannot already have won for X: the preceding actual board had no X four.

These cases preserve ordinary nonloss. A sequence of common blocks strictly consumes free cells. No short bound on the number of blocks follows solely from the source contracts.

## Collisions and the full board

A legal virtual reply q is outside X, O, p, a and b. It therefore cannot collide with the forced endpoint on the adoption branch. If the next actual X instead occupies q, this is a declined counter; the actual winning reply a remains legal. The implementation must not attempt the now-occupied pending reply on that branch.

A preview can return no O reply only when its virtual board is full and its result is DRAW. At that point the actual board has only a and b left after p. Playing b and receiving the final X=a produces exactly the certified full-board draw, with 63 X and 62 O marks. No ordinary pass or empty reply is permitted earlier.

Only actual O marks may trigger OWIN. The published pure primitive deliberately ignores virtual O wins, checks the actual updated certificate, and handles a reserved cell with no remaining local target through its unused-cell branch.

## Obligations still needed for a complete initial guard

The lemma does not itself establish any of the following bindings:

- **Legal entry into the stated O5 position.** The earlier O4/O5 moves, X5=43 interception, and all earlier current fours need their own actual dispatch. For example, raw X6={0,1,31,61,91,121} already wins on {1,31,61,91,121}; it cannot be included merely by saying X6 contains F. Its predecessors must have been handled before the fixed O5=43 route.
- **Exhaustive choice of c.** Every allowed X6 must either choose a free c with both remaining endpoints free and both virtual policies in proved source domains, or enter an explicit exceptional controller. A current-four or quiet-fork exclusion in a source cannot silently disappear at this selector.
- **All source premises.** Broad41, broad83, selected104 and any finite residual catalogs must each finish their independent gates. For every selected call, exact X/O sets, source index, motion, policy depth and legal response must agree. Candidate coverage and source counts alone do not prove these bindings.
- **Already-owned endpoints and initial forced blocks.** The dual lemma assumes both endpoints are free. Pair interceptions, take31, owns31, and the published counter81 route require their stated actual interfaces and complete response domains. Likewise, an outside forced O6=h does not yet establish the three-O counter configuration. Its postblock adapter must prove the actual/virtual O-set exchange before adopting a source node.
- **Ordinary versus pure adapters.** A completed ordinary controller may be adopted once its real occupied sets and turn coincide. It may not be used as a virtual pure completion unless its stronger pure-policy premise is separately proved.
- **A complete actual controller gate.** The eventual gate must cover every setup/interception/forced route and retained finite-policy branch, check real counter declinations, continue representative pure policies, exercise the exact DRAW boundary, and bind all code/data hashes. This remains distinct from running the source gates.

The useful simplification is that, once the two-completion invariant is genuinely established, repeated later common blocks are handled by pure-policy updates. Extra tables are needed only for branches that have not established that invariant or cannot legally enter it. Earlier opening corollaries remain conditional on all their own entry and exception bindings.
