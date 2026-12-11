# Last4: a one-response H7 source pilot

Status: exact finite geometry passed in JavaScript. No native H7 query has been run by this package, no source certificate is supplied, and the third root remains unproved.

## Exact turn and source domains

The proposed normal prefix starts at X3={0,1,4}, O2={33,62}, then uses O3=3, O4=20 and O5=104. Its real counter endpoints are41 and83 on {20,41,62,83,104}. Earlier setup interceptions and the case where both endpoints are already X-owned remain separate obligations.

The two primary source frames are:

| Ghost | Fixed X | Fixed O6 |
|---|---|---|
|41|{0,1,4,41}|{3,20,33,62,83,104}|
|83|{0,1,4,83}|{3,20,33,41,62,104}|

For each frame,115 cells remain variable. An equal-turn H6 root is the fixed four X marks plus any two variables: C(115,2)=6,555. The proposed relaxation supplies a complete pure one-response policy there: after every legal X7, choose an actual O7 and prove a flat pure Maker–Breaker certificate on that exact equal-turn board.

The H7 domain is the fixed X set plus any three variables: C(115,3)=246,905 per frame. Every H7 board has exactly three H6 predecessors, and every H6 root has exactly113 legal X7 arrivals. Thus each frame has740,715 ordered source bindings. The checker regenerates these multiplicities explicitly; it does not infer them from a saved coverage table.

A pure response book at H6 is an additional source option beyond a single flat H6 certificate. The previous bounded H6 misses do not establish an obstruction. Conversely, an H7 entry that itself needs an H8 response would make the H6 source two responses deep; that is outside this pilot's stated flat-H7 contract.

## Exhaustive geometry

| Per frame | Ghost41 | Ghost83 |
|---|---:|---:|
|H6 roots|6,555|6,555|
|H6 wins / fours / quiet forks|0 /0 /0|0 /0 /0|
|H6 roots with a live triple|84|84|
|H7 roots|246,905|246,905|
|Quiet H7 roots|246,849|246,849|
|Single-four H7 roots|56|56|
|X wins / multiple holes / quiet forks|0 /0 /0|0 /0 /0|
|H7 roots with a live triple|9,785|9,830|
|After forced block: max-live1|18|26|
|After forced block: max-live2|38|30|

There are70 live lines and14 live lines meeting the fixed X base in each frame. Every live line contains at most one fixed X mark. This gives a short geometric explanation of the census:

- Three added X marks cannot produce a five.
- A four needs one fixed mark and all three added marks on the same line. Each of the14 carriers has four choices of three free cells, giving56 fours. Two distinct four lines cannot share all three added points.
- Two triple lines would each need at least two of the three added points, so they share an added X point. Distinct straight lines cannot also meet at a free fork pivot. Hence no quiet fork occurs.
- After blocking a four, every other live line meets its three added collinear X marks in at most one cell. Together with at most one fixed mark, this gives the live-incidence bound2.

The JSON report lists every forced board, its unique hole, all variable/reply domains, and elementary capacity bounds. No forced response is excluded by the published O-only slice lower bounds: the best-axis lower bounds range104–108 cells for ghost41 and104–109 for ghost83, against111 free cells after O7. These lower bounds do not prove certificate existence or crossing matching. Candidate-mask catalogue minima are not used as impossibility bounds.

The capacity formulas are the elementary row/column and empty-plane bounds in ordinary-5x5x5/SLICES.md, blob412643a218821642e92b05e66587fb8022e5bb8b.

## Reproduce the finite census and pilot input

    node last4_h7_geometry.js > replay_geometry.json
    cmp last4_h7_geometry.json replay_geometry.json
    node last4_h7_pilot_builder.js > replay_pilot.json
    cmp last4_h7_pilot.json replay_pilot.json

The geometry code independently reconstructs the109 lines from their endpoint coordinates. The pilot builder reruns that census and deterministically reproduces the earlier H6 sample selection before extending twelve samples per ghost by one quiet X move. It adds eight forced samples per ghost, including the largest elementary forced-response lower bounds.

The resulting40-board pilot has24 quiet and16 forced states. Quiet states receive at most three legal O7 proposals; forced states receive only their unique hole. The maximum is88 fixed-board native queries. Each first proposal is attempted before any second or third proposal, so the budget is spread across the sample.

## Run the bounded native pilot

Restore the durable discovery engine at exploration/recovered_source_tools/{engine.py,native_finder.cpp}. Put this package in a separate repository directory, for example exploration/recovered_opening_global/last4/h7_pilot. Run the Python syntax check first; the offline authoring environment did not execute Python.

    python -m py_compile pilot_h7.py
    python -B -u pilot_h7.py --ghost 41 --destination results/ghost41 \
      --original PATH/immutable_originals.json --mask-file PATH/masks.json \
      --seconds 170 --queries 44
    python -B -u pilot_h7.py --ghost 83 --destination results/ghost83 \
      --original PATH/immutable_originals.json --mask-file PATH/masks.json \
      --seconds 170 --queries 44

Run from the package directory, or use an absolute destination beneath it. Omit --ghost to run all40 samples in one170-second pass, with at most88 queries. Each native query is bounded by1.5 seconds,200,000 local calls,300,000 packing nodes and384 retained local options by default. The same options/growth limits are exposed explicitly in the driver. An external Actions/process timeout must also cover native execution and final cleanup.

Only masks are imported from supplied originals. No saved local truth, support allocation success or coverage bitmap becomes a premise. Every positive uses a flat list certificate and freshly passes the public actual local-game recurrence and crossing matching. OWIN tokens and nested books cannot be retained. Every resumed journal record is checked again at its exact X7/O7 state.

The driver fingerprints inputs, takes an exclusive writer lock, fsyncs each checked positive, and writes a new immutable snapshot directory after each run. Changes to an input snapshot require a new destination. A cutoff or failed bounded search is UNKNOWN. Even40 accepted sample rows would remain a pilot result, not a246,905-position source theorem.

## Scope

Completing both H7 sources would provide the two stated one-response pure H6 contracts. It would not, by itself, prove the full proposed earlier prefix: early setup interceptions, both-owned endpoints, and any ordinary forced-counter retimings still need their own exact controller and complete binding gate. No new whole third, second move, first move, or empty-board conclusion is claimed here.
