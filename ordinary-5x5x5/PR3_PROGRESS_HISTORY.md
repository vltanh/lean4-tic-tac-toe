# PR #3 progress history

This is the PR description recorded at commit `994f1ead93c1e0c2288478f0112d8d234d2287a3`, before consolidating the description for review. It preserves the detailed development record; earlier bounds and open-domain counts below are historical. See [CURRENT_FRONTIER.md](CURRENT_FRONTIER.md) and the [case README](README.md) for current claims and verification boundaries.

---

## Result and scope

This PR develops ordinary 5 × 5 × 5 tic-tac-toe, including verified defensive strategies and a Lean opening reduction. **The perfect-play outcome from the empty board remains open.**

Two complete ordinary defenses now start after just **two rounds**:

| X2 | O2 | Guaranteed O win or permanent defense |
|---|---|---|
| `{1,57}` | `{33,62}` | By O10 |
| `{1,121}` | `{31,62}` | By O10 |

For each root, X moves next and every later legal X choice is covered. Each opening composition checks all **121** third X moves and **14,399** third/fourth histories. The new pair-1,121 controller handles every early interception through the complete early-33, early-91, early-124, opposite-corner, and six-round defenses. Its full default replay and actual-move interface checks passed.

Cell `(x,y,z)` is numbered `25*x + 5*y + z`, with coordinates from 0 through 4. These are complete strategies from the specified positions. A defense from every empty-board opening is still needed; the game need not end at the stated handoff round.

[First two-round defense](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/two_round/README.md) · [Second two-round defense and full replay](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/two_round_121/README.md) · [Full results and remaining scope](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/README.md)

## All 32 forced fifth-move cases completed

The new `forced_fifth_clean` package gives complete ordinary continuations from twenty exact fifth-move roots. Each starts with X5=`{1,120} ∪ (L−{h})`, O4=`{4,33,62,91}`, and the unique forced O5 reply at h. Its shared controller covers every later legal X move and reaches an actual O win or permanent defense by **O10**.

| Newly replayed obligation | Complete count |
|---|---:|
| Exact initial roots | 20 |
| Ordered X6/X7 histories | 259,900 |
| Auxiliary X8 parents | 253,080 |
| Direct O8 certificates | 253,036 |
| Complete later O9 books | 44 |
| Actual X9 responses in those books | 4,796 |

There are no excluded or unresolved auxiliary entries. The ordinary routing checks bind 126,560 distinct clean post-O7 states to the complete source theorem. Every zero table token is tied to a full later book at its exact actual position. Reflected entries are checked afresh.

The standalone default gate replays the complete clean source and its 153,474,984-position universal source, then every original local game, every actual direct and later matching, all prefix routes, and the actual response interface. The six-file package is **599,649 bytes**, including a 556,733-byte compressed archive. The combined verification script invokes its composition gate only after both source gates have passed. The separately checked early-X124 verifier now also rejects optimized Python mode explicitly.

Together with the six corner-hole roots, the root at 121, its two neighbors, and three face-diagonal roots, this completes **all 32 main forced-fifth cases**. Quiet earlier interceptions and other opening branches still need complete controllers. These new computational proofs are **not yet formalized in Lean**; the empty-board result remains open.

[Exact roots, ordinary controller, and complete replay](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/forced_fifth_clean/README.md)

## Compact corner-interception proofs and an earlier endpoint root

**All 32 main early-four roots have complete ordinary continuations by O10.** The complete twenty-root book above supplies a uniform proof for the noncorner part. Smaller corner-order controllers now give alternative proofs for **18 of those twenty roots**. This closes one opening branch; earlier quiet positions and other opening classes remain unresolved.

The compact controllers cover pairs 6/26, 11/51, 21/101, 45/105, 48/108, 70/110, 72/112, 95/115 and 96/116. Their main logical reductions are:

- Both arrival orders of an intercepted corner have identical occupied sets, so they share one 113-position source.
- The clean route enters the already complete post-O7 theorem. Incidence and finite-set identities bind its domain without enumerating the clean pairs.
- A few fixed local defensive components can be completed by a fresh matching of all other live lines. This replaces separate exceptional allocations.
- At 96/116, only six positions need another quiet setup move. A live-line bound justifies that move; six complete 111-position O8 books then finish every exception. Their 217 allocations are validated from scratch, with no further deferral allowed.

**All 43 logical/small-continuation gates passed.** The strengthened source reader also passed the older h11 regression. A separate fresh audit of 16/76—the two roots using the larger book—checked 25,308 parent positions, eight complete later books with 872 replies, 25,990 prefix histories and 880 actual interception-interface calls. That audit retained the previously proved clean theorem as a dependency; it did not repeat the full universal source.

The full four-round predecessor **X4={1,3,4,120}, O4={0,33,62,91}** is also complete through O9. A rank symmetry supplies both virtual counter completions from one 112-position book, and a plane argument allows at most one exterior forced block. Its 3,738-byte input has local games of at most 15 cells. The mixed-endpoint sibling is covered by the second predecessor theorem below.

These are independent Python/C++ certificate proofs and are **not yet formalized in Lean**.

[Reusable source controller](<https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/strategy_extensions/threat_closure_corner_family.md>) · [Six sparse extra-round books](<https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/strategy_extensions/opening_reset_interceptions_h96.md>) · [Complete endpoint predecessor](<https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/strategy_extensions/global_quiet_double_endpoint_first.md>) · [All 32 roots and remaining opening scope](<https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/opening_closure_prefix.md>)

## Complete normal corner continuation

For every nonwinning X7 containing **{19,24,100,120}**, against **O6={0,4,33,62,91,124}**, the new `corner_normal` controller covers every subsequent legal X move through **O10**. Its exact domain has **246,903 roots** and excludes only two genuine X wins.

Two complete narrow O8 sources each cover 234,134 nonwinning positions; a third source supplies all 113 both-inner O7 defenses. The default gate freshly checks every local game and **468,381 source entries with both Hall conditions and an actual matching**. It then checks all 704 forced-four bindings, six collision states, 36 further forced-block transitions, and 5,232 actual response calls. The complete packaged gate passed in **71.935 seconds**; an independent packaging audit and optimized-mode rejection checks also passed.

