# Logical extensions and their exact scope

**The empty-board 5×5×5 game remains unresolved.** This directory records
new general reductions, small complete ordinary continuations, and
explicit counterexamples to proposed opening invariants. None of the
conditional results below supplies the missing unrestricted opening strategy.

## Independently checked results

| Result | What it establishes | What it does not establish |
| --- | --- | --- |
| [Geometric forced-block bounds](threat_closure_geometry.md) | Replaces a 5,461,512-subset bound with plane geometry; improves the delayed-counter, six-round and second two-round handoffs to O10; gives two quiet setup turns after all 32 main early blocks | A defense from every opening |
| [Complete early-124 reset](threat_closure_h124.md) | From `X5={1,120,121,122,123}, O5={4,33,62,91,124}`, all later legal play leads to an O win or permanent defense by O8 | Closure of the other early-block roots |
| [Complete early-0 reset](threat_closure_h0.md) | From `X5={1,30,60,90,120}, O5={0,4,33,62,91}`, all later legal play leads to an O win or permanent defense by O8 | Closure of the remaining 30 main early-block roots |
| [Several simultaneous counters](opening_transport.md) | A general composition theorem with pending virtual replies; 64 incidence bindings give a conditional 1,760-root family through O8 using the complete universal normal source | A proof that an opening controller forces those roots |
| [Ten-cell defense](planar_buffer.md) | Eight carriers protected by seven triples and a four-cell target; 36 second-move cases, 24 later leaves, and 336 cube images | A full-board cover |
| [Shared protected pairs](global_response_ports.md) | Defensive components may overlap on protected pairs, even in cyclic arrangements; explicit planar and cubic compounds follow | A policy reaching a complete cover from every opening |
| [Compact forced-five family](opening_transport_forced.md) | A 917-byte certificate independently covers two disjoint 110-root families; separated-star geometry classifies all 273,900 normal four-threat roots | Earlier opening reachability; this late subfamily is also contained in the universal normal theorem |
| [Unrestricted second-move prefix](../opening_closure_prefix.md) | All 123 second X moves after `X1=1,O1=62` normalize to one controller; incidence arguments isolate 8 early, 32 main, and two sets of 28 side threats, plus 64 body-diagonal transversals | Permanent defenses for the enlarged output families |
| [Eight-cell defenses](center_global_dense.md) | Two six-line defenses with explicit first replies and three residual pairs; 840 geometric instances, including 168 that avoid their plane center | A disjoint full-board cover or an opening policy reaching one |
| [Global component budgets](global_kernel.md) | Weighted cell bounds and a 4,096-placement geometric rejection of one tight round-five cover, including all listed target-deleted components | An impossibility result for other components, overlapping strategies, or ordinary counterattacks |
| [Ordinary core counterattack](center_global_counter.md) | A four-move gated-octahedron attack and a separately replayable 24-cell ordinary defense; at most two body-ray pairs may be added to that component | A strategy forcing the tail colors or defending the nine central axis/face rays |
| [Forced reply at 57](transfer_forced57.md) | A permanent defense for 110 choices of one X cell, plus one isolated position; 20 matchings and a 4,421-byte certificate | A strategy forcing these positions from an opening |
| [Separated-star guard](transfer_base_stars.md) | A ten-line incidence argument protects every five-mark extension of `{1,93,120}` through X10 | A permanent defense after X10 |
| [Exact CLEAN repair](forcing_clean.md) | A repair criterion using three- or four-line witnesses, valid at every game length | Preservation of cleanliness indefinitely |
| [Anticipatory reply oracle](forcing_anticipation.md) | All replies preserving two-step cleanliness come from an intersection of sets of at most seven cells; eight local witnesses certify failure | A sufficient condition for an ordinary nonlosing strategy |
| [Center cycle gadgets](center_gadgets.md) | Local composition rules and an unrestricted one-reply reserve for the 72 noncentral attached lines after X takes the center and O takes a corner | Joint control of the 13 central rays and 24 outside axes |
| [Ray and plane geometry](forcing_rays.md) | Eighteen outside cycles in nine planes; a uniform counterstrategy to a chase that reacts only to immediate fours | A counterstrategy to every possible O defense |
| [Nonplanar Q3 defenses](forcing_q3.md) | Twelve-cell defenses for eight lines; 306 nonplanar systems among the 96 noncentral lines reduce to eleven symmetry representatives | A full-board handoff or a classification involving central lines |

