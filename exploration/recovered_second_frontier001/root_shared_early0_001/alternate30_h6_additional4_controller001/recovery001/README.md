# Four-H6 independent recovery receiver

Ready for root review and a fresh source gate. All 80 freshly rerun synthetic controls pass. This revision supersedes the withdrawn delivery a166a3b68d57d56817def52249cfef8fa766b17f. This package does not admit the four new roots; accepted H6 coverage remains 6304/6555 until the actual gate succeeds. The conditional total is 6308/6555.

## Frozen scope

The four literal H6 indices are 27198, 131295, 173202 and 176033. Their 452 legal X7 callbacks route to direct (288), primary (136), primary002 (20), primary006 (4) and primary011 (4). All sixteen accepted provider boundaries remain explicit inputs. Each root reaches exactly one of the two accepted Source011 leaves.

The start uses finite handoff rank 3. Replies have rank 0 for pure children and rank 1 for counters. These ranks are distinct from actual free-cell counts. The gate requires 164 forced counter handoffs, 164 sampled immediate OWIN branches, ten complete ordinary fixtures, 25 mutation rejections and 6551 rejected outside starts. No finite provider entry is reachable.

Production is bound to corrected producer revision 2, freeze ae00f89194386aeba91a8961e7bcf45ac425c729 and authority 6bbff1d98de3bf148f750751ae4ef3e93faa22f4. Receiver freeze is ae7e44a124230415ed7367f876a646785b3be16c; helper freeze is 9f1d8b9dcc5eb254024d23731ef1503fea1c006f. No production or helper byte changed after these freezes.

## Prelaunch correction

The producer emits `default_contract.initial_handoffs_checked = b.FIXTURES = 10`: five records exercise the explicit constructor and five exercise the no-argument constructor. The first receiver incorrectly used the root count, 4; its synthetic fixture repeated that mistake. The previous 79 passing controls therefore did not establish compatibility.

Root confirmed no H64 gate had launched and no H64 original output had been read. The withdrawn delivery, old compatibility note, old validation and 79-case result are retained under prelaunch/ as diagnostic history. The repair changes exactly one consumer scalar and its fixture scalar to 10, then adds a regression rejecting 4. All 80 controls were freshly executed after corrected production/helper freezes. The old 79 results are excluded from the current pass count.

A direct review compares 201 emitted field positions and 117 literal or macro values against the frozen producer, including the full guard-label order, completion flags, default and performance shapes. It found no additional mismatch. The updated producer compatibility record is 4deea53c04092344e882282a6ae8da324fbd0370; the prior 212c2097 record is superseded. Dynamic runtime values still require the actual fresh gate.

## APIs

Evaluate each production file as a function expression:

| Stage | API |
|---|---|
| Decode | `decodeH64Log(log, u, makeSHA)` |
| Manifest | `checkH64Manifest(decoded, u, refs, observed)` |
| Stream | `await streamH64Files(decoded, plan, u, makeSHA, progress)` |
| Receipts | `checkH64Recovery(transport, u, refs, observed)` |

The raw reference object has exactly six keys: `authority`, `dependencies`, `expected_geometry`, `expected_interfaces`, `expected_fixture_plan` and `source_binding`. All values are raw UTF8 strings except `dependencies`, which contains sixteen raw descriptor strings keyed by role. The immutable map is in raw_references.json.

Use the pinned shared codec, gzip, common and streaming SHA helpers listed in references.json. Both fixture functions are declared by fixture_tools.js: `makeH64Fixture(refs,u,options)` and `packH64Fixture(fixture,u,options)`. To expose both, evaluate the file text followed by `;({makeH64Fixture,packH64Fixture})`.

The test API object is `{make,pack,check,decode,manifest,stream,makeSHA}`. Main tests use `testH64Recovery(u,api,refs,{fixture,packed,start,count})`; boundary tests use `testH64FocusedBoundaries` with the same arguments. The three identity controls use `testH64ActualBinding(u,api,refs)`. Test requirements record exact module pins, catalogs and immutable chunk results.

## Actual binding

The supplied binding is synthetic and must be replaced by root before reading any actual output. Its exact format is `O30-H6-4-SOURCE-BINDING-V1`, with keys `format,source,authority,output,source_outputs_read`. The last field must be false.

The source object contains positive safe-integer `run_id`, `job_id` and `run_attempt`, a lowercase 40-hex `head_sha`, and workflow path `.github/workflows/alternate30_h6_additional4_controller001.yml`. Output is the component prefix followed by `/runs/actions-{run_id}-{run_attempt}`. Observed identity values must match literally; string coercion is rejected. Observed job status must be completed and conclusion success for admission.

The envelope tag is `O30_H64_DURABLE`. Successful recovery requires all fifteen original files across five managed phases. The completed closure is 543 child inputs, 571 static, 572 initial, 576 receipt, 577 explicit and 578 default inputs. Failed or incomplete recovery remains diagnostic-only. Incomplete exports are forbidden from carrying completion descriptors.

## Verification and limits

The independent domain audit examines all 6555 pairs through 740715 colex lookups, preserves every old first-fit assignment, and reproduces all 452 handoffs and ten planned fixtures. It separately checks eight earlier X5 histories and all 18204 geometric counter X8 prefixes: 18040 immediate OWIN deviations and 164 nonterminal forced prefixes. It does not execute the forced pure tails.

The accepted-closure audit checks the prior 518-input child union against the accepted H620 boundary and the exact accepted Source011 default. Source011 shares twenty inputs and adds twenty-five, yielding 543. The frozen producer input auditor also reproduces exactly across 118 raw leaves (94 unique immutable blobs).

The corrected controls comprise 42 main cases, 35 independently rerun boundary cases and three freshly executed identity cases. The added regression rejects initial_handoffs_checked=4. They include complete gzip decode/manifest/stream/receipt recovery, mixed and all-DRAW metadata, empty phase logs, failed-driver export handling, strict numeric identity, lifetime/default gates, and explicit rejection of the stale 6535 guard count and label. Synthetic archive size is 936268 raw bytes, 936663 gzip bytes and 1277483 application stdout bytes.

Resource gates remain unchanged: RSS admission 245760 KiB, 4800-second driver budget, 600-second internal phases and 630-second managed phases; archive limits remain 64 files, 96 objects, 16 MiB raw, 8 MiB gzip and 12 MiB application stdout. This receiver work makes no actual runtime-fit claim. No native/Python source was executed, no full ordinary tail was replayed, and no original endpoint was read. Refs and PRs were unchanged. A successful fresh gate remains required.
