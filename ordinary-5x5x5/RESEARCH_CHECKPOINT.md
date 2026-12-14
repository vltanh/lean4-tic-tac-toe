# Research checkpoint and reconstruction

**Current reconstruction:** the [initially-owned-0 package](initial0_prefix/README.md)
has now passed a fresh full source and ordinary-prefix replay. All 6,783
stated fifth roots are complete through O10. The [new cumulative census](strategy_extensions/initial0_prefix_reuse.md)
checks 41,821 fifth roots, 45,124 fourth roots, and sixteen third roots.
The interrupted-run details below are historical and are not proof premises
for this reconstructed package. The empty-board outcome remains open.

**Subsequent opening work:** the [known-source union](strategy_extensions/opening_known_sources.md)
retains the reconstructed prefix and completed endpoint roots, then adds
562 entries into other already completed theorems. It has 45,688 fourth
roots and 269 thirds. The [new 24/45 proof](fourth_24_45/README.md) closes
four additional fourth roots by O9 and four thirds through O10, for a
combined inventory of 45,692 fourth roots and 273 thirds. Its main, later,
corner, and collision sources all receive fresh certificate replay. These
are exact conditional domains, not fractions of an empty-board solution.
The [latest merged gate](strategy_extensions/opening_frontier_union.md)
also preserves the concurrent 118-root uniform endpoint theorem. After
removing overlaps, the complete union has 45,806 fourth roots and 274 thirds.
The endpoint value a=0 remains open.

**The ordinary 5 x 5 x 5 empty-board game remains open. No complete first-move class is claimed.** This note preserves the state of unpublished work after the execution workspace went offline. It is not an additional proof package and does not change the completed results in [CURRENT_FRONTIER.md](CURRENT_FRONTIER.md).

The latest completed code publication before this note is commit `79c270b46fa1bb288e20dc4cacfe6fffefbcafb7`. It adds the verified outer/startup reuse: 13,094 quiet early interceptions and 22 additional delayed interceptions, all through O8. The public quiet-setup residual remains **246,643 quiet early and 740 delayed positions**. Unpublished improvements below have not been integrated into that public count.

## 1. Initial-X0 prefix: source complete, packaged replay unconfirmed

The intended prefix domain is all 6,783 quiet physical X5 sets containing `{0,1,120}`, with cell 124 free, O4=`{4,33,62,91}`, and O5 not yet played. The intended ordinary bound is O10.

The independent mixed-source gate completed successfully in **113.0914801050094 seconds** before the outage. Its exact canonical source is:

- X7 contains `{19,24,120,124}`.
- O6 is `{0,4,33,62,91,100}`.
- 246,801 direct H7 certificates, using 6,780 original allocation rows.
- 101 remaining parents bind to complete H8 response families.
- Three genuine X-winning auxiliary entries are separately identified.
- No unbound source entry remains.

The five complete H8 reserves use forced O7 holes 16, 17, 48, 94, and 96. Their full source domains contain 111, 111, 6,216, 111, and 6,216 positions respectively: **12,765 positions** in total. The mixed gate freshly checked local games, Hall conditions, position matchings, and all **11,211 actual H8 responses** of the 101 deferred parents.

The local combined release is `exploration/initial0_small/outer.release.json`; it binds the parent and all five helper JSON/coverage pairs. The independent replay is `exploration/initial0_outer_verify.py`, with log `exploration/initial0_outer_verified.log`. An initial run stopped on a missing geometry helper after its local-game phase; that helper was repaired, the domains were preflighted, and the entire gate was rerun successfully. The successful gate's native checker SHA256 is:

```text
28631f4b970ebc9e827089f0a32a7af36c15018711605dd7e906faf9019da50d
```

The prepared public package is `ordinary-5x5x5/initial0_prefix/`. Its eight files include a 451,957-byte archive and **8,394 original allocations**, including the separate complete 6,441-position startup source. These files were frozen before the default full public source/dependency/composition replay began.

**That public replay is unconfirmed.** The execution transport disconnected while session 89251 was active. Do not claim or publish the full prefix as verified until the complete report and its file hashes have been inspected, or the full gate has been rerun.

Restored-workspace artifacts:

- `ordinary-5x5x5/components/initial0_prefix_gate_snapshot.json`
- `ordinary-5x5x5/components/initial0_prefix_public_replay.log`
- `ordinary-5x5x5/components/initial0_prefix_public_report.json`
- `ordinary-5x5x5/components/release_initial0_prefix.py`

The release script rejects a missing/incomplete report or changed hashes. The default full command is:

```sh
python3 -B ordinary-5x5x5/initial0_prefix/verify.py
```

The final package archive/snapshot digests were saved locally but were not returned before the outage. They must be read from the restored workspace; no digest is inferred here.

## 2. Row-blocking route: exact reduction, sources in progress

