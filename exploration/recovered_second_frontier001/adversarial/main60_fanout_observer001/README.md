# Read-only fanout residual observer

This package reads the 24 exact completed GitHub jobs in run 49033182951, attempt 1, at source commit 65c3b3f51ff6d101e1ced6532d15b6993b129ddb. It exports missing-board proposals. It neither runs project candidate code nor checks/adopts certificates, policies, cold receipts or coverage.

## Authentication and output

The immutable source authority and exact 2,963-parent plan are checked at checkpoint 111 (77793006a9698dbc460dd60ff3b80d42b0f5f417). The observed API must identify all 24 specified jobs as completed/success at that source head and attempt. Aggregate workflow status is recorded independently. Each original log is saved before strict numbered-envelope decoding. A single BOM is removed only immediately before an ISO timestamp. Gzip/raw/member sizes and SHA256 values, the exact 219-input producer map, identical retries, actual root/child partitions and the reported residual lists must agree.

The observer independently enumerates all 328,893 original H8 aliases. Every deduplicated reported-missing actual X8/O7 board lists all missing aliases, reported-present aliases and aliases from unobserved batches. Reported presence is not a checked policy. A partial observation remains explicitly partial and cannot claim that unobserved boards are absent.

The small stdout bundle contains API metadata, hashes, per-batch structural summaries and the full deduplicated missing/alias table. Original logs and accepted source gzip payloads are retained losslessly in the artifact; all source member hashes are included. The ongoing full journal/cold recovery remains a separate authority.

## Bounds and credentials

Logs are downloaded serially: at most 16 MiB per log, 192 MiB aggregate log bytes, 30 seconds per HTTPS request and 1,500 seconds total observation including final export. The last minute is reserved for aggregation/export. Raw source bundles are bounded at 136 MiB, decoded one batch at a time. Compact output is capped at 16 MiB raw/2 MiB gzip. A separately bounded 180-second export can preserve a stopped observation.

The GitHub token is supplied only to fixed api.github.com Actions GET endpoints. Redirects are followed manually with a newly constructed request containing no Authorization, Cookie or Referer. Signed hosts are restricted to Azure blob and Actions log domains. Neither signed URL query strings nor tokens are written to diagnostics. The workflow has only contents:read and actions:read permissions, pinned actions, no persisted checkout credentials and narrow code-only triggers.

The mandatory offline selftest checks 21 framing, gzip, JSON, path and credential cases without making HTTP requests. Python syntax and tests will first run in Actions; no local/native execution or source replay has been claimed.

## Recovery semantics

Successful observation of all 24 source logs means only that the exported hints match those authenticated producer bytes. It establishes no new source theorem or certificate validity. Any interrupted, inconsistent or unobserved batch remains separate; original bytes and bounded errors remain in the artifact. The normal and always-export steps can emit identical complete compact envelopes; decode each envelope independently.
