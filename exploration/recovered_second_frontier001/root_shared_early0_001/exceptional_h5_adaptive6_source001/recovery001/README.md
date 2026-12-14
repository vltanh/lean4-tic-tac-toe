# Exceptional6 independent recovery receiver

This receiver is frozen before final matched tests and before original source output. It admits only the local canonical H5=91 / X6=109 book with O5=30 and O6=20. Source admission remains pending a real bound successful run.

## Domain and invariants

There are 113 first callbacks: 107 direct pure handoffs and six pending counters, ordered X7=27,53,93,105,106,108. Each counter returns O7=32 and covers all 111 legal X8 choices. The 110 choices other than 34 end actual OWIN at O8=34. X8=34 enters a pure child with O8=43 for X7=53 and O8=41 for the other five counters.

The receiver checks seven exact frames, 37 preserved support records, 113 bindings, all first-compatible witnesses, 113 initial interface rows, 666 counter rows, 37 pure fixtures / 2066 virtual steps, and 773 ordinary fixtures. Actual ranks are 113→111→109, with terminal rank 0. Every final ordinary board, first reply, forced reply, X-before-O condition, terminal geometry and immediate counter timing is checked.

The full admitted closure is static 32, initial 33, prepared 37, receipt 41, explicit 42 and default 43 inputs. All six phases and 22 exports are mandatory, with the unchanged 245760 KiB cap, 33 guards, 16 mutation probes and 18 completion flags. Failed or incomplete outputs remain diagnostic. The receiver does not claim an ordinary opening solution, a complete H5 controller, a complete H6 router, or a concrete Lean LocalBooks instance.

## APIs

- decodeExceptional6Log(log, u, makeSHA)
- checkExceptional6Manifest(decoded, u, refs, observed)
- streamExceptional6Files(decoded, manifestPlan, u, makeSHA), asynchronous
- checkExceptional6Recovery(streamed, u, refs, observed)
- makeExceptional6Fixture(refs, u, options)
- packExceptional6Fixture(fixture, u, options)
- testExceptional6Recovery(u, api, refs, options), asynchronous
- testExceptional6ActualBinding(u, api, refs, options), asynchronous

The exact raw reference keys are authority, candidates, expected_data and source_binding. The binding format is EXCEPTIONAL-H5-ADAPTIVE6-SOURCE-BINDING-V1. It supplies source {run_id, job_id, head_sha, run_attempt, workflow_path}, authority, output and source_outputs_read:false. Every numeric ID must be a positive safe integer. The observed metadata must match all five source fields exactly and report completed/success for admission. Root owns the real pre-output identity binding and one-shot original recovery.

The durable envelope is EXCEPTIONAL_H5_ADAPTIVE6_DURABLE. The synthetic binding in this package must never be used as actual source evidence.

## Test setup

test_requirements.json pins every code module, all four raw references, four prepared files, expected native-selection bytes and utility compressors. load_test_api.js expects e6r:code, e6r:derived.data, e6r:nativeSelectionRaw, e6r:gzipRaw and resume:streamSHA in V8 storage. run_tests.js additionally expects e6r:rawRefs, e6r:prefix, e6r:freezePin and e6r:helperFreezePin; optional e6r:fixture and e6r:packed reuse a frozen positive control. The underlying APIs can be called directly without these store names.

Utilities remain the accepted immutable codec/common/gzip/SHA implementations. The bounded fixture compressor is 940d86ac1c95d94461de39ddd86998ab6e707545; streaming SHA is f89acd9f7e8a443ade039f5c15bdbeb9f156c1b4.

## Validation

All 226 final synthetic cases pass: 223 focused cases and three numeric identity controls. The full compressed pipeline, seven-DRAW control covering the direct root and all six forced contexts, and independently replayed reference control pass. Final production and helper bytes are unchanged. The first superseded identity's 36 preliminary cases are excluded from these totals.

## Independent reference execution

All 773 ordinary fixtures were replayed separately from producer code and terminate OWIN in 4181 steps (2–48 per fixture). The independent peer replayed all 37 pure fixtures to virtual DRAW in 2066 steps, including 1196 steps after actual OWIN. The joined auditor checks every step address, parity, X-before-O test, actual rank, terminal stop and final board.

- Initial H7: dbe46641fa8c087d21d8411fcd793adcd6a922f4a469547eb72d7587c829e010
- Counter H8: 8838dcf8c939da954ec6a20b5ae2339d127024c7c6a983c4b11eb69d0f20d999
- Pure fullplays: 4b91c2cd13ce6e2fa478edebd3e106904fa239ac96a52e49ce19cc15147708d9
- Ordinary fullplays: 37ef28890cd9963369595e2a1401e999117c8f3c2ae20573cf697d9dec26bcd9

make_reference_fixture.js binds the frozen reference artifacts, overlays their actual replay records on a synthetic metadata envelope, updates dependent receipt/default hashes, and passes the complete compressed pipeline. This remains pre-output reference evidence. A real source must reproduce these four hashes.

## Superseded prelaunch identity

The producer's first freeze retained a Source5 six-frame assembly assertion. The author corrected that single line to the seven-frame counts before launch. The initial receiver freeze, one synthetic positive and 36 passing preliminary cases are retained in superseded_identity001.json and are excluded from final test totals. Revision2 changes the receiver's authority/expected-data hash literals only; all matched tests restart under that identity. The candidate rows, selector bindings, witnesses and reference traces are unchanged.

No original endpoint was accessed and no repository ref or PR was changed by this receiver work.
