# Exact union of completed opening sources

This package combines three published conditional theorems. With
`O3={33,62,91}`, it gives an ordinary nonlosing continuation through at most
O10 for exactly **45,806 four-mark X sets containing 1**. With
`O2={33,62}`, it gives the same conclusion for **274 three-mark X sets
containing 1**, by playing O3=91 and selecting a completed fourth-root
source for every legal next X move.

The complete root lists are regenerated from the pinned premises. This is
a finite source-composition theorem; it supplies no new support allocation
or empty-board result.

## Sources and priority

| Selected source | Fourth roots selected | Entry |
| --- | ---: | --- |
| `opening_known_sources` | 45,688 | Retain its actual O4 and named source entry. |
| `uniform_endpoint_prefix` | 114 new | Play O4=0. |
| `fourth_24_45` | 4 new | Use its actual `start` and `advance` functions. |
| Union | **45,806** | All selected roots are legal under the stated O3. |

The uniform source itself covers 118 roots
`X4={1,4,120,a}`. Four already belong to the first source, for
`a=20,37,57,100`, so their existing choices retain priority. The incoming
uniform theorem **excludes a=0**: `{0,1,4,120}` remains outside this union.
The four roots from `fourth_24_45` are disjoint from both preceding sets:

| X4 | Actual O4 |
| --- | ---: |
| `{1,24,45,120}` | 0 |
| `{1,104,105,120}` | 0 |
| `{1,4,20,105}` | 100 |
| `{1,4,45,100}` | 20 |

`opening_frontier_union.json` binds the source code, manifests, proof
containers, replay reports, and the incoming
`uniform_endpoint_prefix_reuse.cjs` census by exact byte sizes and SHA-256
hashes. The existing known-source constructor also checks its own 427
transitive pins. The saved success flags do not replace the stated
completed source premises.

## Exact finite verification

Run from the case directory:

```sh
python strategy_extensions/opening_frontier_union.py --report /tmp/opening-frontier-union.json
```

The default gate uses a 512 MiB address-space ceiling and restores the
previous resource limit. Assertions are mandatory. It performs these
checks without replaying the large source archives:

- Reconstruct the prior 45,688-root set, the incoming 118-root source,
  their four-root overlap, and the four additional roots. Reconstruct the
  incoming CJS union from its exact 45,126-root prior baseline as an
  additional source-binding check.
- Check each of the 118 newly selected actual O4 moves and all 117 legal
  X5 continuations. The 114 uniform entries yield 13,338 checked source
  entries: 13,108 into `opposite_normal_prefix` and 230 into
  `uniform_endpoint_exception`. The other four roots make 468 calls to
  the real `fourth_24_45` O5 adapter.
- Derive the third-root set by requiring all 119 legal X4 children. Replay
  all **32,606** actual O3/O4 bindings. The selected children are 32,601
  prior-source entries, one newly selected uniform entry, and four
  `fourth_24_45` entries.
- Reconstruct every one-child residual and recheck all source hashes after
  the gate.

The exact set digests use the known-source convention: lexicographically
sorted comma-separated cell lists, joined by newlines without a final
newline.

| Set | SHA-256 |
| --- | --- |
| 45,806 fourth roots | `601aaf5bac4c62b95f4053b0720037cf7e4e523cbf27ef95a1bfccdbdf57aa79` |
| 274 third roots | `c981267785ff616bed7294c08723b9d61d47438255db03b1d906ed8ed5e1be2f` |

## Runtime interface and source-policy boundary

```python
import opening_frontier_union as union

family = union.Family()
o4, node = family.fourth_entry(x4)
# Or: o3, node = family.third_entry(x3)
```

The constructor only reconstructs the inventory and checks pinned bytes.
It does not instantiate the costly `uniform_endpoint_prefix.Family`
verifier. `family.uniform_fifth_binding(node, x5_move)` checks the actual
O5 choice and exact entry state of the appropriate completed source. Its
result is explicitly a source entry, not a continuing strategy object.

To continue the uniform route, supply a genuinely initialized and fully
checked source family:

```python
import uniform_endpoint_prefix

source = uniform_endpoint_prefix.Family()
o_next, node = union.advance(node, x_move, family, uniform_family=source)
```

Without that object, `advance` raises `MissingSourcePolicy`. Existing
known-source entries retain their own explicit callback boundary and
accept `known_source_family` where their adapter supports it. The new
four-root route uses the actual public `fourth_24_45` API, with an optional
`fourth_family` argument. Its completed source proof is a pinned premise;
constructing its archive loader does not rerun that proof.

Accordingly, this module is not advertised as a complete default game
player for all selected roots. The theorem composes completed source
policies, and the API identifies precisely which policy must supply a
continuation. It does not create a source object without verification or
silently treat a source entry as a permanent defense certificate.

## Third-root residual ledger

Exactly **474** legal three-mark X sets containing 1 have 118 of their
119 next-X children in this union. The data file records every such X3
and its unique missing X4 cell:

| Missing cell | Third roots |
| --- | ---: |
| 4 | 456 |
| 120 | 17 |
| 0 | 1 |

The last is exactly `X3={1,4,120}`. These are residuals of this source
inventory, not losing positions. No earlier package's historical scope
or runtime behavior is changed. The five newly completed third roots
relative to `opening_known_sources` are
`{1,24,45}`, `{1,45,100}`, `{1,20,105}`, `{1,104,105}`, and `{1,120,124}`.
