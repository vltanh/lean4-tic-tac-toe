# Ordinary defense from a center-owned five-round position

O has a nonlosing ordinary strategy from

`X5={14,29,62,98,113}, O5={4,41,72,81,112}`,

with X to move. All 115 legal sixth X moves and every later legal continuation are covered. O wins or establishes a permanent
full-board defense by round ten. X already owns the center, cell 62.

This theorem starts after the specified five-round prefix. It does not force
that prefix from a center opening. **The empty-board outcome remains open.**
The certificate is checked independently in Python/C++ and is not yet
formalized in Lean. Cells are `25*x+5*y+z`, with coordinates from 0 through 4;
ordinary play uses all 125 cells and all 109 five-cell winning lines.

## Replay

From the repository root, with Python 3.10+ and a C++20 compiler:

```sh
python3 ordinary-5x5x5/center_five/verify.py
```

The default command checks every certificate and then the complete ordinary
controller. It uses only public verification code and a fresh compiler build.
No discovery catalogue, native search library, SAT solver, or prebuilt binary
is needed. Keep Python assertions enabled. The manifest binds every file and
the exact ordered archive parts; archive files never exceed 3,000,000 bytes.
The verifier reassembles the archive and checks its complete SHA-256 before
extraction.

## Ordinary controller

O6=0 unless X6=0, when O6=38.

If X6 is not 0, O7 takes the first free cell in 38, 86, 110. The usual reply 38
enters the main table. Reply 110 enters the small `86` table. Reply 86 leaves the
pair 38/113 on `{13,38,63,88,113}`; after X8, O8 takes the first free cell in
63, 13, 88. Three complete ninth-round tables handle those choices. The `13`
table uses complete tenth-round books for its 1,570 difficult parents,
choosing O9 from 61, 64, 60 and checking every legal X10 reply.

If X6=0, O7=100 unless X7=100, when O7=93. In the usual case O8 takes the
first free cell in 93, 31, 124. These choices enter the zero table, the early-93
table, or the explicit 31/93 collision book. In the X7=100 exception, O8=50
unless X8=50, when O8=25; two complete ninth-round tables cover both choices.

The routing checker verifies every reply is legal, every occupied set has
the claimed table domain, and X cannot win before the next certified O
response. The outer controller checks 12,995 ordered X6/X7 histories and
25,425 dispatches to the eight continuation families. The controller for cell 38
separately checks all 6,216 possible X8 occupied sets.

## Certificate domains

| Table | Parent positions | Direct handoffs | Complete later books | Latest round |
|---|---:|---:|---:|---:|
| main | 234,136 | 234,101 | 35 | 9 |
| zero | 221,815 | 221,788 | 27 | 10 |
| early 93 | 5,995 | 5,992 | 3 | 10 |
| early 86 | 111 | 108 | 3 | 9 |
| 38 branch, O8=63 | 221,815 | 221,809 | 6 | 10 |
| 38 branch, O8=13 | 5,995 | 4,425 | 1,570 | 10 |
| 38 branch, O8=88 | 109 | 106 | 3 | 10 |
| early 100 | 5,995 | 5,995 | 0 | 9 |
| early 100/50 | 109 | 109 | 0 | 9 |
| **Total** | **696,080** | **694,433** | **1,647** | **10** |

Every entry is nonwinning for X; there are no winning-position exclusions.
The separate 31/93 collision book has all 109 next X replies, including two
complete 107-reply tenth-round continuations, for 321 terminal replies.

Python independently solves the local planar blocking games. A freshly
compiled standalone C++ checker reconstructs every crossing-line matching
for every table entry. A positive coverage token selects a direct permanent
defense; `0xfffffffe` selects a later response book. The native checker
confirms that its parent is nonwinning, and Python binds that exact parent
to a complete legal-response book. Missing entries are rejected. The
combined local strategies and disjoint pairs defend the full board against
arbitrary play for the remainder of the game.
