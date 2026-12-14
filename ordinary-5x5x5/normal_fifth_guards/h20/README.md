# The h20 first-fifth corner guard

This is a complete ordinary continuation from the exact post-X6 position

\[
X_6=\{1,45,70,95,120,124\},\qquad
O_5=\{0,20,33,62,91\}.
\]

Play **O6=4**. All 113 legal X7 replies have direct, independently checked
permanent-defense certificates at O7. The same result holds after exchanging
the first two board coordinates: X6 becomes `{1,105,110,115,120,124}` and O5
becomes `{0,33,62,91,100}`. This is a conditional two-root result; it supplies
no earlier opening controller.

## Constructive interface

`strategy.Family()` loads the hash-bound literal book. `strategy.start(x6)`
accepts either stated X6 set and returns the actual O6 reply and occupied sets.
`strategy.advance(state, xp, family)` returns the actual next reply and
occupied sets, followed by a `permanent` policy at O7. That policy also supports
later calls to `advance`; ordinary O wins and a full-board draw are explicit
terminal results.

## Independent replay

From the repository root:

```sh
python3 -B ordinary-5x5x5/normal_fifth_guards/h20/verify.py
```

The checker regenerates the 109 board lines, checks the coordinate exchange,
replays every local game and fresh crossing matching in the 113 original
certificates, and tests all 226 actual identity/XY responses. A 750-case support
basis check independently binds the certificate transport. No discovery code,
native search, supplied coverage bitmap, or previous success flag is used.

The checker runs under a 512 MiB address-space cap. The bounded exact-game cache, verifier state, and previous
resource limit are restored after the replay. Optimized Python is rejected.
`verified.json` records the complete checked domain, source hashes, runtime,
and peak memory use.

There are no unknown replies or deferred books in the released result.
