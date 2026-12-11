# Early104 five-slice capacity obstruction

Both original early104 H7 frames are excluded in the flat five-slice certificate format. This is a certificate-format result; it does not establish an ordinary-game loss or exclude a finite response book.

| Fixed X subset | O before the H7 reply | Minimum required support cells | Available after O7 |
|---|---|---:|---:|
| `{0,1,4,63,104}` | `{3,20,33,62,93,123}` | 112 | 111 |
| `{0,1,4,104,123}` | `{3,20,33,62,63,93}` | 112 | 111 |

The census checks every legal O7 reply and each of the three slice axes. Adding the two variable X marks can only shorten live planar targets and restrict legal replies, so the bound applies to all 6,441 actual H7 roots in each frame.

## Why the refinement matters

The published planar templates alone leave apparent candidates. The additional bound removes the fixed X marks from each live planar target and finds a maximum collection of pairwise-disjoint targets. Each such target requires two distinct support cells. These cells cannot be shared with the separately reserved crossing-line pairs in this certificate format.

For the apparently best reply O7=100, axis 2, the critical layer is z=3:

- With X63, the remaining row, column and antidiagonal become three disjoint four-cell targets: `{53,58,68,73}`, `{13,38,88,113}`, `{23,43,83,103}`. This layer needs at least six support cells. The five planar bounds total 60 and 26 crossing lines require 52 more cells, giving 112.
- With X123, the remaining row and column become disjoint targets `{103,108,113,118}` and `{23,48,73,98}`. This layer needs at least four support cells. The planar bounds total 58 and 27 crossing lines require 54 more cells, again giving 112.

The same checker also excludes the proposed ghost93 pivot with fixed X `{0,1,4,93,104}` and O6 `{3,20,33,62,63,123}`: its minimum is 114. The root's separate H8 fiber `{0,1,4,41,83,123}` against O7 `{3,20,33,62,63,93,104}` remains admissible; replies 31 and 91 both have lower bounds `[104,104,105]` with 109 cells available. These latter bounds are search filters, not certificates.

## Reproduction and API

From the repository root:

```sh
python3 -B exploration/recovered_last4_early104/diagnosis/verify_bounds.py --report /tmp/early104_capacity_verified.json
```

The verifier compiles two small C++ programs, freshly checks all 24 published planar templates and one additional actual-X planar bound, regenerates all 109 board lines, checks the disjoint-target witnesses, and enumerates every reply/axis. It requires exact report equality when the output path already exists. The completed run took 9.90 seconds; the receipt itself is deterministic and contains no timing fields.

`bounds.capacity(o, axis, x=())` returns a proved necessary support-cell count. `bounds.rank(base, before)` returns every legal reply, its three counts, and the axes not excluded by the available-cell count. The ranker requires the exact completed receipt and checks all declared input hashes before use. Its `base` argument may be a fixed subset of the actual X set; the round is determined by `before`.

`rank_examples.json` records the proposed pivot, the separate H8 fiber, and two further setup screens. Admissibility in that file is inconclusive. No new source or opening is declared complete.

The original native bounded misses remain UNKNOWN. A separate diagnostic variant preserves only completed winning local profiles across a timeout, but that discovery change cannot overcome this capacity obstruction and is not a premise of this proof.
