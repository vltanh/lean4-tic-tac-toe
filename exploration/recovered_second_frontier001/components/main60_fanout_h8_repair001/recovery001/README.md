# Main60 batch0 H8 repair: lossless recovery

The observed source is run 49039145810, job 150841102316, attempt 1, at research commit 2179cac58914c946143963805084cd7c0fab5c2b. The source workflow completed successfully. The original job log, compressed export, exact raw JSON and all 17 members are preserved byte for byte. None is reconstructed from a candidate or a receipt.

## Reproduce the consumer

Evaluate codec.js and helpers.js as their existing expressions. Evaluate common.js, decode.js, check.js and regress.js as parenthesized function expressions. Construct common = commonFunction(codec, helpers). Pass the original log to decode(log, common). Obtain the five exact reference texts from references.json; bind the observed run, job, head, attempt, workflow, completed status and conclusion from the independently fetched source metadata. Call check(decoded, references, observed, common).

The protocol parser validates complete gzip/raw/member hashes, bounded sizes, safe filenames, numbered chunks and END. Identical retries are accepted; torn attempts remain diagnostic evidence. An absent complete envelope or an explicitly incoherent candidate produces raw-evidence-only status. Preserve the original bytes even if later semantic checking rejects them.

The semantic consumer checks the exact 37 current input pins, derives all 128 forced parents and 14,208 legal H8 bindings with independent 109-line geometry, and compares every one of the 14,202 original payloads. Only four exact missing boards and six aliases may change. Every new alias group is installed atomically and identically. New H9 nodes are rejected. The consumer verifies raw-line journal chains, persistent START limits, positive/result links, exact 47-input cold closure and the independently recomputed 666-terminal transcript hash.

A valid candidate without a cold receipt is labelled only as a candidate. A valid fresh receipt covers newly completed parents among the original six partial parents. The old 122-parent receipt is preserved as provenance and its scope is never expanded by the new receipt. The consumer does not execute Python, native code or the public certificate checker; those mathematical checks were performed by the pinned source job and independent cold gate.

## Actual observed result

Four native STARTs produced four flat actual H8 certificates, filling all six aliases. The candidate now has all 128 original parents complete. The new cold receipt covers only roots 2459, 2817, 2903, 2908, 6478 and 6480: 666 actual callbacks and terminal occurrences, maximum finite depth 1. Both pure continuation fixtures reach a full-board DRAW and continue after actual O wins. The exact terminal digest is cd6ce10b6816cb2463c4003f1bd6a129382cecd80151857cade0803808e87b6f.

All 47 parser/semantic regression cases pass. They include identical and interrupted retries, malformed envelopes, changed old payloads, incomplete aliases, noncanonical child keys, altered leases, broken original chains, contradictory UNKNOWN results, incorrect cold pins/digests and no-cold scope wording. No source or native replay was performed while preparing recovery.

There is no full main60, new opening or publication claim. Full-domain propagation and reuse at other aliases require their own actual checks.
