# Broad ordinary counter guard

This package defends every quiet five-X position containing
`F = {0,1,91}`, disjoint from `D = {4,20,33,43,62}`, immediately before
O plays 43. There are exactly **6,783** such roots. A quiet root here has no
X win, current four, or quiet fork against D. The three excluded roots
`F + {31,61}`, `F + {31,121}`, and `F + {61,121}` need an earlier forced
reply and are outside this entry theorem.

The result is ordinary nonloss on the finite board. It has **no asserted
uniform early permanent-handoff round**, and this package alone makes no
claim about an earlier opening position. In particular, it adds no O10
claim to earlier packages.

## Completed source premises

The default constructor requires the exact completed composition receipt
and all of these separately completed source receipts:

* `broad_counter_sources.ghost41.extension.source`: safe virtual X7 roots
  with fixed X `{0,1,41,91}` and O `{4,20,33,43,62,83,104}`.
* `broad_counter_sources.ghost83.extension.source`: safe virtual X7 roots
  with fixed X `{0,1,83,91}` and O `{4,20,33,41,43,62,104}`. Its published
  fixed-81 premise and all transitive inputs remain pinned.
* `broad_counter_sources.take31.source`: all 246,904 nonwinning X7 roots
  containing `{0,1,91,104}`, before O7, against `{4,20,31,33,43,62}`.
* `broad_counter_sources.owns31.source`: its exact completed X7 reply
  domain containing `{0,1,31,91,104}`, against `{4,20,33,43,62,78}`.
* `broad_counter_sources.small7877.combined_contract`: all 7,877 exact
  shared/interception roots before O7 against `{4,20,33,43,62,104}`.

A flat source policy is a permanent pure Maker–Breaker defense. A finite
source policy has one actual response left, after which every legal X
insertion yields a checked flat pure policy. Neither kind may terminate
because a *virtual* O board has a line. The two literal collision policies
at X6 `{0,1,31,78,91,104}` are freshly checked by this composition gate.

This verifier rechecks the composition interfaces; it does not repeat the
completed source archive replays. All source code, certificate data,
completed receipts, and their transitive pinned premises are included in
`proof_inputs()` and checked again after the run.

## Why the two-sided continuation is complete

Let actual equal-turn sets be X and O, and let a and b be distinct free
endpoints. Each dual state stores the exact two pure source policies

```
(X + a, O + b)    and    (X + b, O + a).
```

The actual O marks together with a and b contain a five-cell line. These
are the premises of the published Lean theorem
`FiveCube.CounterDefense.two_endpoint_nonloss_of_books`, in
`FiveCube/CounterDefenseGeneral.lean`.

A checked permanent component allocation supplies a LocalBook leaf: its
planar component guards and disjoint crossing pairs prevent every future
X line. A complete one-response table supplies a LocalBook fork, with one
legal pure child for each legal insertion. Projection sources have that
same fork semantics because their completed gates check every actual
insertion and only use already pure seeds. Thus the five completed source
contracts supply the two LocalBooks required by the generic theorem.
This is an explicit mathematical use of checked external source data;
the concrete broad source archives have not been translated into Lean
terms by this package.

The runtime implements the theorem's move order. If X takes an endpoint,
O takes the other endpoint and adopts the exact corresponding source.
Otherwise both source policies respond to the same actual X insertion.
If their replies agree, O makes that common reply and retains both exact
child policies. This rule also applies to a quiet insertion. Every common
reply decreases the number of free actual cells by two, and after the
first source response both child policies are pure.

If the preview replies differ, O takes b and retains the pure child from
the a-completion. The two valid children exclude every immediate next X
win: a prospective winning cell would have to equal both distinct preview
replies. The actual O counter then forces X to take a. That arrival makes
the retained policy's X set real, so its saved O reply is legal and leads
to the exact checked pure child. Any other X move allows an actual O win
at a. The runtime also checks the concrete no-four condition before
creating such a pending counter.

If a source has no reply, its virtual board must be full. The actual
counter commits the remaining O endpoint and the final forced X endpoint
fills the board, producing DRAW. The gate includes this exact 63-X/62-O
boundary. Ordinary O wins are recognized only on the actual occupied set.
Repeated common replies therefore cannot loop: legal play ends at an
actual O win or a full-board draw, with at most 62 O marks.