The twelve-file package totals **736,556 bytes**. Its source tables and exact controller need no discovery files, saved source reports, search libraries, or supplied matchings. The complete both-corner predecessor below now supplies all 117 stated fifth-move roots. The empty-board outcome remains open. The new proof is not yet formalized in Lean.

[Exact domain, three complete sources, and full replay](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/corner_normal/README.md)

## Complete normal six-move continuation

The entire normal family is now complete: for every nonwinning **X7 containing {1,120}** against **O6={0,4,33,62,91,124}**, O wins or establishes permanent defense by **O10**. This covers **167,548,993** roots with every subsequent legal X move included. The exact domain excludes only 740 positions where X has already won; it retains all 25 auxiliary positions omitted by an earlier reachability census.

| New package | Exact result | Fresh release check |
|---|---|---|
| `normal_companion` | 153,474,966 direct O8 defenses from X8 containing {3,93,120}, O7={0,4,31,33,62,91,124} | All 266,608 original support allocations and the full union replayed from zero; 526.49 seconds |
| `inner_seventh` | All 6,913,330 nonwinning X31-owned roots, with 93 free, defended by O8 | Every literal guard, all 518,100 retimings, and the actual adapter checked; 22.48 seconds |
| `normal_six` | All 167,548,993 nonwinning normal roots defended through O10 | All 186,592 current-four bindings and every dispatch branch checked; 94.01 seconds |

The companion source excludes exactly **1,164 genuine X wins and 18 double fours**. Its consumer supplies 18 earlier quiet-fork guards and 36 actual repair orientations for the double-four retimings, as well as all 4,710 endpoint-collision certificates. No excluded source state is counted as a successful defense. The nine source shards contain only original support masks, totaling 1,728,109 compressed bytes; there is no trusted coverage bitmap or saved matching.

The final composition partitions the normal roots by ownership of 31 and 93, then by the unique current-four hole. It invokes the completed both-inner, single-inner, endpoint, clean-star and nonstar controllers at their actual occupied sets. The combined replay runs both complete large sources before their dependent compositions. The standalone consumer gates explicitly identify their separately proved source dependencies.

Earlier setup interceptions and other opening classes still need complete controllers. **The empty-board game remains open, and these new certificate proofs are not yet formalized in Lean.** The full Lean build was not run in this environment.

[Companion source and exact exclusions](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/normal_companion/README.md) · [X31-owned controller](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/inner_seventh/README.md) · [Complete normal-family composition](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/normal_six/README.md)

## Complete double-interception and earlier logical reductions

All **246,905** positions with X7 containing `{1,4,93,120}` and O6=`{0,31,33,62,91,124}` now have permanent O7 defenses. The independent gate checks every actual position, all 3,418 local games, and freshly reconstructs the crossing matchings. There are no exclusions or deferred books; the two compressed proof inputs total 403,089 bytes.

A blocked-plane argument moves this result back to **460 five-round roots**, covering all 52,900 sixth-move branches by O7. Two tiny collision covers total 270 bytes. Separate logical extensions give 196 permanent O6 roots and complete X6=0 and X6=124 interceptions at early holes 6 and 26.

Ghost erasure derives 388 permanent prefixes from ten existing rows; one replayed move covers 41,380 X8 positions including marker transports. Reversing two forced blocks covers 456 later X9=31 cases without a new table. These two reductions are smaller alternatives within the concurrently completed clean post-block family, rather than new scope beyond it. Earlier corner interceptions still prevent a complete opening strategy.

The full double-interception gate and all 32 small extension gates pass. These additions are not yet formalized in Lean, and **the empty-board game remains unresolved**.

[Complete double defense](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/strategy_extensions/global_quiet_double_complete.md) · [460 earlier roots](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/strategy_extensions/global_quiet_double_five.md)

## Complete clean post-block continuation

All **151,872 stated positions after O7** now have ordinary continuations through **O10**. The family comes from 24 fixed early-block roots, followed by any two legal X marks, with O7=`{0,4,33,62,91,124,h}`. It covers free endpoints, either endpoint already owned by X, and both already owned.

The **full default replay passed in 777.265 seconds**, including a fresh proof of the universal normal source: **153,474,984 defended positions and exactly 1,164 genuine X-win exclusions**. It also checks all **73,251** canonical companion matchings, all 151,872 root cases, **2,664** collision states in **5,328** arrival timings, the **18** exceptional parents and their **1,998** X8 choices, and the actual delayed-counter controller. The independent timing audit passed.

The eight-file package totals **212,829 bytes**. Its standalone default gate includes the full source replay. In the combined verification script, the composition-only invocation follows that source's earlier successful gate. **Interceptions of 0 or 124 during the earlier setup remain outside this post-O7 theorem**; the new complete twenty-root book supplies those earlier continuations. Together with the separate corner-hole, neighbor and face proofs, all 32 initial forced roots are complete.

[Exact post-O7 domains, ordinary controller, proof inputs, and full replay](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/clean_forced_companions/README.md)

## Complete nonstar forced-four continuations

A further **30,240 exact positions after O7** now have ordinary nonlosing continuations. The **29,700** roots with both counter endpoints free finish by **O10**; the **540** roots in which X already owns 31 or 93 finish by **O8**.

The six-file package contains an **87,059-byte** proof archive. Its independent replay passed in **120.399 seconds**, checking all 29,700 actual companion matchings, 270 literal collision leaves, all root bindings, and all **1,104** possible further forced blocks. After one such block, every live line contains at most two X marks, proving the O10 bound. A separate read-only timing audit also passed.

The completed universal normal theorem is an explicit dependency. This package gate did not rerun it; `--full-source` does, and the combined verification script checks that source before this composition. The new theorem supplies no earlier opening controller and is not yet formalized in Lean.

[Exact domain, ordinary controller, proof data, and replay](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/nonstar_companions/README.md)

## Complete interior face-diagonal blocks

The forced fifth replies at **30, 60 and 90** now have complete ordinary continuations. For each h, the exact root is X5=`{0,1,30,60,90,120}` minus h and O4=`{4,33,62,91}`. The replies at 60 and 90 establish a permanent defense by **O8**; the reply at 30 does so by **O9**.

The full independent replay passed in **60.298 seconds**. It checks **740,370** auxiliary positions: **740,366 direct O8 defenses** and four complete ninth-round books containing **436** responses. Every local game and actual crossing matching is recomputed. All **38,985** prefix histories, representing **4,327,335** ordered X6/X7/X8 histories, and **451** actual terminal interface calls are checked. There are no already-winning exclusions or unresolved table entries.