One earlier compact permanent-defense theorem in this directory fixes

```
X7 = {1,7,32,82,93,107,120}
O7 = {0,4,31,33,62,91,124}.
```

For every legal additional X cell other than 57, O8=57 starts a permanent
defense. The omitted X8=57 is already an X win. Each support's one matching
identifies all safe deletions by alternating paths, so the checker proves
the whole 110-choice family without a table of move histories. A separate
isolated position is included in the same compact certificate.

## What the failed invariants tell us

The ordinary losses in the CLEAN examples are losses from explicitly given
legal prefixes, whose earlier O replies are not forced. They rule out the
proposed invariants, not the game's possible draw. In particular:

- Ranking live triples without controlling earlier two-mark lines fails.
- Even two-step cleanliness along an entire prefix does not imply a
  nonlosing continuation.
- Chasing central fours while interrupting only for immediate X fours
  fails; an outside fork needs a proactive reply.
- Separate minimal seven-cell cycle defenses cannot absorb untouched
  outside axes for free.

The center-corner construction is a positive resource calculation. After
every possible second X move it defends the 72 attached lines even if O
spends that reply elsewhere. Taking the opposite corner, or an inner body
point when that corner is unavailable, leaves 7–13 unused core cells.
Whether a controller can maintain all required defenses throughout play
is an additional obligation.

## Optional symbolic coverage experiment

**The complete fixed-32 family is now proved separately in
[normal_transfer](../normal_transfer/README.md).** The experiment below is
a historical, reproducible measurement of its frozen smaller support pool;
59,194 is no longer the number of unresolved positions in that late family.

[Certificate transfer and ZDD coverage](transfer_zdd.md) changes the old
normal family's fixed X cell from 57 to 32. The frozen union of 55,584
validated support domains covers 6,613,670 of its 6,672,864 nonwinning
positions and leaves **59,194 gaps**. A gap means that this support pool
does not certify the position; it is not evidence that X wins there.

The ZDD represents sets satisfying local-support exclusions and component
Hall inequalities. It computes their exact union and complement without
enumerating the four-cell subsets. This is a reduction in verification
work. The subsequent complete late-family certificate still requires an
opening strategy forcing its hypotheses.

## Reproduction and trust boundary

From the repository root, run the small independent checks:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/verify.py
```

They use the Python standard library, a C++20 compiler, and the existing
independent local-game and matching checkers. They do not load the large
late-position archives or use a discovery solver. The early-124 and early-0
reset packages contain 194 and 193 original allocations respectively, with
12,432 support-index entries apiece; every entry is checked against a fresh
matching and the independently derived Hall inequalities. The simultaneous-counter applications check
their bindings to previously completed source theorems, not those sources'
large coverage replays. The symbolic transfer experiment has a separate
reproduction command and is not part of this gate.

The new prefix check uses 16 symbolic routing patterns instead of 13,923
ordered histories, and line-incidence bounds instead of enumerating the
273,819-position main family. The eight-cell defense check uses explicit
response pairs. The global obstruction checks 4,096 geometric placements
after a cell-count argument forces that form; it performs no optimization
or game-tree search.

Optional larger local checks have separate commands:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/center_global_dense.py --planar-census
python3 -B ordinary-5x5x5/strategy_extensions/center_global_counter.py --central-pairs
python3 -B ordinary-5x5x5/strategy_extensions/global_response_ports.py --exact-example
python3 -B ordinary-5x5x5/strategy_extensions/global_response_cubic_ports.py --exact-example
```

The first classifies small planar supports. The second recomputes the
ordinary core game and the symmetry representatives that determine all
4,096 antipodal-pair subsets by monotonicity. The last two independently
solve representative whole overlapping components, in addition to checking
their smaller constituent defenses and geometric bindings. These checks
remain local and do not establish the full cube's outcome.

The mathematical arguments are in the linked notes. These additions are
not yet formalized in Lean. The earlier complete ordinary strategies retain
their starting domains; the second two-round strategy has the improved
O10 handoff bound described above.

The optional `forcing_q3_pack.py` discovery program uses SciPy to look for
disjoint combinations of the local components. It is not called by any
proof replay, and optimizer failures are not used as game-theoretic claims.