## Finite composition gate

The full gate independently regenerates all 109 lines and the exact
6,783-root domain. It binds all **260,129** reachable X6 sets and all
**780,045** ordered X5/X6 histories. Every initial dual's two exact virtual
sets, endpoint counter, source selector and finite/pure policy type are
checked. There are **239,387** such initial dual roots.

Every outside initial forced-block continuation is executed. The complete
one-sided state graph is enumerated using the entire normalized policy
payload, not just the occupied board. Every small-source entry is invoked
from an actual predecessor. The initial take31/owns31 domains are included
in their completed exhaustive source theorems; quiet X6 geometry rules out
an intervening X7 win. The inner-interception route is a total partition:
a legal X7 owns both endpoints and enters the small source, or owns one
endpoint and enters either its safe primary source or the small unsafe
completion domain.

All future two-sided replies are covered by the generic LocalBook theorem,
not by an assertion that roughly 27 million Cartesian callbacks were
executed. Actual complete first-arrival fixtures cover each finite/pure
source-mode combination, including quiet equal replies. Further legal
playouts exercise recursion, adoption and late terminal behavior. These
fixtures supplement the theorem and do not replace its universal argument.

## API and commands

```
Family().start(x5)           # actual O5=43
Family().after_sixth(x6)     # actual O6 setup or forced block
Family().advance(node, xp)  # actual next O reply and continuation
completed_receipt()
proof_inputs()
```

Nodes expose `kind`, `reply`, `x`, and `o`. `policy` nodes retain executable
pure or one-response source policies; `dual`, `one_sided`, and `pending`
nodes retain exact ordinary continuations. `OWIN` and `DRAW` are actual
terminal states. The public default constructor fails closed until the
complete, byte-matching composition receipt exists. The verifier-only
`_gate` option bypasses that new receipt alone; all source constructors
still require their completed receipts.

From the repository root, run the installed verifier by its path:

```
python3 -B -u ordinary-5x5x5/broad_counter_guard/verify.py
python3 -B -u ordinary-5x5x5/broad_counter_guard/verify.py --mode smoke --report /tmp/broad-smoke.json
```

The full command writes deterministic `verified.json`. Timing and memory
are printed separately. A smoke report is explicitly incomplete and cannot
replace the completed receipt. Exact public solvers run within a restored
512 MiB address-space limit, with bounded completed-game caches; no search
oracle or discovery bitmap is imported by this gate.

## Completed replay

The original full final-path replay passed in 1,358.99 seconds with
209,348 KiB peak RSS. It executed 318,742 actual transitions, with zero unresolved source
requests. All 260,129 initial X6 entries, 42,827 first-block arrivals,
89,344 one-sided arrivals and 7,877 small-source entries were bound.
The complete one-sided graph has 769 distinct occupied boards and 792
normalized policy states.

The two-sided fixtures exercise seven source-mode classes, 45 equal-reply
recursions (39 after quiet X moves), and 732 unequal-reply counter branches.
There are also 21 complete legal play fixtures and the exact pending-draw
boundary. These supplement the universal LocalBook argument above.

Receipt SHA-256:
`140bb868c42886d222ac47733a902939838d4ab6fe62d7963206e11f976c7745`.
The receipt pins 160 proof inputs. Its cache-only revision bounds the
verifier's independent line filters to 128 entries, recursive games to
32,768, completed root games to 8,192, local setups to 512 and response
setups to 256. The recursive function is a literal copy of the public
minimax recurrence, with its own bounded recursive closure; only memo
retention differs. All defender/setup aliases and runtime limits are
restored, including on exceptions. Log-only phase diagnostics expose RSS
and the live cache sizes. Phase-boundary garbage collection releases the
unreachable cycles created by recursive matching closures; the 240 MiB
RSS ceiling remains unchanged. Only the proof-code pins change: the binding digest, source
certificates, checked positions, and mathematical counters are unchanged.
CI must replay the complete gates and compare these expected receipt bytes. It explicitly records that source
archives are completed prior premises and that their concrete data have
not been formalized in Lean by this package.
