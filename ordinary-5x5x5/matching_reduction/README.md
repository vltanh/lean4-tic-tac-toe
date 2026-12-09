# Exact matching reduction for whole position families

This is a reduction of the transverse-pair computation in a five-slice
certificate. It does not assume, or establish, that O can force a handoff
from the empty board. The production helper `hall_components.hpp` replaces
repeated matching by exact integer inequalities constructed once per support.

## Exact deletion theorem

Let H be the still-live transverse lines and W the cells available for their
pairs after excluding fixed X, final O, and the five local support boards.
Give every line two labeled slots, each adjacent to the cells of that line
in W. Suppose a matching M fills every slot.

Construct a directed graph on W. If a slot is matched to p, draw p -> q for
every cell q adjacent to that slot. Let U be the unmatched cells. Let R be
the cells that can reach U along a directed path, including U itself.

**Theorem.** The lines admit disjoint response pairs after deleting a cell
p if and only if p belongs to R.

**Proof.** If p reaches an unmatched cell, choose a simple path
p=p0,p1,...,pt with pt unmatched. For each i<t, reassign the slot formerly
matched to pi to pi+1. These slots and cells are distinct. The new matching
fills every slot and does not use p.

Conversely, suppose p cannot reach an unmatched cell. Let Q contain all
cells reachable from p in the forward direction. Every cell in Q is matched.
Let J be the slots whose matched cells lie in Q. Forward closure says every
neighbor of every slot in J lies in Q. Since M is a bijection from J to Q,
the number of cells in Q equals the number of slots in J. Removing p leaves
too few neighbors for J, so Hall's necessary condition fails. The two slots
of any line have identical neighbors, so Q contains either both of that
line's matched cells or neither. The obstruction can therefore also be
written as a family of whole lines requiring exactly twice as many cells.

All of R is found by one reverse reachability search. Start at U; whenever
a line contains a reached cell, mark both cells currently assigned to that
line as reached. This costs a number of operations proportional to the
line-cell incidences, after constructing the single matching.

The result is independent of which initial full matching was found: R is
the set of deletions that preserve pairability. Its complement is precisely
the set of cells that every full matching must use.

## Contracting forced cells and checking small components

Write C=W-R for the mandatory cells and I for the lines whose matched pairs
lie in C. If one matched endpoint of a line lies in C, its other endpoint
does too: both slots have the same neighbors and hence the same access to
an alternating path. Moreover every neighbor of that line lies in C.
Thus N(I)=C and |C|=2|I|.

Every full matching must assign all of C to I. If the deleted set D meets C,
no matching survives. If D avoids C, keep the original pairs for I, remove
I and C, and solve the remaining problem. This is an equivalence: any full
matching of the original problem also leaves only cells outside C available
for the remaining lines.

Join two remaining lines whenever their available neighborhoods intersect.
Different connected components have disjoint cell sets. A Hall inequality
for a family that meets several components is the sum of the inequalities
for its parts. It therefore suffices, and is necessary, to check subsets
within each component separately.

For every nonempty subfamily S in one component, compute

    N(S) = union of its available cells,
    s(S) = |N(S)| - 2|S|.

After deleting D, Hall's exact condition is

    |D intersect N(S)| <= s(S).

Every s(S) is at least one after the mandatory block has been removed. If
at most k cells may be deleted, a condition with s(S)>=k holds automatically.
Keep only conditions with s(S)<k. In addition, a condition (N1,s1) is implied
by (N2,s2) whenever N1 is contained in N2 and s2<=s1; discard the implied one.
These operations remove redundant inequalities without losing valid cases.

The resulting exact rule is simply: D avoids C and satisfies the retained
cardinality inequalities. No matching is needed when checking a new D.
The initial matching is constructed independently from the line incidences;
no matching supplied by the discovery code is trusted.

### Binding this rule to the game

For a support row, first fix its final O set, slicing axis, and five local
support masks. The local games are checked independently, exactly as before.
Set W to the board excluding the fixed X marks, final O marks, and local
support cells. Each live transverse line has neighborhood its intersection
with W. Additional X marks must avoid the final O set and the local support;
their remaining effect is exactly deletion of their cells from W. The Hall
conditions therefore apply to every variable X subset assigned to that row.
The test for an already-completed X line and the ordinary-game controller's
move-order argument remain separate checks.

### Size of the actual normal-eighth-round components

The existing 39,966 support rows have 12,730,212 nonempty line subsets across
their reduced components in total. The largest component has 18 lines and
occurs in just one row. Another seven rows have a 16-line component. Most
components are much smaller: 125,685 consist of a single line. These are
counts of the independently reconstructed incidence graphs, not assumptions
of the reduction. `component_census.py` reproduces them.

The C++ helper returns `supported=false` if a component exceeds 22 lines.
Its caller then uses the original fresh matcher for that row. It never
accepts a partially enumerated list of Hall conditions.

### Complete normal-table audit and measured cost

The integrated checker compared the reduced conditions with the original
fresh matcher on **all 6,672,864 assigned nonwinning positions** in the
normal-eighth-round table. Every answer agreed. It constructed 39,966
template certificates, retaining 292,692 cardinality conditions from the
12,730,212 component subsets. The maximum component size was 18; no template
needed the fallback matcher.

In one local run, the C++ phase took **1.41853 seconds** with the Hall
reduction, versus **4.30003 seconds** with the original fresh matching.
This is approximately a threefold reduction in that phase alone. The
separate Python checks of the local planar games took **30.57 seconds**
and are unchanged; the timings do not claim a threefold improvement in
the complete certificate replay. Compilation time is also separate.