The 20 public files contain 1,093,222 compressed proof bytes. The gate is included in the verification script; this checkpoint does not claim a full Lean build or empty-board solution.

[Exact roots, shared ordinary controller, and complete replay](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/forced_fifth_face/README.md)

## Complete forced fifth replies at 122 and 123

Two more exact early-four roots now have complete ordinary continuations through **O9**:

| O5 block | Fixed X5 | O4 |
|---|---|---|
| 122 | `{1,120,121,123,124}` | `{4,33,62,91}` |
| 123 | `{1,120,121,122,124}` | `{4,33,62,91}` |

The shared five-frame controller covers **493,580** auxiliary positions: **493,568 direct O8 defenses** and **12 complete O9 books with 1,308 responses**. No already-winning exclusions or unresolved entries occur. The full default gate independently replays every local game and every actual crossing matching, binds all late zero tokens to complete books, and checks all **25,990** X6/X7 prefixes, representing **2,884,890** ordered X6/X7/X8 histories.

The packaged replay passed in **43.695 seconds**; the separate read-only controller audit also passed, including every prefix, every later-book binding, and rejection of a response family for the wrong root. The 15 public files contain 715,878 compressed proof bytes. Both gates are included in the repository verification script; a full Lean build was not run in this environment.

[Exact roots, ordinary controller, and full replay](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/forced_fifth_neighbors/README.md)

## Geometric bounds and complete early-block branches

A planar-triangle argument now replaces **5,461,512** forced-block subset checks with small direction and incidence checks. Three historical fours using only nine X marks would lie in one plane; the fixed X anchors and O's center exclude that plane. The delayed-counter, six-round, and second two-round defenses therefore improve from **O12 to O10**, with their actual policies and source books unchanged.

The same geometry proves that all **32** main early blocks leave at most one X mark on each live line. X6 and X7 cannot create another four, giving O two safe setup turns. **All six corner-hole roots**, blocked at `{0,20,24,100,104,124}`, now have complete ordinary continuations through **O8**.

One shared controller reduces them to four canonical positions. Its complete independent replay checks **749** support allocations, **49,728** terminal table positions, eight direct component defenses, four complete routings, and all six actual-board normalizations. Every table entry is checked by fresh matching and exact Hall conditions; all local component games are recomputed. The earlier standalone proofs for holes 0 and 124 are included.

Together with the separate forced-fifth-121, forced-fifth-neighbors, forced-fifth-face and new twenty-root book, **all 32 main early-four roots are complete by O10**. The smaller two-corner theorems remain independent proofs of overlapping roots. This is one opening branch, not a percentage of the full game.

[Shared corner-hole strategy and complete replay](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/strategy_extensions/threat_closure_corners.md) · [Separate forced block at 121](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/forced_fifth121/README.md)

**A second geometric family is now complete:** all **56** forced-four positions with X7 containing `{1,4,93,120}` and O6=`{0,31,33,62,91,124}` have permanent defense immediately after O7. Incidence reduces 246,905 possible extra-mark sets to 14 lines; symmetry and shared free cells reduce these to **ten literal covers** totaling **8,143 bytes**. Fresh replay checks all local games, line coverage, 56 actual handoffs, and 6,216 possible next-X replies. The 246,849 quiet roots remain outside this theorem.

A **backward pair extension** now reuses six of these uniform covers one round earlier. For each distinguished line, append its two still-free cells as a disjoint defensive pair. This proves **72 permanent defenses after O6**, covering all **8,136 next-X histories**, including **7,938 distinct quiet X7 positions**, without a new support archive. Fresh local minimax and actual-response replay passed. The small-extension gate now includes this 25th module; the complete double-interception theorem above now covers all quiet roots as well.

[Pair-extension proof and independent replay](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/strategy_extensions/global_quiet_double.md)

A **forced-reply replay lemma** also handles one or two early blocks using the existing universal normal source. The regular counter route in **20 noncorner reset roots** closes by O10 with only **862** second-four incidence checks and no new large table. The executable policy checks actual and virtual occupied sets at every exchange. Interceptions of reserved cells 0, 124, or 31 are explicit remaining obligations; this is not full closure of those 20 roots.

[Complete 56-root theorem and literal replay](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/strategy_extensions/opening_transport_double.md) · [Forced-reply deletion, controller, and exact scope](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/strategy_extensions/threat_closure_replay.md)

New general lemmas also compose several reserved counterthreats and allow defensive components to overlap on protected pairs, including cyclic arrangements. The universal normal source gives a conditional **1,760-root** application through O8 from only **64** symmetry/incidence bindings. New ten-cell and cubic components enlarge the available defenses.

All **24** small extension checks passed, including the complete six-corner and 56-root replays. The new forced-reply interface also passed independent review and its actual-move checks. The unchanged large dependency archives were not rerun for this checkpoint. These additions are **not yet Lean formalizations**, and no complete empty-board opening class is claimed.

[Geometric proof](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/strategy_extensions/threat_closure_geometry.md) · [Early-124 branch](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/strategy_extensions/threat_closure_h124.md) · [Early-0 branch](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/strategy_extensions/threat_closure_h0.md) · [Multiple counters](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/strategy_extensions/opening_transport.md) · [Protected-pair composition](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/strategy_extensions/global_response_ports.md)

## Complete eighth-round family with three fixed X marks

A larger conditional theorem now fixes only `X={1,93,120}` and `O7={0,4,31,33,62,91,124}`, allowing **any five further X marks**. Every one of its **153,474,984 nonwinning positions** has a legal O8 reply giving permanent full-board defense against all later X play.

The complete domain contains **153,476,148** positions. Its exact complement consists of **1,164 genuine X wins**, regenerated from the geometric lines. There are no unresolved entries or deferred response books. The family contains the earlier fixed-57, fixed-121, fixed-122, and fixed-32 domains.

The full default replay passed: all original local games and four line-and-slice transports, a fresh union of **553,008** support rows, the exact winning complement, and twelve actual-reply interface checks. It reads no saved coverage bitmap, matching, graph witness, or discovery checkpoint. Independent audits compared the matching reduction with a separate max-flow implementation and checked the packed indexing against literal coverage.

