# Delayed-counter ordinary continuation

This package proves a complete ordinary-game continuation for **3,832 exact
positions after O's seventh move**. From every stated position, O wins or
reaches a permanent defense by **O12**, against every legal continuation by X.
The game itself need not finish by round 12.

The theorem starts at the specified occupied sets. It does not establish a
strategy for reaching them from an earlier opening or from the empty board.
The Python/C++ verification is not yet formalized in Lean.

## Exact scope

Cells use `25*x + 5*y + z`, with each coordinate in `{0,1,2,3,4}`. Set

```
Q = {0,4,31,33,62,91,124}
A = {1,93,121}
r = 120
s = 4
```

In each row below, X has seven marks and moves next. A line called
**outside** is one of the 109 geometric winning lines disjoint from Q.
The hole of an X four is its sole unoccupied fifth cell before O blocks it.

| Domain | Required X marks and outside four | Actual O marks | Roots | Bound |
|---|---|---|---:|---:|
| Both endpoints empty | `A ⊆ X`, `X ∩ Q = ∅`, `r ∉ X`; an outside four has hole `h ∉ Q ∪ X ∪ {r}` | `(Q−{s}) ∪ {h}` |3,780|O12|
| First hole is r | `A ⊆ X`, `X ∩ Q = ∅`, `r ∉ X`; an outside four has hole r | `(Q−{s}) ∪ {r}` |4|O8|
| r already belongs to X | `A∪{r} ⊆ X`, `X ∩ Q = ∅`; an outside four has hole `h ∉ Q ∪ X` | `(Q−{s}) ∪ {h}` |48|O8|

These are complete per-row domains, not samples. The regenerated geometry
checks that X's outside four is unique before the block, that the stated
positions are legal and nonterminal, and that the three domains are disjoint.
No later interception of r or s is excluded from the theorem.

## Verify

From the repository root:

```sh
python3 ordinary-5x5x5/delayed_counter/verify.py
```

Requirements are Python's standard library, a C++20 compiler, and the public
`normal_expansion/pair_1_121.json.gz` source file. A different compiler can be
selected with `--compiler`; `--report PATH` saves the freshly checked counts.
The checker must run with Python assertions enabled.

The default gate performs all of the following:

1. Regenerates the 109 lines and every root in the three domains. It checks
   all 7,560 main virtual-completion bindings, the four endpoint bindings,
   and all 5,280 normal-family bindings for the occupied-endpoint branch.
2. Replays the 48 exceptional X8=s certificates in
   [occupied_endpoint.json](occupied_endpoint.json), using the independent
   local-game and fresh crossing-matching checker. The file's keys must equal
   the independently regenerated domain exactly.
3. Checks the SHA-256 of the unchanged compact pair 1,121 source, converts its
   original fields to the public bulk schema in a temporary directory, and
   calls [support_union](../support_union/README.md). This freshly checks all
   44,054 local allocations and reconstructs their complete coverage from
   scratch: 6,672,864 nonwinning X8 positions, with exactly 12 geometric X-win
   exclusions. No saved coverage array or decision diagram is read.
4. Freshly compiles [five_blocks.cpp](five_blocks.cpp), regenerates the 60
   eligible outside lines, and checks all 5,461,512 five-line subsets used in
   the round 12 bound.
5. Exercises the constructive response adapter on exact source handoffs,
   including both common forced blocks and every reply to its closing
   counter. These execution checks supplement the general proof below; the
   unrestricted quantifier comes from that proof and the complete source
   family, not from sampling continuations.

The native source-family check is capped at 512 MiB. Failure of allocation,
compilation, local-game verification, matching, domain coverage or any
assertion rejects the gate.

## Two defensive completions

A *Maker–Breaker defense* means that X has no winning line initially and O
can prevent X from ever completing a line, even if O has a line in the
virtual position. A full board without an X line is successful. The public
slice/local-game/pairing handoff certificates give this stronger property.

Consider any real, nonterminal equal-turn position `(X,O)` with r,s empty,
where a winning line consists of r,s and cells already owned by O. Suppose
there are Maker–Breaker defenses, with X to move, for both

```
V_r = (X ∪ {r}, O ∪ {s})
V_s = (X ∪ {s}, O ∪ {r}).
```

Then O has an unrestricted ordinary nonlosing strategy from the real
position. The two virtual policies need agree only when their reply is
forced.

If X takes r, O takes s and adopts `V_r`. If X takes s, O takes r and adopts
`V_s`. Neither X move can already win: the relevant virtual position already
contains that X endpoint and has a defensive strategy.

