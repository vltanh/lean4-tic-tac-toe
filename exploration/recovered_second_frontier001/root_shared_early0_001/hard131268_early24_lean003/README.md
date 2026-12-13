# Hard24 Lean003: three concrete repairs

This package retries the same singleton H6 theorem after Lean002 generated the complete explicit source but failed compilation. It preserves the original failure and the strict receiver's NO_COMPLETE_LEAN_EVIDENCE result.

The only proof-generator change is a theorem-local `set_option synthInstance.maxSize 2048 in` before `initial_free_cases`. The statement,113 alternatives and `decide +kernel` remain exact. Lean4.36.0 defaults to128 instance nodes;112 Or nodes plus113 equality instances already exceed that bound. The new budget only changes elaboration search; compilation remains required.

The one repository premise edit adds traced `moreLeanArgs = ["-j1", "-DElab.async=false"]` to the FiveCube library. The root TicTacToe library already has those arguments. Every project module in the22-file closed import graph belongs to these libraries. The workflow authenticates28 unchanged basis162 files,5 new package files and both old/new byte pins for this one modified configuration.

Handled phase errors now preserve failure.txt and return nonzero after export. A top-level boundary catches other runner/export failures and writes only a bounded stdout diagnostic, then exits1. It never emits an uncaught traceback on stderr after the evidence envelope. The decoder still rejects any interrupted envelope.

The candidate rows,330 bindings, all proof statements, axiom auditor, resource ceilings and compilation targets are unchanged. The compiler still has an8GiB per-process address-space cap,4GiB aggregate resident watchdog,2MiB phase logs and5400s overall budget. Full rendered proof sources are exported under the existing32MiB raw/8MiB gzip/12MiB framing bounds; no oversized evidence is silently dropped.

Only actual successful generation, compilation, the five-declaration transitive axiom audit, complete original-source recovery and exact input binding can establish `FiveCube.Hard131268Early24.nonloss_before_O6`. This is one113-response local H6 theorem, not an opening or empty-board theorem. No Python or Lean execution is claimed by this V8 repair audit.
