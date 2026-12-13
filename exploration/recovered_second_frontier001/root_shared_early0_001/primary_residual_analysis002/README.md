# Additional Hall-directed candidate repairs

This separate proposal pool adds 700 candidate targets beyond the earlier 50-row repair pool's 110 gains. Together with the immutable 53,262-board prior union, that gives 54,072 candidate-covered boards of the 60,395 primary target domain and leaves 6,323 unresolved.

The pool contains 290 distinct rows closed under XY symmetry. They come from 172 successful original proposals in a bounded 576-plan screen. Each edit removes one reserved H cell, optionally replacing it with a free cell in the same plane. The original row ordinal, removed/added cells, selected Hall plan and XY transformation are preserved exactly.

The first 64 new plans were selected by their existing Hall-witness frequency. The remaining 512 were ranked using the frozen H6 incidence map, favoring targets that remove the last primary gap from earlier domains. Boards owning both 20 and 100 were excluded from active generation because a separate agent is investigating that family.

## Independent candidate audit

Run the frozen `audit_repairs.js` with the exact raw references listed in `references.json`. It reconstructs every edited row from the pinned 3,388-row source, checks all five local planar games for every retained original/mirror, checks an actual crossing-matching witness for every row, and scans all 7,023 targets that remained after the first repair pool.

The audit performs 1,923,893 matching queries. It finds 700 new target witnesses and reproduces the 29,267-byte residual mask with SHA256 `dd78552dfce6751cd6dd81879a54c1b101e6e3ef5c7cb863c374e5b6f91a685a`.

Using the exact earlier-domain incidence map, these gains remove the last primary gap from 255 additional H6 domains. This is conditional geometry accounting: the other branches and all adopted proposals still require their own accepted source/controller.

## Limits and proof boundary

The generation used five bounded batches, with at most 128 plans per batch. Each local game had limits of 200,000 nodes, 50,000 memo entries and 500 milliseconds. The retained proposals had no UNKNOWN local checks. All positive rows are independently rechecked by the audit; negative-screen diagnostics are not proof evidence.

No native or public proof checker ran here. These are candidates until a fresh cold source admits them. The discovery017 producer, receiver and 7,133-bit target selection are unchanged. No original017 output was read.

The exact proposal plan is sufficient to reproduce the selected generation schedule; the audit requires only its retained positive origins and does not rely on saved discovery selectors or claimed validity.
