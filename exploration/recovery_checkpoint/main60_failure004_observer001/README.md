# Exact main60 continuation004 failure-log observer

This utility reads the two completed failed jobs in Actions run 48969066528,
attempt1, at immutable head f42a04b350b452da41f0342fef42ad37f263fcff.
It executes no candidate, native finder, certificate, or source-verifier code.

Both source jobs passed the unchanged003 baseline preflight and the fresh
27,639-row union reconstruction. Their frozen worker then failed during its
first bounded pass. The ordinary job logs contain only the parent
CalledProcessError because the child stdout/stderr was redirected. This
observer retrieves the exact small child log; it does not infer the cause.

| Profile | Job | Artifact | ZIP bytes | Selected log bytes |
|---|---:|---:|---:|---:|
| axis0 | 150615460340 | 16614842106 | 23,702,037 | 3,269 |
| axis1 | 150615460644 | 16615205051 | 23,515,295 | 2,389 |

The driver pins the run, head, attempt, failed job name, artifact ID/name,
complete ZIP size/SHA256, and exact selected log size/SHA256 from the already
authenticated final export. It streams the whole ZIP through SHA256, reads
only the unique remote_candidate004/logs/round_01.log member, and emits one
small MAIN60_FAILURE004_LOG JSON record containing that exact UTF-8 text and
its pins. It also saves the same JSON in the job artifact.

HTTPS redirect/token handling and bounded download code are copied from the
reviewed main24 artifact observer 0fd5e5901e10005c2195506ab88d45f295f2c672.
The only authority changes are the exact run/profile pins and requiring the
observed source run/jobs to have failed. Authorization is not forwarded to
redirect destinations, and errors print no signed URLs or request headers.

The workflow uses pinned checkout/Python/upload actions, read-only
contents/actions permissions, narrow observer-only triggers, and a12-minute
job bound. It neither relaunches the failed search nor modifies source files,
receipts, Git refs, or publication state. A source fix requires a separate
review after the actual child traceback is known.
