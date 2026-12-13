# Force30 free-O7 original-output transport

The decoder, manifest checker and file streamer derive from the accepted main60 H6 transport. They recover original output bytes; they do not execute Python, replay public certificates, or accept source completion.

Evaluate decodeForce30FreeO7Log(log,u,makeSHA), checkForce30FreeO7Manifest(decoded,u,refs,observed), then await streamForce30FreeO7Files(decoded,plan,u,makeSHA,progress). The semantic receipt consumer is a separate module. The existing codec/helper/common/stream-SHA helpers are pinned in the delivery map.

Before reading the original log, independently freeze and authenticate the exact Git/SHA/byte pin of refs.source_binding. This metadata must come from the review/launch process, never from the source-produced log. Its exact schema is format=FORCE30-FREE-O7-RECOVERY-SOURCE-BINDING-V1, source={run_id,job_id,head_sha,run_attempt,workflow_path}, authority={bytes,sha256}, output. The workflow and namespace are literal in the checker; final authority is hard-pinned to29,638 bytes/SHAe13f060bf77240ba6830fb8614c0b502530821f98127199a8355ee356538358b. Observed API data use the five source fields plus job_status and job_conclusion.

The tag is FORCE30_FREE_O7_DURABLE. Limits are64MiB original UTF8 log,1MiB raw parts,24 files,64MiB/file,128MiB total raw,192 unique objects,32MiB gzip,48MiB application stdout and2MiB manifest. Each gzip trailer is bounded before inflation. Completed envelopes and exact referenced partitions are authenticated; missing/interrupted output remains diagnostic.

The streamer hashes one raw part at a time, preserves exact UTF8 text, and returns binaryBase64[path] for source.coverage (25,764 bytes,uint32LE), flags.bin and multiplicity.bin (6,441 bytes each). These binaries are never interpreted as UTF8. binarySummaries contains the selector entry count and bounded byte histograms for the two geometry files. All3 binaries together allocate38,646 raw bytes. sourceCompletionAccepted remains false even when all files hash-check; the receipt consumer separately requires the exact20-file complete export, successful original job and all source/default contracts.

Seven focused synthetic regressions test the new binary handoff, UTF8 preservation, diagnostic partials, exact identity, allocation bounds and rehashed bad gzip ISIZE. They provide transport evidence only and contain no native or public proof execution.
