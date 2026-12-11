# Early104 companion source workflow

This is an offline-prepared candidate workflow for exactly two source frames. The JavaScript geometry census has executed successfully. The new Python and C++ files have not yet been executed; run the smoke checks below before discovery. There are no accepted source certificates in this bundle.

| Ghost | Fixed X5 base | Before O6 | H7 domain |
|---|---|---|---:|
| 63 | {0,1,4,63,104} | {3,20,33,62,93,123} | 6,441 |
| 123 | {0,1,4,104,123} | {3,20,33,62,63,93} | 6,441 |

Each frame has 114 H6 roots and 12,882 ordered H6-to-H7 bindings. The H7 domain contains 6,435 quiet roots and six single fours, with no X wins, multiple immediate holes, or quiet forks. The forced indices and holes are 1056->78, 1152->79, 2436->52, 2461->26, 2509->54, and 2533->29 in degree-two colex order.

At hole78 the elementary five-slice bounds are [113,115,113] for ghost63 and [113,114,115] for ghost123, exceeding 111 free cells. That entry requires a later book in this format. All 111 next-X8 children of every forced parent are quiet and nonwinning. A bounded failure elsewhere remains UNKNOWN.

## Placement and dependencies

Place these files under exploration/recovered_last4_early104/. The worker imports the reviewed candidate Finder from exploration/recovered_last4_quiet/hall_engine/{engine.py,native_finder.cpp}. Public acceptance uses the repository's unchanged early81_guard.proof and its primitive dependencies. No native search code is imported by the final verifier or source runtime.

The propagation kernel is copied from the staged compact kernel previously compiled in last4/components_controller/coverage.cpp. It reconstructs all actual states from zero, stages a nonce-bound candidate, and checks a fresh matching witness. The Python caller checks exact local games and actual matching before appending and committing a positive.

## Initial smoke

From the repository root:

    python3 -m py_compile exploration/recovered_last4_early104/*.py
    python3 -B exploration/recovered_last4_early104/domains.py

Compile the shared candidate libraries once before starting two processes that share a checkout:

    python3 -B -c 'import sys; sys.path.insert(0,"exploration/recovered_last4_early104"); import marking; from common import engine; marking.build(); engine.build()'

Regenerate the independent JavaScript report:

    node -e 'const m=require("./exploration/recovered_last4_early104/early104_geometry.cjs"); process.stdout.write(JSON.stringify(m.run(),null,2)+"\n")'

It must equal early104_geometry.json after JSON parsing.

## Bounded main discovery

Use an immutable mask file from the recovered rich pool. For example:

    python3 -B -u exploration/recovered_last4_early104/fill.py \
      --ghost 63 \
      --masks exploration/recovered_opening_global/last4/h7_pilot/rich_masks001.json \
      --snapshot fill001 --seconds 170 --query-seconds 1.5 \
      --queries 200 --replies 2 --growth 8 --options 512 \
      --seed 1046301 --log-positives

Run ghost123 with a distinct seed; its output directory is disjoint. Every accepted original is fsynced and optionally printed as an EARLY104_ORIGINAL JSON log record for remote recovery. Each pass freezes its original table, candidate selector vector, progress and hash-bound manifest. The selector vector is never loaded as native state.

Unchanged approved original-journal prefixes can reconstruct candidates without repeating discovery-local recursion. Changed pins or interrupted suffixes do not receive that shortcut. The final verifier never trusts this resume path.

## Required H8 reserves

The same bounded worker handles a forced parent:

    python3 -B -u exploration/recovered_last4_early104/fill.py \
      --ghost 63 --reserve 1056 \
      --masks exploration/recovered_opening_global/last4/h7_pilot/rich_masks001.json \
      --snapshot book001 --seconds 170 --query-seconds 2 \
      --queries 200 --replies 3 --growth 8 --options 512 \
      --seed 1046378 --log-positives

The reserve uses the forced O7 hole, then each actual X8 receives a legal O8 and a flat pure certificate. The other five forced entries may use this route if direct discovery remains unresolved. No OWIN or deeper leaf is accepted.

## Normalize and prove

finalize.py refuses any unresolved H7 root or incomplete reserve. It trims unused originals and creates normalized source.json, which remains candidate data. Supply each required reserve snapshot as INDEX=PATH.

    python3 -B exploration/recovered_last4_early104/finalize.py \
      --ghost 63 --main MAIN_SNAPSHOT \
      --reserve 1056=COMPLETE_RESERVE_SNAPSHOT \
      --output exploration/recovered_last4_early104/ghost63/complete

    python3 -B -u exploration/recovered_last4_early104/verify.py \
      --ghost 63 --root exploration/recovered_last4_early104/ghost63/complete \
      --report exploration/recovered_last4_early104/ghost63/complete/verified.json

The gate freshly checks every direct actual position and every flat reserve leaf, then all 12,882 H6-to-H7 API bindings and two pure full-board continuations. It binds code, data and public primitive inputs before and after the run. The completed receipt is deterministic; runtime and memory are printed separately. Default runtime construction refuses a missing or mismatched complete receipt.

## Source interface

Family(ghost).start(x6) is a pure LocalBook dispatch with remaining depth two. An X7 arrival chooses actual O7 and returns either a pure policy or a complete 111-child book with remaining depth one. That book's next response is pure with depth zero. Family.reply(x7) exposes the same H7 entry directly.

Virtual O wins never terminate a source. Continued pure play returns DRAW only at the full 63-X/62-O board. The ordinary controller may retain a book1 child through a pending counter. This workflow asserts no whole last4 third, no ordinary early handoff bound, and no completed source until the fresh gate passes.
