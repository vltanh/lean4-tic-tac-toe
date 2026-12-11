# Last4 four-fiber H8 discovery

This private candidate pipeline addresses four equal-turn H7 fibers. Each
fiber fixes six X cells and seven O cells and has 112 possible seventh X
marks. The next X move gives 6,216 unordered H8 states, accounting for
12,432 ordered H7/H8 arrivals. A complete pure response on every H8 state
would supply one-response LocalBooks for every H7 parent. No completed
source or earlier opening is claimed by these files.

The exact frames are in fiber_domains.py. The two both-primary frames
have respectively three and zero current fours; the early93 frames each
have nine. There are no X wins, double fours or quiet forks in these H8
domains. The independent JavaScript geometry and literal seed checks have
run; this newly authored Python worker has not yet run because the native
workspace is offline.

The learned-Hall engine is a byte-identical copy of the preserved native
candidate tool. Its search reductions never decide acceptance. Each new
original passes the published actual local-game and matching checker
before a positive journal is fsynced and the nonce-bound native proposal
is committed. The supplied seven original rows were also checked independently in
JavaScript on 1,356 distinct actual H8 boards; the worker
rechecks each gained witness using the public Python primitive.

Run from the repository root, with assertions enabled:

    python3 -B exploration/recovered_opening_global/last4/components_controller/fiber_domains.py
    python3 -B -u exploration/recovered_opening_global/last4/components_controller/fill_extensions.py \
      --frame both_primary_63 \
      --masks exploration/recovered_opening_global/last4/h7_pilot/rich_masks001.json \
      --snapshot smoke001 --seconds 20 --queries 2 --query-seconds 2 --log-positives

Use --seconds 170 --queries 160 for a bounded filling pass. Run one frame
per process and one writer per destination. Give each pass a new snapshot
name. The learned masks may be any JSON list of 25-bit integers or an
object with a masks list. Changed input bytes require a new destination.

Each immutable snapshot contains original rows, a candidate-only coverage
vector, progress, and an input/file manifest. Resume never imports that
vector into native state: it reconstructs from original rows. An exact,
hash-bound previously admitted journal prefix may skip repeat Python
acceptance during candidate reconstruction; an interrupted suffix receives
fresh actual checks. A final proof gate must independently verify every
direct entry and all source bindings. An incomplete reconstruction preserves
the old latest snapshot. UNKNOWN and capacity-screened rows remain gaps.

--seconds bounds reconstruction and search after input loading and
compilation. The worker restores signal handlers and its soft address-space
limit, uses a 512 MiB address-space ceiling and stops search at 240 MiB
current RSS. Preparation remains subject to the outer job timeout. No
verification receipt or Git ref is created by this tool.
