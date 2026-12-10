# What changes if five consecutive marks win?

Use unrestricted placement on an n × n × n lattice board. In this variant a run of five or more wins in any of the 13 ordinary cube directions. Overlines count.

For n < 5 every play fills the board in a draw. For n = 5 the variant coincides with the unresolved ordinary 5 × 5 × 5 game. For n ≥ 6 it has a different family of targets. Writing m = n − 4, there are

    3 n² m + 6 n m² + 4 m³

length-five segments. Each moving coordinate has m possible starts and each fixed coordinate n choices. The three terms count axis, plane-diagonal and body-diagonal directions. At n = 6 this gives 392 winning segments. The six-in-a-row certificate covers the 148 full lines.

## A possible drawn play on every cube

Color (x,y,z), with coordinates starting at zero, according to whether (1 + x + 2y + 4z) modulo 8 belongs to {0,1,2,3}. Along a winning direction (a,b,c), the increment s = a + 2b + 4c is nonzero modulo 8. Indeed the largest nonzero term in absolute value exceeds the sum of all smaller weights, and |s| ≤ 7.

If s is odd, five consecutive cells visit five distinct residues. No color contains five residues. If s is twice an odd number, two steps change the residue by 4 and switch colors. If s is 4 modulo 8, one step switches colors. Every length-five segment therefore has both colors.

The coloring also has the right move counts. In eight successive positions along any one coordinate, the two colors occur four times each. Thus the difference between the color counts on an n-cube depends only on n modulo 8. Direct summation on the eight residual cubes gives the following values (the first color counts positively).

| n modulo 8 | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Difference | 0 | 1 | 0 | −1 | 0 | 1 | 0 | −1 |

Give the larger color class to the first player if the counts differ and fill the two classes on alternating turns. Every prefix stays free of winning segments. This constructs one legal drawing history for every n. Determining what either player can force requires a separate strategic argument.

## Relation to planar Gomoku

The unrestricted 15 × 15 planar game has a first-player win. For n ≥ 15 this gives a win for the attacking player in the **Maker–Breaker** fixed-five cube. Restrict play to one 15 × 15 layer and simulate a planar response for any defender turn spent outside it. A virtual replacement mark only strengthens the simulated defender. In ordinary cubic play the opponent can also win with a line outside the layer. A proof for that game must account for these additional threats.

- [Cain, Raymond and Källersjö, “Cubic tic-tac-toe: A matching-based approach,” §6.2](https://arxiv.org/html/2509.21494v1#S6.SS2)
- [Allis, van den Herik and Huntjens, “Go-Moku Solved by New Search Techniques”](https://doi.org/10.1111/j.1467-8640.1996.tb00250.x)
