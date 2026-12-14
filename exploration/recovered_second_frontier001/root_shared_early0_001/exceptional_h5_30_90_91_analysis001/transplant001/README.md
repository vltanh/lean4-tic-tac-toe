# Exceptional H5 30 / 90 / 91: bounded donor transplant

The experiment produces **zero new candidates**. All 113 forced children remain unresolved. The exact residual boards are in summary.json, together with the separately uncovered H5=91/X6=32, H5=91/X6=34 and H5=30/O5=90/X6=91 interfaces.

## Actual boards and timing

For H5=91, choose O5=30 and, for the 113 X6 moves other than 32/34, O6=32. The forced child has X7={0,1,34,60,91,120,X6} and O6={4,30,31,32,33,62}. The member X6=90 is also the exact H5=90/X6=91 exceptional child. No child state is borrowed from an old provider.

The preparation independently reruns all 12,769 next-X callbacks. X never wins before the O reply; the 12,656 off-line replies permit an actual O win at 34. The remaining 113 moves are the forced X7=34 cases.

A second exact census tests all 12,656 legal O7 moves across those children. There are no immediate O7 wins and no O7 move creating a four-in-line threat. The O6 live-count histogram is [0,3,110,0,0,0]; after O7 it is [0,132,12194,330,0,0]. This is a one-move geometry result, not an exclusion of deeper adaptive play.

## Fresh donor checks

Five immutable candidate corpora supply 3,800 + 2,904 + 424 + 12 + 116 = 7,256 original rows. Their original-plus-XY expansion deduplicates to 7,256 cropped rows. Each proposal deletes O91 and retains its old masks only as hints. The local games are rebuilt from the actual smaller O board.

All 7,256 crops fail a local game. The complete bounded scan uses 528 distinct local games and 47,354 local-state visits, with no UNKNOWN or budget stop. It does not import any old local/public/native receipt or selector.

The separate crossing-only diagnostic tests all 819,928 row/child pairs. Four pairs pass, on X6=37/57, but all four have a concrete empty planar edge. They reserve exactly 50 crossing cells for 50 slots. Every available addition in the failed plane is already among those reserved cells.

A further exhaustive, small repair examines all 2,048 additions-only supersets of that plane for each of those four pairs: 8,192 variants. Only the unchanged masks retain a crossing, so none repairs the local failure. The repair adds 2,567 local-state visits. The combined totals are 49,921 local-state visits and 828,120 matching queries.

Mask removals together with additions, new mask designs, other reply choices, other axes, ordinary finite continuations and earlier moves remain open. Nothing here proves the game positions impossible.

## Bounds and authority

The plan was saved before the heavy work. The main local scan is capped at 10,000,000 state visits total and 250,000 per game; the additions repair is capped at 2,000,000 total and 250,000 per game. An exhausted local check would remain UNKNOWN. Neither limit was approached.

This is candidate research only. No ordinary source is accepted, no provider is constructed, no old strategy validity is inherited, and no workflow or ref is changed. No original log endpoint is accessed. Candidate origins retain original pool, one-based row index and XY flag.

## Replay

references.json pins all five raw donor inputs, the exact prior interface file and the small V8 helpers. Evaluate the function-valued source files, instantiate the frozen geometry helper, and call:

```js
replayExceptional91Experiment(
  u, g, local, prepare, screen, crossing, repair, summarize,
  {donors: rawFivePoolTexts, interfaces: rawInterfaceText},
  exactFourExpectedJsonTexts
)
```

The expected-text object uses local_screen_state.json, crossing_screen.json, additions_only_repair.json and summary.json. Pass the interface raw string directly. The complete integration replay reproduced all four outputs byte for byte; replay_result.json records only deterministic counts and hashes.

All source rows and every residual board are reproducible from immutable inputs. The delivery contains the pre-execution plan, source, checkpoints, final result and exact replay evidence.
