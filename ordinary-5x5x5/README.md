# Ordinary five-in-a-row on the 5 × 5 × 5 cube

X and O alternately mark one empty cell. The first to own five collinear cells wins. There are 109 winning lines, comprising 75 coordinate-axis lines, 30 diagonals in coordinate planes, and four body diagonals. **The perfect-play outcome from the empty board remains open.** The results below concern the ordinary game and, where indicated, the stronger defensive task in which only X can win.

The [two-position regular H7 family](FiveCube/RegularTwoH7/README.md) is now
kernel-checked in Lean. Its two complete 109-reply books use 218 explicit
leaf embeddings and 1,928 local proofs, with a largest local game of 17
cells. These two boards are disjoint from the four families below, bringing
their combined scope to **177 literal X7 positions**. The fresh isolated
build and audit checked all 29 generated Lean files and audited 13,597
declarations, including all eight required entries. All 23 foundations and
the existing 175 formal positions are unchanged. The empty-board outcome
remains open.

The [ten-position adaptive H7 family](FiveCube/AdaptiveTenH7/README.md) is now
kernel-checked in Lean. Its ten complete 109-reply books use 1,090 explicit
leaf embeddings and 1,267 local proofs. These ten boards are disjoint from
the three families below, bringing their combined scope to **175 literal X7
positions**. The fresh isolated build and audit checked all 51 generated
Lean files and audited 13,199 declarations, including all eight required
entries. All
23 foundations and the prior proofs are unchanged. The empty-board outcome
remains open.

The [five-position adaptive H7 family](FiveCube/AdaptiveFiveH7/README.md) is now
kernel-checked in Lean. It uses five complete 109-reply books, 545 explicit
leaf embeddings and 1,188 local proofs. These five boards are disjoint from
the two families below, bringing their combined scope to **165 literal X7
positions**. All 23 foundations are unchanged, and all eight required
declarations passed the axiom audit. The ordinary opening remains unresolved.

The [ten-position Primary009010 H7 family](FiveCube/Primary009010H7/README.md)
is now kernel-checked in Lean. It adds ten distinct X7 boards beyond the
150-position family below, with 191 explicit local proofs and a fresh
six-declaration axiom audit. Both families use O7=32 in their stated frame.
The empty-board outcome remains open.

The [150-position Primary006 H7 family](FiveCube/Primary006H7/README.md) is now
kernel-checked in Lean. From its exact listed X7 boards against
O6=`{4,30,31,33,62,91}`, O7=32 gives nonloss for every finite horizon.
The proof supplies 3,589 local proofs and passes a six-declaration axiom
audit. The empty-board outcome and earlier opening counts remain unchanged.

The [take31 post-block book](FiveCube/Take31Postblock/README.md) is now
kernel-checked in Lean. From X6=`{0,1,61,91,104,121}` and
O5=`{4,20,33,43,62}`, O6=31 blocks the current four and all 113 X7 replies
receive permanent defenses. The proof supplies 3,498 explicit local games
and has no external source-policy premise. Earlier opening counts are unchanged.

The [current proof frontier](CURRENT_FRONTIER.md) separates completed
continuations, conditional reductions, and the remaining opening obligations.

The [complete shared early33 midpoint source](shared_early33_midpoint/README.md)
now defends every one of the 246,905 H7 positions containing `{1,33,63,93}`
against O6=`{0,3,24,31,62,124}`. It combines 246,859 permanent O7 defenses
with 46 finite policies covering all 5,106 legal X8 branches. Independent
replay checks every actual direct matching and finite terminal. This is an
external Python/C++ source proof; earlier opening counts remain unchanged.

The [complete ordinary midpoint fourth](shared_early33_ordinary/README.md)
now handles X4=`{1,33,63,93}`, O3=`{0,31,62}`, by playing O4=124.
Its fresh canonical composition covers all 117 fifth choices, 13,455 sixth
histories and 1,520,415 seventh histories. Every child contract is complete
and pinned; the actual ordinary interfaces and finite continuations are
checked exhaustively. This fourth belongs to a different O3 frame from the
standard opening inventory above.

The [complete ordinary third](recovered_third_1_33_63/README.md) now plays
O3=0 from X3=`{1,33,63}`, against O2=`{31,62}`. It covers all 119 fourth
replies and 13,923 fourth/fifth histories, including the completed X4=124
branch. Three fresh canonical source/composition gates and their default
contracts preserve all prior proof inputs. This different O2 frame leaves
the fixed-O2 third inventory and complete second-X counts unchanged.

The [ordinary transport for X3={1,63,124}](recovered_third_1_63_124/README.md)
now plays O3=93 against O2=`{31,62}`. It reaches exactly the same occupied
board as a completed owned124 source by a line-preserving symmetry and an
exchange of two O moves, then preserves the source continuation unchanged.
The fresh gate checks all 119 fourth interfaces, four complete ordinary
OWIN fixtures and seven invalid entries. Its separate default check binds
1,430 inputs. The completed source archives are explicit premises; this
third leaves the fixed-O2 inventory and complete second-X counts unchanged.

## Logical reductions in the verifier

The completed [second30 and second94 contracts](recovered_second_1_30/README.md)
defend X2={1,30}, O2={31,62} and X2={1,94}, O2={62,91}. Each binds all
121 third entries and 14,399 fourth interfaces. Their separate inventory
gate checks five new third transports and all 595 fourth continuations,
bringing the fixed-O2={33,62} inventory from 654 to **659 thirds**.
The standard-O3={33,62,91} inventory remains **52,749 fourths**, with
425 thirds using O3=91. The twelve known complete second-X choices after
X1=1/O1=62 are **{0,4,30,37,57,67,87,94,120,121,123,124}**; the other
111 legal choices remain outside the completed inventory. The whole
second30 and second94 contracts are separate premises; they do not follow
from the fixed-O2 third inventory alone. All **39 source, composition and
inventory gates** have fresh canonical receipts. These are external
Python/C++ proofs with existing source theorems as explicit premises.
No complete first-move class, empty-board result, or new concrete Lean
instance follows.

The preceding [second123 composition](recovered_second_1_123/README.md)
defends X2={1,123}, O2={31,62}, binding all 121 third entries and 14,399
fourth interfaces to four complete ordinary source families and three
prior third policies. Its 109 transported thirds raised the inventory
from 545 to **654 thirds**, and its whole strategy brought the known
second-X choices to ten at that milestone. Its 32 source/composition
receipts and separate inventory receipt remain unchanged.

The earlier [third and second-position composition](recovered_third_1_91_120/README.md)
defends `X3={1,91,120}` against `O2={33,62}`, by playing O3=31.
All 119 fourth entries, 13,923 fourth/fifth histories and 7,020 distinct
source starts are bound. The second adapter checks all 242 third entries
and 28,798 fourth interfaces in both coordinate orientations, completing
X2=120/O2=33 and X2=124/O2=93 after X1=1/O1=62. That milestone brought the known second-X
choices to **{0,4,37,57,67,87,120,121,124}**. No entire first-move
class is complete. Its fixed-O2={33,62} inventory contained **545 thirds**;
the fixed-O3={33,62,91} inventory remains **52,749 fourths**.

The earlier [owned124 opening lifts](owned124_openings/README.md) added
**6,922 fourth positions and 135 third positions**, bringing their source
union to **52,749 fourths and 544 thirds**. The replay binds all 273,819 canonical
fifth starts, 902,304 transported fourth/fifth histories, 226,980 histories
through earlier fourth sources, and 16,065 new third/fourth histories.
All 24 stabilizers of O3=`{33,62,91}` are checked against the 109 winning
lines. The fixed-O3=91 subfamily retains 425 thirds. Those earlier additions
left the then-seven complete second-X choices unchanged. The separate
O3=31 third and its two second-position consequences are completed above.

The [owned124 controller](owned124_controller/README.md) now defends all
**6,903 fifth positions** containing `{1,120,124}`, before O5 against
O4=`{0,33,62,91}`. Its independent publication replay checks every starting
position, all 751,755 canonical fifth/sixth histories and 259,977 distinct
sixth boards, including every required forced continuation. It combines
two new [primary source families](owned124_sources/README.md), the complete
[early104 source](owned124_early104/README.md), finite selected104 books,
and exact adapters for 145 earlier fifths. These are external Python/C++
certificate proofs using the generic Lean counter theorem; no uniform
early permanent-handoff bound is claimed.

The [complete last4 controller](last4_controller/README.md) now defends
`X3={0,1,4}` against `O2={33,62}`, by playing O3=3. Its fresh composition
gate binds all 119 fourth replies, 13,923 fourth/fifth histories, and
6,892 distinct two-endpoint counter roots to the completed source books.
Together with the earlier 120-third route, the
[second-position adapter](second0_openings/README.md) completes two
continuations after X1=1 and O1=62: X2=0 with O2=33, and X2=4 with O2=93.
All 242 third entries and 28,798 immediate fourth interfaces are checked.
That earlier completed inventory contained **45,827 fourths and 409 thirds**, with
seven known second-X choices in this fixed first-move frame. No entire
first-move class or empty-board result follows.

The remaining early104 sources are now complete. The
[two main families](last4_early104_main/README.md) supply all 468,268 H8
positions, including 467,987 direct defenses and 281 complete H9 books
with 30,629 freshly checked leaves. The
[interception guards](last4_early104_guards/README.md) cover both sets of
6,216 pair roots and the separate owned91 entries; their finite books
reach permanent pure defense by O10 and O13 respectively. Each
[early104 dispatcher](last4_early104/README.md) binds all 714,951 ordered
H7/H8 histories to those sources. These are external Python/C++ certificate
proofs. The ordinary counter composition uses the generic Lean LocalBook
theorem with explicit source premises and makes no uniform early-handoff claim.

The [two complete last4 primary sources](last4_sources/README.md) cover all
493,810 specified X7 positions. Fresh gates replay 22,410 original allocations,
493,698 direct occupied-board matchings and all 12,432 leaves in 112 complete
forced-response books. They execute 1,493,862 actual pre-handoff API calls and
sixteen full-board pure-defense fixtures. Each source reaches a permanent pure
defense by O8 and continues after virtual O wins. These external Python/C++
certificate proofs are now bound by the completed `{0,1,4}` composition above.

