# Reusable two-corner reset controller

`threat_closure_corner_family.py` combines two independently checked
one-variable source books with the complete `clean_forced_companions`
theorem. It proves one clean reset root and its x/y image. It accepts only
literal slice masks and literal disjoint component targets; it imports no
discovery code.

## Exact input schema

```json
{
  "format": "two-corner-reset-v1",
  "hole": 11,
  "default_corner": 0,
  "sources": [
    {"base_x": [], "base_o": [], "slices": [], "components": []},
    {"base_x": [], "base_o": [], "slices": [], "components": []}
  ]
}
```

The empty arrays illustrate the keys, not a valid proof input. Each base
contains six sorted unique board cells. Let F and O5 be the stated reset
root, let a be `default_corner`, and let b be the other member of `{0,124}`.

* Source 0 has X6=`F+{a}` and O6=`O5+{r}`, for one legal exceptional reply r.
* Source 1 has X6=`F+{b}` and O6=`O5+{a}`. It handles both orders of X's b
  move and its other new mark.

A slice entry is `[reply, axis, [five_25_bit_masks]]`. A component entry is
`[reply, groups]`, where a group is a nonempty list of targets and a target
is a sorted list of at least two distinct board cells. Groups have disjoint
free supports and each target lies in a live full winning line. The exact
Maker–Breaker game on each group must be defender-winning.

The component groups may be a partial core. At every actual source X7,
the checker freshly assigns two disjoint free cells to every still-live
line not protected by a core target. Thus old single-pair groups can be
omitted from discovery certificates. A complete literal component defense
also remains valid: it has an empty remaining-line set.

No coverage arrays, saved matchings, truth labels or optimizer metadata are
accepted. Both source domains are reconstructed as all 113 cells outside
the fixed X6/O6 sets; every position must receive a freshly checked defense.

### One extra round in version two

The format `two-corner-reset-v2` additionally permits a parent source key
`continuations`. Each entry is `[q, reply, child_source]`. The child must
have exactly the actual seven-X/seven-O sets reached after X7=q and the
stated O7 reply. Its schema has the original four source keys and contains
only immediate slice or component defenses.

The reader independently verifies all 111 next-X choices of every child,
checks the exact parent/child set identities, and checks that the setup
leaves at most three X marks on each live line. No nested deferral is
accepted. Every supplied child must be used for its stated parent q.
Version-one data must have no continuations, so its immediate-handoff
semantics remain unchanged. The [96/116 theorem](opening_reset_interceptions_h96.md)
uses six such child books, with the stronger live-X bound of two.

## API

```python
controller = TwoCornerController.from_text(json_text)
state = controller.start(hole)
reply, state = controller.advance(state, next_x_move)
report = controller.verify()
```

The opening reply is r when X6=a, and a otherwise. At the seventh move,
the applicable source book supplies a permanent defense if a was intercepted
or b is X-owned. Otherwise O plays b and adopts the clean theorem at its
exact actual post-O7 position.

In version one, `source_handoff` states are already permanent leaves, with
their selected source retained explicitly. In version two a selected child
book may instead be pending for exactly one more round. `materialize(state)`
expands the selected source without playing a move; `advance` handles either
form and returns exactly one actual O response. Clean-source initialization is
equally move-free; only `advance` consumes an actual X move and returns an
actual O move. Actual O wins are recognized from actual occupied sets.

## Verification scope

Construction checks both complete source books. `verify()` proves the
history partition from three finite-set identities, the two equal corner
arrival orders, and the fixed-X incidence bound. It covers 25,990 ordered
histories across the two roots without enumerating either clean pair
domain. It records distinct positions separately from histories.

The gate also materializes one actual policy of every used source
representation in each orientation and checks every next legal X move.
The x/y map itself is checked on all board cells and all 109 winning lines;
the other transported source positions follow from that automorphism.

The report names `clean_forced_companions` as a previously completed proof
dependency and explicitly says its full source gate was not replayed.
The module rejects Python's optimized mode at import time, so assertions
cannot silently disappear.
