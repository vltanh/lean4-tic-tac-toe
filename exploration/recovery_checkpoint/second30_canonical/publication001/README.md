# Conditional second30/94 publication drafts

These files prepare publication against public base
`c7c2b073bb0961c805b8a913c720519af96573ab`.
They do not say that canonical replay has finished.

The seven public draft files are in `draft_manifest.json`; exact UTF-8 contents
are also preserved in `draft_bundle001.json`. Three overview documents have
their previous public pins recorded. New files add the package README, unchanged
reviewed CI wrapper, exact 39-gate manifest and public matrix workflow. Existing
proof code/data, source receipts and namespace initializers are untouched.

Wait for root to confirm every fresh canonical gate and the exact release emitted
by the reviewed `make_public_release.py`. Then, from a checkout containing the
canonical proof files, validate the prerequisite closure:

```sh
python3 -B -u exploration/recovery_checkpoint/second30_canonical/publication001/validate_publication.py \
  --target /absolute/path/to/canonical-checkout \
  --draft exploration/recovery_checkpoint/second30_canonical/publication001/draft_manifest.json \
  --expected-release-sha256 EXACT_HASH_FROM_THE_SUCCESSFUL_ACTIONS_RELEASE_RECORD
```

This command is read-only. It binds the specific trusted CI release, all 39
completed receipts and their current public input closure. It also confirms
that none of the seven publication drafts changes a proof input and that every
existing overview file is either the pinned old version or the exact proposed
version. A missing or incomplete release fails closed.

Root alone applies the exact public file map and updates Git refs. No draft
installation, native execution, completed-source inference or new Lean/first-
position/empty-board claim was made while preparing this package.

Both independent audits are preserved in `reviews/`. The new inventory is
659 thirds and twelve second choices only after the complete canonical release
is authenticated; the historical 545/654 and nine/ten milestones remain labeled
as historical in the proposed overviews.