The new archive has **13,831** support representatives in **133,964 compressed bytes**, alongside the seven existing source archives. The proof and actual-reply interface are reproducible with:

```sh
python3 -B ordinary-5x5x5/normal_universal/verify.py
```

This removes the previously fixed fourth X mark at the late handoff. **Earlier opening guards remain necessary**, including avoiding X wins before O8. The empty-board outcome is still open, and this result is not yet formalized in Lean.

[Exact domain, proof, actual replies, and complete replay](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/normal_universal/README.md)

## Complete seventh-move continuations

A new controller covers every nonwinning `X7` containing `{1,93,120}`, against `O6={0,4,33,62,91,124}`, with cell 31 empty. All **6,913,330** such positions have permanent ordinary defense by **O8**. The exact domain excludes ten genuine X wins. Its complete composition gate checks the root partition, **518,100** forced-reply exchanges, every one of **4,710** direct collision certificates for X8=31, and actual response-interface calls.

A second extension covers **482,128** conditional seventh-move positions with X containing `{1,120}` and at least one of `{3,94}`: **7,520** outside-four roots after O blocks the hole, **eight** endpoint blocks, and **474,600** X31 positions, including all 96 current-four roots. The bounds are **O9** for the first domain and **O8** for the other two. Checked line-and-slice automorphisms supply both virtual completions, including the order-four transport for marker 94. All later endpoint interceptions are covered. The complete inner controller now checks all **96** literal collision certificates and **10,560** actual source lookups and changes in reply order. Its strengthened full extension replay and independent audit passed; there are no remaining exclusions in this inner domain.

Both extensions use the freshly verified universal H8 family above as an explicit dependency. Their default gates check their complete new geometry, data, composition, and actual adapters; `--full-source` additionally reruns the universal source. Both default extension gates passed, as did independent timing and transport audits. The shared verification script runs the universal source before these extensions. These are conditional results with no new empty-board or Lean-formalization claim.

[Seventh-move theorem and complete replay](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/normal_seventh/README.md) · [3-or-94 domains, strategy, and replay](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/three_or94/README.md)

## Complete both-inner and forced-hole93 continuations

With `X7` containing `{1,31,93,120}`, `O6={0,4,33,62,91,124}`, and any three further X marks, all **246,905** positions now have a direct **O7** reply establishing permanent defense. This includes every one of the **56** current fours, with no exclusions or deferred books. The complete packaged replay passed: exact local games for **4,881** original supports, a fresh crossing matching at every position, and **68** actual-interface checks. Its proof data total **387,560 compressed bytes**. The theorem also covers the 25 auxiliary roots unreachable under one earlier opening policy.

A separate compact proof closes all **448** normal seventh-move parents whose unique four has hole93, with X containing `{1,120}` and the same O6. **O7=93** leads to an actual O win or permanent defense by **O8**. The **4,664-byte** archive supplies **444** distinct literal certificates; full replay checks every certificate and all **49,728** actual X8 responses, including **48,840** immediate O wins. The 444 free31 roots and four already-occupied31 roots reuse the same terminal sets in different move orders. The full package gate and independent domain/timing audit passed.

Both verifiers are standalone and included in the shared verification script. These remain conditional position theorems, with no new empty-board or Lean-formalization claim.

[Both-inner exact domain and full replay](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/both_inner/README.md) · [Forced-hole93 controller and full replay](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/endpoint93/README.md)

## Complete forced fifth reply at 121

From `X5={1,120,122,123,124}`, `O4={4,33,62,91}`, the forced reply **O5=121** now gives an ordinary nonlosing continuation against **every later legal X move**, reaching permanent defense by **O9**. This closes another of the 32 initial four-threat cases, alongside the separate reset results at 0 and 124 above.

The self-contained proof has five complete response families totaling **246,790** positions: **246,781** direct O8 defenses and **nine** complete O9 books with **981** later replies. No table entry is unresolved or excluded. The ordinary prefix proof checks all **12,995** ordered X6/X7 histories and binds their **1,442,445** possible X8 continuations to those complete tables.

The full public gate passed in **44.693 seconds**, including exact local minimax, a fresh crossing-line matching for every direct and later entry, all deferred-book bindings, and **223** actual interface executions. A separate audit checked the complete colex indexing and ordinary reply timing. The archive and coverage inputs total **360,342 compressed bytes**. The shared verification script includes the gate; the complete Lean-and-Python shell gate was not run because the Lean toolchain is unavailable. This is a conditional fifth-move strategy and is not yet formalized in Lean.

[Exact root, ordinary controller, proof data, and replay](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/forced_fifth121/README.md)

## Continuation with X at the center

A second complete strategy starts from `X5={14,29,62,98,113}, O5={4,41,72,81,112}`. It covers all **115** sixth X moves and every later legal continuation, reaching an O win or permanent defense by round ten.

The independent replay checks **696,080** nonwinning table positions, **1,647** complete later response books, the 31/93 collision book, and all **12,995** X6/X7 histories. Every early interception is handled. This result starts from the displayed five-round position; forcing such a position from the center opening remains unresolved.

[Five-round center strategy and replay](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/center_five/README.md)

## Complete center-fork continuation at 102

A new conditional family covers **108** post-X8 positions with fixed X core `{2,22,27,42,52,62,101}`, O7=`{0,4,21,41,61,72,81}`, and any eighth X mark outside the occupied cells and `{77,82,102}`. **O8=102** blocks the fork and gives a permanent full-board defense by **O12** against every later legal X move.

The standalone archive replay passed: **215,819** auxiliary entries, **429** complete later response books, **5,994** ninth-move positions, all **641,358** X10 continuations, and **535** changes in O reply order. Every direct handoff uses a fresh matching; all local games and later books are checked exactly. The two genuinely winning auxiliary entries are proved unreachable by the ordinary controller. Both the frozen raw proof and the packaged proof passed independently.

This result supplies no earlier opening controller and is not yet formalized in Lean. Its verifier is included in `ordinary-5x5x5/verify.sh`; the complete Lean-and-Python shell gate was not run here because the Lean toolchain is unavailable.

[Exact family, proof data, and replay](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/center_fork102/README.md)

## Three additional complete position families

The new compact proof covers fixed X sets `{1,93,120,121}` and `{1,93,120,122}`, with O7=`{0,4,31,33,62,91,124}` and any four additional X marks. Each family has **6,672,864 nonwinning positions**, all with a legal permanent O8 defense. Its only 12 omissions are independently regenerated positions where X has already won.

