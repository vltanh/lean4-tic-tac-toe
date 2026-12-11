# Completed broad83 replay

The [fresh gate](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/48740176962/job/149830209435)
passed at commit `6fd94015bb59f96915a9c091e31dbc9ccb21e548`.

It covers 239,750 safe equal-turn X7/O7 roots: 221,827 direct pure roots,
736 roots using the completed published fixed81 policy, and 17,187 new
one-response roots. The run freshly replayed the pure core and its 221,827
actual matchings, all 7,400 H8 originals and 17,178 H8 matchings, then
1,406,161 distinct actual X8 callbacks binding 1,907,757 ordered continuations.

The published fixed81 source remains an explicit completed premise; its
archive was pinned rather than re-enumerated by this gate. Every response
returns a pure policy by O8. Virtual O wins are never accepted as defenses.

Receipt SHA256:
`51ecdc1931412029e1b690dff4aa1eeb9c7ca0f0f53b1da2009f7909888a3c89`
(9,016 bytes). All 42 proof-input pins were checked against the saved archive.

Restore the checkpoint using `exploration/recovery_checkpoint/restore_remote.py`,
then run `python3 -B -u exploration/recovered_broad/ghost83/extension/verify.py`.
The workflow additionally reruns `verify_core.py` and compares its report
byte-for-byte. No earlier opening or empty-board result follows on its own.