The [four complete last4 fiber sources](last4_fibers/README.md) now cover all
24,864 H8 positions in the compact interception families. Fresh replay checks
24,852 direct pure certificates and 1,308 leaves in twelve complete later
response books, then all 49,728 ordered H7/H8 bindings and 2,616 H8/H9 bindings.
The gates execute 78,340 source calls and twelve full-board continuations.
These sources reach permanent pure defenses by O8 or O9 and are included
in the completed ordinary composition above.

The [five last4 literal sources](last4_literals/README.md) now supply the three
complete 113-reply books and two direct certificates for the isolated setup
collisions in the `{0,1,4}` route. Fresh replay checks 341 terminal
certificates, all 339 book callbacks, and ten complete pure-defense playouts.
The source API continues after virtual O wins and reaches a permanent pure
defense by O7. Their exact source interfaces are included in the completed
ordinary composition above.

The [broad counter opening route](broad_counter_openings/README.md) now completes
all 120 thirds `X3={0,1,t}`, against `O2={33,62}`, except `t=4`, by playing
O3=4. It added 105 previously absent thirds, bringing that source union to
**45,827 fourths and 408 thirds**. Its gate executes all 14,280 fourth and
1,670,760 fifth replies, plus 1,380 exact forced-reply exchanges. The third
`{0,1,4}` is supplied separately by the completed O3=3 controller above.
The empty-board result remains open.

The [complete broad counter guard](broad_counter_guard/README.md) supplies
the new route's 6,783 quiet fifth-source positions. Its gate binds all
260,129 reachable X6 sets, the complete one-sided continuation graph and
every small-source entry, with 318,742 actual calls and zero unresolved
source requests. Future two-sided play follows the published generic Lean
LocalBook theorem with equal-preview recursion and finite-board termination.
The concrete completed source books remain explicit external premises.
This route makes no uniform early permanent-handoff claim.

The [broad defensive source package](broad_counter_sources/README.md) now supplies
complete primary41, primary83 and owns31 defenses, including both forced owns31
subfamilies. Its final-path gates freshly replay the local games, actual crossing
matchings and required response callbacks. These are later-position source
theorems used by the complete composition above.

The [small-interception source](broad_counter_sources/small7877/README.md)
now completes all 7,877 required X7 positions by O8. Its gate freshly checks
54,386 assigned certificates, all 47,147 distinct follow-up boards, and
70,818 actual response bindings.

The [take31 source](broad_counter_sources/take31/README.md) also completes all
246,904 required X7 positions by O8, using 246,888 direct certificates and
16 complete response books. Its fresh gate checks every direct matching,
all 1,776 book leaves, and 742,039 actual setup/controller calls. The broad
opening composition above now binds this completed source to its exact
ordinary-game requests.

The [general counter theorem](FiveCube/CounterDefenseGeneral.lean) compiles in
Lean and passes its axiom audit. Two finite `LocalBook` defenses now suffice for
ordinary nonloss at the corresponding two-endpoint counter; the older extra
safety hypothesis is derived in the proof. The source books remain hypotheses,
and no finite handoff bound is asserted by this generic theorem.

The [marker114 opening controller](marker114_guard/README.md) completes
`{0,1,74}` and `{0,1,114}` against O2=`{33,62}`, after O3=4.
That earlier inventory had **45,827 fourths and 303 thirds**, retaining
the 289 fixed-O3=91 thirds and all earlier policies. Its new 116-root
guard reaches an actual O win or permanent defense by O9. Four fresh
source gates and 88,102 actual controller calls check that guard; the
opening gate binds all 238 fourth and 27,846 fifth replies with an O10
bound. These are independently checked Python certificates. No new
complete second-move class or empty-board result follows.

The [counter81 collision defense](counter81_collision/README.md) now closes
X6=`{0,1,31,78,91,104}` against O5=`{4,20,33,43,62}`, by choosing O6=81.
Its [Lean proof](FiveCube/Counter81Collision/README.md) establishes ordinary
nonloss at the root and four retimed entries, using 413 explicit local-game
lemmas and 18 endpoint books. All 2,944 declarations pass the axiom audit.
The executable JavaScript gate separately checks all nine forced-block states,
981 pure handoffs and 103,362 actual counter wins, with an O10 bound.
This is a complete later-position result; earlier opening counts are unchanged.

The [generalized43 opening controller](strategy_extensions/general43_openings.md)
completes `{0,1,43}` and `{0,1,83}` against O2=`{33,62}`, after O3=4.
That earlier source union reached **45,827 fourths and 301 thirds**, with 289
thirds in the fixed-O3=91 subfamily. Its [117-root guard](general43_guard/README.md)
covers every fifth continuation after X4=`{0,1,43,91}` and
O4=`{4,20,33,62}`, by O8. Its independent source and actual-play gates
include 768,731 normal-controller calls; the opening composition binds
all 238 fourth and 27,846 fifth replies across both new roots. Inherited
branches keep the O10 bound. No entire second-move class is newly closed.

The [reordered early81 guard](strategy_extensions/early81_openings.md)
closes the third positions `{0,1,81}` and `{0,1,41}` against O2=`{33,62}`,
using O3=4 and an O10 bound. That earlier union reached **45,827 fourths
and 299 thirds**; the fixed-O3=91 subfamily remains 289. All 27,846
X4/X5 histories across the two roots bind to actual O wins, complete old
fifth continuations, the new [116-root guard](early81_guard/README.md), or
its [single swapped exception](early81_swapped43/README.md). Reversing
O4 and O5 makes that exception a pair of complete 113-response books.
No new second-move class or empty-board outcome follows.

The [pair-24 opening extension](strategy_extensions/normal_pair24_openings.md)
adds **eight fourth positions and eight third positions**, bringing the
earlier source union to **45,827 fourths and 297 thirds**. Its four physical
[fifth sources](normal_owned124_pair24/README.md) freshly replay all 676
original certificates and every nonterminal ordinary branch. The earlier
adapter checks all 936 fifth and 107,640 sixth replies, eight transported
permanent handoffs with continued play, and all 952 new third-to-fourth
bindings. The new fourth policies close by O9 and the thirds by O10.
The fixed-O3=91 subfamily has 289 thirds; no earlier move class is closed.

The [compact-fiber opening controller](strategy_extensions/normal_fiber_openings.md)
adds **ten complete fourth positions and five complete third positions**,
bringing its earlier subunion to **45,819 fourths and 289 thirds**. Its
fourth policies close by O9; their third-position corollaries retain the
historical O10 bound. The new [fifth sources](normal_owned124_fibers/README.md)
replay 1,344 pure virtual leaves, six double-endpoint leaves and 678
collision leaves, with every nonterminal actual branch checked. The
opening adapter checks all 1,170 fifth and 134,550 sixth replies plus
595 new third-to-fourth bindings. Two transported fourth entries require
actual O4=20 or 100. No new second-move class or empty-board result follows.

The [earlier two fourth-root policies](strategy_extensions/normal_double_fourth.md)
close `X4={1,41,83,120}` and `{1,43,81,120}`, against
O3=`{33,62,91}`, after O4=0. Their 116 fifth replies leaving 124 free
enter the complete normal fifth theorem. The remaining X5=124 reply
uses a new 6,441-position source and a complete 113-response collision
book, both freshly replayed. Every continuation closes by O9. The
corresponding earlier inventory has **45,809 fourth roots and 284 third
roots**; those two additions alone give no new third or second-move class.

Seven further [owned-124 fifth policies](strategy_extensions/normal_owned124_reuse.md)
use exact move-order exchanges into completed row and outer sources.
They close three forced row cases and four quiet outer cases by O10.
Their earlier fourth roots were already in the inventory.

The [endpoint-zero controller](endpoint0_120/README.md) completes
**X4=`{0,1,4,120}`, O3=`{33,62,91}`** after O4=3, by **O9**. Its default
gate freshly checks every original source, 2,008,959 main-controller calls,
and 5,509,760 physical calls through the final handoff. Together with the
older O4=0 strategy, this closes **all 119** endpoint fourth roots
`X4={1,4,120,a}`. The resulting [source union](strategy_extensions/endpoint0_120_reuse.md)
also completes the new third root `{0,1,120}` after O3=91. The complete
game remains open.

The [complete normal fifth controller](strategy_extensions/normal_fifth_complete.md)
now covers **all 266,916 fifth roots** containing `{1,120}`, against
O4=`{0,33,62,91}`, with 124 free. The 24 forced fifth replies use exact
source exchanges and four new small corner guards; all continuations
reach an O win or permanent defense by O10. The 6,903 roots already owning
124 use the separate completed owned124 controller above. Its default gate freshly replays all
335 new original certificates and every new ordinary boundary.

The underlying [generalized normal controller](strategy_extensions/general_normal_prefix.md)
covers **7,673,829 nonwinning X6 positions** with only `{1,120}` fixed,
against O5=`{0,33,62,91,124}`, by O9. Its finite gate checks all
346,458 bindings after a first block and actual source exchanges, using
three completed source theorems without adding another response archive.
The [Lean local-defense interface](FiveCube/LocalDefense.md) supplies
the generic implication from a proved local book to ordinary nonloss.
The [bitboard bridge](FiveCube/BitboardDefense.md), complete
[h20/h100 guard](FiveCube/H20Guard/README.md), and new
[h24/h104 counter guard](FiveCube/H24Guard/README.md) now formalize all
four small corner guards. The first source has 113 replies and 924 local
games; the counter sources have 222 replies and 401 local games. Every
full-board support is checked by Lean's kernel. A general
[ordinary counter theorem](FiveCube/CounterDefense.md) proves the forced
reply and source exchange, with two-X-move safety checked separately.
These four guards have no external source-policy hypothesis. Other source
archives and the earlier opening controllers remain separate formalization
obligations.

The [generalized inner-source proof](strategy_extensions/inner_counter_extension.md)
removes a fixed-X-cell restriction from both counter orientations. Each
now covers **7,160,235 nonwinning X7 positions**, through O8 or O9.
Forced-reply exchanges reduce the new obligations to 540 nonstar bindings,
36 two-block frames and 18 quiet forks. Seven difficult cases simply
delete a defensive pair whose unique line is already blocked. The only
new allocation data is **613 bytes**; the four complete prior source
theorems remain explicit dependencies. This extends the available sources
without changing the opening counts below.

