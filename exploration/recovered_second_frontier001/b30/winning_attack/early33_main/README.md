# Completed b30 early33 main source

This source proves every one of the 246,905 ordinary H7 positions containing
`X={1,30,33,93}` before `O6={0,4,31,62,63,124}`. The independent geometry has
246,853 quiet positions and 52 positions with one current four; none is an
X win or quiet fork. Every forced initial reply is checked at its unique hole.

The normalized source has 246,878 direct entries and 27 complete finite
books. Each book contains all 111 legal X8 responses and ends in a flat pure
certificate after O8: 2,997 finite leaves in total. Returned policies have
remaining depth at most one and preserve exact actual X/O sets.

The independent cold gate replayed all 6,783 retained original local games,
freshly matched every direct position, replayed every finite leaf, and checked
every runtime lookup and forced reply. Pure continuations and complete-board
DRAW fixtures also passed, including play after virtual O lines. A virtual
O win never substitutes for a pure source certificate.

`source_proof/source.py` exposes the receipt-bound `Family.reply(x7)` and
`Family.step(policy, xp)` interface. The complete normalized data and receipt
are in `source_proof/complete/`. The source gate can be rerun from the repository
root with:

```sh
python3 -B exploration/recovered_second_frontier001/b30/winning_attack/early33_main/source_proof/verify.py
```

This is a completed source contract. The earlier ordinary early33 controller
and any complete b30 second-opening claim require their separate composition
gates. Discovery snapshots, journals and partial books are candidate data and
supply no proof premise to this completed source.