Otherwise feed X's move a to both virtual games. An actual X win would also
be a virtual X win and is impossible. An actual four with hole r would
already be a completed X line in `V_r`; a four with hole s would be completed
in `V_s`. Thus any actual four has a hole h outside `{r,s}` and survives in
both virtual games. Every defensive reply in each virtual game must take h.
Two distinct holes are impossible. O plays this common h in all three games
and maintains both defenses. This covers any length of forced-block chain.

At the first actual X move creating no live four, O takes s. The real counter
now threatens r. If the next X move is elsewhere, X cannot win first: its
previous position had no live four, and O's intervening mark cannot create
one. O wins at r. If X takes r, the real position before O's reply is exactly
the position after feeding a to `V_r`. O makes that pending defensive reply
and adopts the resulting permanent defense.

The full-board boundary is also covered. If that virtual X move fills the
board, the virtual board is nonwinning for X. In reality, O takes s and X's
only remaining move is r, reaching the same draw without requesting a
nonexistent O move.

Virtual O wins are deliberately ignored. A virtual O line may use a mark
that O does not yet own in reality. Only an actual O win can end the ordinary
game during the simulation.

## Why the existing family supplies both completions

The complete source theorem is
[normal_expansion/pair 1,121](../normal_expansion/README.md): with O7=Q, every
nonwinning X8 set containing `{1,93,120,121}` has a direct defensive O8 reply.

For a main root, the first virtual completion is

```
(X7 ∪ {120}, Q ∪ {h}).
```

Its X8 set belongs to the source family. The outside four remains live
before the virtual O8 move, so every defensive reply is h. The source theorem
therefore supplies the required completion.

For the second completion, let `rho` exchange coordinate ranks 0 and 4 while
fixing 1, 2 and 3. The involution

```
g(x,y,z) = (rho(y), rho(x), rho(z))
```

preserves all 109 lines. It exchanges cell 1 with 121 and 4 with 120, fixes 93,
and maps `Q−{4}+{120}` to Q. Thus it maps

```
(X7 ∪ {4}, Q−{4}+{120,h})
```

to another source-family completion, with its required reply g(h). Pulling
that certificate back through g gives the second Maker–Breaker defense.
The checker verifies every source binding directly; in particular, none of
the virtual X8 positions is an excluded winning position.

The real counter line is `{4,33,62,91,120}`. Its three middle O marks are
present at every main root, so the two-completion lemma applies immediately.

## The finite round bound

During a continuing dual simulation, X avoids Q and r: all cells of Q except
s are already O, while taking r or s immediately ends the simulation. Every
blocked outside four therefore lies on one of the 60 lines disjoint from
`Q∪{r}`.

Each historical block has a distinct O hole that is private to its line
among all historical blocked lines. An earlier O hole cannot belong to a
later live line. A later O hole cannot be one of an earlier line's four
permanent X marks. Consequently five historical blocks require five distinct
lines, each with a private cell, and X must contain their entire union except
those five private holes.

The fresh census proves that such a union needs at least 12 X marks. At the
initial root there is already one blocked outside four. A continuing block
can occur at X8, X9 and X10, but another at X11 would be a fifth historical
block with only 11 X marks. It is impossible. By X11, X has taken an endpoint
or O can close the counter at s. In the latter case O wins or reaches the
permanent defense by O12.

## The two short extensions

For the four roots with hole r, O7=r blocks the outside four and makes an
actual counter at s. The four used all four extra X marks, so every other
live line has at most two X marks. X8 cannot win first. Any move except s
allows O8=s to win. If X8=s, applying g reaches the complete normal source
family, which supplies a defensive O8 reply.

For the 48 roots where r is already X, the outside four uses one fixed point
of `{1,93,120,121}` and all three extra X marks. Blocking it again leaves at
most two X marks on every other live line. For X8≠s, the actual X8 set belongs
to the normal source family; its virtual O8 reply is forced to h. Playing s
in reality produces exactly the same final O set `Q∪{h}`, so the same
certificate applies. The sole different response X8=s has a directly checked
certificate for each of the 48 roots in the small accompanying JSON file.

## Constructive interfaces

[strategy.py](strategy.py) loads only the hash-bound public source masks and
the 48 collision certificates. Its `NormalFamily.find` returns a support only
after an independent crossing check. `start` constructs both completions for
a main root; `endpoint_response` and `occupied_response` handle the two short
extensions.

[response.py](response.py) implements the two-completion strategy. `advance`
handles a real X move while both completions are active. It either preserves
both defenses, returns an immediate permanent handoff, reports an actual O
win, or creates the one-move counter handled by `settle_counter`. Its pure
defensive response function contains no virtual O-win shortcut.

All later X choices are legal ordinary-game choices. The remaining limitation
is entirely before these 3,832 root positions: this package does not solve the
earlier opening controller.