After actual O5=`{0,4,33,62,91}`, the row-blocking route handles X6 containing `{1,120,124}` by selecting the first free cell among 121 and 122. The third row cell 123 is unnecessary on the guarded quiet and delayed domains. Geometry and independent timing audits passed.

The current public residual splits as follows:

| Route | Quiet early roots still pending publicly | Delayed roots still pending publicly |
|---|---:|---:|
| O6=121 | 240,426 | 728 |
| O6=122 | 6,217 | 12 |

These are a partition of the public residual, not completed-source claims.

### Fallback O6=122

Canonical source: X7 contains `{1,120,121,124}`; O6=`{0,4,33,62,91,122}`. It has 246,905 raw entries, no X-win exclusions, and 48 current-four parents.

All **48 post-block H8 reserves, totaling 5,328 positions**, passed a fresh independent local-game/Hall/matching gate. All 32 delayed q122 roots also passed **3,552 actual response calls**; these include the 12 publicly pending delayed roots. The report is `adversarial/row124_q122_post_verified.json`, with replay time 16.001 seconds. This result is not yet integrated into the published controller.

The quiet H7 table is unfinished. Last observed JSON metadata showed 239,651 entries in `adversarial/row124_sources/` and 239,792 in `adversarial/row124_q122_peer/`. These overlap and must not be added. Check JSON/coverage consistency after restoring execution, then rebuild the union from original allocation rows. Both isolated quiet UNKNOWN samples have independently checked repairs in `adversarial/row124_sources/q122.hard.json`.

Resume the two disjoint search partitions from the repository root:

```sh
python3 -B -u adversarial/row124_source.py q122 fill --parity 0 --seconds 180 --seed 124132

ROW124_DEST="$PWD/adversarial/row124_q122_peer" \
python3 -B -u adversarial/row124_source.py q122 fill --parity 1 --seconds 180 --seed 224132
```

After both quiet partitions close, stop writers, run canonical `q122 merge`, and use `adversarial/build_row124_q122.py`. The draft public package is `ordinary-5x5x5/row124_q122/`; its manifest remains pending. Its prepared full gate includes all 727,833 next-X histories from the 6,441 raw quiet early roots, all deferred responses, and the 32 delayed roots. The draft domain/timing adapter passed an independent audit.

### Primary O6=121

Canonical source: X7 contains `{1,120,124}`; O6=`{0,4,33,62,91,121}`. Its raw domain has 7,160,245 entries, ten genuine X wins, and 4,780 current-four parents.

All **54 quiet immediate-fork positions** have complete defenses: 51 direct checked H7 certificates and three complete H8 books with 333 freshly verified positions. These are stored under `exploration/row124_primary/forks.json` and `exploration/row124_primary/fork_books/`.

Main quiet discovery remains incomplete. The last observed root log exceeded 4,002,967 covered entries; the last confirmed immutable root snapshot at handoff was `positive_snapshot08.json`, with 3,822,779 entries. Inspect later snapshots before resuming. The independent odd-index peer's last visible log reached 3,946,775 entries after 122/122 positive queries; its final immutable snapshot could not be confirmed. These are overlapping discovery counts, not a source proof.

Work locations and ownership:

- Root even-index discovery: `exploration/row124_primary.py`, `exploration/row124_primary_queue.py`, data in `exploration/row124_primary/`.
- Independent odd-index peer: `winning_attack/row121_peer/run.py` and `queue.py`. If `positive_snapshot01.json` is absent, rerun stage 1; it rebuilds from saved original rows, not an incoming bitmap.
- The 340 primary forced-postblock frames: `ordinary-5x5x5/components/row124_postblock/`. These contain 281,940 H8 positions. The last checkpoint had 186,773 candidate-covered entries and 31 complete small frames; the complete source replay is still pending.

The two main workers exchange only original allocations and independently reconstruct their own coverage. Discovery workers use a 240 MiB soft RSS bound and a 512 MiB hard address-space bound. UNKNOWN remains an unproved obligation.

## 3. Restart order and publication boundary

1. Restore execution and inspect the frozen initial0 package report/snapshot first. If the full gate did not finish successfully, rerun it before release.
2. Finish and independently replay the q122 source and its actual adapter. Integrate its exact new early/delayed domains only after the complete gate passes.
3. Continue the q121 quiet partitions and forced-postblock families; bind every remaining parent to a complete response strategy before claiming the full row route.
4. Inspect the current remote branch and PR before publishing. Another contributor has also updated this branch; preserve any intervening changes.
5. Rebuild checkpoint unions from original allocation rows. Do not treat cached discovery bitmaps or partial query success as proof.

The paths in this note refer to unpublished restored-workspace artifacts, which are not supplied by this documentation commit. They are not reproducible public proof inputs yet. The published complete results remain those in CURRENT_FRONTIER.md.

