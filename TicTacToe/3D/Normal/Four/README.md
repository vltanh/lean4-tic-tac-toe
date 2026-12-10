# Qubic

The first player wins ordinary tic-tac-toe on the four-cube by opening in a corner. Patashnik established the game value by a computer-assisted strategy. The Lean proof uses the corner portion of the proof certificate recorded by mjqxxxx. [Patashnik](https://doi.org/10.1080/0025570X.1980.11976855) · [Qubic certificate](https://github.com/mjquist/qubic-proof) · [Lean theorem](Strategy.lean)

After a strategic move, the certificate covers the legal replies by a forcing sequence or a certified position. A forcing move threatens a line on the next turn. If the opponent can neither win immediately nor stop both threats of a fork, the first player wins. The checker can use one forcing sequence for several opponent replies by checking which lines can survive those replies. Line-preserving permutations transport a continuation to each position it represents. [Tactical checks](../../../Common/OrdinaryAcross.lean) · [Symmetry proofs](../../../Common/OrdinarySymmetry.lean)

The packed checker tests the line masks in parallel. Lean proves that these operations agree with the scalar tests for completed lines, safe replies, and forcing sequences. Symmetry checks can read the marked cells directly from the board mask. [Packed checks](PackedChecks.lean) · [Symmetry transport](SparseTransport.lean)

## Verification

From the repository root, run `lake build 'TicTacToe.«3D».Normal.Four.Strategy'`. The generated Lean certificate and the finite checks suffice for the build. [Certificate](Certificate)

To regenerate the Lean source from the [pinned Qubic certificate](https://github.com/mjquist/qubic-proof/tree/d95ef624694c6cfdcf00e11efcabee131ecb0638), run these commands from this directory. The kernel checks the result independently of those scripts.

```sh
python3 extract_graph.py /path/to/opening_combined.tsv /path/to/qubic_verifier.py /path/to/corner.json
python3 generate_certificate.py /path/to/corner.json
```
