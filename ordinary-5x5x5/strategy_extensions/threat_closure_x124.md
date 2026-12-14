# The early X124 interception at holes 6 and 26

After the forced fifth-move block at hole 6, suppose X takes corner 124:

```
X6 = {1,11,16,21,120,124}
O5 = {4,6,33,62,91}.
```

**O6=31 gives a complete ordinary defense, with a permanent handoff by
O7 against every one of the 113 legal X7 choices.** The actual seventh
reply is particularly simple: O7=100 unless X7=100, in which case O7=104.
The permanent allocation can depend on X7.

Exchanging x and y proves the companion result for hole 26:

```
X6 = {1,51,76,101,120,124}
O5 = {4,26,33,62,91}.
```

Here O6=31 again; O7=20 unless X7=20, when O7=24. The transport is an
involution, and the verifier checks all 125 points and 109 line images.

These are two complete interception branches. They do not claim every
continuation from either fifth-round root, an entire first-move class,
or the empty-board game. The separately checked
[X0 companion](threat_closure_x0.md) handles the other early corner.

## Why no earlier win is missed

The disjoint-star reset after O5 leaves at most one fixed X mark on every
live line. Adding the actual sixth mark 124 raises this to at most two;
O6=31 cannot increase it. Thus X7 has at most three marks on each live
line and cannot win before the certified response. The checker verifies
this geometric bound directly for both occupied-set roots.

## A small complete proof input

The JSON input is 7,399 bytes. It contains only 37 five-slice allocations
and seven explicit disjoint-component allocations. It contains no saved
coverage map, matching, solver output, or deferred response book.

The verifier reconstructs the complete 113-cell source domain. The slice
allocations supply 106 positions through fresh crossing matchings and exact
local-game checks. The remaining seven X7 cells are

```
{46,48,71,72,96,98,100}.
```

Their literal component targets are checked by exact local minimax,
pairwise disjoint free supports, and coverage of every live winning line.
Six use O7=100; the intercepted reply X7=100 uses O7=104. A component's
discovery label or claimed geometry is never trusted: only its target
cells enter the verification.

Because each live line is protected by a local defensive game or a
disjoint pair, O can keep answering every later legal X move. These are
permanent Maker–Breaker defenses and therefore ordinary nonloss results;
an actual O win may end the game sooner.

## Independent replay and interface

From the repository root, run:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/threat_closure_x124.py
```

The default gate checks every source choice, all 226 actual-coordinate
handoffs across the two roots, and 666 subsequent policy replies exercising
ordinary slice handoffs, a component repair, and the intercepted O7 cell.
The later-reply fixtures test the executable adapter; universal future
coverage follows from the independently checked permanent components.

`certified_contents(text)` strictly validates the complete JSON and returns
the checked allocations and reconstructed selection map. `source_handoff(x7)`
returns the canonical hole-6 O reply and permanent policy at actual cells.
The existing shared early-corner controller can use this companion interface
and its x/y transport. This module does not modify that earlier controller.

Python assertions must be enabled. Only the public geometry, exact local
solver, matching checker, and permanent-policy adapter are imported. No
large normal-family archive or discovery tool is required. This proof is
not yet formalized in Lean.
