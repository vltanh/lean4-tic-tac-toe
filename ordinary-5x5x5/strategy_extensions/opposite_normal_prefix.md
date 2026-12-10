# All normal fifth roots containing 1, 4, and 120

This controller proves an ordinary O non-loss after the legal move
\(O_5=124\) at every fifth root

\[
X_5\supseteq C=\{1,4,120\},\qquad
O_4=\{0,33,62,91\},\qquad 124\notin X_5.
\]

There are exactly \(\binom{117}{2}=6{,}786\) roots. Write
\(D=O_4\cup\{124\}\) and \(Q=\{31,93\}\). Actual play reaches a permanent
defense or an actual O win by O8. Roots where X already owns 124 belong
to a separate exceptional family and are not claimed here.

## Two opposite completions and one collision family

The two endpoint assignments are complete sources:

| Ghost X | Ghost O | Fixed X7 subset | O6 | Source positions |
|---|---|---|---|---:|
| 31 | 93 | {1,4,31,120} | D ∪ {93} | 246,905 |
| 93 | 31 | {1,4,93,120} | D ∪ {31} | 246,905 |

The first is `opposite_general_source`; the second is the existing
`global_quiet_double_complete` source. The default Family constructor
freshly replays both entire domains, including every local game and every
actual-position crossing matching. The old source is not accepted merely
because a saved report says it is complete.

If both endpoints are already X-owned, the exact frame is

\[
X_6=C\cup Q\cup\{a\},\qquad O_5=D.
\]

All 115 legal values of a have a direct permanent O6 response from
`opposite_general_collision`. Its constructor also checks every local
game and every actual-position matching afresh.

## The ordinary move-order argument

All fixed marks lie in the plane \(P:x=y\). Every live carrier meets P
at most once. In particular, at the fifth root every live carrier has at
most three X marks, so playing O5=124 is safe. The only possible current
fours at X6 are the 40 positions obtained by taking three additional
cells on one of the ten live carriers through C.

Classify an actual X6 position by its owned endpoints.

* **Both endpoints owned.** Use the complete collision family immediately.
* **One endpoint owned.** O takes the other endpoint at O6. There is no
  current four: the endpoint and C all lie in P, and only two additional
  X marks remain. Every possible X7 now enters the corresponding complete
  source exactly, which supplies actual O7.
* **Neither endpoint owned, no current four.** Consult the permanent source
  with ghost X31 and ghost O93. O first plays the real move 93, preserving
  the source reply for the next turn. If X7 is not 31, O takes 31 and wins
  on {0,31,62,93,124}. If X7 is 31, the entire virtual source position
  becomes real and O plays the preserved source reply. This also handles
  a four that exists only because the source virtually includes X31.
* **Neither endpoint owned, a current four.** Its missing cell h is outside
  Q. Both opposite source policies must reply h, so O plays the same real
  block and retains both permanent virtual policies. If the next X takes
  an endpoint, O takes its mate and immediately obtains the corresponding
  actual permanent policy. Otherwise the next X move is quiet, and O
  turns one endpoint assignment into real marks as in the previous case.

The last assertion gives the short bound. After the first forced block,
another live carrier meets the old four in at most one cell and the
remaining fixed X marks in P in at most one cell. Hence it has at most
two X marks. The next move cannot make a current four. There can be only
one exterior forced block before the counter pair is resolved. The latest
permanent handoff is therefore O8.

The reused counter-pair controller keeps a genuine permanent
Maker–Breaker policy in each virtual frame. It ignores virtual O wins.
Only a winning line entirely contained in the actual O set returns
`OWIN`; an actual X win is never permitted.

## Exact domain accounting

Each actual X6 state has exactly three fifth-root predecessors, obtained
by deleting one of its three nonfixed X marks.

| Actual X6 branch | Distinct states |
|---|---:|
| Neither endpoint, quiet | 246,865 |
| Neither endpoint, forced | 40 |
| Exactly one endpoint | 13,110 |
| Both endpoints | 115 |
| Total | 260,130 |

This gives \(3\binom{117}{3}=780{,}390\) ordered first-reply histories.
For the one-endpoint branch, every source input has exactly three choices
of which variable X mark arrived last. The two sources therefore account
for \(6\binom{115}{3}=1{,}481{,}430\) exact next-move bindings.

The 40 forced actual states have 113 possible next X moves each. The full
gate executes all 4,520: 80 immediately resolve an endpoint at O7 and
4,440 hand off at O8 after the counter is obeyed. It separately executes
all 16 quiet positions whose selected virtual source has a four through
ghost X31. These are actual move-order checks, not tactical outcome flags.

## Replay and API

```bash
python opposite_normal_prefix.py --report opposite_normal_prefix_replay.json
```

The default gate rebuilds both complete sources, checks the 115 collision
roots, classifies all 260,130 actual X6 states, verifies all predecessor
and direct-source bindings, probes a real first response from all 6,786
fifth roots, and executes the forced and retimed routes described above.
Every proof input is hashed before and after replay.

The recorded full gate passed in 255.9 seconds. The reused left source
checked 3,418 distinct local games, with maximum size 22; the new right
source checked 1,798, with maximum size 15. These are bounded local games
inside verified disjoint defenses, not full-board minimax searches.

```python
from opposite_normal_prefix import Family

family = Family()             # fresh replay of every source premise
state = family.start(x5)      # actual O5=124
state = family.advance(state, next_x)
```

The state uses `{kind, reply, x, o}` plus the policy data needed by its
current phase. Once `kind == 'permanent'`, the same `advance` method
continues actual ordinary play. Terminal states are `OWIN` or `DRAW`.

This package establishes the complete normal fifth family. It does not
claim a complete fourth root or an empty-board solution; the separate
X124 exceptional family is still required by the earlier prefix.
