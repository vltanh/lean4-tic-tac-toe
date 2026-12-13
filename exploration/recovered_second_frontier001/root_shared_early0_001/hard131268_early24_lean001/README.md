# Concrete early-O6=24 Lean books

This package generates and compiles a concrete ordinary nonloss theorem for the single H6 position

- X = {0, 1, 20, 60, 100, 120};
- O = {4, 31, 33, 62, 91};
- O's next move is 24.

The final declaration is FiveCube.Hard131268Early24.nonloss_before_O6. For every natural-number horizon it excludes an ordinary X win from that exact position. It supplies two explicit Lean LocalBooks for the difficult X7=90 continuation, together with the other 112 first responses. It makes no empty-board or full-router claim.

## Existing proved bridge

The implementation reuses the repository's current proof standard and construction:

1. TicTacToe.LocalFamilies.Defense, split_pair, from_parts, with_replies and compose check each finite planar defense and each disjoint pair. The proof-search recurrence and pynauty canonicalizer only select explicit proof terms.
2. LocalFamilies.checkParts checks every actual cube line against the fresh disjoint components. Its proved compose theorem turns the components into a numeric LocalBook.
3. LocalMoves.with_moves checks all 109 legal moves in each endpoint book. BitboardDefense.book transfers the proved numeric books to FiveCube.HasLine.
4. CounterDefense.two_endpoint_nonloss_of_books supplies the ordinary two-book counter. It permits repeated equal replies and has no uniform shallow handoff bound.
5. The remaining 112 responses use LocalDefense.reply_nonloss. A kernel-checked finite case split covers all 113 X7 moves; CounterDefense.replies_nonloss and reply_nonloss give the concrete H6 theorem.

The local proof renderer is the unchanged six-cube renderer, already used by generate_h24_guard.py and generate_take31_postblock.py. The new generator follows those constructions. It uses the frozen 105 proposal rows and exact 330 row bindings, and freshly constructs crossing pairs. The 79 equal/30 unequal initial preview census is not a formal premise: the general counter theorem requires the two completed books.

All emitted finite decisions use decide +kernel. No external minimax Boolean is installed as a theorem. The axiom audit requires the two concrete book declarations, counter_nonloss, nonloss_after_O6 and nonloss_before_O6, and rejects transitive dependencies beyond propext, Classical.choice and Quot.sound. This also rejects sorryAx and native_decide's non-kernel reduction axiom. The compiler and audit still have to run before any concrete-instance claim is accepted.

## Exact inputs and bounds

The authority pins 34 files: the complete 22-file Lean import graph, six Lake/toolchain configuration files, the existing renderer, three new generator/runner/audit files, and two candidate-data files. All 29 existing inputs were read at immutable checkpoint158. The Lean toolchain is v4.36.0; pynauty is 2.8.8.1. The official Lean setup action is pinned to ba3fdfe5c4476c925da13bf11a005ddb47e47aee, with project caches and automatic builds disabled.

Generation is limited to 600 seconds, 768 MiB address space, 10,000 local proof nodes, 128 generated source files, 4 MiB per source and 16 MiB total generated source. Compiler subprocesses inherit a 3 GiB address-space limit; a sampled 4 GiB process-group RSS watchdog stops excess usage. The build has a 3,600-second deadline, the axiom audit 900 seconds, and the complete runner 5,400 seconds. Each phase log has a 2 MiB capture budget; overflow terminates the phase and prevents completion.

The durable envelope retains every generated Lean source, generation report, audit script, phase log and run receipt. It permits at most 160 files, 32 MiB raw file bytes, a 72 MiB JSON envelope, 8 MiB compressed bytes and 12 MiB framed stdout. It never drops an oversized proof to report success. All original text and compressed evidence are also uploaded as a recovery artifact. Compiled .olean files are hashed, with a 512 MiB total bound; their complete source is retained for reproduction instead of exporting those binaries.

The runner preserves the previously reviewed stop/reap and real-SIGTERM preflight. Complete evidence requires all four phases (toolchain, generate, build, axioms) to return normally, every generated module's .olean to exist, and the pinned axiom audit to report all five required declarations. An incomplete run can export diagnostics, but cannot claim the concrete H6 theorem.

## Invocation

The frozen workflow authenticates the authority and its immutable basis before execution. It generates into a new FiveCube/Hard131268Early24 directory, runs lake build FiveCube.Hard131268Early24.Strategy, and then runs the explicit axiom-audit script. Existing generated sources are never overwritten. Root owns workflow publication and original-output recovery.

No Python, native, Lean compiler or axiom-audit execution is claimed by this prelaunch package.