The two compressed support inputs total **947,160 bytes**. Every replay solves all local games, reconstructs the crossing graphs from the original masks, derives exact Hall inequalities, and rebuilds the complete coverage union in a fresh decision diagram. It reads no coverage array or saved decision diagram. The exact complements were also compared with the earlier independent exhaustive matching replays. Resource exhaustion rejects verification.

These are conditional position theorems. The pair-1,121 opening guards are now supplied by the second two-round strategy; earlier controllers for the other families remain unresolved.

[Compact proof, exact scope, and fresh replay](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/normal_expansion/README.md)

A third family fixes X at `{59,93,107,120}` with the same O7 marks. Every one of its **6,672,862 nonwinning positions** has a permanent O8 defense; exactly **14** geometric X wins are excluded. Its **44,681** support rows occupy **533,370 compressed bytes**. The new independent checker starts with an empty coverage bitmap, reconstructs the complete support union, and proves exact equality of the complement with the winning family. A separate audit compared its Hall predicates with fresh matchings on every nonwinning table position.

[Further complete family](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/normal_diverse/README.md) · [Fresh support-union checker](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/support_union/README.md)

## Complete transferred family and delayed counters

The fixed-32 family `X={1,32,93,120}` with the same O7 marks is now complete: **6,672,864 nonwinning positions**, with exactly **12** geometric X-win exclusions. Its **48,201** support rows occupy **518,215 compressed bytes**. The fresh support-union replay passes, and an independent exhaustive audit agrees with fresh crossing matchings on every nonwinning position. This closes the late-position family whose earlier frozen transfer experiment left 59,194 gaps. The frozen experiment remains a valid measurement of its smaller pool; an earlier opening controller is still required.

[Complete fixed-32 family and replay](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/normal_transfer/README.md)

A new ordinary continuation covers **3,832 exact positions after O7**, with no restriction on later X play. For the main **3,780** roots, X7 contains `{1,93,121}` and O7 is `{0,31,33,62,91,124,h}`, where h has blocked an outside four and cells 4 and 120 remain free. Two verified Maker–Breaker completions allow either endpoint interception and every subsequent forced block. O wins or reaches a permanent defense by **round 10**. The four roots with h=120 and 48 roots with X already at 120 have complete defenses by round 8.

The replay independently regenerates every root and source binding, checks the 48 collision certificates, reconstructs the unchanged pair-1,121 source family, and checks a geometric forced-block bound in place of the former **5,461,512** five-line census. A constructive adapter implements the strategy without treating virtual O wins as real wins. These remain conditional seventh-round strategies; no earlier opening claim is made.

[Delayed-counter theorem, exact domains, and replay](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/delayed_counter/README.md)

## Two more complete eighth-round families

The fixed X sets `{7,65,93,120}` and `{7,93,117,120}`, with O7=`{0,4,31,33,62,91,124}` and any four further X marks, each have **6,672,862 nonwinning positions** with permanent O8 defenses. Each exact complement consists of **14** geometric X wins. The domains can overlap; these per-family counts are not added as a count of distinct positions.

The two proof archives contain **44,288** and **39,923** original support rows and total **953,449 compressed bytes**. Every local game passes exact replay; exhaustive audits agree with fresh crossing matchings on every nonwinning position; and separate support-only reconstructions prove the exact winning complements. Both families have zero unresolved positions and zero deferred response books. Earlier opening reachability remains unproved.

[Complete fixed-seven families and replay](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/normal_seven/README.md)

## Complete continuation before the sixth O reply

For `X6` containing `{1,93,121}`, `O5={0,31,33,62,124}`, and cell 91 free, all **253,460** positions now have ordinary nonlosing continuations. O wins or reaches a permanent full-board defense by **round 10**, against every later legal X move.

The same controller covers all **7,160,237 nonwinning X7 positions** containing `{1,93,121}` against `O6={0,31,33,62,91,124}`. Its exact eight-position complement consists of genuine X wins, which are unreachable from the stated safe earlier roots. A new **6,441-position** direct table handles both reserved endpoints, and **32** collision certificates close every first-block interception at 91.

The default replay checks fresh matchings for all new table entries, all **3,616** first-block responses, complete delayed-counter dependencies, and a fresh native enumeration of all sixth- and seventh-move routes. The package is 50,016 bytes and includes a constructive response interface. The earlier 33, 91, and conditional 124 branches are completed below. These constituents now compose into the second two-round defense.

[Exact domains, strategy, and complete replay](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/six_121/README.md)

## Complete early-33 ordinary continuation

The interception at 33 is now closed from every `X5={1,33,93,121,a}`, `O4={0,31,62,124}` position. All **117** legal choices of a have an ordinary nonlosing continuation, with an O win or permanent full-board defense by **round 8**.

The complete replay checks **253,427 direct seventh-round handoffs**, **32 complete eighth-round books with 3,552 replies**, and all **1,520,415** X5/X6/X7 histories. Every direct entry is checked both by exact Hall conditions and a fresh crossing matching. There are no winning-position exclusions or unresolved entries. The seven compressed proof inputs total **425,530 bytes** and contain **6,430** original support rows.

A constructive interface returns actual O moves and transports certificates back to the played orientation. A separate audit checked all **7,104** transformed later replies. The default gate passed in full. This closes the early-33 branch and is used by the completed pair-1,121 two-round composition. The empty-board outcome remains unresolved. The proof is not yet formalized in Lean.

[Exact domains, ordinary controller, and complete replay](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/early33_121/README.md)

## What closes the two-round continuation

The ordinary reply at O3 is 91 unless X has just occupied it, in which case O plays 4. Four independently verified controllers cover the resulting positions: the generic fourth-move family, its endpoint complement, the broad early-91 family, and the exceptional reply X4=31.

The new broad early-91 certificate checks **21,271,078 nonwinning table positions**, **37 genuine X-win exclusions**, all deferred response books, and **179,408,970 ordered X4/X5/X6/X7 histories**. Its controller verifies forced blocks, O counterthreats, and the actual replies after moves occur in a different order. The exclusions are proved unreachable along the controller's ordinary-game play.

The certificate archive is stored in 13 ordered parts. The verifier checks each part and the reassembled archive before replaying the proof.

