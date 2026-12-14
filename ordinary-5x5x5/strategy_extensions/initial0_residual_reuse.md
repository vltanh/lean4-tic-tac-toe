# Opening reuse of the compact residual-slice source

The [six complete initial0 fifth roots](initial0_residual_roots.md) extend
the existing outer-pair selector to **34,873 fifth positions and 38,515 fourth
positions**, all defended through O10. Four third positions remain complete.
The empty-board outcome remains unresolved.

## Exact domains and new predecessors

Use cell index `25*x+5*y+z`. The fifth-position domain has X containing
`{1,120}`, O4=`{4,33,62,91}`, and exactly five X marks. The fourth-position
domain has X containing 1, O3=`{33,62,91}`, and exactly four X marks.

The added fifth roots are

```
{0,1,14,20,120}   {0,1,54,100,120}
{0,1,20,64,120}   {0,1,64,100,120}
{0,1,20,114,120}  {0,1,74,100,120}.
```

Deleting 120 gives six new complete fourth roots. Play O4=4. This threatens
the O line `{4,33,62,91,120}`. If X5 is not 120, O5=120 wins on the actual
board. The prior two-mark incidence bound guarantees that X5 has not won
first. If X5 is 120, the position is exactly one of the completed fifth
roots. Hence all 117 fifth choices at each of these six fourth roots are
defended: **696 actual O5 wins and six source handoffs**.

The completed [outer-pair family](../initial0_outer_pair/README.md) also
closes the other previously missing child of each fourth root
`{1,20,a,120}`, for a=14,64,114, and its x/y reflection. The new residual
source supplies X5=0. All other children already have complete policies,
so these six all-child fourth roots are now complete as well. Together,
the twelve new fourth roots have **1,404 histories: 696 actual wins and
708 exact source entries**.

## Reconstruct the source union

The implementation imports the existing `outer_pair_prefix_reuse` selector,
with its source bindings unchanged. It then:

1. Reads the three anchors from the independently verified residual source,
   reconstructs the six physical roots, and checks their initial two-mark
   incidence bound.
2. Generates and checks all 192 board line automorphisms, including the
   twelve preserving O4 and the twenty-four preserving O3.
3. Adds every O4-preserving source image in the main fifth domain.
4. Checks the new safe counter parents and every potentially affected
   all-child fourth parent. Applies all O3-preserving transports and checks
   every actual fifth reply at a newly completed fourth root.
5. Recomputes all third parents that could be affected, and updates the
   nearest fourth-position frontier.

This incremental check is exhaustive for additions from this source. A new
all-child predecessor must contain a newly added child, so unaffected parents
need not be recomputed. A separate development audit rebuilt the entire
source union and found the same sets.

| Quantity | Previous selector | Updated selector |
|---|---:|---:|
| Complete fifth positions | 34,867 | **34,873** |
| Unresolved fifth positions | 238,952 | **238,946** |
| Complete fourth positions | 38,503 | **38,515** |
| Complete third positions | 4 | **4** |
| Fourth frontier with one missing child | 216 | **210** |
| Fourth frontier with two missing children | 0 | **0** |

The six all-child parents just described are now complete. The remaining
210 nearest fourth roots each still lack X5=0: 105 contain `{1,20,120}`
and 105 are their x/y-reflected partners. The JSON report gives the exact
sets; those containment conditions alone do not specify the domain.
Other fourth positions have larger gaps. No additional third root has
been declared complete.

## Verification and scope

From the repository root:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/initial0_residual_roots.py
node --max-old-space-size=256 ordinary-5x5x5/strategy_extensions/initial0_residual_reuse.cjs
```

The Python command checks the new permanent sources from 35 literal
allocations, solving their small local games and finding fresh crossing
matchings. It also checks the actual earlier controller. The JavaScript
command binds to that source and the prior source selector with exact
SHA256 pins, then reconstructs this opening union and its physical reply
histories. The [JSON report](initial0_residual_reuse.json) records the
result, source digests, added roots, and exact nearest frontier.

The earlier large normal source is an explicit dependency. Its archives
are not replayed by these two commands. The top-level `verify.sh` retains
its full source replay before the opening compositions. These additions
are independently checked finite certificates and mathematical reductions;
they are not Lean kernel theorems or an empty-board strategy.
