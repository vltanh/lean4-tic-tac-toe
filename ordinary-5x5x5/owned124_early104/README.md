# Owned124 early104 reply source

This package verifies a reply source at the exact frame

- X7 contains `{1,104,120,124}` and three additional free cells.
- Before O7, O6 is `{0,4,20,33,62,91}`.

The default `Family` fails closed until `complete/verified.json` is present and matches every current proof input.

## Exact scope

The 115 variable cells give 246,905 raw positions: 245,856 quiet positions, 1,040 single fours, six quiet forks, and three X wins. The source contract covers **all 246,902 nonwinning positions**. The only exclusions are X-win indices 209612, 227481, and 246904. Every current four receives its unique forced O7 reply.

The normalized source contains 246,847 direct pure replies and 55 finite replies. Those finite replies are complete 111-response books with 6,105 flat pure H8 leaves. There are 10,838 retained original allocations. The maximum remaining source depth after O7 is one: each initial policy is already pure or becomes pure after the next X/O response.

The declared earlier route needs 246,901 positions. It omits quiet index 109649, `X7={1,90,92,94,104,120,124}`, which this larger source also proves. An independent census checks all 6,531 quiet H6 predecessors and 738,003 ordered H6/H7 bindings. This package does not establish the earlier routing defenses, a whole-fifth strategy, or an earlier opening theorem. These Python/C++ certificate replays are not a new Lean kernel theorem.

## Full cold replay

Run from the repository root with Python 3, a C++20 compiler, and assertions enabled:

```sh
python3 -B -u ordinary-5x5x5/owned124_early104/verify.py
```

The gate freshly solves every retained original's exact planar games at an actual witness. A freshly compiled independent C++ checker rebuilds all positions, verifies the exact direct/finite/win partition, and computes a fresh matching at every direct position. Supported Hall tests are only compared with that matching. Python independently agrees on every classification, replays all finite terminal games and responses, checks every nonwinning runtime reply, rejects all three X wins, and binds the entire declared H6/H7 route. Pure and finite continuations exercise the full-board DRAW boundary. Runtime state and all input pins are rechecked before completion.

The deterministic receipt is `complete/verified.json`. It pins all executable proof code, the normalized data, and transitive public primitives. Timing and memory diagnostics are separate. Replaying an existing receipt requires byte equality. `complete/source.coverage` is a one-based direct selector array; every zero must be an explicit finite entry or an excluded X win. No discovery bitmap or saved matching supplies proof.

## Runtime

Add `ordinary-5x5x5` to Python's module path:

```python
from owned124_early104.source import Family

family = Family()
reply, policy = family.reply(x7)
reply, policy = family.step(policy, next_x)
```

The module exports `BASE`, `BEFORE`, `completed_receipt()`, and `proof_inputs()`. The family exposes `receipt`, `max_reply_remaining`, `proof_inputs()`, and `pin_check()`. Its normalized data directory is `complete/`.

Policies have exact X/O sets and mode `pure`, `book`, or `DRAW`. Finite policies include `source_index` and `path`; preserve that payload unchanged and delegate subsequent moves to `step`. Their remaining depth decreases until a pure policy is reached. Pure continuations ignore virtual O wins. The only no-reply outcome is the exact full board with 63 X and 62 O marks and no X win.

`finalize.py` is the pinned candidate normalizer. It trims and remaps originals and checks the explicit finite complement, but only the full cold gate creates a completed source receipt.
