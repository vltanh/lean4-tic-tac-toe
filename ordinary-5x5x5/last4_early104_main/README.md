# Main100 H8 source contract

For ghost `g` equal to63 or123, the fixed X base is `{0,1,4,104,g}` and
the seven O marks are `{3,20,33,62,93,100,186-g}`. The source covers all
234,134 nonwinning H8 positions obtained by adding three legal X marks.
The two unreachable X-win indices55796 and58307 are explicitly rejected.

`Family(g).reply(x8)` returns the actual O8 reply and a pure or finite pure
policy. `Family.step(policy,xp)` preserves exact occupied sets and decreases
the remaining response depth until a permanent pure defense is reached.
Virtual O wins never terminate these policies. Final full-board play uses
the exact63-X/62-O draw boundary.

The default constructor requires a complete, current per-frame source
receipt. No such receipt is supplied by discovery or by the assembler.
The complete source gate freshly checks every original local game, every
direct actual matching, all finite-book leaves and all reply interfaces.
It checks supported Hall decisions against fresh matching; unsupported
Hall cases rely only on fresh matching.

```sh
python3 ordinary-5x5x5/last4_early104_main/verify.py --ghost 63 --geometry-only
python3 ordinary-5x5x5/last4_early104_main/verify.py --ghost 63
```

Geometry-only mode makes no source claim. The separate early104 H6 wrapper
must additionally bind all setup, ownership and forced-reply exchanges.
