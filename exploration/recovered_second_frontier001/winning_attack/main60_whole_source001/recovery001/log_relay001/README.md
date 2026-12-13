# Exact original-log relay

Copies the original successful run49058286663/job150903582601/attempt1 log at head226c73e4ff015e01a40e841285d467b1bc7f72e8. No proof rerun and no replacement source identity.

The plan authenticates the fixed original run/job/head/attempt/workflow, downloads at most96MiB, incrementally validates strict UTF8 without text or newline normalization, hashes all original bytes, and records at most32 contiguous3MiB ranges. Each matrix job reauthenticates the source and complete plan, validates exact HTTP206 Content-Range or extracts a bounded HTTP200 prefix, and compares its exact part pin before emitting canonical base64. Fixed byte cuts may split UTF8 characters; parts remain binary until reassembly.

The token is attached only to three fixed api.github.com GET endpoints. Signed redirects use fresh requests without Authorization, Cookie or Referer, restricted to approved Actions/blob hosts. No signed URL or credential is printed. Limits:240s process alarm,384MiB address space,112MiB network body bytes,4MiB metadata per response,96MiB original log,3MiB per part, four concurrent jobs. Actions steps also have outer timeouts.

MAIN60_ORIGINAL_LOG_RELAY_BEGIN/CHUNK/END binds source, relay, plan, whole-log and part identities. Base64 chunks contain8192 characters. Each full part emits4MiB plus modest framing/timestamps. Artifacts also preserve original log, plan, parts and API observations.

Recovery authenticates relay run/head/jobs, checks the plan hash and complete partition, verifies every part, concatenates in byte-offset order, checks the whole original byte count/SHA, then strict-decodes UTF8. Feed only that exact reassembled text to the unchanged frozen main60 decoder/manifest checker/file streamer/receipt consumer. Its observed source remains the original run/job. Partial relay output is diagnostic; transport success adopts no source or terminal validity.