### A four-variable example with only four nontrivial conditions

The tenth support in `normal_eight/table.json.gz` has O's additional reply
24, slicing axis 2, and local masks

    [4144016,23109174,11895609,5829917,487654].

Here the fixed X set is {1,57,93,120} and the final O set is
{0,4,24,31,33,62,91,124}. Removing the mandatory block leaves just four
three-cell line neighborhoods:

    {5,7,8}, {36,37,38}, {50,52,54}, {70,71,72}.

The cells {30,32,122,123} are unused by every transverse line. Exactly the
following four-variable X sets work with this template: choose from these
16 cells, taking at most one cell from each of the four triples. The triple
conditions are necessary because each line still needs two cells; they are
sufficient because the neighborhoods are disjoint. There are exactly

    sum(i=0..4) C(4,i) * 3^i * C(4,4-i) = 886

such quadruples. All 886 are certified by four count inequalities and the
fixed mandatory matching, instead of 886 independent matching searches.

## Concrete six-round application

The existing round-five position is

    X = {1,57,67,90,120}, O = {0,4,33,62,91}.

Its 115 legal sixth X moves were assigned to 23 slice-support templates.
The deletion theorem certifies all 115 with **23 matching computations**,
one per template. An independent comparison also checked all 2,645
template/move combinations against the original fresh matcher; the answers
agreed exactly.

The first template replies O6=24 and slices along axis 0, using local masks

    [473536,23682071,28115769,17987357,31576573].

It has 25 transverse lines and 51 available cells. Six lines force the pairs

    (2,52), (3,28), (32,82), (14,64), (42,117), (21,96).

Their 12 cells cannot be deleted. The other 39 available cells may each be
deleted individually. One full matching leaves 109 unmatched, and the
following ordered exchange witnesses prove all 39 cells safe. In each row,
the pivot was proved safe earlier, the pair is the pair assigned to the
listed line, and the pivot also lies on that line. Thus an available cell
can be moved from the pivot to either endpoint of the pair.

| Safe pivot | Assigned pair | Transverse line |
|---:|---|---|
|109|9,34|9,34,59,84,109|
|109|5,31|5,31,57,83,109|
|31|56,81|6,31,56,81,106|
|5|30,80|5,30,55,80,105|
|81|61,101|21,41,61,81,101|
|80|40,60|20,40,60,80,100|
|101|51,76|1,26,51,76,101|
|61|86,111|11,36,61,86,111|
|40|15,65|15,40,65,90,115|
|60|10,110|10,35,60,85,110|
|15|93,119|15,41,67,93,119|
|119|19,94|19,44,69,94,119|
|93|43,118|18,43,68,93,118|
|43|23,63|23,43,63,83,103|
|23|48,98|23,48,73,98,123|
|63|38,113|13,38,63,88,113|
|98|20,72|20,46,72,98,124|
|72|22,97|22,47,72,97,122|
|20|45,70|20,45,70,95,120|

The 25 listed pairs are disjoint. Together with the unmatched cell 109,
they account for all 51 available cells. This is an explicit incidence
certificate for 39 possible sixth X moves; it does not require 39 matchings.
The local five-slice games still require their separate checks.

Run the independent application and comparison from the case directory:

```sh
python3 -B matching_reduction/check_sixth.py
```

The generic C++ helper was compared with an independent exhaustive Hall
oracle on 1,969 incidence systems and all 401,504 deletion sets of size at
most four in those systems. These include empty and repeated neighborhoods
as well as random systems; the oracle contains no matching code. Reproduce:

```sh
c++ -O3 -std=c++20 matching_reduction/test_hall_components.cpp -o /tmp/fivecube-test-hall
/tmp/fivecube-test-hall
```

Additional small fixtures check every supported deletion budget from zero
through four, reject calls exceeding the chosen budget, and verify the
explicit fallback for a connected 23-line component. These edge checks
are reported separately from the 1,969-system comparison above.

## Extension to four-variable tables

For a fixed support template and a partial variable X set D, first discard
the template if D occupies its O reply or local support. Compute a matching
after deleting D from W. If no matching exists, every extension of D is
invalid for this template. If a matching exists, the theorem computes every
possible valid final X cell at once.

Thus a degree-k table can be checked by grouping its assigned k-subsets by
their first k-1 elements. One matching and one reachability search per
distinct (template, prefix) group replace a matching for each completed
set. This is an exact reduction; it adds no sufficient-condition loss.
For one fixed template with n eligible variables, the full degree-k domain
has C(n,k) subsets and at most C(n,k-1) prefixes. The ratio is (n-k+1)/k.
For n=114 and k=4 this ratio is 27.75. Actual savings depend on how many
different templates occur for a prefix; this numerical ratio must not be
reported as a benchmark for the complete existing table.

## A stronger universal Hall test, and its limitation

Hall's theorem gives a separate sufficient and necessary condition for a
template to survive *every* deletion of at most k cells from W:

    |N(S)| >= 2|S| + k  for every nonempty family S of transverse lines.

Indeed an adversary may delete k cells from N(S); conversely this inequality
leaves at least 2|S| neighbors after any allowed deletion. If deletion is
restricted to a set V, the exact condition is instead

    |N(S)| - min(k, |N(S) intersect V|) >= 2|S|.

The nonempty qualification is essential. A minimum-slack computation can
use one source-forced min-cut for each line. It cannot simply minimize over
all S, because the empty family always has slack zero.

The unrestricted version is often too strong for these certificates: the
concrete template above has six forced pairs and hence robustness zero
against unrestricted deletion, although it accepts 39 single deletions.
Alternating reachability retains that large valid domain exactly.