The [new move-order bypass](strategy_extensions/endpoint_third_bypass.md)
completely closes **X3=`{1,4,120}`, O2=`{33,62}`** by playing O3=0.
All 118 ordinary X4 replies transpose into the completed endpoint family.
The sole exception X4=91 is handled by a body-diagonal counter and two
one-block source books, with permanent defense by O7. The whole third
position inherits the O10 bound. Its fresh full gate checks all 119
fourth moves, 13,455 exceptional setup histories and 25,990 actual new
source handoffs. The empty-board outcome remains open.

The [earlier combined opening inventory](strategy_extensions/endpoint0_120_reuse.md)
contains **45,807 complete fourth roots and 284 complete third roots**,
through O10. It preserves every policy in the prior 283-root union, whose
274 and 267 input third sets overlap in 258 positions, and adds `{0,1,120}`.
The 119 newly checked bindings plus 33,677 bindings in the pinned prior
theorem cover all **33,796** third-to-fourth obligations. The fixed-O3=91
subfamily has 276 thirds; `{1,4,120}` retains its earlier selected O3=0
policy and is not counted twice.

The [known-source inventory](strategy_extensions/opening_known_sources.md)
combines the existing theorems into **45,688 fourth roots and 269 third
roots**. Its 562 added fourth entries use actual legal O4 moves and exact
published source positions. The finite gate checks 65,754 new fifth-move
bindings, including 36,621 calls to the published second-pair controller.
This is source reuse, not a new second-move class. The interface explicitly
identifies entries whose continuing policies must be supplied.

The new [24/45 fourth-root proof](fourth_24_45/README.md) then closes
`{1,24,45,120}` and its three relevant O3-stabilizer images by **O9**.
Two complete 6,441-position main sources, six later books, and the fully
replayed corner and collision branches cover every legal continuation.
Four further third roots follow, bringing that source subunion to
**45,692 fourth roots and 273 third roots**, through O10. These remain
conditional opening results; the empty-board outcome is unresolved.

The [uniform endpoint controller](strategy_extensions/uniform_endpoint_prefix.md)
closes all **118** fourth roots `X4={1,4,120,a}` with `a≠0`, against
O3=`{33,62,91}`, by playing O4=0. The 13,806 actual fifth histories split
between a [complete normal family](strategy_extensions/opposite_normal_prefix.md)
of 6,786 positions and a [complete X-owned-124 exception](strategy_extensions/uniform_endpoint_exception.md)
of 117 positions. A plane-incidence reset limits the forced delays; all
continuations reach an O win or permanent defense by O10. The separate
[a=0 controller](endpoint0_120/README.md) now supplies the formerly missing
value after O4=3, with the stronger O9 bound.

The [endpoint controller](strategy_extensions/endpoint20_prefix.md) now closes
`{1,4,20,120}` and `{1,4,100,120}` against O3=`{33,62,91}` by O9.
This completes the two earlier third roots `{1,20,120}` and `{1,100,120}`.
The endpoint addition and the [complete initial0 prefix](initial0_prefix/README.md)
are retained in the [earlier cumulative fourth selector](strategy_extensions/uniform_endpoint_prefix_reuse.md):
**41,821 main fifth roots and 45,242 fourth roots**. The independent
[third-position selector](strategy_extensions/early_third_bypass.md)
contains **267 complete third roots** and checks all **31,773** legal
fourth-move bindings. It retains the earlier fixed-reply 21-root family,
transports existing early and two-round strategies, and includes the new
O3=0 endpoint bypass. All are included in the combined 284-root inventory.
Most additions reuse complete source theorems.
The new [generic reset lemma](FiveCube/SeparatedCarriers.md) is compiled in
Lean: after one forced block, every surviving line has at most two X marks.
The concrete source policies remain separately replayed Python proofs.

The new [square-source argument](strategy_extensions/initial0_square_source.md)
closes all 210 single-child gaps in the previous opening frontier. Only
three live carriers can create an early four, so exact move-order exchanges
reduce 228 complete fifth roots to **one 6,441-position source**. Its
282 literal allocations occupy **14,536 bytes**; all source positions,
including two complete later response books, pass fresh replay. That square-source
[opening selector](strategy_extensions/initial0_square_reuse.md) supplied
35,083 fifth and 38,941 fourth roots before the two endpoint additions above. These roots remain included
in the newer [combined opening union](strategy_extensions/opening_prefix_union.md).

Three small logical tools make the local certificates simpler:
[independent residual slice symmetries](strategy_extensions/residual_slice_transport.md),
a [ten-cell buffered row/column defense](strategy_extensions/square_buffer.md),
and an exact [theta-graph crossing criterion](strategy_extensions/square_crossing_hall.md).
The latter reduces the remaining crossing assignment to three paths between
two junctions. A separate [two-diagonal argument](strategy_extensions/initial0_outer_six_forks.md)
classifies and closes all six quiet forks of the broader outer source.
The [broader source and complete earlier controller](initial0_prefix/README.md)
now close all 6,783 quiet initial0 fifth roots through O10. Their full gate
replays every new source and all 780,045 actual setup histories. Earlier
openings and the empty-board outcome remain unresolved.

A new [geometric forced-block argument](strategy_extensions/threat_closure_geometry.md)
replaces the delayed-counter verifier's **5,461,512 five-line checks** with
small direction and plane-incidence checks. Three historical X fours using
only nine marks would form a planar triangle; the fixed marks and O's center
exclude that triangle. The delayed-counter, six-round, and second two-round
strategies therefore improve from **O12 to O10**, with their support books
and actual policies unchanged.

The same geometry leaves at most one live X mark per line after each of the
32 main early blocks, giving O two quiet setup turns. All **six corner-hole
roots**, blocked at `{0,20,24,100,104,124}`, are now fully closed through
**O8** by one shared controller. Four canonical positions and eight small
tables cover every later legal X choice. The independent replay checks
**749** original support allocations, **49,728** terminal table positions,
eight direct component defenses, and all six actual-board normalizations.
Every table entry receives a fresh matching check. The other 26 main
early-block roots remain outside this theorem. Together with the separate
[forced blocks at 121](forced_fifth121/README.md) and
[122 and 123](forced_fifth_neighbors/README.md), plus the
[face-diagonal blocks at 30, 60 and 90](forced_fifth_face/README.md),
the [blocks at 6 and 26](strategy_extensions/threat_closure_h6.md), and
the new blocks at [11 and 51](strategy_extensions/threat_closure_h11.md),
[21 and 101](strategy_extensions/opening_reset_interceptions_h21.md),
[45 and 105](strategy_extensions/opening_reset_interceptions_h45.md),
[48 and 108](strategy_extensions/opening_reset_interceptions_h48.md),
[70 and 110](strategy_extensions/opening_reset_interceptions_h70.md),
[72 and 112](strategy_extensions/opening_reset_interceptions_h72.md),
[95 and 115](strategy_extensions/opening_reset_interceptions_h95.md),
[96 and 116](strategy_extensions/opening_reset_interceptions_h96.md), and
the [complete twenty-root interception book](forced_fifth_clean/README.md),
**all 32 main early-four roots now have complete ordinary continuations by
O10**. The smaller two-corner controllers give alternative proofs for
18 of the twenty noncorner roots; the larger complete book also handles
16 and 76. This closes the forced-fifth-move branch of one opening class.
Earlier quiet interceptions remain separate obligations.
[Complete corner-hole family](strategy_extensions/threat_closure_corners.md)

The new roots at 6 and 26 close by **O10**. A move-order identity merges
early and late interceptions of 124, leaving just **two canonical
113-position families**, with 81 slice allocations. Their fresh local
games and matchings provide every direct O7 defense; all other positions
enter the completed clean post-block controller. The additional input is
only **2,681 bytes**. Independent replay checks all 25,990 ordered setup
histories, 452 distinct direct positions, 12,656 clean source bindings,
and actual source routes including forced blocks and ordinary O wins.

The [reusable two-corner controller](strategy_extensions/threat_closure_corner_family.md)
extends that argument to eight further roots. Their combined inputs contain
303 slice allocations and six literal component allocations in **20,695 bytes**.
Both corner arrival orders share one source; the clean history counts follow
from finite-set identities instead of enumerating pairs. The component reader
keeps a small checked local core and freshly matches all other live lines.
In the 48/108 proof, two such cores close five exceptions. In the 45/105 proof,
one common allocation avoids all three exceptional cells simultaneously.
Every complete root closes by O10, using the previously completed clean
source. These are independent Python certificates, not Lean theorems.

Three further pairs at 70/110, 72/112 and 95/115 use the same immediate
source format. The 96/116 pair adds one checked setup round in only six
exceptional positions. A line-incidence argument makes that round quiet;
six complete 111-position O8 books then finish every exception. Those
books contain 217 allocations, and the entire 96/116 input is 17,455 bytes.
The reader checks each child source before accepting its earlier setup
move and forbids further deferral. All 1,332 reflected actual O8 handoffs
and 1,308 later policy replies passed independent replay.

A [forced-reply replay argument](strategy_extensions/threat_closure_replay.md)
reuses the normal source after one or two early blocks. Its regular counter
route in 20 noncorner roots reaches an O win or permanent defense by O10,
using only 862 second-four incidence checks and no new large response table.
That smaller argument leaves interceptions of the reserved setup cells as
separate premises. The [twenty-root book](forced_fifth_clean/README.md) now
supplies complete continuations for all of them, including every later X move.

The [complete double-interception theorem](strategy_extensions/global_quiet_double_complete.md)
now covers **all 246,905 positions** with X7 containing `{1,4,93,120}`
and O6=`{0,31,33,62,91,124}`. Every root has a permanent O7 defense,
including **246,849 quiet roots and all 56 current fours**. There are no
exclusions or later response books. Independent replay checks 3,418 local
games and every actual position, rebuilding each required crossing matching.
The largest local game has 22 cells; the compressed proof inputs total
403,089 bytes. Earlier opening reachability remains a separate obligation.

A [backward pair argument](strategy_extensions/global_quiet_double_support.md)
reuses six uniform covers to establish **196 permanent O6 defenses**,
covering **20,547 distinct quiet X7 sets** without a new support archive.
The [earlier 56-root certificate](strategy_extensions/opening_transport_double.md)
retains its small direct proof from ten literal component covers.

