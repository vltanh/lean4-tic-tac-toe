# Eight-H5 controller002: measured-memory repair

Status: frozen producer revision 2, prepared for a fresh gate. No native source run or admission is claimed by this package. The earlier controller001 run remains failed.

## Why this revision exists

Controller001 reached 426,540 KiB against its unchanged 245,760 KiB aggregate limit. The additive diagnostic trace independently reproduced the failure at 425,480 KiB, with 1,816 events and no dropped records. Its first constructor alone reached 412,988 KiB before subsequent disposal. Seven separate primary001 index loads added roughly 20.6–23.3 MiB each. The failure therefore cannot be explained solely by a late retained runtime variable or allocator retention.

The exact archived trace is 22fd4810255c3b6e8bd1b83f68062e2a431af0c3. Its original endpoint is already archived and must never be read again. The diagnostic establishes the allocation target; it does not establish this revision's resource fit.

## Material change

Every real Family constructor still constructs, authenticates and closes all nine accepted providers sequentially. Each accepted constructor, completed receipt, proof-input map, maximum rank and method contract is checked. The exact 815-path dependency closure and all nine descriptor bytes are retained.

A live issued continuation or terminal now owns an authenticated provider handle. The role cache and handle claims are weak; the state's own handle determines its subsequent provider. A finalizer owns the provider and accepted close function without retaining the handle. States from different roles can coexist, two states of one role share a live handle, and an unused role may retire and reopen with a new generation. Parent close invalidates retained states and detaches their provider graphs. Cleanup failures remain observable.

Static API snapshots contain only accepted classes and original unbound functions. They exclude dynamically bound provider subclasses and instances. Inactive inheritance checks authenticate every declared role without reopening heavy providers. Each callback acquisition still executes the real accepted constructor and boundary/receipt checks.

The runtime census groups the 920 callbacks by the nine declared roles, preserving each role's original subsequence and restoring canonical output order. The observer stores weak references only. Guard preparation and complete constructor probes also release unused graphs. There is no claim of constant memory for arbitrary callers retaining many independent states.

## Semantics retained

The eight roots are 14, 19, 54, 69, 74, 79, 89 and 114. The scope is 920 first interfaces, 103,960 geometric X7 interfaces and 892 distinct H6 boards. Routing, issued child identities, X-before-O terminal checks, ordinary OWIN stopping and full-board DRAW checks are preserved. The outer rank counts free cells (115 then 113); accepted children retain their own finite-stage or actual-cell rank semantics.

The 392 ordinary fixtures, 22 batches, 26 phases and 57 exported text files are unchanged. All original 102 mutation probes remain. The fresh gate also requires ten handle mutations, six inactive static mutations, coexistence, retirement/reopening, deterministic close, cleanup observability and weak-observer collection.

Each real explicit/default constructor must report eight H5 starts, 54 role handoffs, nine static constructor checks, nine callback constructions and nine callback retirements. Closure counts remain 815 child, 833 static, 834 initial, 859 receipt, 860 explicit and 861 default inputs.

## Preserved prelaunch defect

Before any matched receiver control or source launch, a read-only field review found that a blanket protocol replacement incorrectly changed the expected tag for the unchanged dependency descriptors. Only the parser's tag literal was corrected in common.py, with matching receiver correction and authority/workflow rebinding. The nine descriptor bytes keep H5-EIGHT20-COMPLETED-H6-PREMISE-V1. The superseded freezes and diagnostic remain in the immutable evidence; production revision 2 is the launch candidate.

## Verification and its limits

The final input audit authenticates 137 raw inputs. It freshly replays the original mathematical geometry/fixture derivation, reconstructs current authority/workflow and exact source ports, checks all nine premise tags, and proves the 815 current Git identities, modes and sizes through 154 recomputed trees. Accepted child raw SHA256 hashes remain inherited; the workflow freshly rehashes their bytes before execution.

All 24 producer controls pass, including coherently rebound parser, ownership, lifecycle, static API, terminal-order, resource and driver mutations. Their helper reuses a cached digest only when the raw string is exactly identical to one authenticated by the full positive audit. Any modified string is rehashed.

Read-only producer/receiver compatibility compares 166 receipt fields and 112 literal values across eight output schemas. It requires all 30 completion flags, exact lifetime and constructor objects, all nine original premise tags, unchanged resources and successful-driver exclusion.

These are JavaScript preflight checks. They do not execute Python, native policies or Lean. Full ordinary tails and actual time/RSS fit require a fresh successful Actions gate. The cap remains 245,760 KiB and the whole-driver bound remains 7,200 seconds.

## Reproduction

1. Materialize review/input_references.json.inputs by their immutable Git blob/byte/SHA identities.
2. Evaluate review/audit_inputs.js as the function named by the references, then call auditH5Eight20LazyInputs(u, git, raws). Its canonical encoded result must equal review/input_audit.json.
3. Run the frozen producer-control helper against those exact raw inputs and positive report. The five saved shards reproduce the 24-case summary.
4. Materialize review/receiver_compatibility_references.json and call checkH5Eight20LazyCompatibility(u, git, raws). Compare the exact report.
5. Root freezes a new actual run/head/job/attempt binding before original-byte intake. Only the corrected independent receiver may admit completion after successful original job, complete manifest, all exact exports, stopped children, complete driver, runtime/default/lifetime gates and resource checks.

Temporary completion descriptors are required for real constructor probes. Physical rollback of those descriptors on aggregate failure is not promised. Failed or partial drivers cannot be admitted even if such descriptors exist.

The source proves only the listed local H5 controller after its gate. It does not solve the entire opening, establish a complete H5 router, or add a Lean theorem.
