# Logical reductions for the five-cube proof

Two exact arguments replace repeated position checks in the existing
defensive certificates. They preserve the complete two-round continuation
from `X={1,57}, O={33,62}`. **They do not yet establish the outcome from the
empty board.** The separately added five-round center-owned continuation is
also retained.

| Obligation | Earlier computation | Reduced computation |
|---|---:|---:|
| Early-91 core and prefix routing | 1,007,630 positions | 185 explicit positions and 27 symbolic priority families |
| Normal eighth-round transverse pairs | 6,672,864 fresh position matchings | 39,966 template matchings and exact cardinality tests |
| Example sixth-round continuation | 115 matchings | 23 template matchings |

The first reduction proves 1,007,445 positions at once through general
arguments. The second retains the complete enumeration of table coverage
and winning-position exclusions; it removes the matching search from each
individual entry. Neither reduction treats an unchecked entry as proved.

## 1. Only a few positions can require a different reply

Fix the current X marks A, O marks D, and the number k of unspecified X
marks. A line is live if it avoids D. If an extension has four X marks on
a live line L, its variable marks contain enough cells of L to bring
`|A intersect L|` up to four. Generate only these completion sets. Every
omitted position has no such threat.

O's usual reply is the first unoccupied cell in a short priority list.
For its i-th entry to be chosen, X must own all earlier entries and omit
that entry. This describes an entire cardinality family, with size
`C(|V|-i-1,k-i)` for zero-based i. Its fixed X and O sets can be checked
against a continuation table once. Arbitrary remaining marks do not change
which table applies.

Two priority lists are the remaining cells of a winning line. Every legal
priority reply automatically blocks that line. Its apparent threats can
therefore be removed from the exceptional-case generator. The sole case
with every priority occupied is an explicitly checked X win, already
excluded by the ordinary controller's earlier threat guard.

In the prefix, all positions after X6 fall into three families with history
multiplicities 6, 4, and 2. Only the first can contain a live four: nine
lines each permit four three-cell completions, giving exactly 36 exceptional
positions. Forced replies can be exchanged in time when their final occupied
sets agree and the intervening live-line bounds rule out an earlier X win.

This leaves 148 core threats, those 36 prefix threats, and one already-winning
witness: **185 explicitly inspected positions**. The proof still requires
all 147 exceptional response books and every continuation-table certificate.
All 179,408,970 covered histories and all subsequent branch counts agree
with the old exhaustive controller.

[Complete routing proof](routing_quotient/README.md)

## 2. Match a template once, then use Hall inequalities

For a fixed final O reply and five local support boards, let N(S) be the
available cells lying on a family S of live transverse lines. Each line
needs two distinct cells, disjoint from the cells assigned to other lines.
After variable X marks E are deleted, Hall's exact condition is

\[
|E\cap N(S)|\leq |N(S)|-2|S|.
\]

One matching identifies all cells that every possible matching must use.
Deleting one of these mandatory cells is impossible. Contract their tight
block; the remaining incidence graph splits into components with disjoint
cell sets. It suffices to check the Hall inequalities within each component.
Allowances at least k are automatic, and stronger inequalities imply weaker
ones. The surviving inequalities are computed once per support template.

For the normal eighth-round family, all 39,966 templates reduce to components
of at most 18 lines. Their 12,730,212 component subsets simplify to **292,692
cardinality conditions in total**. Every assigned variable X set is checked
against these exact conditions. All 6,672,864 nonwinning entries were also
compared against the original fresh matcher, with exact agreement.

One concrete template reduces to four disjoint triples and four unused
cells. X may take at most one point from each triple. These four inequalities
certify all **886** compatible variable quadruples at once. This illustrates
the logical content of the reduction without a large search transcript.

If a future template has a component exceeding 22 lines, the verifier uses
fresh matching for that template. The limit cannot omit any obligation.
Local planar games, legality, X-win exclusions, deferred response books,
and the ordinary-game controller remain independently checked.

[Full matching proof and examples](matching_reduction/README.md)

## 3. What still obstructs an empty-board proof

The current two-round theorem fixes X's first two occupied cells. It does
not furnish an O reply for every possible second X move, or a strategy
forcing a defensive handoff after X opens at the center. Faster verification
of a conditional continuation does not supply those missing strategies.

Simple move domination cannot remove this early difficulty. If every live
target containing a free cell a also contains b, for both players, playing b
dominates a. But distinct cube lines meet in at most one point. A free cell
on two live X lines therefore cannot be dominated by another cell. Every
cell starts on at least three winning lines, and one O mark blocks at most
one line through a given free cell: after any first round, there is no
nontrivial domination of this kind. The current two-round root also retains
all 121 legal choices under the exact domination test.

An additional exact incidence audit rules out a broader transfer shortcut:
player-preserving residual-game isomorphisms carry the two-round certificate
to precisely its 192 cube-symmetry images, with no further balanced two-round
positions. Counting live lines forces O to own the center and a degree-seven
cell. After normalizing that pair, target-size and degree invariants reduce
7,503 possible X pairs to the 12 known stabilizer images. This excludes that
particular shortcut; it does not exclude comparisons of nonisomorphic games.

[Residual-game theorem, independent tests, and opening limitations](opening_reduction/README.md)

The next substantive step is to synthesize a controller covering an entire
opening family. The Hall conditions provide compact terminal predicates;
the sparse-threat argument identifies the positions that require a different
reply. Both can be used during that search, but no universal opening
controller is asserted here. The current six-class global symmetry reduction
already uses the full 192-element line-preserving group; its completeness
agrees with [Dvorak and Valla, Theorem 1.1](https://arxiv.org/html/1610.05498v2).

## Reproduction

Run the complete existing two-round theorem with the reductions enabled:

```sh
python3 -B ordinary-5x5x5/two_round/verify.py
```

Independent comparisons of the changed proof components:

```sh
python3 -B ordinary-5x5x5/routing_quotient/verify.py --compare-exhaustive
python3 -B ordinary-5x5x5/bulk_verify/verify.py \
  ordinary-5x5x5/normal_eight/table.json.gz --audit-hall
c++ -O3 -std=c++20 ordinary-5x5x5/matching_reduction/test_hall_components.cpp \
  -o /tmp/fivecube-test-hall
/tmp/fivecube-test-hall
python3 -B ordinary-5x5x5/matching_reduction/check_sixth.py
python3 -B ordinary-5x5x5/opening_reduction/check.py
python3 -B ordinary-5x5x5/opening_reduction/check_transfer.py
```

The new reductions are mathematical arguments with independent Python/C++
checks. They are not yet formalized in Lean. The existing Lean files are
unchanged by this work.
