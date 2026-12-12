# A complete strategy for 118 fourth-move endpoint roots

For every legal `a≠0` in

\[
X_4=\{1,4,120,a\},\qquad O_3=\{33,62,91\},
\]

O plays **O4=0** and has an ordinary nonlosing continuation. Every later
choice by X reaches an actual O win or a permanent full-board defense by
**O10**. There are **118** such fourth roots.

The remaining member of this particular family is
`X4={0,1,4,120}`, for which O4=0 is unavailable. The empty-board game and
all entire first-move classes remain unresolved.

## The prefix requires only two complete families

Put `B={1,4,120}` and `A={0,33,62,91}`. Each A-live carrier contains at
most one B mark: outside the plane x=y it meets that plane once, while the
only surviving in-plane row and column contain respectively 120 and 4.
After the two extra X marks, every live carrier contains at most three X
marks. There is therefore no immediate X win or four to override O5.

After any legal X5:

| Condition | Actual O5 and continuation | Distinct fifth roots |
|---|---|---:|
| X does not own124 | O5=124; enter the [complete normal controller](opposite_normal_prefix.md), by O8 | 6,786 |
| X owns124 | Enter the [complete exceptional controller](uniform_endpoint_exception.md), by O10 | 117 |

These domains are disjoint and exhaust the prefix. The 118 choices of a
each permit 117 fifth X moves: **13,806 actual histories**. They produce
13,572 normal bindings and 234 exceptional bindings. Each distinct fifth
occupied set appears in its two possible fourth/fifth orders.

The proof is a direct ordinary-game composition. The normal family freshly
checks both 246,905-position permanent sources and its 115 endpoint
collisions. The exceptional family checks all 19,323 principal source
positions and all 1,665 next-turn responses in its fifteen later books.
Their continuing policies, including actual win recognition and forced
blocks, are retained. A permanent defense is not reported as an immediate
end of the physical game.

## Why this reduction is useful

The fourth roots use the same O4 move and the same two subsequent source
families. No separate full game tree is generated for each a. The hard
continuations have been reduced to small planar target games, exact
crossing reservations, and counter threats that force the virtual choices
to become real. The two-block geometric bound in the exception proof
controls the longest delay and gives O10 uniformly.

For the earlier root `X3={1,4,120}`, `O2={33,62}`, choosing O3=91 now covers
118 of its 119 fourth X moves. The remaining X4=0 response still needs a
strategy; this is not a completed third-root theorem.

## Actual policy and verification

```python
from uniform_endpoint_prefix import Family

family = Family()  # Fresh source validation before exposing the controller.
state = family.start({1,4,120,a})
state = family.advance(state, next_x)
```

Run the complete prefix gate from the repository root:

```sh
python -B ordinary-5x5x5/strategy_extensions/uniform_endpoint_prefix.py
```

The gate freshly validates both child source families, checks all 13,806
actual fifth entries and their exact occupied sets, and exercises ordinary
continuations through both children, including O10 traces and the a=20
exception. The child modules separately provide their full routing gates
and recorded replays. No saved result flag authorizes a source policy.

The result is an external computer-assisted proof with explicit continuing
controllers. Its ordinary-game theorem has not yet been formalized in
Lean. The repository's compiled separated-carrier lemma supplies one
reusable geometric argument, but does not itself certify these inputs.