A [plane argument and two collision covers](strategy_extensions/global_quiet_double_five.md)
move the complete double theorem back to **460 five-round roots**. With
O5=`{0,33,62,91,124}`, X5 contains `{4,120}`, one of `{1,121}`, and one
of `{3,123}`. The O marks block every line in the plane containing these
four X marks, so no X6 choice creates a four. All 52,900 sixth-move branches
then reach an O win or permanent defense by O7. The two exceptional covers
occupy only 270 bytes. Earlier opening reachability remains unproved.

An [earlier plane-center reply](strategy_extensions/global_quiet_double_four.md)
closes **eight four-round predecessors** of that family, including every
interception of the missing inner move 33 or 91. Its counter forces one X
reply; preplaying a threatened plane's center then leaves two small O7
families. The new 2,823-byte input contains 42 allocations, with local
games of at most 13 cells. The complete independent gate checks all 936
fifth-move branches, 912 actual counter wins, and 904 later handoffs.

The [first endpoint predecessor](strategy_extensions/global_quiet_double_endpoint_first.md)
is now complete as well: X4=`{1,3,4,120}`, O4=`{0,33,62,91}`.
Its missing-corner interception is handled by a counter pair. A common
rank symmetry supplies both virtual completions from one 112-position
book; a plane argument limits exterior forced blocks to one. All later
play closes by O9. The new input is 3,738 bytes, with local games of at
most 15 cells.

The [second endpoint predecessor](strategy_extensions/global_quiet_double_endpoint_second.md)
closes X4=`{1,4,120,123}`, O4=`{0,33,62,91}` through O10.
All fixed X marks lie in one plane. Only two lines in that plane can
produce exterior forced blocks, and blocking both leaves every surviving
line with at most one X mark. This limits the counter's delay to two
blocks. Its 10,057-byte input has 158 allocations, certifying 779 static
handoffs with local games of at most 17 cells. Every one of the 12,995
ordered X6/X7 histories is checked. General fourth-move roots remain open.

A [uniform endpoint reduction](strategy_extensions/global_quiet_double_predecessor.md)
now routes all 119 roots X4=`{1,4,120,a}`, O3=`{33,62,91}` to eight
fixed source families with 29,289 positions. Two forced blocks are the
maximum before a quiet turn, and virtual O cannot win before that turn.
This allows ordinary nonloss sources, with actual adoption or a real O win
by O9. Those source policies are still missing; the reduction is conditional.

A [quiet-setup exchange](strategy_extensions/threat_closure_quiet_setup.md)
handles many earlier forced blocks without adding any response table.
When X leaves the second setup corner free, O can interchange that corner
with the forced block and reach exactly the same completed source state.
The same identity also binds 2,622 six-X roots to complete forced-fifth
controllers, including 342 early interceptions of 124. A separate
[early nonstar defense](strategy_extensions/threat_closure_early124_nonstar.md)
now closes the other sixteen early fours by O7. Eight canonical sources
and x/y symmetry cover all 1,808 next-X positions; their 17,591-byte data
contains 329 planar allocations, with local games of at most 18 cells.
Projecting existing defenses into a plane and repairing only damaged
components avoided any additional ordinary search round. The adapter's
remaining obligations, after the nine-root and source-reuse results below,
are explicit: **246,643 quiet early interceptions and 740 delayed
interceptions**. These are open
positions of this adapter, not evidence that X can force a win.

Two [literal covers now close nine complete quiet fifth roots](strategy_extensions/opening_transversal_roots.md),
including three body-diagonal transversals. The first cover's unreserved
cells and x/y symmetry give eight roots; the second gives one. The input is
only 1,723 bytes. Every one of their 1,035 X6 branches is checked: X6=124
gets a permanent defense at O6, while every other reply enters the complete
normal_six controller. All branches finish by O10. These roots are also
integrated into the quiet-setup adapter.

An [exact reuse of the completed outer and startup sources](strategy_extensions/opening_outer_reuse.md)
now closes **13,094 additional quiet early interceptions** and **22 additional
delayed interceptions** after actual O5=0. Each reaches a permanent defense
by O8. The logical gate checks all 1,479,622 actual next-X bindings, all 716
delayed entries in the broader reuse domain, twelve literal collision
certificates, and every later-book continuation. It explicitly binds the
previously completed full source replay. The integrated controller retains
the nine quiet roots, all sixteen early nonstar fours, and its earlier
forced-block routes; the remaining delayed domain is 446 corner-star and
294 nonstar positions.

An [exact predecessor census](strategy_extensions/quiet_fifth_predecessors.md)
now proves that the existing quiet-setup controller closes **13,461 whole
quiet fifth-move roots through O10**, including 13,452 beyond the previously
recorded nine. The 740 pending delayed states have 1,933 distinct quiet X5
predecessors, all already in the 246,643-root early residual. Thus the 342
row-four predecessors, sixteen nonstar-four predecessors, nine literal
roots, and 13,094 source-reuse predecessors are complete for every later
opponent choice. The standalone JavaScript check regenerates the geometry
and every predecessor; it uses the published source theorems and does not
claim a new full archive replay.

The [combined exact source composition](strategy_extensions/opening_prefix_union.md)
now covers **41,821 main fifth-move roots and 42,525 fourth-move roots
with O4=4, through O10**. The new [initially-owned-0 prefix](initial0_prefix/README.md)
closes all 6,783 quiet roots containing `{0,1,120}`, with 124 free. Its
full default gate checks all 780,045 setup histories and freshly replays
every new source and later response. That source has 246,371 direct H7
defenses and 531 exact deferred parents, all complete through O9. The
published normal, corner, and small-source theorems are explicit premises.

The cumulative selector adds 6,738 fifth roots. All main roots containing
an additional cell in `{0,20,37,57,100,124}` are now complete. The earlier
[228-root outer-pair theorem](initial0_outer_pair/README.md), corner roots,
and row/outer sources remain included.

The [O3 symmetry extension](strategy_extensions/opening_prefix_union.md)
adds 2,599 further fourth roots. The two completed O4=0 endpoint roots
bring the total to **45,126 complete X4 continuations**.
It checks all **5,279,742** physical fifth histories: 5,147,152 actual O5
wins and 132,590 exact source entries. All **2,142 children of eighteen
complete third roots** are checked; twelve thirds are new. Native
JavaScript and independent Python counts and exact sets agree. Forward
and inverse maps preserve both occupied sets, the ordinary turn and the
O10 bound. The empty-board game remains open.

The newer known-source inventory and four-root proof above include this
entire selected family. Their broader count does not change the exact
41,821-root fifth-position domain of this earlier selector.

A separate virtual-predecessor adoption proves 32 more delayed
continuations through O9. Its 708-state logical residual is distinct from
the unchanged Python adapter's 740-state residual.

The [startup proof](initial0_startup_small/README.md) closes the
entire fifth root `{0,1,24,104,120}` **through O8**. Play O5=124 and then
100, or 20 when X takes 100. Its full independent gate checks all 6,441
source positions, ten complete later books, all 12,995 physical X6/X7
histories, and 15,195 terminal adapter calls. The [three-root corner
controller](initial0_corner_roots/README.md) closes the remaining three
nearby corner roots through O8, checking all 12,882 source positions and
38,985 physical prefixes. All four are included in the combined selector;
all eleven previously nearest single-child gaps are closed.

A [complete row-source composition](strategy_extensions/row_public_reuse.md)
also covers **44,630 specified post-X7 row cuts through O9**. It extends the
published first-diagonal dispatch to the exact occupied-set domains and
transports every certificate back to the actual board. The full gate
freshly replays 75,917 allocation rows and 8,105,401 source-table positions,
the complete forced-row dependencies, 31,627,890 response bindings, and all
44,630 actual entry calls. This is a continuation from its stated cuts;
the rest of the row frontier still needs strategies.

A different [uniform counter construction](strategy_extensions/opening_transversal_screened.md)
applies to **all 273,787 quiet main fifth-move positions**, including the
64 body-diagonal transversals. Six pairs of lines through the existing
inner O marks have disjoint seven-cell supports. At least two usable pairs
avoid both X and its sole possible triple line. A separated-star argument
then shows that at most two candidate endpoints are dangerous. Choosing
the counter accordingly makes both virtual completions free of current
fours and next-move double-fours. One exterior forced block can delay the
setup only until O7. This replaces an opening-history search with small
incidence checks, but **the virtual completions still need complete
source defenses**. The first selector's explicit losing completion
is retained as a regression; the stronger selector repairs it.

A [new composition theorem](strategy_extensions/opening_transversal_ordinary.md)
allows these sources to be ordinary nonloss strategies. Three historical
four-rich carriers would require at least ten X marks: with nine they
would form a triangle in the plane x=y, where only two O4-live carriers
remain. Thus at most two forced blocks can delay the counter. Virtual O
cannot win before O10, and the counter makes every virtual mark real
before any potentially winning O10 reply is used. This removes the
stronger Maker–Breaker requirement, but does not supply the missing policies.

The [inner body-diagonal completion](strategy_extensions/threat_closure_inner_body.md)
is now complete: a checked rank exchange maps its screened seven-X
positions to the existing normal-companion theorem. A one-move exclusion
argument replaces enumeration of 6,913,340 possible starting sets. Every
legal next X move receives a permanent defense, and a delayed exterior
block can be adopted without an extra move. The corresponding outer
endpoint completions remain open.

Two [early X0 interceptions](strategy_extensions/threat_closure_x0.md) are
also complete through O7: X6=0 after the forced blocks at h=6 or h=26.
Only 38 allocations in 2,093 bytes are needed. Moving the handoff back one
round replaces a prospective 6,216-position family by 113 next-X choices;
all 226 actual handoffs in the two orientations are independently checked.
The [X124 companion](strategy_extensions/threat_closure_x124.md) closes the
same two roots when X6=124. Its reply is O7=100 except against X7=100,
when O plays 104; the other orientation uses 20 and 24. The 7,399-byte input
contains 37 slice allocations and seven literal component allocations,
with every source position and actual handoff checked afresh.

The [X31 interception extension](strategy_extensions/opening_reset_interceptions.md)
closes **6,600 X8 positions** across the 20 compatible reset roots. Its ten
small source certificates prove all **2,220 X31-and-X93 collisions** by
replaying one arbitrary X mark; 40 incidence checks bind another **4,380**
marker positions to the complete normal source. Other interceptions remain
explicit obligations, so this does not close all 20 starting roots.

