# B30 early124 prior-source transport

This completed ordinary adapter starts at X3={1,30,124}, before O2={31,62}, and plays O3=93. It consumes the already completed owned124 opening-lift source at X3={1,94,120}. An exact involutive automorphism maps its post-O3 occupied board to the actual board. The two historical O moves are commuted only at the initial entry; every later source payload is preserved unchanged inside the wrapper.

API: `Family().start()` or `start({1,30,124})` returns `(93, state)`. `step(state,xp)` returns the actual O reply and the new state. Default construction requires the completed adapter receipt and every transitive parent input. `proof_inputs()` includes the adapter receipt.

The cold composition gate binds all 119 actual fourth arrivals and two ordinary complete plays, and checks line transport, actual win semantics, loaded Python inputs and restored bounded runtime. The parent source archive is an explicit completed premise; it is not replayed here.

This closes one actual third after the fixed second board. It does not establish the whole b30 second choice.

Reproduce with `python3 -B -u verify.py --report /tmp/b30-prior124.json`; compare the output bytes with `verified.json`.
