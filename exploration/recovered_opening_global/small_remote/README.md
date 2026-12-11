# Bounded interception-source reconstruction

This folder rebuilds candidate allocations after the local executor outage.
It does not contain a completed source theorem.

The exact domain consists of 6,441 states with X at both41 and83, plus the
724 and712 nonwinning four/fork states excluded from the respective broad
ghost sources: 7,877 seven-X states before O7 in total. Fixed X marks are
{0,1,91}; O6 is {4,20,33,43,62,104}.

The coverage helper uses degree-four Hall conditions and falls back to an
actual matching where required. An allocation is retained only after the
public local-game and actual matching checker accepts a concrete witness.
Previously saved coverage is discarded and reconstructed from allocations.

Every search pass has an explicit time/query budget. A miss means UNKNOWN.
Candidates and source hints never count as a completed proof. Before these
allocations can support a source theorem, a separate gate must freshly replay
every local game, every covered actual matching, every later response book,
and the full source domain.

The workflow preserves the candidate JSON both as an artifact and as a
compressed base64 log entry, so recovery does not require the local executor.
