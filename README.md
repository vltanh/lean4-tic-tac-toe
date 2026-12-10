# Tic-tac-toe on squares and cubes

In ordinary tic-tac-toe, completing a line wins. In misère play, completing a line with your own marks loses. Both versions use distinct marks and end in a draw if the board fills without a line.

| Board and rule | Perfect play | Verification |
| --- | --- | --- |
| [Ordinary $6×6×6$](3D/Normal/Six/README.md) | Draw. The second player can prevent a line even in the Maker–Breaker game. | Lean checks the reduction from a valid opening book. Python and C++ replay the concrete strategy. |
| [Misère $3×3×3$](3D/Misere/Three/README.md) | The center wins. A corner, edge midpoint or face center loses. | Lean checks the center strategy and the reduction of uniqueness to the minimax values. C++ checks those values. |
| [Misère and ordinary $3×3$](2D/Misere/Three/README.md) | The center alone draws in misère play. Every opening draws in ordinary play. | Lean checks the complete opening classification. |

## Manuscripts and verification

Each case has a manuscript with the game rules, proof, and correspondence with the Lean statements.

| Case | Manuscript | Palomar |
| --- | --- | --- |
| Ordinary cube | [PDF](3D/Normal/Six/docs/paper/main.pdf), [LaTeX](3D/Normal/Six/docs/paper/main.tex) | [Comparator](3D/Normal/Six/Palomar/comparator.json), [metadata](3D/Normal/Six/Palomar/formalization.yaml) |
| Misère cube | [PDF](3D/Misere/Three/docs/paper/main.pdf), [LaTeX](3D/Misere/Three/docs/paper/main.tex) | [Comparator](3D/Misere/Three/Palomar/comparator.json), [metadata](3D/Misere/Three/Palomar/formalization.yaml) |
| Square | [PDF](2D/Misere/Three/docs/paper/main.pdf), [LaTeX](2D/Misere/Three/docs/paper/main.tex) | [Comparator](2D/Misere/Three/Palomar/comparator.json), [metadata](2D/Misere/Three/Palomar/formalization.yaml) |

Run the following commands from the repository root. The project uses the standard library of the pinned Lean toolchain.

```sh
lake build
lake env lean scripts/Audit.lean
lake env lake comparator --config=3D/Normal/Six/Palomar/comparator.json
lake env lake comparator --config=3D/Misere/Three/Palomar/comparator.json
lake env lake comparator --config=2D/Misere/Three/Palomar/comparator.json
```

Build a manuscript by running `tectonic main.tex` in its `docs/paper` directory. The case READMEs give the external replay commands for the cubic results.

The manual Palomar preflight workflow takes the case directory and the submitter's authorization relationship.

[Credits](CREDITS.md) · [Apache-2.0 license](LICENSE)
