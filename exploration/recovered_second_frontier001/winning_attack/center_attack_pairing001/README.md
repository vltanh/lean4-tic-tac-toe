# Small central-X pairing A/B experiment

This is a diagnostic continuation of the positive-only central-X pilot. It keeps that pilot's win DAG checker and search implementation unchanged. It does not infer a root loss from a beam, horizon, visit limit, failed matching or failed proof attempt.

## Question and bound

The first pilot completed 588 tasks. Every root attempt reached its 50,000-visit cap; its proof pool did not saturate. The next experiment tests an actual-board defense certificate rather than raising that cap.

There are five independent jobs, for initial O at 0, 1, 2, 7 and 12 after X62. Each uses the original first X2 choice at absolute horizon27, beam24 and the same seed. Each job runs three fresh-cache modes: unchanged search, observe-only pairing, and pairing pruning. Every mode has only 5,000 visits and 30 seconds; the total planned budget is 75,000 visits. Modes share no positive, negative or pairing cache.

The wrapper retains the frozen Attack implementation. It adds an oracle only where the ordinary tactical, horizon and current-cache checks do not already return. A successful prune consumes the original entry tick. Ordinary win certificates still pass the original independent checker; every saved proof receives a fresh replay in a separate verifier action.

## Exact pairing certificate

At an equal-turn actual board, call a line X-live when it contains no O mark. Reserve two distinct free cells on every X-live line, with all reserved cells globally disjoint. O answers a move in a pair with its mate when needed and otherwise plays any legal free cell. This prevents an X line permanently. An actual O win can terminate the game sooner.

The existing theorem FiveCube.Pairing.valid_survives in ordinary-5x5x5/FiveCube/Pairing.lean proves the corresponding invariant. That file is an authenticated basis input, not a new Lean replay in this experiment.

The generator first applies the necessary density test 2*live_lines <= free_cells, then solves exact bipartite matching with two identical slots per live line. Distinct cube lines meet in at most one cell, so a pair cannot cover two different lines. A set-based checker independently validates the actual board, every live-line pair, freeness and global disjointness. It never calls the matching generator.

Only a freshly checked, fsynced certificate may enter the pruning cache. Pairing failures remain NO_PAIRING_CERTIFICATE and never become game losses. The cache is bounded at 4,096 exact boards; the separate certificate journal is capped at2 MiB. Limits remain UNKNOWN. No whole-root O strategy is inferred from selectively explored X moves.

## Preliminary V8 measurement

A separate, fully bounded V8 port tested these same five cases at 5,000 visits per mode. All roots remained UNKNOWN. In observe-only mode, 21,676 of 25,005 baseline ticks were below an independently checked pairing defense. In four cases this was about 99%; the O1 case was about 37%.

Pruning made 1,304 exact cutoffs and reduced horizon returns from 10,835 to 8,391 at the same visit cap. The small, unrepeated V8 sample used about 47% more wall time with pruning. That is evidence of useful pruning opportunities, not evidence of a speedup or a Python performance prediction. All 2,289 distinct sampled certificates and exact diagnostic code/reports were preserved separately.

The Python A/B records attempt status, ticks, observed defended-subtree ticks, matching calls/edge visits/time, verified certificates, actual cutoffs, journal caps and fresh proof replays. These measurements decide whether to optimize matching or retain it. A larger blind budget increase is outside this proposal.

## Authority and operational boundary

The proposal pins this package, every original pilot code/data/basis input, its exact proposal, and the Lean pairing basis. The workflow checks the proposal and file hashes before execution. A mandatory fresh original-pilot preflight runs first; the pairing preflight checks independent 109-line geometry, three documented pairing examples, five invalid-certificate mutations and all five initial density failures.

Outputs go to a fresh directory outside the checkout. Writer/export locks prevent reading a live journal. Signal handlers request a bounded stop; the existing win-node admission remains unchanged. Every unique pruning certificate is independently checked before fsynced admission. A fresh action rechecks all three positive DAGs and all pairing certificates after the writer stops.

The workflow uses pinned Actions, Python3.11, contents:read, narrow code/workflow triggers and bounded GNU timeouts. Always-run export is conditional on successful code authentication; artifact upload remains unconditional. No refs, source proofs or publication files are changed.

Each stopped mode and the small summary are exported separately under CENTER_PAIRING_BUNDLE_BEGIN/CHUNK/END. Require matching labels/O indices, complete indexed chunks, strict base64 and compressed/raw/member hashes before recovery. Incomplete exports are diagnostics only. The full output directory is also retained as an artifact.

## Comparison with other search changes

A persistent exact frontier can avoid restarting unresolved work and is complementary. Proof-number scheduling must keep every unexpanded O reply unresolved and must not close an X node while any unexpanded legal X move remains relevant to a loss claim. Pairing leaves supply genuine certified nonwinning states; beam or horizon misses do not.

A failure cache is reusable only for its precise bounded search problem: actual board, remaining horizon, selected moves/order/profile and applicable proof-cache assumptions. A shorter-horizon miss does not refute a longer search, and the original pilot changes both beam and seed between horizons. This experiment therefore keeps its ordinary miss cache local.

The same pairing leaves could support a separate O-defense DAG: every legal X move is covered, O chooses one legal reply, and leaves are actual O wins or checked pairings. For a central-X first-class defense, O needs only one initial reply; O0 would leave 22 X2 stabilizer representatives. That is a concrete future interface, not a completed defense or an authorized large tree search here.