## Logical reductions in this update

Two exact arguments substantially reduce repeated checking without changing the scope of the two-round theorem.

- **Sparse threats and symbolic routing:** replace 1,007,630 explicitly enumerated core/prefix positions with 185 exceptional positions and 27 symbolic priority families. Only extensions that can complete four X marks on a live line need individual threat handling. The reduced and original exhaustive controllers agree on every count, including all 179,408,970 covered histories.
- **Component Hall conditions:** replace 6,672,864 fresh position matchings in the normal eighth-round table with 39,966 template matchings and exact cardinality tests. Contract the mandatory cells, split the remaining incidence graph into components, and check `|E intersect N(S)| <= |N(S)| - 2|S|`. All 6,672,864 nonwinning entries were independently compared with the original matcher, with exact agreement. Large components fall back to fresh matching.
- **Concrete small example:** four inequalities on four disjoint triples certify 886 variable quadruples at once.

The full two-round default replay passes with these reductions enabled. Independent exhaustive routing, Hall-oracle, and small residual-game comparisons also pass. The local-game dominance prototype is retained as an optional research tool; it is not the production local-game verifier.

[Proofs, counts, and reproduction](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/LOGICAL-REDUCTIONS.md)

These reductions do not supply the missing strategy from arbitrary openings. They are not yet formalized in Lean.

## Further logical strategy extensions

This update adds general arguments and small certificates, while retaining the unresolved empty-board scope.

- **Exact local repair:** after a CLEAN position, the fork graph has maximum degree two. Without an immediate four, a cleaning reply exists exactly when its nonisolated part is one path of at most three edges. Anticipatory replies are intersections of sets containing at most seven cells; at most eight local witnesses certify failure.
- **Compact permanent defense:** O8=57 defends 110 choices of one variable X cell and one isolated position. Twenty alternating-path matching computations and a 4,421-byte certificate replace separate continuation searches.
- **Center/corner reserve:** all 123 second X moves permit one O reply elsewhere while protecting the 72 attached lines. The opposite-corner continuation leaves 7–13 spare core cells. Joint control of the central rays and outside axes remains necessary.
- **Nonplanar local defenses:** twelve-cell Q3 components protect eight full lines. Among the 96 noncentral lines, the complete catalogue has 306 nonplanar systems in eleven symmetry orbits. No full-board handoff was obtained from these components.
- **Historical transfer measurement:** the frozen 55,584-domain pool covers 6,613,670 positions and leaves 59,194 pool omissions. The [complete fixed-32 family](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/normal_transfer/README.md) now closes all 6,672,864 nonwinning positions with a larger certificate. The old measurement remains reproducible; those omissions are not current unresolved positions.

Explicit ordinary counterexamples show that the ranked-triple rule, two-step cleanliness, and a central chase interrupted only by immediate fours do not establish the required opening strategy. Those counterexamples start from particular legal prefixes; they do not give X a forced win from the empty board.

The small independent checks and the geometric catalogue regeneration pass:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/verify.py
python3 -B ordinary-5x5x5/strategy_extensions/forcing_q3.py --regenerate-catalogue
```

The optional transfer replay regenerates every domain from compact repository inputs, rechecks its local game, and rebuilds the capped decision diagram. All regenerated domain hashes match the frozen coverage inputs. These additions are not yet formalized in Lean.

[Arguments, certificates, exact scope, and reproduction](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/strategy_extensions/README.md)

## Arbitrary second moves and smaller local proofs

The [new opening-prefix proof](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/opening_closure_prefix.md) admits every one of the 123 second X moves after `X1=1,O1=62`. A checked involution normalizes them to 119 choices with the same legal O2 reply. Sixteen symbolic patterns cover 13,923 early interception histories. Incidence arguments classify the entire 273,819-position main X5 family into three quiet diagonal classes, 32 immediate-four exceptions, and 64 transversals meeting every remaining body diagonal. The two side families each have exactly 28 four exceptions. The forced blocks and transversals leave every other live line with at most two X marks.

Two [eight-cell local defenses](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/strategy_extensions/center_global_dense.md) protect six lines by one reply followed by three disjoint pairs. There are 840 geometric instances, including 168 that avoid their plane center. The optional planar census checks the claimed small-support bounds.

The [global component analysis](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/strategy_extensions/global_kernel.md) gives weighted cell bounds and rejects one specified tight round-five cover by checking 4,096 geometrically forced placements. Its catalogue includes central carriers and non-grid Q3/K3,3/prism realizations. This is an obstruction only to the listed disjoint-component method.

A [conditional 24-cell ordinary core game](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/strategy_extensions/center_global_counter.md) becomes O-nonlosing when O's actual counterthreats are retained. Exact local replay also classifies all 4,096 antipodal-pair subsets by symmetry and monotonicity: at most two body pairs can be protected, while the nine central axis/face rays require another mechanism. The default geometric audit accounts for all 109 lines in a balanced legal witness. A separate small replay refutes the proposed fixed-axis completion-pass promise.

Verification passed:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/verify.py
python3 -B ordinary-5x5x5/strategy_extensions/center_global_dense.py --planar-census
python3 -B ordinary-5x5x5/strategy_extensions/center_global_counter.py --central-pairs
python3 -B ordinary-5x5x5/strategy_extensions/center_global_pass.py
```

Independent review checked the prefix domains, ordinary recursion, full residual geometry, and component-count obstruction. **The enlarged opening families still need permanent defenses. The empty-board game is unresolved, and these additions are not yet formalized in Lean.** The concurrent six-round pair-1,121 continuation and all earlier certificates are preserved.

## Early-124 and opposite-corner opening guards

The pair-1,121 plan now has two further complete ordinary defenses:

- **All 118 early-124 roots:** from `X4={1,121,124,a}, O3={0,31,62}`, with cell 120 free, O4=120 leads to an O win or permanent defense by **O8** against every subsequent legal X move. The default replay checks **772,466** table positions, **40** full later books with **4,440** replies, **48** collision certificates, the complete normal-family dependency, and **1,587,690** ordered X4/X5/X6 histories. A separate audit replayed the first-block retimings and corner transports.
- **The opposite-corner root:** from `X4={0,1,121,124}, O4={4,31,62,120}`, O wins or establishes permanent defense by **O7**. Its **12,882** direct table entries have no exclusions or deferred books. All **13,455** X5/X6 histories and **38,985** remaining X7 continuations are checked independently. The compressed inputs total **26,664 bytes**.

