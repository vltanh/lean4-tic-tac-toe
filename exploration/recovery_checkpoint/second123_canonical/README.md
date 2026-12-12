# Second123 canonical recovery helper

The target is the new package `ordinary-5x5x5/recovered_second_1_123/`, on public base `9619aef47cacd25137b1a13f568d0e3023c66b22`. This helper changes no Git refs or index entries and writes no existing public proof files.

## Authentication and relocation

`seal` requires the completed research `root_opening123/verified.json`, checks its complete ordinary scope, and authenticates every transitive input. It then binds all 32 historical gate receipts as comparison baselines. Pending or partial receipts cannot authorize preparation.

All internal task folders retain their relative layout. Only explicit import paths, Python search paths, and the outer adapter's module-file lookup change. Certificate bytes, occupied sets, finite policies, and checking logic remain exact. Every old receipt is omitted from the target and regenerated there.

The prior-three adapter uses the already-published `recovered_third_1_91_120.opening_lifts.old_fourths`, `owned124_openings`, and `broad_counter_openings` contracts. Their full transitive input closures must match the immutable public base. The old research paths are provenance only.

Research namespace ancestors have no `__init__.py`; the new canonical root preserves that absence. All existing descendant initializers are copied. The runner checks both initializer presence and absence before and after every gate. Do not add an initializer while any replay is active.

## Replay order

There are 32 file-mode gates, listed exactly by `gates.py`:

| Group | Gates | Dependencies |
| --- | ---: | --- |
| Compact early33 and double123 sources | 4 | Published primitives |
| Early33 main source | 1 | Published primitives |
| Early33 ordinary controller | 1 | Main, endpoint, midpoint, intercepted4 |
| Normal guards and controller | 2 | Controller also requires double123 |
| Early91 sources and controller | 6 | Five sources before controller |
| Early124 inner reuse | 1 | Published inner/large-source contracts |
| Early124 source frames | 13 | Published primitives |
| Early124 late guards | 1 | Published primitives |
| Early124 ordinary controller | 1 | Inner reuse, 13 frames, late guards |
| Prior-three adapter | 1 | Three completed public contracts |
| Complete second123 | 1 | Four new ordinary controllers and prior-three |

Independent gates may run in separate processes. Per-gate leases prevent duplicate work; shared state updates are atomic. Resume accepts only receipts recorded by this runner and rechecks every current input. A failed attempt quarantines any newly written default receipt. Process-group timeouts also stop fixture/native descendants.

From the research checkout, after the final outer receipt exists:

```sh
HELPER=exploration/recovery_checkpoint/second123_canonical
python3 -B "$HELPER/recover_canonical.py" seal \
  --source-repo /path/to/research --public-repo /path/to/public \
  --output /path/to/sealed001.json
python3 -B "$HELPER/recover_canonical.py" prepare \
  --source-repo /path/to/research --public-repo /path/to/public \
  --manifest /path/to/sealed001.json --target /path/to/public
python3 -B -u "$HELPER/recover_canonical.py" run \
  --target /path/to/public --gates all --resume --timeout 7200
python3 -B "$HELPER/make_public_release.py" \
  --target /path/to/public --public-repo /path/to/public \
  --output /path/to/publication_files001.json
```

For remote recovery, `--source-ref COMMIT` reads the source bytes from an immutable Git commit. `prepare --create-target` extracts the fixed public base into an empty isolated target. Neither operation creates a branch or worktree.

The runner emits `FIVECUBE_CANONICAL_FILE` records for changed code and each freshly completed receipt, plus an exact selected-file manifest. Unchanged data retain their original Git blob identities. Intermediate manifests explicitly remain incomplete.

## Semantic comparison and CI

Every gate compares all deterministic semantic fields to its authenticated research receipt. Task-relative module paths are normalized. The prior-three and outer gates report only a loaded-module count; that diagnostic may change when using the existing public implementations, but their own full gates require every loaded module to be pinned. All other semantic changes are rejected.

The supplied `ci.py` and generated `gate_manifest.json` are publication support files, outside all source proof pins. Thirty-one verifiers accept temporary `--report` paths. The early33 controller supports only its default receipt path, so CI retains the committed bytes and compares its fresh output. No CI run copies an old receipt over a failed result.

This helper does not claim a complete first-move class, an empty-board result, or a uniform early handoff bound.
