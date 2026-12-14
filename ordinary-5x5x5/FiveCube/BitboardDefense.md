# From numeric component certificates to ordinary cube play

`BitboardDefense.lean` connects the shared finite-component checker directly
to the five-cube board and its ordinary-game predicate. The cell numbering
is `25*x+5*y+z`, so bit p records ownership of cell p.

## Geometry and composition

`lineMask` encodes all five points of a geometric line. `targets` enumerates
the proper line patterns and removes duplicate masks. Lean proves both
`targets.length = 109` and an equivalence between `FiveCube.HasLine` and
completion of one of these numeric targets. The equivalence holds for
arbitrary mark predicates, without assuming a particular certificate.

`book` transports a Lean-proved numeric `LocalBook` to the tuple board.
`parts_book` combines the existing `LocalFamilies.compose` theorem with
that transport. Its premises are actual Lean proofs of each local game
and an exact successful `checkParts` computation. The check establishes
that component cells are free and disjoint and that every unblocked full
line contains a protected local target.

`parts_nonloss` gives ordinary nonloss for every remaining move horizon.
`parts_reply_nonloss` also checks a prescribed O reply, connects the
numeric bit update to `FiveCube.put`, and proves nonloss before that reply.
`moves_book` handles an exhaustive table of legal X moves and their
certified O responses. Mandatory replies and the final full-board boundary
are inherited from the proved [ordinary local-defense interface](LocalDefense.md).

## Concrete application

The [h20/h100 guard](H20Guard/README.md) supplies concrete proofs for all
the premises. Its 113-response numeric book and 924 finite local-game
proofs compile in Lean, and its coordinate exchange gives the second
physical guard. This is a complete formal proof of those two stated
late-game positions, not a formal proof of every source archive or any
earlier opening.

No checksum, Python success flag, external solver, `sorry`, or native
decision oracle supplies a Lean proposition. The generated finite checks
use `decide +kernel`. The theorem-dependency audit permits only Lean's
standard `propext`, `Classical.choice`, and `Quot.sound` axioms.
