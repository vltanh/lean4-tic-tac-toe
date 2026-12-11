# Four complete fiber sources: proof interface

These files verify normalized candidate data independently. No completed
source is claimed until its deterministic verified.json exists and matches
every current proof input.

For each frame in fiber_domains.FRAMES:

- Base X has six cells. The fixed O7 set has seven.
- Family(frame).start(x7) accepts all 112 equal-turn H7 parents.
- It returns a standard mode=book, remaining=1 policy with 111 flat leaves.
- Family.step(policy,xp) returns the actual O8 reply and a pure remaining=0
  policy. The unordered H8 domain has exactly 6,216 states and every state
  appears in two ordered H7/H8 histories.
- Pure continuation deliberately ignores virtual O lines. Only a full board
  returns None with the DRAW source marker. An ordinary caller must classify
  an actual O win on its own actual board.

The public constructor fails unless completed_receipt(frame) validates the
full receipt and proof_inputs(frame). Both functions accept a root override
for staging, as does Family(frame,root=...). No discovery module, native
coverage library, learned mask catalogue or earlier source theorem is needed
by the source verifier.

From the repository root, after a complete immutable snapshot:

    python3 -B exploration/recovered_opening_global/last4/components_controller/fiber_finalize.py \
      --frame FRAME --snapshot PATH_TO_COMPLETE_SNAPSHOT

    python3 -B -u exploration/recovered_opening_global/last4/components_controller/fiber_verify.py \
      --frame FRAME

The default output/source folder is extensions/FRAME/complete relative to
these modules. Finalization rejects every zero token, remaps only used
original rows and writes candidate data plus an assembly record. It cannot
write a verification receipt.

The gate regenerates all 109 lines independently; checks every actual
H8 certificate with a fresh crossing matching; replays the local games of
every retained original from a cold setup; executes all 12,432 ordered
source steps; and runs three pure continuations to the full-board boundary.
Normal and nested exceptional runtime restoration are checked. Memo caches
retain only completed exact results and are bounded. Periodic cyclic garbage
collection precedes the unchanged 240 MiB current-RSS check. The inherited
soft address-space ceiling is 512 MiB.

Receipt fields contain no timing, memory, garbage-collection or cache-hit
measurements. Those are printed separately. No third-root theorem, whole
ordinary controller or earlier handoff bound follows from this source gate.
