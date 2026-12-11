# The fifth-move interception at 104

This package gives an ordinary nonlosing continuation from
`X5={0,1,43,91,104}`, `O4={4,20,33,62}`, with O to move.
O reaches a permanent defensive certificate by **O8** and can continue
answering legal X moves afterward. Cells are indexed by `25*x + 5*y + z`.

O plays41. If X6 differs from31, O plays31 and enters the main source:

- X7 contains `{0,1,43,91,104}` and two distinct legal variable cells;
- O6 is `{4,20,31,33,41,62}`;
- all **6,441** positions are nonwinning for X;
- **6,437** have a direct pure O7 certificate, using 823 original allocations;
- the remaining **four** positions have a legal O7 move followed by a
  complete 111-response O8 book.

The four later books have colex indices `108,1228,2368,5372`. The first
two use quiet O7=78; the other two answer a current four. Each book covers
every legal X8 move with a pure certificate for the actual occupied sets.
These are explicit one-response continuations, with no unresolved entry.

If X6=31, O instead plays83. The early31 book covers all **113** legal
X7 moves: 112 have direct O7 certificates, and X7=121 forces O7=61,
followed by a complete 111-response O8 book. No source leaf relies on a
virtual O win or excludes an actually reachable X-winning position.

## Independent replay

```sh
python3 -B ordinary-5x5x5/general43_guard/special104_main/verify104.py
```

The gate regenerates all 109 winning lines and the complete source and
setup domains. It checks every later-book child, freshly solves all
original local games, and rebuilds all 6,437 direct crossing matchings
while comparing the independent Hall calculation. It then executes all
115 X6 prefixes, all 12,995 X6/X7 histories, and all 999 actual later
arrivals. The two arrival orders into each main book are both checked.

The complete portable gate passed in **524.479 seconds**, with peak
Python RSS **90,800 KiB**. It executed **14,118 actual source calls**,
including eight further responses after direct and later handoffs. The
deterministic `verified.json` receipt pins every proof input; timing and
memory are printed separately. Assertions must remain enabled. Discovery
programs, saved game answers, and saved matchings are not proof inputs.

## Interface

Construct `general43_guard.special104_main.source104.Family()` and call
`start(x5)`, followed by `advance(node, x_move)`. Each node states the
actual `x`, `o`, and `reply`. `setup6`, `main7`, `early7`, and `reserve`
have further certified responses. `handoff`, `OWIN`, and `DRAW` are
terminal cuts; `handoff` remains playable. Construction requires the
complete receipt matching the current proof-input bytes.

This source closes one fifth position. The containing guard and opening
composition establish their larger domains separately; this package
alone claims no earlier opening or empty-board result and adds no Lean
theorem.
