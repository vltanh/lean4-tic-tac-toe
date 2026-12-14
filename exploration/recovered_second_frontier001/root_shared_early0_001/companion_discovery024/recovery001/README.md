# Discovery024 blind candidate recovery

This receiver is an exact port from frozen Discovery023. It authenticates all three raw references, the original numeric source identity, transport bytes and the 240-bit selected domain. Only 140 regular boards may be queried; all 100 held hard boards stay visible in the output and hard-query cap remains zero. Coverage and source validity are not inherited from the historical sidecar or pending prior candidates.

The frozen prior accounting is 59,975 accepted positions plus 30 Source005 candidates and 150 Source006 candidates. This design-time record remains conservative even if a separate source is accepted later. Discovery024 produces candidates only.

Historical scheduling has 1,164 completed attempts, 910 distinct tried replies and 254 repeats. All legal endpoint retries from023 were completed; no unfinished-debt claim is made. The new pass seeds are 5330 and6141. The current journal has its unchanged 1,024-record bound and never includes prior records. A coherent first-pass report is diagnostic; clean final recovery still requires pass2.

Validation executed29 focused cases, including all ten new scope/seed cases, fifteen selected inherited metadata cases and four byte-transport blocks, plus three identity cases. The108-case catalog was not rerun in full. The synthetic fixture intentionally contains shape-only masks; no local, native, public, finite-book or ordinary source validity is established.

Use refs.json for immutable pins and function APIs. run_focused_tests.js authenticates the frozen helper then selects the documented cases without altering their logic. Actual source binding must be frozen before root's first original output read. No original endpoint or reference was changed here.