No new Lean formalization or full Lean build is claimed. The empty-board outcome and earlier opening side branches remain unresolved.


## Recovery and subsequent logical results

The execution environment later became available with a new filesystem.
The published repository was restored from commit
`5e059e206c88d0704a7e49c170f5e3fb8a80d98e`.
The unpublished source files and partial search catalogs described above
were not present in that filesystem. Their successful checks remain
historical observations, not newly available public proof packages. The
initially-owned-0 prefix must not be marked complete from this note alone.

While native execution was unavailable, independent finite source
compositions established the [complete quiet predecessor family](strategy_extensions/quiet_fifth_predecessors.md)
and the [35,000-root fourth-move theorem](strategy_extensions/main_prefix_reuse.md).
The latter uses 34,642 completed fifth-move roots and also proves32
additional delayed continuations. Native Node subsequently reproduced its
entire logical report after the repository was restored.

These source-reuse results use only published premises. They do not depend
on the missing initial0 or q121/q122 discovery files.

## Seven additional complete fifth roots

The [seven-root package](seven_fifth_roots/README.md) was reconstructed from
new small response books and existing public normal sources. Its full
default pure replay passed all 898 new responses and 90,965 actual prefix
histories. It does not use any lost source catalog. The [extended opening
census](strategy_extensions/main_prefix_seven.md) now closes 34,649 fifth
roots and 35,014 fourth roots through O10. Four nearby fourth roots each
still need their X5=0 child; broader opening obligations remain.

## Reconstructed startup root and earlier symmetry reuse

The [small startup package](initial0_startup_small/README.md) is a new
complete proof for X5=`{0,1,24,104,120}` against the main O4, through O8.
It reconstructs 6,431 direct source positions and ten complete reserve
books, with a fresh full gate over all 6,441 source positions and every
physical setup history. This does not assert recovery of the older full
initially-owned-0 prefix archive.

The independent [O3 transport census](strategy_extensions/opening_symmetry_reuse.md)
adds 3,271 fourth roots to the pinned seven-prefix union, for 38,285. All
4,479,345 fifth histories and 476 third-child bindings are checked. Its
public gate reconstructs its source domain from scratch; no private
coverage list is trusted. The separate new startup root has not yet been
folded into that census.

## All eleven nearest single-child gaps closed

The [three-root corner package](initial0_corner_roots/README.md) passed its
full gate in 58.440 seconds, covering all 12,882 source positions, complete
interception/later books, and 38,985 physical prefixes through O8. With the
startup proof, all four remaining corner roots are complete. The new
[combined census](strategy_extensions/corner_prefix_reuse.md) folds them
into the earlier union: 34,653 fifth roots, 35,022 regular fourth roots,
and 38,293 after O3 transports. Every one of the 4,480,281 fifth histories
is checked. The original eleven single-child gaps are closed; the next
214 fourth roots each have two missing children. The empty-board game
and complete first-move classes remain unresolved.

## Complete outer-pair reconstruction

The new [outer-pair package](initial0_outer_pair/README.md) freshly proves
all 6,441 source positions and all 228 earlier fifth roots. Its default
source/composition gate checks 2,962,860 actual X6/X7 histories, with the
published normal-source theorem as an explicit premise. The [combined
census](strategy_extensions/outer_pair_prefix_reuse.md) now has 34,867
fifth roots and 38,503 fourth roots. Native and independent Python gates
agree on all 4,504,851 fifth histories and exact sets. The nearest 216
remaining fourth roots each lack only X5=0.

The partial positive discovery snapshots are preserved on the separate
`research/ordinary-five-cube-checkpoints` branch. They remain explicitly
partial records, superseded for the stated theorem by the complete new
package below. No lost archive is claimed to have been recovered.

## Complete initially-owned-zero reconstruction

The [new eight-file package](initial0_prefix/README.md) has a freshly checked
564,608-byte archive and a strict hash-bound manifest. Its main source
contains 246,371 direct H7 positions from 8,651 original allocations,
plus 531 deferred parents: eleven literal books and 520 bindings to nine
shared tables. The three genuine X wins are explicit source exclusions;
every actual prefix caller avoids them.

The standalone complete-source gate replayed all local games, 246,371
fresh main-position matchings, all 55,944 shared positions, 58,941 actual
X8 replies and 872 actual X9 replies, through O9. The separate default
public gate replays the new source again with Hall/fresh-matching agreement,
all 780,045 setup histories, every forced-block adoption, and the physical
controller. Published normal/corner/small sources remain explicit pinned
premises. The complete earlier bound is O10.

The [cumulative opening gate](strategy_extensions/initial0_prefix_reuse.md)
and independent Python census agree on 41,821 fifth roots, 45,124 fourth
roots, all 5,279,508 fifth histories, and sixteen thirds with 1,904 actual
children. All previously complete roots are retained. The empty-board
outcome and complete first-move classes remain open.
