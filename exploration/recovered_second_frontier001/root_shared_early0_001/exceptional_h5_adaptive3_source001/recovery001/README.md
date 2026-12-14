# Exceptional3 pre-output receiver

This receiver admits only the producer `exceptional_h5_adaptive3_source001` and exactly these three literal H6 books, each with O6 = 20:

| Book | Pure X7 callbacks | Support rows |
| --- | ---: | ---: |
| H5_30_X6_91 | 113 | 35 |
| H5_91_X6_32 | 113 | 37 |
| H5_91_X6_34 | 113 | 40 |

It checks all 339 callbacks and all 112 support witnesses, the six unbatched phases, all 22 exports, and input closures 32 / 33 / 37 / 41 / 42 / 43. The RSS cap remains 245760 KiB.

## Admission

Use the immutable pins in `references.json`. Materialize the three input texts under `inputs`, then supply the separately frozen actual `source_binding`. The production reference object must contain exactly `authority`, `candidates`, `expected_data`, and `source_binding`.

The binding has exact fields `format`, `source`, `authority`, `output`, and `source_outputs_read:false`. Its source fields are numeric positive safe-integer `run_id`, `job_id`, and `run_attempt`, plus the 40-hex `head_sha` and exact workflow path. Freeze it from actual source metadata before reading original outputs. The included synthetic binding is only a test fixture.

Run these stages in order:

1. `decodeExceptional3Log(log,u,makeSHA)`
2. `checkExceptional3Manifest(decoded,u,refs,observed)`
3. `await streamExceptional3Files(decoded,plan,u,makeSHA)`
4. `checkExceptional3Recovery(transport,u,refs,observed)`

All five observed identity fields must equal the frozen binding. Only a completed successful original job can admit completion. Failed jobs, partial exports, missing objects, and missing manifests remain diagnostic; corrupt or incompatible records are rejected. Failed exports cannot supply `verified.json`, `default_contract.json`, or the no-argument `complete.json` descriptor.

The consumer checks exact prepared file bytes, native selection and row witnesses, all 451 public certificate-check claims, all 112 pure fixtures, and all 339 ordinary fixtures. Ordinary final boards must extend the precise first X7/O7 history, remain free of an X win, and satisfy real OWIN or full-board DRAW geometry. DRAW requires 57 ordinary steps from H6; OWIN occurs within 56. Each pure row runs 56 virtual steps, with actual OWIN occurring earlier and virtual play continuing. It checks all lifetime flags, real explicit/default constructors, and every default premise.

Fullplay transcript hashes are fresh producer claims bound between runtime and completion receipts. This receiver independently checks their domain, terminal accounting, and final-board geometry; it does not rerun native or public certificate engines or reconstruct every fullplay step.

## Reproducible tests

Production was frozen in `production_freeze.json` before any synthetic execution and remained unchanged throughout all tests.

`exact_port.json` records the exact adaptation of the accepted Hard24 receiver and matched fixture/test helpers; the identity helper comes from the accepted family44 receiver. `replay_port.js` reproduces all seven modules exactly: 28 production change groups / 55 replacements, and 56 helper groups / 98 replacements.

The fixture helper needs the separately pinned preparation inputs from `fixture_inputs`. Build the API used by the tests with:

```js
const api = {
  decode, manifest, stream, check, makeSHA,
  make: (refs, u, options = {}) =>
    makeExceptional3Fixture(refs, u, { ...fixtureInputs, ...options }),
  pack: (fixture, u, options = {}) =>
    packExceptional3Fixture(fixture, u, { gzip: primary32SyntheticGzip, ...options })
};
```

Here `fixtureInputs.prepared_files` is the four raw prepared texts, and `fixtureInputs.native_selection` is the raw pinned selection JSON. The gzip helper is bounded to 1 MiB and uses fixed Huffman/LZ77 compression with a stored-block fallback.

All 132 tests passed, including full compressed recovery, DRAW final boards for each book, exact domains and support ordering, terminal timing, numeric identity rejection, malformed/partial transport, strict default closure, and lifetime flags. The separate identity triplet passed a complete bound pipeline, rejected a different observed job, and rejected a different workflow. These are synthetic receiver tests only.

No original source outputs or job-log endpoints were read. No refs or pull requests were changed. No ordinary source acceptance, complete H5 controller, whole H6 router, whole ordinary opening, or concrete Lean LocalBook is claimed.
