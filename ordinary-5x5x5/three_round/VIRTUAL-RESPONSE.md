# Responding from a virtual earlier handoff

Let `A` and `B` be the actual X and O marks just after an X move, with
`|A| = |B| + 1`. Suppose neither player has already won. If there is a mark
`p ∈ A` such that `(A \ {p}, B)` is a certified position from which O can
prevent every future X win, then O can prevent every future X win from the
actual position as well.

The deleted mark need not be the most recent X move. The winning conditions
and legal future moves depend only on the occupied sets. In the virtual
position, X can legally play `p`. Apply the certified strategy's response to
that move. The resulting occupied sets are exactly the sets obtained by
playing that response in the actual position. The same strategy therefore
continues from the actual state. If the added X move fills the board without
a winning line, the result is already a draw.

For a slice-and-pairs certificate the first response is constructive:

1. If `p` lies in an active local slice target, the exact local game supplies a
   legal response in that slice. Remove the two played cells from its support.
2. If `p` is an endpoint of a transverse response pair, take the other endpoint.
   That transverse line is now blocked. Every other reserved pair remains free.
3. If `p` lies outside all active resources, take a free cell. Such an O mark
   only removes X target obligations. A local support or transverse pair that
   loses a cell to O no longer needs to defend any target containing that cell.

An immediate O win may be taken in any case. A valid certificate cannot let
the virtual X move `p` complete a winning line; the constructor nevertheless
checks the actual X marks explicitly before using the certificate.

`lift_response.py` implements these cases independently of the search code.
It checks the virtual handoff, reconstructs the transverse pairs by matching,
uses the independent exact local-game checker to choose a local response, and
checks the resulting handoff on the actual occupied sets. The return value is
an ordinary legal O move together with a certificate accepted by the existing
verifiers. Terminal results use no move and must end the branch.

## Covering several possible X moves

Fix O's marks and an X base `S` containing two fewer marks. Form a graph on the
remaining cells: an edge `{a,b}` means that `(S ∪ {a,b}, O)` has a verified
handoff with those same O marks. After three additional X marks `{a,b,c}`,
any edge among the three permits the construction above: delete the third
mark and use that edge's certificate.

Thus, when `{a,b}` itself is not an edge, all next choices `c` are covered
exactly when `a` and `b` have no common non-neighbor among the legal choices
for `c`. Any unresolved common non-neighbors require separate defenses.
O's preceding move and resulting O set must be chosen before `c`; the edge
certificate and deleted X mark may be selected after `c` is observed. All
occupied-cell and earlier-terminal checks remain necessary when this graph
argument is inserted into a move tree.
