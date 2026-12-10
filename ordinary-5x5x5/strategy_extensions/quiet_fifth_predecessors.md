# Complete fifth-move predecessors of the quiet-setup controller

**The existing controller completely defends 13,461 whole quiet X5 roots,
through O10.** This includes 13,452 roots beyond the previously recorded
nine. The result is a backward consequence of the published continuations:
no new response certificate or source search is needed.

The ordinary empty-board game remains open. This result also does not close
every root of the main fifth-move family.

## Exact starting domain

Cells use `25*x + 5*y + z`. Put

\[
A=\{1,120\},\qquad K=\{4,33,62,91\},\qquad
O_5=K\cup\{0\},\qquad C=O_5\cup\{124\}.
\]

We start before O5, with O4=K and a five-element X set Y containing A,
disjoint from C, and with no current four against K. In particular,
both 0 and 124 are free. There are exactly

\[
|\mathcal Q|=\binom{117}{3}-26=260104
\]

such roots. Play O5=0 and use the existing
[quiet-setup controller](threat_closure_quiet_setup.py).

Its complete restricted domain is the following disjoint union, classified
by what happens if X6=124:

| Early-interception class | Whole X5 roots |
|---|---:|
| A row-star four, handled by exchanging the setup and forced block | 342 |
| A nonstar four, handled by the completed early-nonstar source | 16 |
| One of the prior literal-cover roots | 9 |
| A published outer/startup source-reuse entry | 13,094 |
| **Total** | **13,461** |

For the last row, Y must satisfy one of these predicates:

- 100 belongs to Y and 24 does not;
- 20 belongs to Y and 104 does not;
- both 24 and 104 belong to Y.

That row additionally requires that Y union {124} has no four against O5.
The first two rows handle all the early fours separately. The prior nine
roots and these reuse entries are disjoint.

The bound is **O10 for the whole fifth-move continuation**. The early
outer/startup branch itself finishes by O8, but other choices of X6 can
enter the normal controller, whose stated bound is O10.

## Why an early-branch result implies a whole-root result here

The published dispatcher has exactly two unresolved exits:

1. X6=124 with a quiet six-X set outside its completed early domains.
2. X7=124 after a postponed forced O6 block, outside its completed delayed
   domain.

Every other branch already adopts a complete ordinary source. The existing
incidence proofs exclude an earlier X win and incompatible simultaneous
blocks. A delayed X7 other than 124 exchanges the physical setup move
with the source's forced reply and reaches exactly the same occupied sets.
The exchange adds no turn.

Let E be the set of initial roots whose early X6=124 route is pending.
The published count is |E|=246643.

Represent a pending delayed state by (Z,h), where Z is the six-X set just
before X7=124 and O6 has blocked at h. Its possible quiet fifth-move
predecessors are exactly

\[
P(Z,h)=
\left\{Z\setminus\{p\}:p\in Z\setminus A,\
                      Z\setminus\{p\}\in\mathcal Q\right\}.
\]

The complete roots of this dispatcher are therefore

\[
\mathcal Q\setminus
\left(E\cup\bigcup_{\text{pending }(Z,h)}P(Z,h)\right).
\]

This is an exact reachability characterization. Deleting any allowed p
gives a legal history with X6=p and then X7=124; the unique-four and quiet
guards are checked. Conversely, a history reaching that delayed exit must
have one of these predecessors.

The finite check gives:

| Delayed-predecessor census | Count |
|---|---:|
| Pending delayed star states | 446 |
| Pending delayed nonstar states | 294 |
| Ordered quiet fifth-move predecessor histories | 2,514 |
| Distinct quiet fifth-move predecessors | 1,933 |
| Predecessors appearing once | 1,352 |
| Predecessors appearing twice | 581 |
| Distinct predecessors outside E | **0** |

Thus every pending delayed history already begins at a root in E.
The delayed exits remove no additional complete roots:

\[
|\mathcal Q\setminus E|=260104-246643=\boxed{13461}.
\]

The 246,643-root complement is still an obligation of this particular
controller. Reaching its explicit unresolved exit does not prove a loss,
and alternative O strategies can be stronger.

## Independent finite check

Run from the repository root with JavaScript available:

```sh
node ordinary-5x5x5/strategy_extensions/quiet_fifth_predecessors.cjs
```

The script has no package, file, network, or saved-coverage dependency. It
regenerates the 109 winning lines, checks pairwise linearity, enumerates all
260,104 quiet roots, classifies every early interception, regenerates the
452+310 formerly pending delayed states, applies the precise published
22-state subtraction, and checks every quiet predecessor of the remaining
740 states. The compact output is recorded in
[quiet_fifth_predecessors.cjson](quiet_fifth_predecessors.cjson).

The predecessor census was checked in JavaScript, and a separate independently
written geometry and predecessor enumeration obtained the same counts and
audited both dispatcher exits. After execution became available again, the
published module also passed as part of the native Node main-prefix gate.
The module uses standard JavaScript and no external packages.

This is a logical dependency check, not another replay of the large source
archives. It relies on the completed source theorems and dispatch semantics
at immutable commit
[`5e059e206c88d0704a7e49c170f5e3fb8a80d98e`](https://github.com/vltanh/lean4-tic-tac-toe/tree/5e059e206c88d0704a7e49c170f5e3fb8a80d98e).
The report records the exact source-entry Git blob identifiers. The
outer/startup source's separate full-replay binding is retained in
[opening_outer_reuse_source.json](opening_outer_reuse_source.json).

The complete dependencies are normal_six, forced_fifth_clean,
forced_fifth121, forced_fifth_neighbors, the early-nonstar theorem, the
nine-root theorem, and outer/startup reuse. Their full source replays remain
separate. The complete repository replay includes this JavaScript census through
`main_prefix_reuse.cjs` and therefore requires Node.js. The individual
Python/C++ source verifiers keep their existing dependencies.

A delegated state with `permanent_defense=True` already meets the
defensive conclusion; the prior nine-root and early-nonstar sources need not
return `mode="handoff"`. Their controllers continue to supply actual legal
replies after establishing the permanent defense.

The independent [Python source audit](main_prefix_reuse_audit.py) additionally
passed all 1,548,015 actual X5/X6 controller entries for this whole family.
Its large source theorems remain explicit premises.

This is not a Lean kernel theorem or an empty-board proof.
