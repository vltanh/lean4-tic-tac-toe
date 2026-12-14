# EightH5 aggregate memory diagnosis

The original source001 remains failed. Its aggregate reported a peak RSS of 426,540 KiB against the unchanged 245,760 KiB limit. Geometry, runtime, all 22 fixture batches and guards completed before that failure.

## Established findings

The RSS function uses resource.getrusage(resource.RUSAGE_SELF).ru_maxrss. This is the process's lifetime peak, so collecting objects immediately before the final check cannot erase an earlier excessive allocation.

The aggregate's local runtime variable is the authenticated singleton last4_early104_guards.runtime module. It does not close over the initial Family. The existing verifier disposal routine also checks that every immediate provider weak reference is dead before the next completed Family is constructed. Removing the runtime variable alone therefore has no supported path to this repair.

The outer Family eagerly constructs nine providers. Seven fixed-O30 providers in turn construct overlapping sets of completed H7 providers, each retaining independent dependency, receipt, index and proof maps. Repeated live construction or parsing is a concrete hypothesis; its allocation peak has not yet been measured.

## Ready diagnostic

The additive diagnostic workflow authenticates the exact 20 frozen production files and 54 archived failed outputs at checkpoint193. It invokes the unchanged aggregate main function and its real failed/explicit/no-argument constructor sequence, with a read-only call/return observer around constructor, provider, dependency and large-load events.

The observer records current RSS and lifetime peak RSS, elapsed milliseconds, file sizes and shallow map counts. It holds no frame, policy or Family object after a callback. It limits output to 2 MiB and 2,400 events, with explicit dropped-event accounting. It does not enable tracemalloc, change a policy method, change the source's RSS cap, or call the source exporter.

The original aggregate may create temporary verified/default files while testing both actual constructors. The diagnostic removes those files in a finally block and the workflow has a second always-run cleanup. All 74 authenticated inputs are rechecked afterward. No completed source receipt or default is exported or admitted. A successful diagnostic job is only a diagnostic result.

The runner copies the observer outside the repository before import, preserving the source's exact loaded-Python boundary. Python 3.11 and the accepted checkout/setup action identities remain in use. The diagnostic has a 20-minute job limit and replays only aggregation, rather than the preceding full fixture gate.

## Next decision

Use the first large allocation jump to distinguish retained provider/index data from transient JSON parsing. Any source repair must use a new namespace, preserve all ordinary timing, rank, issued-state and constructor checks, and pass the unchanged peak cap in a fresh source gate. No repaired source is claimed by this package.

## Immutable evidence

Original source freeze: 14f6b0dceea6f5f48753561c871d440e1bd2c6ec
Failed54-file archive: ea38943c8beecdb7769909ce980acf97f3347c09
Failed source record: f105f51d2e7a5fbf7af83a028910fd2caa0bfce9
Diagnostic input manifest: 7d050cc18e8c3ccc37d8633c5c6796c7898ec702
Diagnostic script: 17ad4b562f64b8c016b1dc7836bb969757604b05
Diagnostic workflow: d0a4d5a09a75e26eeb849bc715a3cbb54a96423a
Static package audit: a9bac7012c398ef413e1265e78fdc4de7b770986

No original endpoint was read. No mutable ref was changed. Python execution remains pending root's diagnostic launch.
