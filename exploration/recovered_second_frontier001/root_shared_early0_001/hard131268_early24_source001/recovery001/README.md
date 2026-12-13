# Blind recovery of the early-O6=24 general counter

This receiver authenticates the exact original cold producer output for one H6 root: X={0,1,20,60,100,120}, O={4,31,33,62,91}, followed by O6=24. It does not run the controller, replay native or public certificates, or claim the full opening.

## Exact evidence

Completion requires all 22 original files, six successful managed phases, and the 32→33→37→41→42→43 input closures. The four prepared data files are fixed by independently replayed metadata and matching derivations. All 105 support rows and 330 selected bindings are bound to their exact order; 96 tokens are selected by those bindings.

The runtime must check all 113 initial replies and all 111 initial counter replies. The exact selected ordering yields two endpoint adoptions, 79 equal previews, and 30 unequal previews. The 3,300 safe-next checks and 3,270 pending callbacks include 3,240 actual O wins and 30 pure handoffs.

The controller uses repeated common replies and the actual number of free cells as its rank. The initial rank113 and the counter fixture limit56 are finite-board bounds; they are not a shallow handoff cutoff. Both virtual books continue after virtual O wins. Actual play stops on a real O win or a full board.

The receiver binds 105 virtual full-board fixtures, 5,738 virtual steps, and 111 ordinary counter fixtures. It independently checks the ordinary final boards, X-before-O safety, first reply containment, mark counts, and terminal geometry. Fullplay transcript hashes remain producer-computed and linked across the runtime and aggregate receipts. They are not described as an independent policy replay.

The generic Lean declaration is FiveCube.CounterDefense.two_endpoint_nonloss_of_books, defined in module FiveCube.CounterDefenseGeneral. The producer's descriptive theorem_semantics label uses the module shorthand. This cold gate does not generate concrete Lean LocalBooks.

## Invocation

Load exact raw strings {authority, candidates, expected_data, source_binding} from refs.json. Use:

1. decodeHard24Log(originalLog, u, makeSHA)
2. checkHard24Manifest(decoded, u, refs, observed)
3. await streamHard24Files(decoded, plan, u, makeSHA)
4. checkHard24Recovery(transport, u, refs, observed)

The external source binding fixes numeric run/job/attempt, head, workflow, authority and original output directory before the output is read. observed supplies those exact fields and the original job status/conclusion. The synthetic binding is only a test identity.

Successful recovery requires the successful original job, a complete manifest, exact defaults, no missing files and no orphan objects. Failed, interrupted or incomplete exports remain diagnostic. Every part is bounded to 1 MiB before inflation; complete-file hashes, strict UTF8, exact part intervals, emissions and aggregate caps are preserved from the accepted retiming44 transport.

## Synthetic checks

fixture_tools.js creates metadata only, including a complete22-file gzip envelope and valid ordinary terminal geometries. tests.js has80 focused cases covering completion, diagnostics, exact bindings/data, counter cases, virtual continuation, actual terminal geometry, rank, guards, cache scope, process cleanup and bounded transport. The evidence records execution of the frozen suite. It does not access original source outputs or execute the Python/native source.
