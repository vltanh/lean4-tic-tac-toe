# Owned32 fifth: sources and ordinary counter

Exact entry: X5 = `{1,32,91,120,124}`, before O4 = `{0,31,33,62}`.
The proposed first reply is O5 = 24.

Both cold gates passed. The package proves ordinary nonloss for this exact
fifth, beginning with O5 = 24. It makes no earlier-third claim and gives no
uniform early handoff round for the ordinary counter. Default runtimes require
the completed source and controller receipts with their exact current pins.

The source gate checked 448 actual pure terminal occurrences: 337 at O7 and
111 at O8. It also checked 385 continued pure certificates and seven full-board
draws. The ordinary gate exhausted all 115 sixth and 12,995 seventh interfaces,
checked 27,991 resulting pure policies, and verified both compliance and decline
at 11,456 pending-counter states. Twelve ordinary full-play fixtures ended in
actual O wins. Source replay took 55.188 seconds; ordinary replay took 203.614
seconds. Timing and memory values are log metadata, outside the deterministic
receipts.

## Source boundary

Let D = `{0,24,31,33,62}` and R = `{43,81,100}`.

| Contract | Fixed X marks | O marks before/at the entry | Entries |
| --- | --- | --- | ---: |
| Virtual43 | X5 plus 43 | after O7 = D plus 81,100 | 112 |
| Virtual81 | X5 plus 81 | after O7 = D plus 43,100 | 112 |
| Ordinary early100 | X5 plus 100 | before O6 = D plus 81 | 113 |
| Actual interception | X5 plus 43,81 | before O6 = D plus 100 | 1 |

Virtual43 and early100 are pure at O7. Virtual81 has 111 pure O7 entries and
one complete 111-child pure H8 book at source cell 18, giving maximum remaining
depths 0, 1, and 0 for markers 43, 81, and 100 respectively.

Each source-variable entry adds one X mark. All initial source positions are
quiet, and none is excluded. The interception replies at O7 = 67. The early100
entry whose new X mark is43 is included in its ordinary 113-entry contract;
it uses its own actual reply rather than a virtual-source assumption.

`source.Family(43|81).lookup(x7)` returns a policy at the fixed post-O7 board.
`source.Family(100).reply(x7)` returns the actual O7 cell and resulting policy.
Every family supplies `step(policy, xp)`, `receipt`, `max_remaining`,
`proof_inputs()`, and `pin_check()`. `literal_reply(x7, before_o6)` returns the
actual interception reply and pure policy.

Pure policies have remaining depth zero. Finite policies carry an opaque
marker/cell/path selector and strictly decreasing exact depth, with complete
legal-child sets and only pure terminals. The shared counter currently accepts
at most eight finite reply levels. Source play ignores virtual O wins; only a
full board permits a `None` reply with `DRAW`.

## Ordinary controller

`controller.Family().start(x5)` plays24. `after_sixth(x6)` and
`advance(state, xp)` preserve exact actual X/O sets.

For a normal sixth outside R, O6 = 100 and the completed virtual43/81 sources
instantiate the two-endpoint counter. Equal preview replies are played and
restore both completed source invariants. Unequal previews retain the exact
child policy pending the forced endpoint. Any finite child remains opaque and
unchanged until its missing actual mark arrives.

If X6 is43 or81, O6 = 100. Taking the other endpoint at X7 invokes the actual
interception; every other X7 permits O to take that endpoint and adopt the
corresponding virtual source. If X6 is100, O6 = 81 and the ordinary early100
reply family handles all 113 next X moves.

The geometric interface contains 115 sixths and 12,995 ordered seventh bindings.
The ordinary argument follows the published
`FiveCube.CounterDefense.two_endpoint_nonloss_of_books` theorem, whose
workspace import closure is pinned. Concrete source data are externally
checked Python certificates; no Lean data theorem is claimed here. Actual
board vacancies decrease at every round. There is no claimed uniform early
handoff round for the ordinary counter.

## Normalization and cold gates

The virtual input is the complete 43/81 candidate catalog with
`base_x6`, `o7`, and `entries` fields. The early100 input must be exactly:

```text
{base_x6, before_o6, entries: {"X7_cell": [actual_O7, certificate_or_node]}}
```

A finite node is the standard exact `{x,o,book,unknown:[]}` record; each book
entry is `[actual_O_reply, certificate_or_child_node]`. The optional late
argument inserts a complete node at a specified virtual-source cell.

Run from the repository root:

```sh
python3 -B exploration/recovered_third_1_91_120/root_owned32_literal/source_proof/finalize.py --virtual VIRTUAL.json --early100 EARLY100.json --literal LITERAL_REPORT.json --late 81:18:NODE.json
python3 -B -u exploration/recovered_third_1_91_120/root_owned32_literal/source_proof/verify.py
python3 -B -u exploration/recovered_third_1_91_120/root_owned32_literal/source_proof/controller_verify.py
```

The finalizer only normalizes candidates. The source gate independently
regenerates the geometry, freshly checks every actual pure terminal, binds
every finite callback, and tests permanent continuation to full-board draws.
The controller gate requires that completed source receipt, exhausts every
sixth/seventh interface, validates retained source payloads and resulting pure
certificates, and checks pending compliance/decline and continued endpoint
adoption. All executable/data pins and bounded runtime aliases are checked
before receipts are installed.

`controller_verify.py --geometry-only` writes an explicitly conditional report
and does not create either completed receipt. Discovery tools and candidate
truth flags are never imported by either cold gate.