The early-124 theorem excludes its original `a=120` root. The completed two-round controller avoids that root by changing the third-reply order and using the opposite-corner guard. With the early-91 constituent below, the pair-1,121 composition is complete. **The empty-board outcome remains open.** These certificates are not yet formalized in Lean.

[Early-124 controller and replay](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/early124_121/README.md) · [Opposite-corner controller and replay](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/opposite_121/README.md)

## Complete early-91 constituent and two-round composition

Before O6, let X6 contain `{1,91,93,121}` and any two additional legal marks, with `O5={0,31,33,62,124}`. Every one of these **6,670** roots now has an unrestricted ordinary continuation through **O8**.

The full replay checks **265,176** direct handoffs, **336** carrier routes, **40** full eighth-round books containing **4,440** actual replies, and all **753,710** X6/X7 histories. It also checks all **17,760** transformed book-adapter replies. The one genuine X-winning table entry is proved unreachable under the controller. No required entries remain unresolved. The nine compressed proof inputs total **490,531 bytes**.

The new two-round composition routes its **14,399** third/fourth histories to **14,042** normal arrivals, **355** early-124 arrivals, and **two** opposite-corner arrivals. The normal branch reaches exactly **117** early-33 roots or the partition of **260,130** X6 sets into **253,460** six-round roots and **6,670** early-91 roots. Its default command replays all five constituent defenses and their dependencies before reporting success. The constructive controller returns actual O moves and transports its final certificates to the played orientation.

[Early-91 proof and replay](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/early91_121/README.md) · [Complete two-round composition](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/two_round_121/README.md)

## Why five is harder than six

The completed six-cube proof reaches permanent local defenses after two or three rounds across all openings. On the five-cube, five-cell lines share much less space: 109 lines occupy 125 cells, and 13 lines meet at the center. The proved five-slice capacity obstruction prevents any such handoff before round six; X owning the center pushes the earliest possible handoff to round seven. O must therefore survive and control substantially more opening play before that method becomes available.

The PR also retains the unrestricted eleven-move defense, sharp handoff bounds, earlier complete ordinary continuations, and the Lean symmetry reduction to six opening classes. Their exact scopes are documented separately.

## Verification

The complete default replays pass:

```sh
python3 -B ordinary-5x5x5/corner_prefix/verify.py
python3 -B ordinary-5x5x5/alternate_corner_normal/verify.py
python3 -B ordinary-5x5x5/two_round/verify.py
python3 -B ordinary-5x5x5/center_five/verify.py
python3 -B ordinary-5x5x5/center_fork102/verify.py
python3 -B ordinary-5x5x5/forced_fifth121/verify.py
python3 -B ordinary-5x5x5/forced_fifth_clean/verify.py
python3 -B ordinary-5x5x5/normal_expansion/verify.py
python3 -B ordinary-5x5x5/normal_diverse/verify.py
python3 -B ordinary-5x5x5/normal_transfer/verify.py
python3 -B ordinary-5x5x5/normal_seven/verify.py
python3 -B ordinary-5x5x5/normal_universal/verify.py
python3 -B ordinary-5x5x5/normal_companion/verify.py
python3 -B ordinary-5x5x5/normal_seventh/verify.py
python3 -B ordinary-5x5x5/inner_seventh/verify.py
python3 -B ordinary-5x5x5/normal_six/verify.py
python3 -B ordinary-5x5x5/corner_normal/verify.py
python3 -B ordinary-5x5x5/both_inner/verify.py
python3 -B ordinary-5x5x5/endpoint93/verify.py
python3 -B ordinary-5x5x5/three_or94/verify.py
python3 -B ordinary-5x5x5/delayed_counter/verify.py
python3 -B ordinary-5x5x5/six_121/verify.py
python3 -B ordinary-5x5x5/early33_121/verify.py
python3 -B ordinary-5x5x5/early124_121/verify.py
python3 -B ordinary-5x5x5/opposite_121/verify.py
python3 -B ordinary-5x5x5/early91_121/verify.py
python3 -B ordinary-5x5x5/two_round_121/verify.py
```

The two-round command checks every constituent certificate before checking its opening composition. The center command checks all nine tables, the collision book, and the full controller. Local games are recomputed from their rules. The shared bulk checker validates every table entry against exact component Hall conditions, with a fresh-matching fallback and an exhaustive comparison mode; the unchanged center-five checker uses fresh matching. Deferred books enumerate all legal X replies. The independent replay does not call the discovery solver.

The new large response books use Python and C++20 and **are not yet formalized in Lean**. The existing Lean portion has its own build target. The complete project verification entry point is `ordinary-5x5x5/verify.sh`.


## Second endpoint predecessor and quiet setup exchange

Commit `42b50dda66807ed9f1ee81fe979742b9d698118b` adds two independently checked logical continuations.

- The entire four-round root `X4={1,4,120,123}`, `O4={0,33,62,91}` is defended through O10. A plane argument allows at most two exterior forced blocks. The 10,057-byte source contains 158 allocations for 779 permanent handoffs, with local games of at most 17 cells. Independent replay also checks all 12,995 ordered X6/X7 histories and both delayed blocking stages.
- A move-order exchange reuses the completed normal and forced-fifth controllers around quiet setup. It binds 2,622 complete six-X positions, including 342 early X124 star-fours, and closes every delayed setup where the second corner remains free, without new response tables. Actual source calls and literal handoffs are independently checked.
- The partial setup adapter explicitly retains 259,746 quiet early interceptions, 16 early nonstar fours, and 762 delayed interception positions. These are open obligations, not certificates of an X win. Large source theorems are explicit prior dependencies of the small exchange gate.

All 45 logical and small-continuation gates passed in a fresh combined replay. All 32 main forced-fifth roots remain complete. The empty-board game and the general quiet opening are still unresolved. These additions are Python certificates and mathematical arguments, not Lean formalizations.


## Uniform screened counter setup for every quiet main root

Commit `b0a11e1e49ad945ad7cf66039a0b452bd7341c79` proves one geometric setup for all **273,787 quiet main X5 positions**, including all 64 body-diagonal transversals. Six mixed-vertex forks have disjoint seven-cell supports; at least two usable forks avoid X and its only possible triple line. O creates a counter by O7, even if one exterior forced block intervenes.

