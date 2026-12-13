# Source004 blind recovery

The frozen consumer admits only the separately declared 525-start ordinary H7 source. It binds the exact 424 proposal rows, 418 selected supports, four public batches, one runtime batch, nine managed phases and 28 successful text exports. All ordinary, cache, issued-state and strict default claims must agree across the original receipts. Closures are 33 static, 34 initial, 38 prepared, 45 receipt, 46 explicit and 47 default inputs.

The accepted Source003 decoder and stream module are unchanged. The exact production port has 40 groups and 72 replacements. The manifest and receipt changes bind Source004’s final authority, masks, independently reconstructed data, counts and immutable archive basis. Both live-max histograms are [0,8,427,90,0]. The masks include their explicitly checked set_bits=525 schema; their full raw bytes remain pinned.

## Reproduce

Use references.json and helper_references.json for exact raw inputs and helper APIs. Build u from the frozen codec, helper and common modules. makeSHA is the frozen streaming SHA256 factory. Production calls are:

1. decodePrimary32CounterLog(log,u,makeSHA)
2. checkPrimary32CounterManifest(decoded,u,refs,observed)
3. await streamPrimary32CounterFiles(decoded,plan,u,makeSHA)
4. checkPrimary32CounterRecovery(transport,u,refs,observed)

refs has exact raw strings {authority,candidates,domain,expected_data,source_binding}. observed contains the five numeric/string source identity fields plus job_status and job_conclusion. Root must freeze the actual numeric source binding before original output retrieval. The included source binding is synthetic only.

All 20 transport cases, 38 receipt cases, three scope/late-failure cases, three numeric-binding cases and one full 28-member decode/manifest/stream/receipt pipeline passed against unchanged production. The complete synthetic fixture has 526,831 raw bytes. Receipt tests accept at most five case indices per invocation; run indices 0–37 in bounded batches, optionally retaining the memoized packet state between calls. Full transport uses the original packet helper. After actual IDs are frozen, run the unchanged three-case runPrimary32ActualIdentityCases helper with that binding; its output remains synthetic.

Late aggregate failure remains diagnostic even when every public and runtime phase record is present. Freshly rehashed old or wrong-total-preserving histograms are rejected. Synthetic fixture records do not execute policies or prove a source. Recovery checks original byte identity, source metadata, deterministic data/transcript linkage, successful fresh producer receipts and complete default closure. Root alone retrieves originals. No Source004 original outputs were read while preparing this package.
