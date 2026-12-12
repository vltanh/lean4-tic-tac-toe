# Main60 fanout observer recovery

The observer completed all 24 exact source jobs and recovered 74 distinct quiet H8 boards across 130 missing aliases on 96 H7 parents. This is a hints-only result: it does not validate certificates, adopt source policies, or add coverage.

The original source log contains two byte-identical complete observer envelopes. The recovery preserves all 78 compact output members at their original paths, the original log, raw JSON, lossless gzip/base64 envelope, strict decoder/checker, exact helpers and 14 focused regression cases. The checker independently enumerates all 2,963 original parents and 328,893 legal child aliases.

Full source logs and source gzip bundles remain in artifact 16644876436, named main60-fanout-observer-49039922485-1, from run 49039922485 at commit b04dbd8a40d8cd0ee7794fdf3e9a97d891ce2ffa. Its ZIP is 110,453,370 bytes, SHA256 121d5e4489c16a661ee9be98381398b3e78588903aed373d23813189d09aaaf0. A later Actions bootstrap may authenticate this artifact and extract only selected candidate parents.

Four already completed batch0 actual H8 certificates match four of these board groups and eight aliases. They remain proposals until checked on each actual target. A subsequent repair should preserve all 10,526 known bindings of the 96 selected parents, expose all 130 missing aliases, and check every one of the 111 children of any newly completed parent.

## Reproduction

Read references.json for the exact authority, original selection plan and job map. Evaluate codec.js and git_identity.js; instantiate common.js with the codec and an empty helpers object. Evaluate decode.js on the original source.log, then call check.js with the decoded result, exact reference texts, observed source and common helpers. No project Python, native code or certificate replay is involved.

The decoder is intentionally strict for this successful transport: torn or contradictory envelopes are rejected. It retains the exact original log, including timestamps. The checker accepts only the observed complete hints-only result; it makes no partial source or policy claim.

Every text file in this delivery was created as a Git blob and read back exactly. bundle.json.gz was created from the authenticated base64 bytes with its Git identity checked locally. The connector does not expose binary fetch_blob contents, so its committed fetch_file(base64) check remains for the root publisher; envelope.json retains the exact independently checked binary bytes.
