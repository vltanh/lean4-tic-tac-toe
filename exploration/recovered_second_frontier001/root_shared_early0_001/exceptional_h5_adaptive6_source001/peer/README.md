# Source6 independent peer review

Status: PASS_FOR_FRESH_SOURCE_GATE. This bundle does not admit a source or close H5=91.

The reviewed production is revision2 freeze 071a3a7b47170dd84829d5cf5acc74956687eae2, authority 98f0e08245e6e779400d4d1c2741f15f5f7da3ba. Its canonical book is H5=91, O5=30, X6=109, O6=20. There are107 direct X7 choices and six counter choices27,53,93,105,106,108. Each counter replies32, then answers every X8 except34 by the immediate winning34. Forced X8=34 receives43 when X7=53 and41 otherwise.

## Reproductions

Materialize reproduction_refs.json as raw strings without changing bytes. Evaluate reproduce.js as a function and call reproduceExceptional6Peer(u, raw, pins). The utility u supplies canonical JSON, byte/SHA256 operations and assertions. The function verifies every input pin, freshly derives all3323 row/board matching checks and113 bindings, rechecks all110 exact local games across185 slices, and audits every supplied fullplay transition. It reproduces reproduction_result.json. The matching derivation uses independent breadth-first augmenting paths and first-compatible row witnesses.

The pure_reference.js factory takes (u, rows, index, literalFactory, options). Call .pureFixtures(firstToken,lastTokenInclusive). The ordinary_reference.js factory takes (u, rows, index, pureFactory, literalFactory, options). Call .run(firstOrdinal,lastOrdinalExclusive). Parse rows.jsonl one record per line; index.json is the independent index. The literal solver pin is3d89cc6aacf47f89797af3d08f1ccb3b23ce4e62. Execution used a32768-entry cache, maxNodes80000000 and maxMillis45000, with pure chunks of four tokens and durable per-fixture checkpoints. There were no unresolved fixtures or resource stops.

Pure tokens1–31 are direct56-step witnesses; tokens32–37 are forced55-step witnesses. Ordinary ordinals0–106 are direct choices. The following six111-fixture groups correspond to the listed counter choices. Parity uses the raw variable index, as recorded in fixture_plan.json.

The combined references contain37 pure fixtures/2066 virtual steps and773 ordinary fixtures/4181 steps. All ordinary games and all pure ordinary projections ended OWIN. Pure continuations include1196 steps after the actual O terminal. Fullplay auditing checks addresses, selected X parity, legal X before O, actual free-cell ranks, first/counter replies, terminal timing and exact final boards.

Transcript digests hash the concatenation of canonical per-record JSON plus newline; they do not hash one enclosing JSON array.

## Production review

semantic_review.json and revision2_producer_replay.json cover issued-state seals, exact pending-board/frame/reply validation, descendant identity, actual timing/ranks, constructor and lifetime checks, input closure and failed-run export exclusion. Revision1 retained an incorrect assembly frame-count assertion. Revision2 repairs precisely that assertion and rebinds authority/workflow; source, native, domains, policy and verifier bytes remain unchanged. The final review supersedes the earlier revision1 binding.

The aggregate temporarily creates completion descriptors to exercise the real constructors. The recovery contract promises failed-run export exclusion and does not promise physical rollback of those temporary descriptors. A successful stopped six-phase driver and all22 exact outputs remain necessary for admission.

receiver_tests/shard_120_223.json records103/103 independent frozen-receiver cases. The receiver owner separately executed the complementary120 cases, numeric controls and compressed controls. The peer does not claim to have rerun the producer's reported50 mutation controls.

A fresh native/Python/public source gate is still required. Root owns launch, source identity, one-time original intake, independent runtime-hash comparison and admission. No original endpoint was read and no ref was changed during this review.
