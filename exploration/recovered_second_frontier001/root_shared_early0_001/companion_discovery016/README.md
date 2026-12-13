# Primary H8 continuation 016

This bounded candidate search keeps the exact 60,395 primary H8 targets from 009–014. It imports the 3,388-row XY-closed compact union of the original 012 and 014 pools. A fresh V8 matching scan reproduced 51,812 candidate-covered targets and 8,583 unresolved targets across all 60,395 selected boards. These results do not establish local or public certificate validity.

## Runtime

The two passes each permit 160 native queries. Reply priorities are 20/100, rotated by pass, followed by 24/104. Deterministic query seeds and scan offsets change from 014; the modular stride remains 104,729. Each pass reserves up to 45 seconds for fresh import admission under the unchanged 170-second outer deadline. The driver retains a 210-second process wall cap, a 245,760 KiB search RSS cap, a 393,216 KiB preparation RSS cap and bounded process-group cleanup.

Every retained row still passes normalization, actual-board crossing matching, a fresh public check and the fsynced-journal/nonce admission protocol. Saved journals replay through the same checks. Import completion and coverage must be observed; a completed cursor does not validate proposals whose public checks were interrupted.

The conservative row maximum is 3388 + 2 × (160 + 1) × 2 = 4032, below 4096. Positive journal accounting remains below 2 MiB even at its 512-byte event cap. The attempt history has at most 320 completed events. Existing per-file, raw, JSON, gzip and stdout caps are unchanged; overflow remains diagnostic.

## Review and provenance

The worker has exactly 11 frozen edits from 014. The driver changes only its workflow identity. The workflow changes its 016 paths and title. The full diff, edit ledger, input audit and resource accounting are under review/. All 23 inherited runtime files match immutable basis 85a53f0bb3f97197909ee12deae7305c50e7d26e by Git identity, byte count and SHA256. The three seed files are fixed; old selectors supply no runtime coverage.

The compact-union provenance is delivery 59b8cc900c563bfa173f0fa80f166f9e5e14d13f. Its 3,388 rows map exactly to original 012/014 rows or their XY images. The normalized import list is 250,226 bytes with SHA256 4fbaa6df747e2c207e5b4a7ece1b1228fd0ee68d9147f3582b2c8595dd7b3b66. See review/audit_references.json for executable audit pins and review/fresh_matching.json for the bounded full-domain matching recipe.

Only candidate pools, compact unknown bitsets, journals and process diagnostics are emitted. No finite books or source-completion receipts are produced. A separate cold source gate must establish every selected policy before ordinary-game composition.
