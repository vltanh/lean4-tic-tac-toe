# A universal frontier with X at the center

From the position after six rounds

| Player | Marks |
|---|---|
| X | 1, 14, 29, 62, 98, 113 |
| O | 4, 38, 41, 72, 81, 112 |

O can prevent every future X win. Against every legal continuation, the
prescribed replies reach a permanent slice-and-pairs defense by round eight
or nine. Cell numbers are `25x + 5y + z`, so X owns the center, cell 62.

This is an independently checked Python certificate from the displayed
position. It does not establish that O can force that position from the
center opening. The unrestricted empty-board game remains open in this
repository.

## Ordinary move order

If X7 is different from 0, O7 plays 0. `main.json` covers every unordered pair
of remaining X7/X8 marks. After observing X8, O selects the table's O8 reply
and hands off to its certified permanent defense. The 112 choices of X7 and
111 choices of X8 give 12,432 ordered branches. The table checks 6,216
unordered cases because the final occupied sets are the same in either order.

If X7 is 0, O7 plays 100. If X8 is different from 93, O8 plays 93.
`early_zero.json` supplies an O9 reply for every pair of remaining X8/X9
marks: 5,995 unordered cases representing 11,990 ordered branches.

If X7 is 0 and X8 is 93, O7 still plays 100 and O8 plays 31.
`early_93.json` supplies an O9 reply for all 109 legal X9 moves. The
exceptional first move therefore contributes 12,099 nine-round branches.
Every O choice is made after the preceding X move, without using later
information.

## Certificate and independent replay

Each JSON file gives fixed X and O marks, a degree, a sorted variable-cell
list, and rows `[final_O, axis, five_masks]`. Each corresponding `.coverage`
file is a little-endian array of unsigned 32-bit row numbers, starting at 1.
It selects a row for every subset of variable cells of the prescribed degree.
For zero-based sorted ranks `r_0 < ... < r_(k-1)`, the subset's index is
`sum(binomial(r_i, i+1))`.

The masks reserve five independent planar games. Every remaining live
transverse line receives two free response cells, disjoint from the local
supports and from the other pairs. The pairs may vary with the X subset;
the verifier reconstructs them by matching. The existing exact local-game
checker verifies all five planar games. These checks establish a permanent
defense against arbitrary future X play, by the same component argument used
in [the six-round construction](../SLICES.md).

`verify.py` checks all 109 winning lines at every table position, verifies
legal replies and the absence of an immediate X win, and checks the complete
ordinary move-order reduction above. It uses Python's standard library and
the existing independent checkers in `three_round/` and `four_round/`.
It does not load a search library, learned catalogue, or SAT solver.

Run from the repository root with assertions enabled:

```sh
python ordinary-5x5x5/center_frontier/verify.py
```

The three tables contain 625, 596, and 33 support rows. The verifier checks
6,216 + 5,995 + 109 = 12,320 table positions, representing all 24,531 terminal
branches of the ordinary strategy from the displayed six-round position.
