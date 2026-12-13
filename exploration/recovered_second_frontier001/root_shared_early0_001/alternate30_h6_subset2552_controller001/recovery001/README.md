# Blind recovery for the 2,552-root ordinary H6 controller

This package checks the original output of the exact bound producer. It does not execute the Python controller, replay child certificates, or prove the full H6 router or opening.

## Scope

The successful source must contain all 45 original files, 20 normal managed phases, 16 runtime batches, all 288,376 first handoffs, nine finite entries with 5,468 callbacks, 30 full-play fixtures, and 30 pre-public mutation probes. Its seven completed child boundaries have 296 distinct inputs. The controller boundary grows from 315 static inputs to 316 initial inputs, 335 receipt inputs, 336 explicit-constructor inputs, and 337 default-constructor inputs.

The runtime checks 32,535 forced counter handoffs and one actual OWIN sample per counter start. The other counter deviations remain inherited child evidence. Public and fixture batches use authenticated caching with full input and loaded-module checks at their boundaries. The receiver rejects claims that every callback rehashed inputs or that all 110 deviations were replayed here.

The 16 interface and handoff digests, finite callback and terminal digests, and fixture plan are frozen independently of the source output. Counter callback digests are producer-checked values linked across the batch and aggregate receipts. The receiver does not describe those values as an independent controller replay.

## Invocation

Load the exact raw files listed in refs.json. The consumer receives raw strings for authority, expected_geometry, expected_interfaces, expected_fixture_plan, source_binding, and the seven raw dependency records under dependencies.

Run these functions in order:

1. decodeH62552Log(originalLog, u, makeSHA)
2. checkH62552Manifest(decoded, u, refs, observed)
3. await streamH62552Files(decoded, plan, u, makeSHA)
4. checkH62552Recovery(transport, u, refs, observed)

The original run ID, job ID, attempt, head, workflow, output path, and authority are fixed by an external numeric source binding before original output access. observed must include those exact source fields plus job_status and job_conclusion. synthetic_source_binding.json is only a test fixture.

Completion requires a successful original job, a complete manifest, no missing files or orphan objects, exact receipt and default closures, and all checked runtime/guard metadata. Partial, interrupted, failed, or incomplete exports remain diagnostics.

## Transport and tests

The transport is an exact literal port of the accepted retiming44 decoder, manifest checker, and stream reader. transport_port.json records every replacement and original/result pin. Each gzip part is capped at 1 MiB before inflation. Full-file SHA256 checks, strict UTF8, contiguous part intervals, duplicate identities, complete emissions, and aggregate byte/object caps remain enforced.

fixture_tools.js creates synthetic metadata only. Its 45-file stored-gzip envelope exercises the complete decode-to-receipt pipeline. tests.js includes 74 completion, diagnostic, source-binding, closure, batch, finite-tree, fixture, mutation, cache-scope, process, and bounded-transport cases. The committed evidence records actual test execution; these tests do not run the source or access its original log.

No whole-H6, ordinary-opening, or concrete Lean theorem completion follows from this package.
