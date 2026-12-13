# Frozen discovery009 original-output recovery

These functions recover only the original bounded candidate run. They do not rerun discovery, native matching, planar games or public certificates.

## Interface

Call decodeCompanion009(log,u,refs,observed), then checkCompanion009Candidates(decoded,u,refs,observed). refs contains exactly two raw UTF-8 strings: source_binding and targets. The latter is the frozen 81,589-byte target document. observed uses the five source fields plus status and conclusion from the original job API.

Before fetching any original output, root must freeze a separate immutable source binding:
format COMPANION-DISCOVERY009-RECOVERY-SOURCE-BINDING-V1;
source={numeric run_id,job_id,run_attempt,head_sha,workflow_path};
inputs={bytes:7773,sha256:"6d5984d8f9d885436e2092a39aa6ca320ca142e49c2501d7f79d05d5257ab088"};
output=<discovery009 prefix>/runs/actions-<run_id>-<run_attempt>.
Its exact raw pin is returned by both functions. The binding must come from the separately frozen metadata record, never from the producer log. The code can therefore freeze before run IDs exist.

## Bounds and scope

The decoder derives from frozen008 and preserves the bounded single-envelope protocol: 8 MiB original text, 4 MiB gzip, 12 MiB inflated JSON, 64 transport members, 2 MiB/member and 8 MiB member total. Gzip ISIZE is checked before inflation. Each base64 member has a declared-length and cumulative check before decoding. Empty member bytes and the original timestamp-prefixed BOM are preserved exactly.

The receipt consumer derives from006 with008's empty-member/preallocation handling. It binds the exact 60,395-bit selected domain in the 234,136-board primary H8 frame, the 864-row normalized import digest, the current roster/target pins and the three-phase plan. The 78 cropped rows remain proposals. Unknown bits outside the selected domain are rejected. Selected and raw coverage, reports, leases, process limits and sparse journal byte/count bounds are cross-checked. The fixed X has at most one mark on each O-live line, so adding the three variable marks cannot produce an X win; raw required count is exactly234,136 and excluded_actual_x_wins is zero. At most2,912 retained rows can arise under the two512-query passes, while the producer's explicit support cap remains4,096.

Interrupted, failed, missing or torn output stays diagnostic. A clean run with unresolved targets returns partial_candidate_pools; complete_candidate_pools describes candidate metadata only. Source, ordinary opening and concrete Lean completion remain false. Journal bytes and row lengths are authenticated and bounded; their JSONL records are not semantically replayed.

## Focused fixtures

The31 synthetic cases cover the selected-domain filter, changed old scope/import identities, original source identity, partial/error boundaries,512-query and journal limits, empty logs, full stored-gzip decode→consume with BOM preservation, and preinflate/pre-member bounds. The synthetic binding uses conspicuous placeholder IDs and an all-f head. It is not an actual run binding. Two zero-mask rows intentionally exercise metadata shape only; no fixture certifies a game policy. The actual metadata binding can be supplied without changing production code.
