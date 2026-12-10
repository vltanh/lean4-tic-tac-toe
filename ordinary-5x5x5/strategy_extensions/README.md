# Logical extensions and their exact scope

**The empty-board 5×5×5 game remains unresolved.** This directory records
new general reductions, small complete ordinary continuations, and
explicit counterexamples to proposed opening invariants. None of the
conditional results below supplies the missing unrestricted opening strategy.

The [sharp planar handicap theorem](planar_handicap.md) is a self-contained
hand proof for every n >= 5: any nonwinning set of at most 2n-4 X preclaims
is defensible, with permanent pairs established within three O replies.
The threshold is sharp. In particular, six X preclaims on a 5 by 5 square
are always defensible, while seven can already force a win. Uniform Hall
inequalities and carrier geometry replace position enumeration. It
provides three unconditional initial replies per slice that may be spent
elsewhere, and up to two more when no local four has formed. Coordinating
these replies and their cell supports with the transverse lines remains
an open obligation; the note includes an explicit example showing why
independent slice safety is insufficient. No opening count changes.

## Hand proofs for global coordination

The following proofs use no game-tree archive or numerical output as a
premise. They add structural results, but no completed cube opening.

| Result | Exact scope |
| --- | --- |
| [Global Hall deficit and forcing fans](global_hall_deficit.md) | A common-core reply lowers the maximum matching deficit; forced star blocks have an explicit decrement. A winning forcing fan can retain deficit one throughout its attack, so nonincrease alone does not prove a draw. |
| [All-plane counterexample](global_plane_obstruction.md) | A legal balanced position has disjoint pairs for every active line, no individual forcing fan, and a separate defense in every affine plane. One X move nevertheless activates two independent ordinary-game wins. Thus these local conditions do not imply a global reply. |
| [Reserve and forest repair](reserve_forest_repair.md) | Mate replies always preserve the three-cell reserve invariant. Critical trees admit an explicit repair under a boundary inequality; cycle-count and cactus-credit criteria give further completion cases. Preservation along a full cube strategy is not proved. |
| [Cyclic reserve counterexample](reserve_mobius_obstruction.md) | A legal position with O at the center satisfies the three-cell reserve condition with no pairs and critical free-cell degree two, yet X wins. A ten-vertex Möbius ladder supplies an explicit ordinary-game proof; the reserve condition alone is not a winning invariant. |
| [Sharp forcing-attack threshold](six_mark_forcing.md) | For every grid {0,...,n−1}^d with n≥5 and d≥2, at most 2n−4 nonwinning X preclaims cannot launch a pure immediate-threat win; 2n−3 can. The six-mark cube corollary does not defend unrestricted attacks. A separate counting bound limits a direct disjoint planar handoff. |

The concurrent [clean post-block theorem](../clean_forced_companions/README.md)
now covers every endpoint case and later forced block in its 151,872-position
domain. The X31 erasure and block-exchange packages below are smaller logical
alternatives for parts of that domain. Their remaining cases are limitations
of those particular arguments. Smaller two-corner controllers now supply
all earlier setup interceptions for eighteen of the twenty noncorner roots.
The [complete twenty-root book](../forced_fifth_clean/README.md) also closes
16 and 76. Together with the earlier corner, neighbor and face-block proofs,
all 32 main early-four roots are complete. This closes one opening branch;
earlier quiet interceptions and other opening classes remain unresolved.

## Independently checked results

