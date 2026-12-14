# Ten-position Primary009010 kernel proof candidate

This package is ready for a fresh Actions build. Both Source009 and Source010 runtime sources are accepted. The new Lean family remains a candidate until the generator runs, Lean compiles every proof module, and the axiom audit passes. No local Python or Lean execution is claimed.

## Concrete theorem interface

Module: FiveCube.Primary009010H7.

The entry theorem family_before_O7 states, for every fuel and every entry in the exact ten-element admitted list:

```lean
¬XWins fuel false (BitboardDefense.marks entry.2) (BitboardDefense.marks o6)
```

Here X has seven marks and O has [4,30,31,33,62,91]. The strategy plays O7=32. family_after_O7 proves the resulting X-turn position. Each literal start also has complete_book_INDEX, after_O7_INDEX and before_O7_INDEX declarations. scope_size, scope_unique and positions_unique check the exact roster. This does not claim an H6/H5 controller or a solution from the empty board.

| H7 index | Forced H8 index | Global support | O8 after X8=34 |
|---|---|---|---|
| 121632 | 113711 | 3 | 24 |
| 121637 | 113716 | 1 | 24 |
| 122630 | 114616 | 4 | 104 |
| 123042 | 115012 | 3 | 24 |
| 123332 | 115292 | 1 | 24 |
| 123647 | 115597 | 4 | 104 |
| 123987 | 115927 | 2 | 104 |
| 124742 | 116662 | 2 | 104 |
| 125072 | 116984 | 1 | 24 |
| 191572 | 180784 | 3 | 24 |

Supports1/2 are the Source009 canonical/XY rows;3/4 are the Source010 canonical/XY rows. The ten starts are disjoint from the accepted Primary006 Lean150 roster.

## Kernel proof construction

The accepted Primary006 generator is ported by explicit scope, namespace and mask substitutions. Its canonicalizer, exact recurrence, local pairing, crossing matching and explicit term renderer are unchanged. Four supports produce eight distinct local games, with at most16 local cells. Each forced pure book has five local components and23 disjoint crossing pairs:280 component uses and230 crossing pairs across the ten starts.

The generator emits explicit LocalFamilies/LocalMoves proof terms. Kernel-checked composition validates each local response, embedding, disjoint footprint and line coverage. The unchanged public OneEndpointDefense.one_endpoint_nonloss_of_book proves the ordinary counter step, including the extra-cell X-safety obligation. External solver results and source receipts are not Lean premises. All checks use decide +kernel; the axiom audit allows only propext, Classical.choice and Quot.sound.

Expected Positions.lean and Strategy.lean are fully materialized under review/expected. The runtime generator must reproduce their exact byte identities. Local*.lean and Leaves0.lean are generated and compiled during the fresh build; their complete source bytes must be exported.

## Immutable inputs and execution

Public dependency basis: 070076c597aa1afeeb16bad3fa11d9f3d53c2f05.
Stable research launch basis: 7718781aa8231d222aaad19bfc7a6fc5aab3030a.
Authority blob: d8811fc8ec1c01228a9eca4e93b152846190359b.
Authority SHA256: 3b66c73809f2c7455ac192035a588385261cc96821283bf7c9e2f8f921ceb866.
Workflow: .github/workflows/primary009010_h7_lean001.yml.

All30 inherited inputs match the public basis by Git identity and full bytes. The23 unchanged foundations include the already-public OneEndpointDefense lemma. The isolated workspace adds only the generator, runner, axiom audit and three seed files. It uses Lean4.36.0, pynauty2.8.8.1 and the same pinned Actions/dependency versions as the accepted build. There are eight exact workflow push paths; no foundation path is changed.

The workflow authenticates and copies the36 proof inputs into a fresh workspace, checks Python syntax, then runs toolchain, generate, build and axioms phases. It retains the accepted process cleanup, group RSS watchdog, timeout and complete-output framing. review/output_contract.json gives the exact phase arguments, dynamic file-count formula and completion requirements. The actual run/attempt/head must be bound before recovery.

## Preparation replay

Materialize the pins in review/references.json, then call auditPrimary009010Lean(u, git, rawInputs, pins) from review/audit_candidate.js. The passing result is 1a1a935fd877329bf4940eade4afd002318b405d.

This replay authenticates48 blobs, verifies the exact whole-file ports and public import graph, freshly checks40 row/board combinations and eight literal local games, and checks all1110 ordinary X8 prefixes:1100 immediate OWIN replies and ten forced pure handoffs. It also verifies the exact static theorem sources and narrow workflow binding. These preparation checks do not replace Lean compilation.

No refs, repository files or workflow state were changed by this preparation; only immutable blobs were created. No original job/log endpoint was requested.
