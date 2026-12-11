# Last4 literal B: complete pure H7 book

Initial X6: `{0,1,4,63,104,123}`.
Before O6: `{3,20,33,62,93}`.
Play **O6=124**. The supplied standard book contains all 113 legal X7 replies;
every entry is a flat pure certificate after the actual O7 reply.
O7 is 31 in 36 entries, 61 in 76 entries, and 91 in one entry.

The independently executed JavaScript checker freshly recomputed all 565 local
games and every actual crossing matching in 14.389 seconds. Its report is
`js_verified.json`. This proves the isolated book boundary; it does not claim
the whole last4 opening. Public Python admission is still required by the
parent integration workflow.

Run from a repository checkout:
```sh
node verify.cjs book.json
python3 -B verify.py --book book.json --report python_verified.json
```
The Python verifier is supplied for that fresh public admission and has not
run in the offline workspace. Its default invocation is read-only.

## Discovery

The productive final-O pair was O6=124/O7=61 on axis 1. Rich base-six profiles
plus learned Hall packing yielded 76 entries. O7=31 raised coverage to 111.
At X7=31, O7=91 supplied the 112th entry. At X7=52, regenerating the affected
axis 1 plane 0 with the actual seventh X mark supplied 26 local options; packing
against the other four unchanged profiles produced the last certificate:
`[1,[16732096,21681165,19759977,24146163,473540]]`, with O7=31.

Candidate tools were the randomized 512-profile finder
`d72f55fd4bacab48fa3e3e01ce7982227cff981e`, learned Hall packer
`698eca23d624625cb7a7167780a82709ec23a6d6`, and 90,214-mask pool
`bffdc34d0936ed02dfda4872e9a9487b14be0415`.
A private finder variation retained only already completed positive local
profiles when its wall budget expired; it changed no acceptance rule.
Final admission uses the independent literal recurrence/crossing checker
derived from `7f16328588f0badc99fcd00af8fb0325e84c8fc3`.

All earlier bounded misses remain search outcomes only. No H8 fallback,
virtual O win, or earlier source theorem is used by this 113-leaf book.
