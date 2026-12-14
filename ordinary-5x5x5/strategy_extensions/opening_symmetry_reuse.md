# Opening reuse under the third-position symmetries

**38,285 fourth-move positions have complete ordinary continuations through
O10.** This extends the completed [seven-prefix family](main_prefix_seven.md)
by 3,271 positions using winning-line symmetries. It also identifies four
complete third-move positions with an explicit response to every X4 move.

The complete source theorems are premises of this finite composition proof.
The empty-board game and complete first-move classes remain open.

## Exact fourth-position domain

Cells are numbered `25*x + 5*y + z`. Before O4, require

\[
|X_4|=4,\qquad 1\in X_4,\qquad
X_4\cap O_3=\varnothing,\qquad O_3=\{33,62,91\}.
\]

The exact certified subset is returned by `fourthSource(x4)` below. Its
complement returns `source: "unresolved"`; no loss is inferred there.

| Available certified O4 replies | Fourth positions |
|---|---:|
| Only 4 | 34,404 |
| Only 120 | 3,271 |
| Either 4 or 120 | 610 |
| **Total** | **38,285** |

The selector retains O4=4 on all 35,014 previously certified positions.
Every new position uses O4=120. Among the new positions, 22 already own 4
and 3,249 leave 4 free.

## Source transport and ordinary timing

The checker independently regenerates the 109 winning lines and the 192
distinct motions obtained from coordinate permutations, coordinate reversals,
and common rank permutations commuting with reversal. It checks every cell
bijection and every winning-line image. Exactly 24 motions preserve O3.
Each preserves the unordered pair `{4,120}`.

For every completed source fourth-position R and every such motion g, retain
`g(R)` when it contains cell 1. The actual fourth reply is `g(4)`. The stored
source orientation is a bijection, so every subsequent physical X move is
mapped by its inverse and every source O reply is mapped forward.

The checker verifies the guard **after the actual O4 reply**: X has no live
four. It does not require X to have no four before O4; a current four may be
blocked by that fourth reply. Consequently none of the 117 legal X5 moves
can win before O acts.

If R leaves 120 free, a physical X5 move other than `g(120)` allows the
actual O5 move `g(120)` to complete the transported diagonal. The exceptional
X5 move reaches the exact completed fifth-position source. If R already owns
120, all 117 fifth moves enter completed sources.

All **4,479,345** physical X4/X5 histories are checked:

| Fifth-move outcome under the selected policy | Histories |
|---|---:|
| Actual O5 counterwin | 4,395,240 |
| Exact completed fifth-source entry | 84,105 |
| **Total** | **4,479,345** |

Transport adds no move. The source's O10 bound therefore remains O10.

## Four complete third-position roots

With O2=`{33,62}`, each of the following three-X sets permits O3=91:

| X3 |
|---|
| `{1,37,115}` |
| `{1,37,121}` |
| `{1,57,95}` |
| `{1,57,121}` |

An exhaustive census of all 7,260 three-X candidates containing 1 and avoiding
O3 finds exactly these four whose 119 legal X4 children all lie in the stated
fourth-position union. The report records all **476 physical child bindings**.
Play O4=120 when X4=4, and O4=4 for the other 118 moves at each root.

These four roots also belong to previously completed second-move source
classes. This fixed-O3 composition does not assert a new complete opening
class.

## Reproduction and source selectors

Run from the repository root:

```bash
node --max-old-space-size=256 ordinary-5x5x5/strategy_extensions/opening_symmetry_reuse.cjs
```

The default run reconstructs the complete premise domain, regenerates all
motions, checks every physical fifth-move branch, and enumerates all third
parents. It reads no private files or saved coverage sets. The completed
seven-prefix code and report are pinned by SHA256; that source gate also
checks its own transitive published inputs. Large source-certificate archives
are not replayed by this logical-composition gate.

The module exports `buildOpeningSymmetryReuse()` with:

- `fourthSource(x4)`: the actual O4 reply, exact source X4, and both directions
  of its coordinate map, or an explicit unresolved result.
- `fifthContinuation(x4, xp)`: an actual O5 winning reply or the exact completed
  fifth-source descriptor in source coordinates, with its outer transport.
- `thirdSource(x3)`: O3=91 and all 119 fourth-source descriptors for a completed
  third root, or an explicit unresolved result.
- `fourthRoots`: the complete 38,285-root domain.

For example, `fourthSource([1,4,57,95])` selects O4=120, and
`thirdSource([1,57,95])` supplies the complete 119-child policy.

The source descriptors delegate later play to the already completed policies;
they do not replace those policies with a new search procedure.

## Formal scope

The existing [Lean counter lemma](../FiveCube/PrefixCounter.lean) proves the
generic forced-counter implication with the continuation defense as an
explicit hypothesis. The numeric census, source-policy proofs, and their
connection to Lean's `XWins` predicate are not asserted to be kernel-checked
by this package. All source entries retain their actual player turn and
occupied sets; no earlier-history condition or extra tempo is assumed.
