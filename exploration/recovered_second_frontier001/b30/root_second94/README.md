# Ordinary second94 transport

This package transports the completed `root_opening30.strategy` contract
from `X2={1,30}, O2={31,62}` to `X2={1,94}, O2={62,91}`. The first marks
`X1=1` and `O1=62` stay fixed, and the actual second reply is `O2=91`.

For coordinates `p=25*x+5*y+z`, let `R=(0,3,2,1,4)` and
`M(p)=25*R[x]+5*R[y]+4-R[z]`. The verifier independently regenerates all
109 winning lines and checks that this permutation is an involution,
preserves every line, and maps both initial occupied sets exactly.

`Family()` requires both its own complete receipt and the completed parent
receipt. `start()` returns the post-O2 state; `advance(state,xp)` returns
the next state, and `step(state,xp)` returns `(reply,next_state)`. Each
wrapper retains the entire parent policy unchanged. Only board cells and
the boundary move are transported. Actual `OWIN` and full-board `DRAW`
remain exact, including `reply=None` for the final draw.

Run from the repository root:

```sh
python3 -B -u exploration/recovered_second_frontier001/b30/root_second94/verify.py --geometry-only
python3 -B -u exploration/recovered_second_frontier001/b30/root_second94/verify.py
```

The conditional geometry covers all 121 third moves and 14,399 ordered
third/fourth histories. It does not certify a continuation. The full gate
requires the completed parent, binds every actual third/fourth interface,
and runs fresh paired parent/transported games through the normal,
transported normal, collision, and three early0 routes. All paired inner
states must agree exactly. At least one actual full-board draw is required.
Completed source archives remain explicit parent premises and are not
replayed by this adapter.

This is a separate ordinary second-position contract. It does not enlarge
the third-position inventory with fixed `O2={33,62}`, and it makes no
complete-first-position or empty-board claim. No `verified.json` is issued
until the full gate passes.
