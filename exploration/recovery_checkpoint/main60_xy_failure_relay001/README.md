# Exact failed main60 XY artifact relay

This read-only recovery package is fixed to source run `49012155102`, attempt 1, head `516834451056c011452d2bcf6402ddc59f122d4f`, failed job `150753762903` (`bounded`). It executes no candidate, native, source, or proof code and writes no Git refs.

## Immutable transport authority

- Artifact `16634810103`, named `main60-xy-enrichment001-49012155102-1`.
- Whole ZIP: 52,742,635 bytes; SHA256 `03d488092acf507050e865f328b766187ee7023a553341a5200f324943afa9e8`.
- Frozen producer: `9f7e7c2ee09581065154022b02ae368043604fb5`.

Run, job and artifact metadata are freshly read through the official API. The complete ZIP is streamed and hashed before inspecting canonical, unique central-directory names. HTTPS redirects strip the unredirected token; failures print only the stage and exception class. No archive member is extracted or executed.

## First job: bounded metadata and original log

`relay.py observe --output DIRECTORY` recovers exact small JSON metadata and bounded traceback tails, hashes both complete journals and the census, and records every central-directory member. Original source job stdout is downloaded separately through `/actions/jobs/150753762903/logs`, hashed in full, and archived as `original_job.log.gz`. Its provenance is explicit. Complete stdout recovery envelopes are checked and compared to authenticated ZIP exports; incomplete envelopes and parsing errors remain visible. Artifact exports are never labelled as original stdout. If the source-log endpoint fails, the metadata records that failure and preserves the artifact observation.

The observer selects a final gzip only if exactly one export matches the current ZIP's complete journals, run result, phase reports and all other included bytes. The frozen producer's format, source identity, member hashes, gzip/raw hashes and no-completion labels are checked. Older or incoherent exports remain listed with scoped validation failures. Selection failure still yields diagnostic metadata and schedules no byte-range jobs. This selection authenticates transport only; the existing XY consumer must still validate every candidate and reconstruction field.

## Dependent byte-range jobs

The selected unchanged gzip is divided into 16–128 equal ranges, each at most 393,216 bytes (524,288 base64 characters). Four jobs may run concurrently. Each repeats the exact run/job/ZIP and selected-export checks and requires the first job's selection-record SHA256. It emits the exact begin/end offset, part hash, full gzip/raw pins and member name. No JSON is reformatted inside the relayed gzip. Partial candidate records remain partial.

`MAIN60_XY_OBSERVER_BEGIN/CHUNK/END` carries the compressed diagnostic JSON. `MAIN60_XY_RELAY_BEGIN/CHUNK/END` carries a selected gzip range. Each CHUNK is numbered from zero; concatenate its base64 text, decode it, require the header's `payload` byte/hash pin and END hash, then validate the unbroken full range partition and complete gzip/raw hashes. An interrupted envelope is not complete. The original downloaded stdout archive remains in the observation artifact with exact pins.

## Limits and outputs

The workflow has only `contents: read` and `actions: read`, uses pinned checkout/Python/artifact Actions, and has explicit code/workflow triggers. Metadata has a 20-minute job / 900-second command cap; ranges have a 15-minute job / 600-second command cap. Uploads run even after failure. The ZIP is temporary; compact observations, exact selected gzip/ranges, raw source-log gzip, and error metadata are preserved. Source logs are capped at 96 MiB, producer JSON at 64 MiB, selected gzip at 32 MiB, and diagnostic JSON at 8 MiB.

No failure cause, successful fresh final reconstruction, completed main60 source, or opening result is inferred by this package. The forcing pilot's accepted pool remains unbound until independently validated evidence is available.