[Erasing the virtual X93 claim](strategy_extensions/opening_reset_interceptions_erasure.md)
extends those same ten source rows to **388 permanent seven-X prefixes**.
Fresh local games and crossing matchings justify the edited supports.
Replaying one further move covers **39,004 X8 positions**, or **41,380**
including the marker transport, without any additional certificate data.

A [two-block exchange](strategy_extensions/opening_reset_interceptions_reorder.md)
closes **456 of the 856 X9=31 interceptions** after a second block. The
nonstar companion source forces the same two actual O blocks in reverse
order; actual O9=93 then reaches its permanent state. No new table is
needed. The other 400 second-star positions remain outside this argument.

These X31 extensions provide smaller replay arguments for subsets of the
later family. The independently completed
[clean post-block controller](clean_forced_companions/README.md) covers
all endpoint and later-block cases at that cut. The complete twenty-root
interception book now connects every compatible main forced root to a
permanent defense or that clean source, including interceptions of 0 and 124.

A [multiple-counter composition theorem](strategy_extensions/opening_transport.md)
now handles several reserved counters while the same virtual defensive reply
is pending. Applied to the completed universal normal family, 64 symmetry
and incidence bindings cover a conditional family of **1,760 five-round
positions** through O8, without enumerating later histories.

[Protected-pair composition](strategy_extensions/global_response_ports.md)
permits defensive components to share specified pairs, including cyclic
arrangements. It supplies new 21-cell/17-line and 24-cell/19-line components.
A separate [ten-cell defense](strategy_extensions/planar_buffer.md) protects
eight lines using seven triples and one four-cell target, with only 36
second-move cases and 24 later leaves. These enlarge the available defensive
tools; a complete cover for every empty-board opening is still missing.

The early-91 routing proof now replaces 1,007,630 position checks with
**185 explicit positions and 27 symbolic priority families**. The shared
handoff verifier uses mandatory-cell contraction and component Hall
inequalities: the normal eighth-round family needs **39,966 template
matchings instead of 6,672,864 fresh position matchings**. Independent
exhaustive comparisons give exactly the same answers. These reductions
preserve the existing strategy domains; the missing opening controller
remains the obstacle to an empty-board proof.
[Arguments, examples, verification, and remaining scope](LOGICAL-REDUCTIONS.md)

## Further logical extensions

The new [opening-prefix reduction](opening_closure_prefix.md) admits all
123 second X moves after `X1=1,O1=62`. Sixteen symbolic routing patterns
replace 13,923 ordered histories, and incidence arguments replace
enumeration of the 273,819-position main fifth-move family. The main branch
has exactly 32 four-threat exceptions and 64 body-diagonal transversals.
Blocking a main-branch four leaves every other live line with at most one X
mark; a transversal leaves at most two. Permanent defenses for the enlarged
output families remain necessary.

Two [eight-cell local defenses](strategy_extensions/center_global_dense.md)
protect six lines by one reply followed by three disjoint pairs. Their
840 geometric instances include 168 that avoid their plane center.
[Cell budgets and a small geometric obstruction](strategy_extensions/global_kernel.md)
identify a tight round-five position where the listed disjoint components
cannot cover the board, using 4,096 placements and no game-tree search.
A [conditional ordinary core game](strategy_extensions/center_global_counter.md)
also shows why retaining O's actual counterthreats matters; the remaining
central axis/face rays still require coordination.

The earlier compact certificate proves permanent defense for a 110-position
forced-reply family and one isolated position using twenty matchings.
General incidence arguments characterize CLEAN repair and anticipatory
replies, and give a one-reply reserve for 72 lines after a center/corner
opening. The frozen transfer experiment remains reproducible, while its
fixed-32 late-position family has since been [completed](normal_transfer/README.md).
[Proofs, exact scope, and independent checks](strategy_extensions/README.md)

## Why the five-cube is harder

