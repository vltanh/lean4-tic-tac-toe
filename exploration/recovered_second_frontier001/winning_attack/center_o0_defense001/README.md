# Central O0 defense: bounded feasibility result

This package proves O nonloss for three specified late positions containing X62 and O0. Each position has 11 marks per player. All 103 legal next X moves are explicitly covered by a legal O reply and a freshly checked pairing certificate. These are local conditional results. The 22 opening tasks after X62/O0/X2 remain UNKNOWN, and no opening search or empty-board value claim is made.

## What was checked

The standalone checker accepts six rules:

| Rule | Required evidence |
|---|---|
| all_x | Every legal X move appears exactly once, with the exact resulting board. |
| choose_o | One legal O move and the exact resulting board. |
| pairing | Two free cells for every X-live line, globally disjoint across all lines. |
| o_win | An actual O line, equal turn counts, and no X line. |
| draw | All 125 cells occupied, X63/O62, and neither player has a line. |
| transport | A full board permutation preserving all 109 lines, with both occupied sets mapped exactly. |

Every X choice is explicit. Even the threat fixtures expand all X replies; the format has no implicit forced-X shortcut. A node with an X win is always rejected, including a simultaneous claimed O win. Nonterminal nodes cannot continue after an actual O win. Cycles, unused nodes, duplicate JSON keys, incomplete child maps and altered board identities are rejected.

The DAG contains 1,052 nodes, 1,046 explicit edges, 309 pairing leaves, 212 actual O-win leaves and one full-board draw leaf. Its three reverse-closure claims account for all 309 pairing leaves. The remaining claims exercise exact symmetry, ordinary threat play, an immediate O win and the full-board draw boundary. The checker validates 14,832 pair occurrences.

All 22 opening representatives and their 123 exact motion witnesses are retained. Only the late/fixture claims have proof nodes. None of the opening tasks is marked certified.

## The three late positions

All three share:

X = {12,17,19,21,44,49,62,66,69,73,79}.

Their O sets are:

| Deleted O mark from the source fixture | Actual O set |
|---|---|
| 16 | {0,24,33,37,46,54,61,67,83,94,100} |
| 37 | {0,16,24,33,46,54,61,67,83,94,100} |
| 46 | {0,16,24,33,37,54,61,67,83,94,100} |

The source fixture has 12 marks per player. It was already present in the pinned pairing self-test, but its certificate was regenerated and checked again. We erased X4 and one of the listed O marks. All three resulting boards fail the direct pairing density bound. Their finite one-response books nevertheless close every legal X child: the first ranked O proposal succeeds for each child, requiring 103 matching proposals per parent.

The selection was bounded. We screened all 121 ways to delete one noninitial X and one noninitial O from this single fixture, then selected three distinct deleted-O cases by the recorded deterministic order. We did not search the other 118 parents. Each selected parent had a cap of 4,000 matching proposals and 10 seconds; neither cap was reached. Missing children or a reached budget would have left that parent UNKNOWN.

The final report records observed timing, not a portable performance guarantee. No Python, native finder, source archive replay or Lean execution occurred. The V8 checker freshly verified the exported DAG, and an independent rerun reproduced its exact bytes.

## Exact early pairing obstruction

The assessment begins at X={62}, O={0}. There are 102 X-live lines. After d additional X/O rounds, 123−2d cells remain free. If the new O marks block C previously live lines, a pairing certificate requires

2(102−C) ≤ 123−2d, hence C ≥ 41+d.

The incidence bound and exact exceptional-case enumeration show that this format is impossible through O9. The six degree-seven cells are {33,41,43,81,83,91}. Their pairwise overlaps occupy 15 different live lines. The only distributions still possible at O9 are one degree-seven plus seven degree-six cells, or two degree-seven plus six degree-six cells. All 216 + 1,260 cases are preserved in assessment/density_cases.json; their maximum newly blocked line counts are 37 and 39, both below the required 49.

Future X occupancy is ignored in that bound, giving O more options. The obstruction therefore applies to every actual continuation at those move counts. It concerns only globally disjoint two-cell pairing certificates. It does not exclude an O win, a finite policy with later leaves, a stronger defensive certificate, or any game value.

For a selected O2, a plain opening DAG already has 121 legal X3 choices and then 119 legal X4 choices after each O3. That is 14,399 ordered arrivals and at least 7,200 distinct X4 boards before symmetry. Pairing leaves and immediate O threats cannot close those early levels. The present positive late-board result does not justify a larger opening search.

## Stronger allocation leaves

The public five-slice certificate is a plausible earlier leaf format. It checks a winning local game in each reserved plane and disjoint two-cell assignments only for crossing lines outside the reserved supports. Its local games need not be globally disjoint line pairs, so the pairing density obstruction does not apply to that format.

The exact existing API is three_round.verify.check_cert(x,o,[axis,masks]), with ordinary continuation supplied by delayed_counter.response.defensive_response. A new leaf must be checked on its actual X/O board; an old selector or source receipt is not a substitute. The current standalone checker intentionally does not accept flat leaves. stronger_leaves.json binds the inspected public code and records the required boundary.

The center is the unique cell incident to 13 of the 109 lines. Every line-preserving board motion therefore fixes 62. Existing sources whose O set contains 62 cannot be directly transported to these X62 positions. Their mask supports may still be useful as proposals for fresh actual checking. A sensible next bounded experiment would test a few actual late parents for fresh flat allocations before expanding any opening tree.

## Reproduce with pure JavaScript

Evaluate checker_v8.js to obtain parse and verify, then run:

    const checker = eval(checkerText);
    const result = checker.verify(checker.parse(dagText));

To repeat the bounded construction:

    const build = eval("(" + feasibilityText + ")");
    const rebuilt = build(checkerText, oracleText, assessmentData);
    checker.verify(rebuilt.proof);

The oracle is copied unchanged from the previously reviewed pairing matcher. It proposes certificates; the separate checker never calls that matcher. regression_v8.js checks the positive DAG and rejects 21 meaningful corruptions, including missing legal X children, occupied O moves, reused pairing cells, false terminals, bad transports, false opening labels, cycles and malformed JSON.

The mathematical interpretation follows by induction on the finite DAG. all_x universally covers X's move, choose_o selects O's response, and terminal/transport rules preserve O nonloss. The pairing leaf uses the permanent disjoint-pair defense. This new DAG has not been formalized or replayed in Lean.
