# Counter81 collision in Lean

This module proves ordinary nonloss for the exact position

```text
X6 = {0,1,31,78,91,104}
O5 = {4,20,33,43,62}
```

with the actual reply **O6 = 81**. It also proves the four distinct retimed
entries listed below, each by the actual reply 81. These are the occupied
sets accepted by the published `counter81_collision` controller.

| Additional X mark beyond X6 | O marks before replying 81 |
|---|---|
| 26 | O5 plus 52 |
| 52 | O5 plus 26 |
| 61 | O5 plus 121 |
| 121 | O5 plus 61 |

## Proof structure

`FiveCube.ForcedCounter` extends the ordinary two-endpoint argument to permit
explicit forced continuations. Only the selected quiet first moves require
the two-X safety condition. Endpoint moves use permanent defenses directly;
every other first move must supply an ordinary nonloss continuation. The
proof uses no win belonging only to a virtual O position.

The counter is the line `{24,43,62,81,100}`. The two original permanent
sources reserve five planar components apiece and disjoint crossing pairs.
The ten planar games expand into **413 proved local defense lemmas**, each
on at most **16 cells**. The original crossing pairs include `{26,52}` and
`{61,121}`, which contain no planar resource cells.

The nine actual counter boards differ only by consuming zero, one or both
of those pairs. `Sources.lean` composes the unchanged planar proofs and the
remaining crossing pairs into **18 exact endpoint books**. Kernel-reduced
finite checks establish free support, disjointness and coverage of every
live geometric line at each board. `Positions.lean` checks all first-move
classes and the selected quiet safety condition. `Strategy.lean` composes
the nine boards in reverse order through all **12 forced transitions**.

The main declarations are:

- `FiveCube.Counter81Collision.endpoint0_24` and `endpoint0_100`: the two
  original pure source books.
- `FiveCube.Counter81Collision.nonloss_after_O6`: ordinary nonloss after 81.
- `FiveCube.Counter81Collision.nonloss_before_O6`: ordinary nonloss with O
  to move at the exact six-X/five-O position.
- `FiveCube.Counter81Collision.retimed_26_nonloss`,
  `retimed_52_nonloss`, `retimed_61_nonloss` and
  `retimed_121_nonloss`: the four retimed entries.

Each nonloss theorem holds for every fuel in the repository's ordinary game
model. The separately published JavaScript gate proves the concrete O10
handoff/win bound and executable continuation. This Lean module proves
nonloss; it does not introduce a new bounded-handoff game model or claim the
broader opening family is complete.

## Reproduction

From `ordinary-5x5x5`, with Lean 4.36.0 on `PATH`:

```sh
LEAN_NUM_THREADS=1 lake build FiveCube.Counter81Collision.Audit
```

The audit rejects all axiom dependencies other than Lean's standard
`propext`, `Classical.choice` and `Quot.sound`. The proof files use
`decide +kernel`, never `native_decide`, imported truth tables or assumed
source-certificate results.

The Python generator requires `pynauty` 2.8.8.1 and Node. It reads the two
published JavaScript certificates, independently reconstructs the 109 lines,
rechecks the source games and matchings, and emits explicit proof terms.
Canonical graph labeling compresses equivalent local games; Lean checks the
resulting embeddings and every response independently.

To regenerate into an empty directory from the repository root:

```sh
python3 -B ordinary-5x5x5/FiveCube/Counter81Collision/generate.py \
  --output /tmp/counter81-regenerated
```

`generated.json` binds the generator, renderer, published inputs, generic
lemma and all emitted Lean files. Its `lean_build_required` flag deliberately
distinguishes generation from a successful kernel build. `verified.json`
records the separate build, axiom audit and byte-for-byte regeneration checks.

The complete reproducibility check, including the kernel target, a fresh
axiom audit, regeneration and an unchanged-input check, is:

```sh
python3 -B FiveCube/Counter81Collision/verify.py
```
