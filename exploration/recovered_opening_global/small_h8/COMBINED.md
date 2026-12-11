# Exact small source: combined acceptance gate

This adapter covers exactly the 7,877 prescribed nonwinning seven-X roots
containing {0,1,91}, against O6={4,20,33,43,62,104}. It is a source premise;
it does not establish the complete initial guard or any earlier opening.

The frozen main candidate assigns 7,239 roots a flat pure certificate after O7.
Its 638 remaining roots (631 current fours and seven quiet forks) play the
specific O7 in domains.py before X8. The 45 groups contain 47,147 distinct
actual X8/O7 positions and 70,818 ordered parent-child bindings. Every H8 leaf
must have a legal O8 reply and a flat pure certificate. No missing child,
zero token, ordinary virtual O win, or deeper unproved continuation is accepted.

## Assembly and full gate

Place combined_source.py, combined_contract.py, assemble_combined.py and
verify_combined.py beside
the existing immutable domains.py. Supply one or more stopped candidate runs:

    python assemble_combined.py --candidate PATH/main.json --domain PATH/domain.json \
      --run PATH/run001 --run PATH/run002 --destination PATH/complete
    python verify_combined.py --root PATH/complete

A specific group may instead be supplied with repeated
`--table 121=PATH/q121/snapshots/passNNN/candidates.json` arguments. The
assembler selects only complete original-allocation tables, copies the exact
pinned main and domain bytes, and writes the manifest last. Its manifest is
explicitly candidate-only until the separate gate succeeds. It refuses to
replace different existing output bytes.

The default gate reconstructs the complete H7 domain independently, freshly
checks all 7,239 direct H7 and 47,147 H8 certificates using the public local-game
and exact matching checker, and exercises all 7,877 starts plus all 70,818
actual child calls. It also continues four pure policies to exact full-board
draws, deliberately ignoring virtual O wins. Invalid and mistimed book calls
are rejected. All proof inputs are hashed before and after the run. The
bounded exact runtime and address-space limit restore on every exit. The
receipt is deterministic; elapsed time and observed memory are printed only.

No discovery engine, native coverage kernel, bitmap, catalog, prior source
receipt, or recorded minimax result supplies proof. The gate may take longer
than a discovery pass and needs a suitable external Actions timeout.

## Pure policy API

    family = combined_source.Family(PATH_TO_COMPLETE)
    node = family.start(actual_x7)
    node = family.advance(node, actual_next_x)

Construction requires the complete gate receipt and exact proof-input hashes.
Only the verifier uses `require_receipt=False` to load unproved candidate data.

Every returned node includes exact actual `x`, `o`, and `reply`. A direct
`pure` node has `remaining=0`; a deferred `book` node has `remaining=1` and
already includes its actual O7. Its next call inserts X8 and plays O8, reaching
a flat pure node. No O7 is delayed across X8. Pure continuation uses the
public response primitive at the board *after* the new X insertion.

These source policies never stop at OWIN. An ordinary caller may separately
classify a win only from its actual O marks. DRAW is returned only at the
125-cell board, with X63/O62 and no X win. Further calls on a terminal node
are rejected. If the full gate passes, the source's maximum handoff round is
O8; no universal round bound for the surrounding broad counter is claimed.

## Broad-controller compatibility

Import combined_contract when the completed broad reply interface is required.
It exports BASE, BEFORE, proof_inputs(), completed_receipt(), and Family.reply(x7).
Its default data directory is the sibling complete/ directory. A deferred source
is exported as the same exact complete 111-child standard book, with its O7
already present. The complete gate checks every exported entry against the
actual indexed source. Receipt field aliases do not weaken the underlying gate;
this interface also rejects any missing or changed complete receipt.
