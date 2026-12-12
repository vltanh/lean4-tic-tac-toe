# Generic left H8 source

This package is a pure response source for the exact frame

- fixed X cells: `{1, 4, 93}`;
- O before its eighth move: `{0, 31, 33, 62, 91, 120, 124}`;
- X has eight marks, including the three fixed cells.

The raw domain contains `C(115, 5) = 153,476,148` positions. The independent
geometry excludes exactly 1,164 actual X wins and 18 nonwinning double fours.
The required source therefore contains 153,474,966 positions. A default
`Family` refuses to load until its own complete cold receipt exists and all
code and data pins match. Geometry reports and candidate coverage do not
satisfy that contract.

## Data and verification

`complete/originals.bin` is a self-contained `D5POOL1` archive: an eight-byte
magic value, a little-endian unsigned 64-bit record count, then records encoded
as `<BB5I` (reply, slice axis, five 25-bit planar masks). `source.json` binds
the exact frame, dimensions and archive hash. No historical source receipt,
selector, saved matching or coverage bitmap is a proof input. The separate
`provenance.json` records discovery inputs without granting them authority.

The cold gate freshly checks every retained original's five local games on
the target O board. Fixed-size row shards run in fresh bounded Python
processes; each authenticates the same complete input map before and after
replay. The parent requires the exact, nonoverlapping partition of all rows.
It then runs one native coverage proof from an empty bitmap. Exact Hall
conditions handle deletion of the five variable X cells; an unsupported
component expansion uses a fresh double matching. The native and independent
Python generators must agree on all 109 lines, variables and every excluded
index, and every safe position must be covered.

The final runtime checks include rejection of every excluded root, actual
forced replies, quiet-fork responses, and four complete pure plays to the
63-X/62-O full-board draw. An O winning line never terminates a pure policy.
All input pins and runtime aliases/resource limits are checked again before
the deterministic completed receipt is written.

This is an external finite source certificate using the repository's public
local-game and double-matching primitives. It does not add a Lean theorem or
by itself complete an opening. Compilation and execution retain the same
external Python/C++ trust boundary as those primitives.

## API

`source.Family().reply(x8)` returns `(q8, policy)`. The policy contains exact
occupied sets, `mode="pure"`, `remaining=0`, and its flat certificate.
`Family.step(policy, xp)` preserves pure continuation and returns `DRAW` only
on the full board. A unique current-four hole is necessarily the returned
reply. There is no contract to provide an arbitrarily requested quiet reply.

Module and instance `proof_inputs()` include the completed receipt. The
family also exposes `receipt` and `pin_check()`. Native lookup stores compact
original masks and shares crossing geometry by `(reply, axis)`; every returned
position receives a fresh actual matching and public certificate check.

## Commands

Run commands from the repository root, using this package's relative path as
`PACKAGE` below:

```sh
python3 -B -u "$PACKAGE/verify.py" --geometry --report /tmp/left-geometry.json
python3 -B -u "$PACKAGE/finalize.py" --pool compact-originals.bin repair-originals.bin
python3 -B -u "$PACKAGE/verify.py" --workers 2 --report /tmp/left-full.json
```

Normalization creates candidate data only. The complete gate must pass before
its receipt can be installed as `complete/verified.json`. For a first full
gate, omitting `--report` writes that path only after all checks succeed.
