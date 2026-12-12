# Main24 reply-87 allocation hints

This standard-library-only extractor reads the exact 17,283-row pass048 table from its authenticated archive, then the 16,005-row progress058 and 3,051-row progress067 journals. It imports no project code and performs no native, certificate or coverage calculation.

The source frame is BASE={1,91,93}, BEFORE={0,24,31,33,62,124}. Exact duplicate allocations retain their first source position. Output contains ordered rows with O7=87, parallel piece/record provenance, per-piece reply counts and all input hashes. The archive is never extracted onto the checkout.

Authenticated V8 scans found no q87 allocation in either later journal. The baseline's q87 count remains unknown until extraction. Two one-O exchanges could turn such a row into an actual main60 reply24 or104 for quiet indices2369,2373,1088383,1088405. Every transferred row still needs actual target support checks, the unchanged public certificate checker and native propagation. All four targets remain UNKNOWN here.

Execution is bounded by 180 seconds and 240 MiB live RSS. The workflow verifies current input bytes against immutable checkpoint105. Numbered gzip envelopes and unconditional artifacts preserve complete or partial output. Only a fully processed and rehashed catalog is marked complete; this never certifies a game source.

Commands use a new output below this package's runs directory:
```text
python3 -B extract.py extract --authority-sha256 HASH --output OUTPUT
python3 -B extract.py export --authority-sha256 HASH --output OUTPUT
```
