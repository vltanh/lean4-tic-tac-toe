# Remote verification of the frozen checkpoint

The local executor went offline while the complete broad41 and broad83
candidate sources were undergoing their final callback replays. No interrupted
run is counted as complete.

The workflow replays those exact checkpoint inputs independently with a
read-only repository token. It audits all 270 archive entries before restoring
them, reruns the broad83 pure core, and executes each complete source gate.
Each job has an 85-minute limit. Errors and timeouts remain unverified.

The two inert broad41 package initializers were omitted from the archive.
They are supplied explicitly here. The fresh receipt binds these bytes; no
lost receipt hash is reconstructed or asserted.

The source gates establish their stated seven-move envelopes only. They do
not establish an earlier opening class or solve the empty-board game. The
ordinary 5 × 5 × 5 case remains open.

Successful receipts and complete logs are retained as workflow artifacts.
The runner also prints each receipt as base64, allowing exact recovery while
the local executor is unavailable. No result is automatically committed or
merged into PR #3.