| Result | What it establishes | What it does not establish |
| --- | --- | --- |
| [Two new fourth roots; union of 45,809 fourths and 284 thirds](normal_double_fourth.md) | O4=0 defends `{1,41,83,120}` and `{1,43,81,120}` against O3=`{33,62,91}`, by O9. All 234 fifth and 26,910 sixth replies are checked. A fresh 6,441-position source and 113-leaf collision book cover the missing X5=124 branches through O7 | A new complete third/second class, a default player for every older source, a Lean proof of these new sources, or the empty-board outcome |
| [Seven other owned-124 fifth roots](normal_owned124_reuse.md) | All three initially forced row roots and four specified quiet outer roots close by O10 through exact exchanges into completed sources. All 805 sixth replies and the stated seventh replies/source bindings are checked | The entire 6,903-root owned-124 family, any new earlier opening count, or a Lean theorem |
| [Lean proof of the h24/h104 counter guard](../FiveCube/H24Guard/README.md) | Ordinary nonloss before O6 from both stated X6/O5 positions. Two complete 111-response books use 401 proved local games. A general two-endpoint counter theorem checks actual reply timing and excludes X wins during both setup moves | Other source archives, earlier opening reachability, any new opening count, or the empty-board game |
| [Lean proof of the h20/h100 guard](../FiveCube/H20Guard/README.md) | Ordinary nonloss from both stated X6/O5 positions, before O6=4. A complete 113-response book, 924 local-game proofs, all 109 line targets, and coordinate transport are kernel checked; no external certificate-correctness hypothesis remains | Other source archives, earlier opening reachability, any new opening count, or the empty-board game |
| [All 266,916 normal fifth roots with 124 free](normal_fifth_complete.md) | With X5 containing `{1,120}` and O4=`{0,33,62,91}`, every continuation closes by O10. The 24 new forced fifth replies use 2,736 exact ordinary exchanges, 20 clean-source adoptions, and four guards with 335 freshly replayed original certificates | The 6,903 X5 roots already owning 124, any new complete fourth/third root, or the empty-board game; the normal and clean theorems are explicit completed premises |
| [45,807 fourth and 284 combined third roots](endpoint0_120_reuse.md) | Preserves all prior policies and adds fourth `{0,1,4,120}` and third `{0,1,120}`. All 119 new X4 and 117 new X5 bindings are checked. The fixed-O3=91 subfamily has 276 thirds, and 468 nearest third entries remain unresolved | A default runtime for every older source, a complete second/first-move class, or the empty-board game |
| [Complete endpoint-zero fourth root](../endpoint0_120/README.md) | X4=`{0,1,4,120}`, O3=`{33,62,91}`, O4=3 closes by O9. Fresh sources, 2,008,959 main calls and 5,509,760 physical calls cover every continuation. Together with the older 118-root family, all 119 endpoint fourths are complete | The whole game or a Lean proof of the concrete source archives |
| [Preserved 283-third-root inventory](opening_complete_union.md) | Exact union of 274 and 267 entries with overlap 258; all 33,677 actual X4 bindings are checked. Its 45,806 fourth roots and all earlier policies remain in the newer endpoint-zero union above | A complete default runtime for every older source, an entire first-move class, or an empty-board result |
| [267 complete third-position entries](early_third_bypass.md) | All 31,773 actual X4 bindings are checked, including 27,848 exact retimings. The selector retains 21 earlier roots, reuses complete early and two-round source theorems, and includes the new O3=0 endpoint bypass. Its 410 pinned inputs and independent set reconstruction agree | An autonomous runtime for every older source, a new independent result for every reused entry, a full first-move class, or the empty-board outcome |
| [Complete third-position move-order bypass](endpoint_third_bypass.md) | X3=`{1,4,120}`, O2=`{33,62}` closes by O10 after O3=0. All 119 fourth replies are covered: 118 exact transpositions and one counter branch completed by two one-block sources. The full gate checks 25,990 actual source handoffs | The old O3=91/X4=0 child, a complete first-move class, or an empty-board solution |
| [Endpoint-31 source](bypass31_source.md) and [endpoint-93 source](bypass93_source.md) | Each of the 115 actual source roots blocks its sole rich carrier at O6, then reaches permanent defense at O7; each reader freshly checks 6,441 normal and 113 exceptional source positions | Other source frames without the specified fixed marks |
| [45,242 fourth and 21 fixed-reply third continuations](uniform_endpoint_prefix_reuse.md) | This preserved selector retains the complete initial0 union and adds 116 fourth roots plus three third roots. All 5,293,314 fifth histories and 2,499 third-child bindings are checked; the main fifth union remains 41,821 | Other earlier roots, a whole first-move class, or an empty-board theorem |
| [45,806 fourth and 274 fixed-reply third continuations](opening_frontier_union.md) | Preserves the known-source union, all 118 uniform endpoint roots, and the four new 24/45 roots. The finite gate checks every one of the 32,606 third-child bindings; all inherited bounds are at most O10. This is retained by the combined inventory | The old endpoint fourth value a=0, a new complete second-move class, a default callback for every older theorem, or an empty-board theorem |
| [Two generalized inner sources](inner_counter_extension.md) | Each orientation covers all 7,160,235 nonwinning X7 sets containing `{1,u,120}` against O6=`{0,33,62,91,124}` plus the other inner cell. Forced-reply exchanges and seven redundant-pair deletions give O8/O9 bounds; 613 bytes close all eighteen quiet forks | Earlier reachability, any additional opening count, or an empty-board solution; four completed source theorems remain explicit dependencies |
| [Generalized normal source](general_normal_prefix.md) | All 7,673,829 nonwinning X6 sets containing `{1,120}` against O5=`{0,33,62,91,124}` close by O9. The corresponding safe-O5 corollary covers 266,892 fifth roots; a first block resets every live line to at most two X marks | X124 already owned, the 24 other forced fifth replies, any new complete fourth/third root, or the empty-board game; three completed source theorems are explicit dependencies |
| [118 complete endpoint fourth roots](uniform_endpoint_prefix.md) | For every legal a except 0, X4=`{1,4,120,a}`, O3=`{33,62,91}` has a complete continuation after O4=0. All 13,806 actual fifth histories enter freshly replayed normal or exceptional sources and close by O10 | The a=0 root, earlier reachability, or an empty-board solution |
| [Complete normal endpoint family](opposite_normal_prefix.md) | All 6,786 X5 roots containing `{1,4,120}` against O5=`{0,33,62,91,124}` close by O8; a plane argument permits one forced block, and exact source exchanges cover interceptions | The X-owned-124 exception or arbitrary earlier openings |
| [Complete endpoint exception](uniform_endpoint_exception.md) | All 117 X5=`{1,4,120,124,a}` roots against O4=`{0,33,62,91}` close by O10; 2,074 allocations, 19,323 principal source positions and fifteen complete later books are freshly checked | The a=0 fourth root, where O cannot take 0 |
| [Complete opposite source](opposite_general_source.md) | All 246,905 X7 roots containing `{1,4,31,120}` against O6=`{0,33,62,91,93,124}` receive a permanent O7 defense; 3,613 allocations use local games of at most fifteen cells | Earlier opening reachability without the complete prefix controllers |
| [Elementary crossing invariant](degree_two_crossing.md) | A linear target family of rank at most three and cell degree at most two has a continuing defense when each incidence component has at most one cycle and at most one two-cell target; a tree separator supplies the reply | A suitable full-board allocation in an arbitrary position |
| [Dynamic full-board slice defense](dynamic_slice_defense.md) | A checked planar allocation composes with the seventeen-cell theta defense where a static crossing matching fails; all 111 next moves and actual complete traces are checked | A uniform allocation for every source position |
| [Shared-buffer theta defense](theta_port_defense.md) | Four tiny reply tables protect an eighteen-cell theta component and an exterior pair sharing one buffer; two full-board fixtures check all 222 next moves | A general solution of crossing graphs or the opening game |
| [Residual slice transport](residual_slice_transport.md) | Each slice can independently transport its remaining target family, release cells from deleted targets, and combine with a fresh crossing matching; exact residual symmetry counts and a literal repaired full-board defense | A uniform repair for every outer position |
| [Six complete initial0 fifth roots](initial0_residual_roots.md) | A shared 35-allocation, 2,779-byte input closes three complete 113-position interception sources; exact normal-source adoption closes all six physical fifth roots by O10 | The other initial0 roots or an empty-board strategy |
| [Two complete endpoint fourth roots](endpoint20_prefix.md) | Both 6,441-position counter sources and the 338-position exception are freshly replayed; one geometric reset block suffices; both physical roots close by O9 | Other endpoint roots or an empty-board solution |
| [Six complete third roots](endpoint20_prefix_reuse.md) | The endpoint addition gives 38,943 fourth roots and six third roots; all 714 third-child source entries are checked; the fifth union remains 35,083 | The other third roots, earlier openings, or a Lean source-policy theorem |
| [Bounded-depth component decision](degree_two_rank_three.md) | Linear rank-three target games with cell degree at most two are decided using connectivity and at most two move pairs; explicit primary theorems justify the reduction; every diamond ring has a separate six-row elementary defense | A full-board cover or an empty-board game result |
| [Dynamic crossing defenses](dynamic_crossing_core.md) | Four literal first-reply tables replace every final theta/K4 matching obstruction by permanent defensive components; all 56 terminal demand profiles are checked without minimax | Failure during the earlier peeling phase, a suitable planar allocation at every source position, or a complete outer source |
| [45,688 known-source fourth roots](opening_known_sources.md) | Adds 562 actual O4 entries into completed theorems and gives 269 complete thirds. Checks 65,754 new X5 bindings and 32,011 third-child bindings; all inherited bounds are at most O10. A further [four-root source proof](../fourth_24_45/README.md) raises the union to 45,692 fourths and 273 thirds | A new complete second-move class, a full default callback for every older theorem, a Lean source-policy bridge, or an empty-board theorem |
| [Earlier 45,126-root opening union](opening_prefix_union.md) | The complete initially-owned-0 prefix adds 6,738 fifth roots and 6,183 physical fourth roots. This preserved baseline has 41,821 fifth roots and checks all 5,279,742 fifth histories plus 2,142 children of eighteen third roots, through O10. All main roots containing an additional cell in `{0,20,37,57,100,124}` are complete | Other opening roots, a bridge in the old Python adapter, a complete first-move class, or an empty-board theorem |
| [Complete square source and prefix](initial0_square_source.md) | All 6,441 source positions close by O8 from 282 allocations in 14,536 bytes; the three-carrier reduction gives 228 full fifth roots through O10, with the completed normal source as an explicit premise | The larger fixed-four-X outer source or an empty-board strategy |
| [Theta-graph crossing criterion](square_crossing_hall.md) | Arbitrary available crossing cells reduce to private cells, forced edges and a three-path graph; exact feasibility and actual disjoint pairs follow from eight terminal demand profiles | Existence of suitable local supports in every position |
| [K4 crossing criterion](outer20_crossing_hall.md) | After O7=20, arbitrary available crossing cells reduce to cycles, theta graphs, or a subdivided K4; one exact demand inequality constructs the pairs | Compatible local supports or a complete outer policy |
| [Ten-cell buffered core](square_buffer.md) | Ten explicit first replies followed by four permanent pairs protect a row/column core plus an extra pair; three exact slice embeddings are checked | A full-board defense without its other components |
| [All six outer quiet forks](initial0_outer_six_forks.md) | Two diagonals classify all six roots; six literal defenses in 669 bytes give permanent O7 replies and 666 actual next responses, with local games of at most thirteen cells | The remaining quiet and current-four outer roots |
| [All eighteen outer-square fours](initial0_outer_forced.md) | Six carrier lines classify all current fours; sixteen direct defenses and two complete 111-position books finish every one by O8 using 123 allocations | The other quiet outer roots |
| [Four outer-square forks and a nine-cell core](initial0_outer_forks.md) | The two diagonals classify all four quiet forks, each permanently defended at O7; an explicit seven-leaf row/column strategy gives 29 and 40 eleven-cell slice allocations | The other quiet roots without the separate complete square-source reader |
| [Initial0 prefix reduced to one source](initial0_prefix_reduction.md) | All 6,783 quiet initial0 fifth roots follow from one precisely specified 246,902-position ordinary source; forced blocks and setup moves commute, with nine collisions covered by an existing controller | The source policy inside this reduction alone; the separate [complete package](../initial0_prefix/README.md) now supplies that premise |
| [Geometric forced-block bounds](threat_closure_geometry.md) | Replaces a 5,461,512-subset bound with plane geometry; improves the delayed-counter, six-round and second two-round handoffs to O10; gives two quiet setup turns after all 32 main early blocks | A defense from every opening |
| [Complete corner-hole resets](threat_closure_corners.md) | All six main early fours blocked at `{0,20,24,100,104,124}` have a complete ordinary continuation through O8, using one shared controller | Closure of the remaining 26 main early-block roots |
| [Complete resets at 6 and 26](threat_closure_h6.md) | Every later legal X choice is defended by O10; two 113-position families and exact clean-source bindings close all setup interceptions | Other early-block roots or a complete opening class |
| [Reusable two-corner controller](threat_closure_corner_family.md) | Combines two complete 113-position sources and the clean theorem; arrival-order equality binds all 25,990 histories in a root pair without enumerating clean pairs; partial local cores are completed by fresh matchings | Existence of the required source books for an arbitrary root |
| [Complete resets at 11 and 51](threat_closure_h11.md) | Every later legal X choice closes by O10, with 80 slice allocations and two small local cores | Earlier opening reachability |
| [Complete resets at 21 and 101](opening_reset_interceptions_h21.md) | Two exception-free source books, with 71 allocations, close every later move by O10 | Earlier opening reachability |
| [Complete resets at 45 and 105](opening_reset_interceptions_h45.md) | All later play closes by O10; one common allocation handles three exceptional seventh moves | Earlier opening reachability |
| [Complete resets at 48 and 108](opening_reset_interceptions_h48.md) | All later play closes by O10; two fixed local cores and fresh matching cover five exceptional seventh moves | Earlier opening reachability |
| [Complete resets at 70 and 110](opening_reset_interceptions_h70.md) | All later play closes by O10 with 80 slice allocations and two component allocations | Earlier opening reachability |
| [Complete resets at 72 and 112](opening_reset_interceptions_h72.md) | Two exception-free books with 83 allocations close all later play by O10 | Earlier opening reachability |
| [Complete resets at 95 and 115](opening_reset_interceptions_h95.md) | All later play closes by O10 with 78 slice allocations and two component allocations | Earlier opening reachability |
| [Complete resets at 96 and 116](opening_reset_interceptions_h96.md) | Six sparse extra-round books, justified by a quiet-move incidence bound, complete the two full roots by O10 | An empty-board strategy |
| [Forced-reply replay](threat_closure_replay.md) | Reuses the complete normal source after one or two earlier forced blocks; the stated route in 20 noncorner reset roots closes by O10 without a new response table | Interceptions of the reserved setup cells 0, 124, or 31; none of the 20 full roots is newly closed by this conditional route |
| [Complete double interception](global_quiet_double_complete.md) | Every one of the 246,905 stated X7 roots, including all quiet and forced cases, has permanent defense after O7; all actual positions receive fresh replay | Earlier opening reachability or a complete empty-board class |
| [Five-round double theorem](global_quiet_double_five.md) | A plane argument closes all 460 stated five-round roots and 52,900 sixth-move branches by O7; two tiny collision covers suffice | A strategy forcing these roots from an opening |
| [Eight four-round predecessors](global_quiet_double_four.md) | Every fifth-move interception of the missing inner mark is closed by a counter and a preplayed plane center; all eight roots finish by O7 | The corner-missing prefixes and earlier opening reachability |
| [First endpoint predecessor](global_quiet_double_endpoint_first.md) | Every later move from X4={1,3,4,120}, O4={0,33,62,91} is defended by O9; rank symmetry and a one-block plane bound reduce the corner interception to two small books | Arbitrary fourth X marks and earlier opening reachability |
| [Second endpoint predecessor](global_quiet_double_endpoint_second.md) | Every later move from X4={1,4,120,123}, O4={0,33,62,91} is defended by O10; a plane argument limits exterior forced blocks to two, and 158 allocations certify 779 permanent handoffs | Arbitrary fourth X marks and earlier opening reachability |
| [Uniform endpoint predecessor reduction](global_quiet_double_predecessor.md) | All 119 X4={1,4,120,a} positions reduce to eight explicit ordinary source families; at most two forced blocks and a bound on virtual O wins justify actual source adoption by O9 | The 29,289 source positions still require complete policies; this is a conditional reduction |
| [All sixteen early nonstar fours](threat_closure_early124_nonstar.md) | Every early X6=124 nonstar four has a complete permanent defense at O7; eight canonical books and symmetry check all 1,808 next-X positions using 329 planar allocations | Quiet early interceptions and delayed interceptions |
| [Reorder quiet setup around a block](threat_closure_quiet_setup.md) | Exchanges setup and forced-block moves; preserves all sixteen early nonstar roots and nine complete quiet fifth roots, and integrates 13,094 outer/startup early branches plus 22 delayed guards | The remaining 246,643 quiet early interceptions and 740 delayed interception positions stated in the note |
| [Outer/startup source reuse](opening_outer_reuse.md) | All 13,094 stated quiet X6 interceptions and 716 delayed X7 positions finish by O8; 22 delayed cases are new, with exact source adoption and twelve literal O7 guards | A complete continuation of every earlier quiet X5 or an empty-board strategy |
| [Complete published row-source reuse](row_public_reuse.md) | All 44,630 stated post-X7 row cuts finish by O9; full source replay, exact ordinary retiming, every guard and later book, and transported actual certificates are checked | Other row-cut positions or every earlier opening |
| [38,503 fourth-move continuations](outer_pair_prefix_reuse.md) | The complete outer-pair source adds 214 fifth roots and 210 physical fourth roots. The union has 34,867 fifth roots and checks all 4,504,851 fifth histories plus 476 children of four third roots, through O10. The nearest 216 remaining fourth roots each lack only X5=0 | The larger initially-owned-0 prefix, other opening roots, a bridge in the old Python adapter, or an empty-board theorem |
| [13,461 complete quiet fifth roots](quiet_fifth_predecessors.md) | Exact predecessor enumeration shows that every pending delayed route starts at an already-pending early root; the existing controller closes all 13,461 stated whole X5 roots by O10 | The remaining 246,643 quiet roots, other opening branches, or a Lean kernel theorem |
| [Nine complete quiet fifth roots](opening_transversal_roots.md) | Two literal covers, their unused cells and x/y symmetry close nine entire fifth-move roots, including three body-diagonal transversals; all 1,035 next-X branches finish by O10 | The other quiet fifth roots or a complete opening class |
| [Uniform screened counter setup](opening_transversal_screened.md) | Every one of the 273,787 quiet main fifth-move roots reaches a counter by O7 with at most one exterior forced block; both virtual completions avoid current fours and next-move double-fours, by a separated-star argument | Complete source defenses for those completions, or a complete quiet opening strategy |
| [Ordinary sources suffice](opening_transversal_ordinary.md) | Three historical fours require at least ten X marks; together with the virtual O timing bound, this permits complete ordinary source policies and makes the source board entirely real by O10 | Existence of the required source policies; the theorem is conditional |
| [Complete inner-body source](threat_closure_inner_body.md) | Every screened X7 containing {1,31,120}, against O7={0,4,33,62,91,93,124}, has a permanent defense after the next O move; delayed sources adopt an already-played block by exact companion transport | The outer ghost0/124 sources, or a complete opening strategy |
| [Outer-source selection and repair boundary](threat_closure_outer_transfer.md) | Every nonwinning outer X8 has a valid inner virtual source, chosen between two completed families; only 444 fallback inputs per endpoint need the companion choice | The five newly live outer carriers still need repair; a literal example refutes one fixed-reservation repair rule |
| [Larger corner bound reduced to O10](../alternate_corner_normal/README.md) | Transports the three-historical-four argument to all 7,160,125 positions in the completed larger corner family; replaces the 5,461,512-case census with 78 direction checks and improves O12 to O10 | Earlier opening reachability; the unchanged large source theorem remains a prior dependency |
| [Double-interception forced fours](opening_transport_double.md) | Ten literal covers retain an independent small proof of all 56 current-four roots | This small certificate alone covers only the forced subfamily; the complete result is linked above |
| [Backward pair and support extension](global_quiet_double_support.md) | Six existing uniform covers give 196 permanent O6 defenses and all 22,148 next-X histories, including 20,547 distinct quiet X7 sets; no new support archive | A forced route from the empty board to these positions |
| [Early X0 interceptions](threat_closure_x0.md) | Both h=6 and h=26 roots with X6=0 have complete O7 defense; 38 allocations replace the later 6,216-position route with 113 source positions | Other X6 choices or the full five-round roots |
| [Early X124 interceptions](threat_closure_x124.md) | Both h=6 and h=26 roots with X6=124 have complete O7 defense, using 37 slice allocations and seven component repairs | Other X6 choices or the full five-round roots |
| [X31 collisions and marker transports](opening_reset_interceptions.md) | All 2,220 X31/X93 collisions and 4,380 marker positions across the 20 resets close by O8, using ten fixed prefix certificates and 40 incidence checks | Other X31 positions and X9=31 after a second block |
| [Erase a virtual X mark](opening_reset_interceptions_erasure.md) | Freshly derive 388 permanent prefixes from the same ten rows, then cover 41,380 X8 positions by one replayed move and marker transport | The entire 124,320-position X31 family |
| [Reverse two forced blocks](opening_reset_interceptions_reorder.md) | The existing nonstar companion theorem closes 456 second-block X9=31 interceptions by O9, without a new table | The other 400 second-star interceptions |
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