A separated-star lemma proves that a quiet six-X state has at most two triples. There are at most two candidate endpoints that could create a current four or a next-move double-four. O can therefore choose the counter so **both virtual completions pass that tactical screen**. After an exterior block, the same next-fork exclusion follows from the number of marks outside the blocked line.

The two independent gates passed. They use board incidences, 14,688 reconstructed two-triple carrier witnesses, 382 symbolic delayed frames, and actual-turn fixtures; they do not enumerate the arbitrary three-mark fifth-move set or call a discovery solver. The original selector's losing endpoint is retained as an explicit regression and is repaired by the screened selector. These checks join the 45 previously passing logical/small-continuation gates.

**Permanent Maker–Breaker defenses for the returned virtual states are still required.** The interface stops at that explicit obligation. Neither the tactical screen nor the finite check is claimed to solve the quiet opening or the empty-board game. No new Lean theorem is claimed.


### All sixteen early-corner nonstar fours are complete

Commit `da9d97fdfa51c621329a6b415c67f3f915481168` closes every nonstar four created by early X6=124 after O5=0. Geometry reduces this domain to four corner carriers and four holes per carrier. O6 blocks the unique four; every legal X7 then reaches a permanent defense at O7. Eight canonical source books and checked x/y reflection cover all 16 roots and all 1,808 next-X positions. Their 17,591-byte data contains 329 planar allocations, with local supports of at most 18 cells. Projection of existing defenses and small local repairs avoided any additional ordinary search round.

The complete source gate passed independently, and the integrated quiet-setup controller passed its actual move-interface checks, including all 16 new handoffs and later replies. The extension verifier now includes this package. The setup adapter's remaining domains are 259,746 quiet early interceptions and 762 delayed interceptions; the empty-board game is still unresolved, and these additions are not yet Lean formalizations.


## Complete larger corner continuation

Commit `e25b0c8815c5104158e27031ea9671ff8bbd3f1f` adds [the complete larger-corner controller](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/alternate_corner_normal/README.md). From every nonwinning X7 containing `{19,100,120}`, with O6=`{0,4,33,62,91,124}`, O wins or establishes permanent defense by O12. This covers all **7,160,125** stated roots, with exactly 120 genuine X-win exclusions.

The two pure O8 sources each defend 6,672,754 positions; a 6,441-position both-inner source and 393 literal collision guards complete the ordinary composition. The final split-container default gate passed in 191.391 seconds: **78,251 original allocations and 13,351,949 actual source positions**, each with exact Hall conditions and a freshly reconstructed matching. It also rechecks all 22,420 current-four bindings, the five-line delay bound, and actual move-policy interfaces. Nine parts of at most 2 MiB reconstruct one exact, hash-bound archive.

The package is included in `ordinary-5x5x5/verify.sh`. The tested standalone gate is an independent Python/C++ finite proof; the full Lean build was not run in this environment. This result supplies the stated late-position family. Earlier opening routing and the empty-board outcome remain separate obligations.


## Complete both-corner fifth-move branch

Commit `ddf9d63196b578e2399e93a60e3b08d8cdf34cca` adds [the complete both-corner prefix](https://github.com/vltanh/lean4-tic-tac-toe/blob/ddf9d63196b578e2399e93a60e3b08d8cdf34cca/ordinary-5x5x5/corner_prefix/README.md). For every legal fifth mark `t` in X5=`{0,1,120,124,t}`, with O4=`{4,33,62,91}`, the controller handles every subsequent ordinary X move and obtains an actual O win or permanent defense by **O10**. All **117** initial positions are covered, with no unresolved branches.

The new early-interception source has 232,441 direct quiet handoffs and 1,690 forced-block parents. Its 94,285 post-block source positions consist of 94,251 direct O9 defenses and 34 exact bindings to 17 final O10 books, covering all 1,819 replies. Five genuine X wins in the abstract main source are proved unreachable from the actual prefix. Checked geometric pullbacks, guarded collisions, and exact block/setup retimings connect these sources to the existing complete corner continuation.

The packaged default gate passed in **518.159 seconds**, including its complete dependency gate. It independently rechecks all **17,098 original allocations**, fresh Hall conditions and actual matchings for every direct source entry, all **184,210** forced-block bindings, and **44,283** actual move-interface calls. The new 665,446-byte archive is hash-bound; the default command is included in `ordinary-5x5x5/verify.sh`.

These are independently checked Python/C++ certificates, not new Lean theorems. Earlier opening coverage and the empty-board outcome remain open; the full Lean build was not run here.


### Geometric delay proof, complete quiet roots, and source transfers

Commit `994f1ead93c1e0c2288478f0112d8d234d2287a3` replaces the larger corner continuation's 5,461,512-case five-line census with 78 direction checks. Three historical four-rich carriers would need at least ten X marks: at nine marks they would form a triangle in a plane that has only two surviving carriers. A checked symmetry transports this argument to the full 7,160,125-position corner family, improving its bound from O12 to O10. All archive parts, source declarations and member hashes remain unchanged.

Two literal covers (1,723 bytes), unused-cell monotonicity and x/y symmetry now close nine complete quiet fifth-move roots. Their gate checks all 1,035 X6 branches and all 1,017 later replies in the immediate permanent defenses. The quiet-setup controller now uses these nine cases and the previously completed sixteen early nonstar roots; its remaining early quiet domain has 259,737 positions, with 762 delayed interceptions also unresolved.

The new counter-composition theorem permits complete ordinary nonloss sources: virtual O cannot win before the counter makes every virtual mark real. The inner body-diagonal source is complete by exact companion transport, checking the small complement of the source domain instead of enumerating 6,913,340 starting sets. A separate outer-source selector always finds a valid virtual input, but the five newly live outer carriers still need a defensive repair. The 119-root endpoint reduction also remains conditional on its eight source families.

The independent new gates and actual move-interface checks passed. Large completed source archives are explicit prior dependencies and were not rerun for these logical changes. The concurrent larger-corner and 117 both-corner results are preserved. The extension runner now contains 54 small checks. The empty-board game remains unresolved, and these additions are not yet Lean formalizations. See [CURRENT_FRONTIER.md](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/ordinary-five-cube/ordinary-5x5x5/CURRENT_FRONTIER.md) for the exact completed and open domains.