The six-cube draw reaches independent, defensible local games after two or three rounds for every opening continuation. The five-cube has 109 five-cell winning lines sharing 125 cells. The six-cube has 148 six-cell lines sharing 216 cells. On an empty board the defender has room for 62 disjoint pairs on the five-cube and 108 on the six-cube. Since two distinct lines share at most one cell, a pair protects at most one line. The initial shortage is therefore 47 pairs on the five-cube and 40 on the six-cube. The five-cube also has a center where 13 lines meet. At most seven meet at any six-cube cell. [Six-cube proof and strategy](https://github.com/vltanh/lean4-tic-tac-toe/pull/1)

On the five-cube, even an optimal local defense in each of five parallel coordinate slices needs **at least six rounds** if every surviving line across slices is to receive its own disjoint pair. After five rounds at least 60 empty cells are needed for the slice games and 56 for the crossing pairs. Only 115 remain. A legal round-six position attains the bound. Every such position requires O to own the center. If X opens there, round seven is the earliest possible handoff. [Five-slice lower bound and strategy](SLICES.md)

Across all 15,500 choices of the first move and reply, **eight rounds is the sharp uniform bound** for reaching a five-slice defense when the players cooperate until the handoff. Some openings admit one in six rounds. Once a handoff is complete, O can defend against every X move for the rest of the game. On the empty five-cube, O still needs an opening strategy that can force a safe position against arbitrary X play.

## Results on the full board

* **The entire normal six-move frontier now has a complete continuation.** For every nonwinning X7 set containing {1,120}, against O6={0,4,33,62,91,124}, O wins or establishes permanent defense by O10. The 167,548,993 roots are partitioned exactly by ownership of 31 and 93 and the unique current-four hole. The composition binds all 186,592 current-four roots to complete ordinary controllers; there are exactly 740 genuine X-win exclusions and no unresolved roots. This closes the stated late-position frontier, while earlier opening interceptions remain separate. [Full domain, ordinary controller, and replay](normal_six/README.md)
* **A further corner-position continuation covers all 246,903 nonwinning X7 sets containing {19,24,100,120}.** Against O6={0,4,33,62,91,124}, every later legal X move leads to an O win or permanent defense by O10. Two narrow O8 sources each cover 234,134 nonwinning positions, and a third source covers all 113 positions with both inner cells owned. The default gate replays every local game and all 468,381 source entries with both Hall conditions and fresh matchings, then checks all 704 current-four bindings, six collision states, 36 later forced-block transitions, and 5,232 actual response calls. Only two genuine X wins are excluded from the X7 domain. The earlier both-corner fifth-move setup is completed by the following controller. [Exact domain, three complete sources, and full replay](corner_normal/README.md)
* **All 117 both-corner fifth-move roots now have complete ordinary continuations.** From X5={0,1,120,124,t} and O4={4,33,62,91}, every later legal X move leads to an O win or permanent defense by O10. Checked coordinate maps reduce the roots to 113 canonical positions. The early interception source supplies 232,441 direct quiet O8 defenses; all 1,690 current-four parents bind to 55 complete later families, including 34 ninth-round blocks resolved by 17 complete O10 books with 1,819 responses. The full gate replays the normal-corner dependency, all 17,098 new original allocations, every direct matching, all 184,210 later bindings, and 44,283 actual response calls. No legal reply in the stated domain is excluded or unresolved. [Exact fifth-move roots, controller, and full replay](corner_prefix/README.md)
* **The larger corner continuation covers all 7,160,125 nonwinning X7 sets containing {19,100,120}.** With O6={0,4,33,62,91,124}, O wins or establishes permanent defense by O10 against every later X choice. Two complete O8 sources each cover 6,672,754 positions; the both-inner source covers 6,441, and 393 literal guards handle the inner-cell collisions. Fresh replay checks all 78,251 original allocations and all 13,351,949 source positions with both Hall conditions and actual matchings. The ordinary composition binds all 22,420 current-four roots, including delayed counters. A checked symmetry transports the three-historical-four argument, replacing the 5,461,512-case delay census with 78 direction checks and improving the previous O12 bound to O10 without changing the source archive. Exactly 120 genuine X wins are excluded from the X7 domain. Its initially-owned-124 predecessor is completed by the following controller. [Exact domain, complete sources, and ordinary controller](alternate_corner_normal/README.md)
* **All 6,783 quiet fifth-move roots with X owning 124 and cell 0 free now have complete continuations.** From X5 containing {1,120,124}, with O4={4,33,62,91} and O5 not yet played, every later legal X move reaches an actual O win or permanent defense by O10. Checked coordinate maps select a free outer pair; all interceptions and all four startup exceptions are covered. The full default gate freshly replays both complete dependencies, 9,064 new original allocations and 259,979 actual source matchings, all 24 deferred parents, 780,045 physical setup histories, and 59,379 actual composition calls. The three winning auxiliary entries are proved unreachable from the guarded prefix. [Exact initial domain, full source package, and replay](alternate_corner_prefix/README.md)
* **The distinct fixed-X24 continuation covers all 7,160,125 nonwinning X7 sets containing {19,24,120}.** Against O6={0,4,33,62,91,124}, every later X choice leads to an actual O win or permanent defense by O10. The geometry is regenerated directly, with exactly 120 genuine X-win exclusions. Its full gate independently checks 89,786 original allocations and all 13,351,949 source positions, including fresh Hall tests and matchings, then 22,420 current-four bindings, 82,940 one-inner retimings, 393 literal collisions, and the geometric 78-direction delay bound. This supplies the canonical normal core for the now-complete [initially-owned-0 prefix](initial0_prefix/README.md). [Exact canonical domain, complete sources, and full replay](initial0_normal/README.md)
* **O has a complete ordinary defense from a two-round position.** From X2 = {1,57}, O2 = {33,62}, with X to move, O wins or establishes a permanent full-board defense by round ten against every subsequent X choice. The composition checks all 121 third X moves and 14,399 X3/X4 histories, including every interception of the intended replies at 91, 4, and 31. Its default verifier replays all constituent certificates before checking the opening composition. This is a strategy from the specified prefix; the empty-board outcome remains open. [Two-round strategy and complete replay](two_round/README.md)
* **A second complete ordinary defense starts from X2 = {1,121}, O2 = {31,62}.** Against every later legal X move, O wins or establishes a permanent full-board defense by round ten. The revised opening order covers all 121 third X moves and 14,399 third/fourth histories: 14,042 reach the normal family, 355 reach the early-124 defense, and two reach the opposite-corner guard. The normal branch composes the complete early-33, six-round, and early-91 continuations, covering all 260,130 relevant X6 sets. The default replay verifies all five constituent defenses and their exact ordinary move order. The empty-board outcome remains open. [Second two-round strategy, exact census, and full replay](two_round_121/README.md)
* **O can force a permanent full-board defense from a three-round ordinary position.** X has played 1, 57, 67, and O has played 33, 62, 91. Against every subsequent X choice, O wins or establishes a five-slice defense by round seven. The strategy covers all 13,923 fourth- and fifth-move continuations, including early blocks at either end of O's body diagonal. Its independent verifier uses only Python. [Three-round strategy and certificate](THREE-ROUND.md) · [Earlier, smaller four-round examples](FOUR-ROUND.md)
* **A complete ordinary defense covers 7,021 four-move positions.** From X4 = {1,57,a,b}, O3 = {33,62,91}, with cell 4 free, O4=4 forces an O win or permanent defense by round ten. Independent composition checks all 821,457 X4/X5 histories and routes the 6,903 five-X roots to three complete diagonal strategies. Earlier interceptions of 91 or 4 remain outside this theorem. [Opening reduction and complete replay](generic_four/README.md)
* **The complementary endpoint family is complete through round nine.** From X4 = {1,4,57,a}, O3 = {33,62,91}, all 119 legal fourth-move positions admit ordinary nonlosing continuations. The newly closed early-0 branch independently replays 493,583 table positions, nine complete later books, two compact books, and all 1,520,415 X5/X6/X7 histories. The composition checks every route through the early-0, early-124, and 260,130-position endpoint continuations. Together with the preceding family, this covers all 7,140 post-X4 positions with X's fixed marks {1,57} and O3={33,62,91}. The earlier interception X3=91 is handled by the two families below. [Complete endpoint composition](endpoint_four/README.md) · [Early-0 controller and replay](endpoint_zero/README.md)
* **The broad early-91 interception is complete through round ten.** From X4 = {1,57,91,a}, O3 = {4,33,62}, with cell 31 free, O4=31 handles all 118 legal fourth X moves. Its independent verifier checks 21,271,078 nonwinning table entries, all 37 genuine X-win exclusions, every later response book, and all 179,408,970 ordered X4/X5/X6/X7 histories. The ordinary controller checks forced blocks, counterthreats, and the actual responses after transposed moves. Together with the next exceptional fourth move, this closes the early interception X3=91. [Controller, exact domains, and complete replay](early91/README.md)
* **The exceptional early-91 fourth move is closed through round nine.** From X4 = {1,31,57,91}, O3 = {4,33,62}, O4=83 gives a complete ordinary defense. Independent replay checks 740,368 nonwinning table positions, 49 complete ninth-round books with 5,341 terminal replies, and all 1,520,415 X5/X6/X7 histories. The controller checks every forced-block transposition and constructs the actual responses to delayed X moves. This closes the fourth move that prevents the usual reply at 31; the other early-91 continuations are separate. [Controller, exact domains, and complete replay](early91_exception/README.md)
* **A complete ordinary defense starts from a center-owned five-round position.** From X5 = {14,29,62,98,113}, O5 = {4,41,72,81,112}, all 115 sixth X moves and every later continuation lead to an O win or permanent full-board defense by round ten. Independent replay checks 696,080 table positions, 1,647 complete later response books, the 31/93 collision book, and all 12,995 X6/X7 histories. Every early interception is covered. This does not yet force a defense from the center opening. [Five-round center strategy and complete replay](center_five/README.md) · [Earlier six-round frontier](center_frontier/README.md)
* **The center-fork continuation at 102 is complete through round twelve.** With seven fixed X marks {2,22,27,42,52,62,101}, O7 = {0,4,21,41,61,72,81}, and any eighth X mark outside the occupied cells and {77,82,102}, O8=102 gives a permanent defense against every later legal X move. The 108 roots yield 5,994 ninth-move positions. Fresh replay checks 215,819 auxiliary table entries, 429 complete later books, all 641,358 X10 continuations, and 535 changes in reply order. The two genuinely winning auxiliary entries are proved unreachable. This is a conditional late-position family; its earlier opening policy remains unproved. [Exact family, strategy, and complete replay](center_fork102/README.md)
* **The forced fifth reply at 121 has a complete ordinary continuation.** From X5={1,120,122,123,124}, O4={4,33,62,91}, O5=121 leads to permanent defense by O9 against every later legal X move. Five complete response families cover all 246,790 auxiliary positions, including nine complete ninth-round books with 981 replies. Independent replay checks fresh matchings at every direct and later entry, all 12,995 prefix histories, and the actual response adapter; the proof represents all 1,442,445 ordered X6/X7/X8 histories. This closes one of the 32 initial-four cases in the opening-prefix reduction. [Exact root, ordinary controller, and complete replay](forced_fifth121/README.md)
* **The clean early-block continuation covers all 151,872 stated post-O7 roots.** For each of 24 initial forced-five roots avoiding 0 and 124, let h be its blocked cell, add any two legal X marks, and set O7={0,4,33,62,91,124,h}. Every later legal X move leads to an actual O win or permanent defense by O10. The complete default gate freshly replays the 153,474,984-position universal source, all 73,251 canonical companion matchings, 2,664 collision states in both arrival orders, all 18 exceptional parents, and the ordinary move controller. Earlier interceptions of 0 or 124 during setup remain outside this theorem. [Exact roots, ordinary controller, and full replay](clean_forced_companions/README.md)
* **A further 30,240 forced-four positions have complete ordinary continuations.** Write A={1,120} and C={0,4,33,62,91,124}. Choose a line L avoiding A, C, 31 and 93, a hole h in L, and a free p distinct from h; after the forced block the root is X7=A union (L minus {h}) union {p}, O7=C union {h}. The 29,700 roots with both counter endpoints free finish by O10; the 540 roots owning one endpoint finish by O8. The 87,059-byte archive supplies all companion and collision certificates. Fresh replay checks 29,700 actual matchings, 270 literal collisions and all 1,104 possible further forced blocks; the completed universal normal theorem is an explicit dependency. [Exact nonstar domain, controller, and replay](nonstar_companions/README.md)
* **The neighboring forced fifth replies at 122 and 123 are also complete through O9.** From X5={1,120,121,123,124} or {1,120,121,122,124}, respectively, with O4={4,33,62,91}, the forced block has an ordinary continuation against every later legal X move. The two five-frame controllers cover 493,580 auxiliary positions: 493,568 direct O8 defenses and twelve complete ninth-round books with 1,308 replies. Fresh local-game and matching replay, all 25,990 prefix routes, and an independent controller audit passed. The proof represents 2,884,890 ordered X6/X7/X8 histories and closes two more initial-four roots. [Exact roots, shared controller, and complete replay](forced_fifth_neighbors/README.md)
* **All three interior face-diagonal blocks now have complete continuations.** For h in {30,60,90}, take X5={0,1,30,60,90,120} minus {h}, with O4={4,33,62,91}. The forced reply O5=h leads to permanent defense by O8 for h=60 or 90 and by O9 for h=30. Fresh replay checks all 740,370 auxiliary entries: 740,366 direct handoffs and four complete ninth-round books with 436 replies. It also verifies all 38,985 prefix histories, representing 4,327,335 X6/X7/X8 histories, and 451 actual terminal calls. There are no exclusions or unresolved entries. [Exact roots, controller, and full replay](forced_fifth_face/README.md)
* **All twenty noncorner clean forced-fifth roots are complete through O10.** After the unique fifth-move block, a shared priority controller handles both quiet setup turns and every interception. Fresh replay checks all 253,080 auxiliary parents: 253,036 direct O8 defenses and 44 complete O9 books with 4,796 actual responses. All 259,900 ordered X6/X7 histories bind to these books or the complete clean post-O7 source. There are no exclusions or unresolved entries. Together with the six corner-hole roots and the six completed neighboring and face roots, this closes all 32 main forced-fifth cases. The default gate replays the complete clean source, its universal source, and every new actual matching. [Exact twenty roots, controller, and full replay](forced_fifth_clean/README.md)
* **A critical five-round branch is closed through round seven.** From X = {31,34,52,120,124}, O = {0,4,33,62,91}, the book covers all 115 next X moves: 78 immediate handoffs and 37 complete seventh-move response books. [Critical branch](critical_five/README.md)
* **The swapped fourth-move branch is closed through round nine.** After X has played {1,4,57,91} and O has played {0,33,62}, O4=31 handles every one of the 117 next X moves. An ordinary counterthreat reaches the critical book in the main case; a complete exceptional book covers all 12,995 sixth/seventh X-move combinations. Five distinct late positions require a ninth-round response. [Complete branch and independent replay](swapped_four/README.md)
* **A complete endpoint continuation covers 260,130 six-X positions through round eight.** With X's fixed marks {1,4,57} and O5 = {0,33,62,91,124}, every three additional X marks admit a permanent ordinary defense. The earlier core and four-threat certificates cover 253,460 positions with cell 31 free; nine complete new tables close the other 6,670 positions. Their independent replay checks 7,160,118 nonwinning entries and all 753,710 corresponding X6/X7 histories. The earlier occupations of 0 and 124 are covered by the complete endpoint composition above. [Original endpoint core](endpoint_eight/README.md) · [Early occupation of 31 and complete replay](endpoint_inner/README.md)
* **The early-124 endpoint interception is closed through round eight.** From X5 = {1,4,57,124,a}, O4 = {0,33,62,91}, every one of the 117 legal additional X marks has a complete ordinary continuation. Independent replay checks 260,013 table positions, including ten complete later response books, and all 1,520,415 X5/X6/X7 histories. [Controller, domains, and replay](endpoint_early124/README.md)
* **The isolated fourth-move branch has a complete defense through round eight.** From X = {1,57,91,120}, O = {4,33,62}, O4=31 covers every later X move. Independent replay checks 19,549 table positions, three complete late response books, and all 1,520,415 fifth/sixth/seventh-move histories. [Controller, exact scope, and replay](isolated_four/README.md)
* **The third unused body-diagonal branch is closed through round eight.** Sixteen five-round positions have fixed X marks {57,79,120}, one further X mark in each of {20,41,83,104} and {24,43,81,100}, and O = {0,4,33,62,91}. The independent verifier checks all 207,920 sixth/seventh-move histories, 297,266 later table entries, and every exceptional response. A checked symmetry transports the result to the corresponding opening branch. [Complete branch, coordinates, and replay](diagonal_two/README.md)
* **The second unused body-diagonal branch is closed through round ten.** All 446 five-round positions in this branch admit an ordinary nonlosing strategy. Independent replay checks 2,865,557 table entries, all later response books, and 5,873,740 ordered opening histories, including every forced-block commutation. [Complete branch, coordinates, and replay](diagonal_one/README.md)
* **The first unused body-diagonal branch is closed through round nine.** All 6,441 five-round roots with fixed X marks {1,57,120} and an initially free body diagonal through 0 have complete ordinary continuations. Independent replay checks 7,638,341 new table entries, the shared eighth-round families, all exceptional replies, and 83,700,795 ordered opening histories. [Strategy, exact domains, and replay](first_diagonal/README.md)
* **A complete seventh-move continuation covers 6,913,330 nonwinning positions.** With X7 containing {1,93,120}, O6={0,4,33,62,91,124}, and 31 empty, O reaches a permanent defense by O8 against every later legal X choice. The exact root partition excludes ten genuine X wins. Forced outside blocks are handled by 518,100 checked changes in reply order and all 4,710 direct certificates for X8=31. The proof uses the complete universal eighth-round family below as an explicit dependency. [Exact domain, constructive strategy, and replay](normal_seventh/README.md)
* **The complementary X31-owned seventh-move family is complete through O8.** With X7 containing {1,31,120}, O6={0,4,33,62,91,124}, and 93 free, all 6,913,330 nonwinning roots have complete continuations. The proof covers 18 direct quiet-fork guards, 4,710 endpoint collisions, and all 518,100 changes in reply order. Its 72 exceptional bindings are handled by 36 actual double-four repair certificates. The complete companion source below supplies the remaining retimings. [Exact domain, guarded controller, and replay](inner_seventh/README.md)
* **The both-inner seventh-round family is complete at O7.** With X7 containing {1,31,93,120}, O6={0,4,33,62,91,124}, and any three additional X marks, every one of the 246,905 positions has a legal O7 reply giving permanent defense. This includes all 56 current fours, with no winning exclusions or later books. The independent gate solves every local game for 4,881 supports and checks a fresh crossing matching at every position. The 25 roots unreachable under one earlier policy are also covered by this theorem. [Exact domain, actual reply lookup, and complete replay](both_inner/README.md)
* **Every normal seventh-move four with hole 93 is closed through O8.** With X7 containing {1,120} against O6={0,4,33,62,91,124}, all 448 roots with this unique four have complete ordinary defenses. O7=93 blocks it; 444 roots threaten a win at 31, and four already have X31. A 4,664-byte archive supplies all 444 distinct collision certificates. Fresh replay checks every certificate and all 49,728 actual X8 responses, including 48,840 immediate O wins. [Exact domains, controller, and complete replay](endpoint93/README.md)
* **Three further conditional domains cover 482,128 positions with X at 3 or 94.** With X7 containing {1,120} and at least one of {3,94}, and C={0,4,33,62,91,124}, complete continuations cover 7,520 outside-four positions after O7 blocks the hole, eight endpoint blocks at 93, and all 474,600 positions with X31 and 93 empty. O wins or establishes permanent defense by O9 in the first domain and O8 in the other two. Both virtual completions come from checked transports of the universal family. All 96 current-four inner positions now have complete defenses, with 96 literal collision certificates and 10,560 checked changes in reply order. [Exact conditions, transports, actual responses, and replay](three_or94/README.md)
* **An enlarged eighth-round family covers 153,474,984 nonwinning positions.** Fix X at {1,93,120} and O7 at {0,4,31,33,62,91,124}, and allow any five additional X marks. Every nonwinning position has a legal O8 reply establishing permanent full-board defense. The fresh verifier reconstructs all 153,476,148 positions and proves that its only exclusions are 1,164 genuine X wins. It checks every source local game, all four line-and-slice transports, and the full coverage union without a saved bitmap or matching. The new 133,964-byte archive contains 13,831 support representatives; the complete reconstructed pool has 553,008 rows. This removes the previously fixed fourth X mark and includes the earlier fixed-57, fixed-121, fixed-122, and fixed-32 families. Earlier opening guards are still required. [Exact domain, proof, actual replies, and complete replay](normal_universal/README.md)
* **The companion eighth-round source is also complete.** With X8 containing {3,93,120} and O7={0,4,31,33,62,91,124}, every position outside exactly 1,164 genuine X wins and 18 double fours has a direct permanent defense at O8: 153,474,966 positions in total. The fresh gate solves the local games for all 266,608 original support allocations and reconstructs the complete exact coverage union from zero. The 18 double-four exclusions are explicitly repaired by the seventh-move controller above; they are never counted as defended by this source. [Exact source, exclusions, actual replies, and full replay](normal_companion/README.md)
* **A complete eighth-round family covers 6,672,864 nonwinning positions.** With X's fixed marks {1,57,93,120}, O's seven marks {0,4,31,33,62,91,124}, and any four additional X marks, O has an eighth reply giving a permanent defense whenever X has not already won. An independent checker replays every subset, including the 12 excluded X wins. The family also closes a guarded ordinary continuation in which O threatens its body diagonal and forces X8=93. [Complete family and replay](normal_eight/README.md)
* **Two more eighth-round families each cover 6,672,864 nonwinning positions.** The fixed X marks are {1,93,120,121} or {1,93,120,122}, with O7 = {0,4,31,33,62,91,124} and any four further X marks. Each nonwinning position admits a permanent O8 defense. A fresh checker reconstructs the exact union of the support families using Hall inequalities and decision diagrams, and proves that its only omissions are the 12 genuine X wins in each family. The two proof inputs total 947,160 compressed bytes and contain no saved coverage arrays or decision diagrams. These remain conditional position theorems; their earlier opening guards are not supplied. [Exact domains, compact proof data, and fresh replay](normal_expansion/README.md)
* **A further eighth-round family covers 6,672,862 nonwinning positions.** With fixed X = {59,93,107,120}, O7 = {0,4,31,33,62,91,124}, and any four additional X marks, every nonwinning position has a permanent O8 defense. Its 533,370-byte input contains 44,681 support rows. The verifier rebuilds the entire coverage union and proves its only omissions are the 14 genuine X wins, without reading a coverage array. An independent audit compared exact Hall conditions with fresh matchings on every nonwinning position. This is another conditional position theorem. [Complete family and replay](normal_diverse/README.md) · [Fresh support-union checker](support_union/README.md)
* **The fixed-32 eighth-round family is complete.** With fixed X = {1,32,93,120}, the same O7 marks, and any four additional X marks, all 6,672,864 nonwinning positions have a permanent O8 defense; the only exclusions are 12 genuine X wins. A 518,215-byte archive contains 48,201 original support rows. The fresh coverage reconstruction and an exhaustive Hall-versus-matching audit both pass. This closes the conditional late-position family whose earlier frozen transfer pool left 59,194 gaps; the earlier opening controller is still needed. [Complete transferred family and replay](normal_transfer/README.md)
* **Two further eighth-round families each cover 6,672,862 nonwinning positions.** The fixed X marks are {7,65,93,120} or {7,93,117,120}, with the same O7 and any four additional X marks. Each nonwinning position has a permanent O8 defense, and each exact complement consists of 14 genuine X wins. The two archives total 953,449 bytes and contain 44,288 and 39,923 support rows. Both fresh support-union reconstructions and exhaustive Hall-versus-matching audits pass. These are conditional position families; earlier opening reachability remains unproved. [Exact domains, compact inputs, and complete replay](normal_seven/README.md)
* **A delayed counter gives an unrestricted ordinary continuation from 3,832 seventh-round positions.** The main 3,780 positions have X7 containing {1,93,121} and O7 = {0,31,33,62,91,124,h}, where h has just blocked an outside four and cells 4 and 120 remain free. Two verified defensive completions cover every later X move, including interceptions of either reserved cell, and yield an O win or permanent defense by round ten. Four roots with h=120 and 48 roots with X already at 120 are complete by round eight. The proof uses the existing pair-1,121 family, 48 small certificates, and a fresh finite bound on forced-block chains. It starts at the stated positions and does not supply their earlier opening controller. [Exact domains, strategy, and complete replay](delayed_counter/README.md)
* **The pair-1,121 continuation now starts before the sixth O reply.** For X6 containing {1,93,121}, O5 = {0,31,33,62,124}, and cell 91 free, all 253,460 positions have ordinary nonlosing continuations through round ten. The proof also covers every one of the 7,160,237 nonwinning X7 sets containing {1,93,121} against O6 = {0,31,33,62,91,124}. It adds a 6,441-position direct table and 32 first-block collision certificates, and checks all 3,616 replies after those blocks. The default replay includes the complete delayed-counter dependencies and freshly enumerates every route. The earlier 33, 91, and conditional 124 branches are completed below and composed in the second two-round strategy. [Exact sixth- and seventh-round domains, strategy, and complete replay](six_121/README.md)
* **The pair-1,121 early-33 interception is complete through round eight.** From X5 = {1,33,93,121,a}, O4 = {0,31,62,124}, all 117 legal choices of a have ordinary nonlosing continuations. Independent replay checks 253,427 direct seventh-round handoffs, 32 complete eighth-round books with 3,552 replies, and every one of the 1,520,415 X5/X6/X7 histories. There are no winning-position exclusions or unresolved entries. The 425,530-byte proof inputs include exact support indices, each compared with both Hall conditions and a fresh matching. This closes the stated earlier branch; the complete opening and empty-board outcome remain unresolved. [Strategy, exact scope, and full replay](early33_121/README.md)
* **The pair-1,121 early-91 interception is complete through round eight.** Before O6, with X6 containing {1,91,93,121} and O5 = {0,31,33,62,124}, all 6,670 legal roots have unrestricted ordinary continuations. Fresh replay checks 265,176 direct handoffs, 336 carrier routes, 40 full H8 books with 4,440 replies, and all 753,710 X6/X7 histories. The single genuinely winning table entry is proved unreachable; 17,760 transported book replies are independently checked. The proof inputs total 490,531 compressed bytes. [Exact domains, constructive replies, and complete replay](early91_121/README.md)
* **The pair-1,121 early-124 branch is complete for all 118 stated roots.** From X4 = {1,121,124,a}, O3 = {0,31,62}, with cell 120 free, O4=120 gives an unrestricted ordinary continuation through round eight. Independent replay checks 772,466 table positions, 40 complete later books with 4,440 replies, 48 collision certificates, the complete normal-family dependency, and all 1,587,690 ordered X4/X5/X6 histories. The root with a=120 is outside this theorem. [Exact domain, controller, and complete replay](early124_121/README.md)
* **The opposite-corner guard is complete through round seven.** From X4 = {0,1,121,124}, O4 = {4,31,62,120}, every later X move admits an O win or permanent defense. The two direct tables cover all 12,882 positions with no exclusions or later books. Their 26,664-byte proof inputs are independently replayed, and the ordinary census checks all 13,455 X5/X6 histories and 38,985 remaining X7 continuations. This guard completes the exceptional branch of the revised two-round pair-1,121 opening order. [Strategy, exact scope, and replay](opposite_121/README.md)
* **Three complete inner-diagonal tables cover another 6,913,217 nonwinning positions.** The main family fixes X at {1,31,57,120} and O at {0,4,33,62,83,91,124}; two companion families handle X's occupation of the preferred O reply. Independent replay checks all entries, the 11 genuine X-win exclusions, and the ordinary guard that makes those exclusions unreachable. [Exact domains, guarded continuation, and replay](inner_diagonal/README.md)
* **O can prevent X from winning through X's eleventh move against arbitrary play.** The ninth O reply leaves no immediate threat and no cell where X could create two threats at once. The proof uses the geometry of intersecting lines and exhaustive finite checks on five-by-five planes. [Eleven-move proof and reproduction](ELEVEN.md)
* **A center opening lets X force a live four by move nine in the one-sided game.** X can compel a line with four X marks and one empty cell against every O defense. In ordinary play O can also win first. A further obstruction shows that O can defeat every attack that waits to complete a core triple before claiming its outside cells. [Core strategy and certificate](CORE-THREAT.md) · [Obstruction and two-core decomposition](CORE-STRUCTURE.md)
* **O can force a permanent pairing by round twelve against maximum-potential opening play.** X is free to open anywhere, break every tie, and play arbitrarily after the handoff. The assumption on X's moves two through twelve is essential to the scope of this book. [Twelve-round book and counterexample to a fixed potential defense](POTENTIAL.md)

* **A shorter geometric proof covers X's first ten moves.** While X is in a plane, O controls a weighted sum of its live lines. Once X leaves, two simultaneous threats would have to pass through the latest move. An incidence argument shows how O can prevent this with at most eight existing X marks, and then block the remaining single threat after move nine. The proof covers every legal X move. [Ten-move defense and plane-restricted results](HORIZON.md)
* **The earliest possible residual pairing is round 10 for every noncentral opening and round 12 for a center opening.** A residual pairing assigns disjoint pairs of empty cells so that every line still open to X contains a pair. The lower bounds apply to every legal continuation. Explicit examples attain them. With a center opening there is a round-12 example after each of the 124 legal first replies by O. These are existence statements about subsequent play. Whether O can force a pairing against unrestricted X remains open. [Counting proof and witnesses](PAIRING.md)
* **Six opening positions suffice.** The ordinary first-player win condition is equivalent to the existence of a row below in which X can force a win after every representative reply. To rule out a first-player win, one non-losing O reply in each row suffices. By the ordinary strategy-stealing argument, that would establish the draw. The Lean development proves the reduction and computes the entries, leaving the 123-move continuations unevaluated. [Opening reduction](FiveCube/Openings.lean) · [Exact table](FiveCube/Census.lean)

| X opening | Number of equivalent openings | Representative O replies |
|---|---:|---:|
| (0,0,0) | 16 | 23 |
| (0,0,1) | 48 | 47 |
| (0,0,2) | 24 | 32 |
| (0,1,2) | 24 | 27 |
| (0,2,2) | 12 | 23 |
| (2,2,2) | 1 | 5 |
| **Total** | **125** | **157** |

Coordinates run from 0 through 4. The center opening has precisely the other five first-move representatives as reply representatives. In addition to coordinate permutations and reflections, a common permutation of the five levels that commutes with reversal preserves every full line. Lean proves that the generators preserve ordinary wins at every horizon and checks the two-ply reduction. Dvořák and Valla characterize the general line-preserving group. [Automorphisms of the Cube](https://arxiv.org/abs/1610.05498)

## Earliest defensive handoff after each first move and reply

A round consists of one X move and one O move. Each entry is the minimum over legal continuations from the stated opening. A five-slice defense uses adaptive local play inside five parallel coordinate planes and disjoint pairs on the lines crossing them. A pure pairing uses disjoint pairs for all surviving lines.

| First round | Five-slice defense | Pure pairing | Symmetry classes | Labeled pairs |
|---|---:|---:|---:|---:|
| X off center, O at the center or outside every central coordinate plane | 6 | 10 | 73 | 7,996 |
| X off center, O elsewhere in a central coordinate plane | 7 | 11 | 79 | 7,380 |
| X at center, O distance class (0,0,1), (0,1,1), or (1,1,1) | 7 | 12 | 3 | 52 |
| X at center, O distance class (0,1,2) or (1,1,2) | 8 | 12 | 2 | 72 |

A central coordinate plane has one coordinate fixed at 2. For a center opening, sort the absolute coordinate distances of the O mark from the center, identifying triples under a simultaneous exchange of distances 1 and 2. The constructive bounds allow both players to choose the intervening moves. The impossibility bounds hold under every legal continuation. [Noncentral openings](SLICE-OPENINGS.md) · [Center openings](CENTER-EIGHT.md) · [Pure pairings](PAIRING.md)

Even after any two complete rounds have been prescribed, some legal continuation reaches a permanent five-slice defense by round twelve. This bound covers all 232,593,000 ordered four-move histories. [Two-round extension and replay](PREFIXES.md)

## A solved subgame

**The game with all 75 axes and any two prescribed body diagonals is a draw.** After a center opening, O can block the two chosen diagonals in the first two replies and then defend every axis. After any of the 124 noncentral openings, taking the center defends all 75 axes and all ten nonaxial lines through the center simultaneously. That leaves 24 diagonals on which X could still win. The proof uses disjoint twelve-cell local games and matched pairs after two rounds. Strategy stealing rules out an O win from the empty board under the restricted ordinary rules. [Axis defense](AXES.md)

## Verification

The [owned124 composition workflow](../.github/workflows/owned124_composition.yml)
freshly replays both primary sources, the early104 family, selected finite
books, earlier-entry adapters, ordinary providers, the full fifth controller,
and the opening lifts. Each job byte-compares its deterministic receipt.
The full current opening gate, including the exact union census, runs from
the repository root:

```sh
python3 -B -u ordinary-5x5x5/owned124_openings/verify.py --report /tmp/owned124-openings.json
diff -u ordinary-5x5x5/owned124_openings/verified.json /tmp/owned124-openings.json
```

The [last4 composition workflow](../.github/workflows/last4_composition.yml)
freshly replays both main sources, both complete interception guards, both
dispatchers, the ordinary controller, and the second-position adapter.
It regenerates and byte-compares their deterministic receipts. Its earlier
opening-set subunion has its own command:

```sh
python3 -B ordinary-5x5x5/second0_openings/inventory.py
```

Run that command from the repository root. Package READMEs give each full
source replay command and its explicit earlier-source premises.

From the case directory, run the full replay with Lean 4.36.0, a C++20 compiler, Python 3.10 or later, and Node.js.

```sh
sh verify.sh
```

The [reusable counter reduction](FiveCube/PrefixCounter.lean) is also kernel-checked: a supplied defense after X takes O's winning cell gives a defense one move earlier. Its fifth-position defense remains an explicit hypothesis; the external source certificates and the opening censuses are not thereby formalized.

The Lean kernel checks the ordinary opening reduction, pure pairings, planar support bounds, explicit local response books, the center threat and the restricted potential strategy. To run the Lean portion alone, use `LEAN_NUM_THREADS=1 lake build`. The C++ checks reproduce the plane calculations for the eleven-move defense and the opening-specific capacity and matching obstructions. The Python checks replay the three-round strategy, the center frontier, the critical five-round branch, the swapped fourth-move branch, the third unused body-diagonal branch, the earlier four-round positions, the core incidence arguments, and the remaining noncentral six-round witnesses. The center-five, endpoint, eighth-round, and inner-diagonal families combine exact Python local-game checks with independent enumeration and exact transverse-pair checks. The shared bulk checker uses component Hall conditions derived once per support, with fresh matching as a fallback; the separate center-five checker retains fresh position matchings. These new response books and the bulk families are not yet formalized in Lean. The case notes give the mathematical arguments connecting these finite checks to ordinary play. [Complete replay](verify.sh) · [Three-round proof](THREE-ROUND.md) · [Five-round center defense](center_five/README.md) · [Center frontier](center_frontier/README.md) · [Endpoint continuation](endpoint_eight/README.md) · [Eighth-round family](normal_eight/README.md) · [Inner-diagonal family](inner_diagonal/README.md) · [Eleven-move proof](ELEVEN.md) · [Ordinary-game interpretation of a pairing](FiveCube/Positions.lean)

## Relation to prior work

Beck asks whether the ordinary five-cube is a draw in Open Problem 3.2. Cain, Raymond and Källersjö prove the seven-cube result and discuss the five-cube separately in §6.2. Their reported five-cube potential experiment assumes greedy Maker play. Here the eleven-move defense permits arbitrary Maker play. The twelve-round pairing strategy quantifies over all maximum-potential choices through move twelve. [Beck, *Combinatorial Games: Tic-Tac-Toe Theory*, p. 55](https://www.cs.umd.edu/~gasarch/COURSES/752/S25/BOOKS/Combgamesttt.pdf) · [Cain, Raymond and Källersjö, *Cubic tic-tac-toe*](https://arxiv.org/html/2509.21494v1#S6.SS2)
