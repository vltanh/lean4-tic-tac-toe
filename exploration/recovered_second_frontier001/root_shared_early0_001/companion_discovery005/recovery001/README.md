# Discovery005 recovery

Frozen before original output retrieval. API: decodeCompanion005(log,u,observed), then checkCompanion005Candidates(decoded,u,{source_binding:rawBinding},observed). Observed API fields are run_id,job_id,head_sha,run_attempt,workflow_path,status,conclusion. The decoder binds original136 run49077195345/job150963805982; the consumer additionally pins root's exact541-byte source_binding.json.

The consumer checks both compact H8 filters,318/206 import hashes,29,267-byte residual bitsets, current leases/reports and five managed phases. Residual bits may mark only selected colex indices. Complete candidate classification requires a clean successful original job and no selected residuals. Native matching and public certificates are not replayed; source_completion_accepted stays false. Explicit finite books are outside this pool-only protocol.

Fourteen synthetic tests passed with the final binding. Zero-mask fixture rows are deliberately shape-only data, and transport authentication is assumed. Reproduction: parse pinned005 seeds/targets.json and binding.source, then call testCompanion005Candidates(makeCompanion005SyntheticFixture,(d,u,o)=>checkCompanion005Candidates(d,u,{source_binding:rawBinding},o),u,source,targets). Tests cover compact filters, inactive bits, bit lengths/counts, old frames/import leases, failed execution and partial-output boundaries.