From the repository root, run the extension checks:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/verify.py
```

They use the Python standard library, a C++20 compiler, and the existing
independent local-game and matching checkers. The complete third-position
gate freshly replays the uniform endpoint family's two 246,905-position
counter sources, collision and exceptional books, and both new one-block
source books, then checks the actual earlier controller. It checks
each matching from the occupied sets; saved coverage indices only select
candidate allocations. Other adapters retain their explicitly named source
theorems as premises. No discovery solver is used by these proof gates.
The shared corner-reset
package checks 749 original allocations, 49,728 support-index entries,
eight direct component defenses, and all six actual-board normalizations.
Every table entry is checked against a fresh matching and independently
derived Hall inequalities. The simultaneous-counter applications check
their bindings to previously completed source theorems, not those sources'
large coverage replays. The symbolic transfer experiment has a separate
reproduction command and is not part of this gate.

The forced-reply replay checks 20 reset geometries and 862 possible second
fours, then exercises actual component replies and move exchanges using
independently checked fixtures. Its universal conclusion uses the existing
normal-family theorem as a dependency. The double-interception package
instead contains ten literal component covers and proves its entire stated
56-root domain directly; it needs no source archive or discovery program.
The backward pair extension and its support-avoidance generalization reuse
six covers and add a disjoint pair, giving 196 permanent six-round roots.
The X0 gate checks both complete interception controllers; the X31 gate
checks all 20 fixed collision prefixes and their 2,220 actual replies.
These small checks are included in the default extension gate.

The X124 companion checks 113 source positions and 226 actual handoffs. The
ghost-erasure extension checks 388 accepted prefix edits and their actual
handoffs, while a counting identity proves the larger X8 domain. The
two-block exchange checks 456 source bindings and actual ordered fixtures;
its optional `--full-source` command replays all 456 companion uses. The
five-round double theorem checks every sixth-move route, both collision
certificates and their 452 distinct later replies. Its large source theorem
is replayed separately by the complete double-interception command below.

The complete double-interception family has a separate larger command:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/global_quiet_double_complete.py
```

It freshly checks all 246,905 actual positions and all 3,418 distinct local
games, using no source coverage array or saved matching. This gate is also
included in the repository verification script.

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
