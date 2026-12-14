# Fourth exceptional book: candidate counter extension

This delivery closes the sole selected candidate gap of the frozen 138-row union. It does not admit a producer, controller, ordinary opening, or Lean instance.

For H5_90_X6_91, actual X6=[0,1,60,90,91,120], O6=[4,20,30,31,33,62], X7=93:
- Play O7=32.
- Check X8 for an actual X win before responding. Independent enumeration found no such win among all111 legal X8.
- If X8 is not34, play O8=34 and terminate with actual OWIN on [30,31,32,33,34].
- If X8=34, play O8=41 and hand off to the pure candidate row
  [[4,20,30,31,32,33,41,62],0,[473568,5773333,28410744,12206070,23549419]].

All prefixes through the forced handoff are nonterminal. The handoff has63 local support cells and22 live crossing lines with44 distinct matching cells. Five local games independently pass fresh optimized recurrence (19013 nodes) and literal recurrence without pairing/symmetry shortcuts (767831 calls). The verifier regenerates all109 cube lines independently.

fourth_direct112.json extracts the unchanged112 direct selectors and40 distinct support rows from the138-row union, with exact union tokens and X7 witnesses. All112 direct geometry/timing bindings were rechecked. counter_candidate.json is a separate eight-O handoff after an ordinary counter; it is not another seven-O direct row.

Direct coverage remains448/449 distinct selected boards and451/452 literal callbacks. Composing the counter yields449/449 selected boards and452/452 literal callbacks. The producer author must freshly validate all41 support candidates and implement actual terminal timing. The three accepted direct books are unchanged by this artifact.

## Reproduce the positive audit

Fetch every dependency in input_references.json by immutable Git blob, verify its byte count, SHA256 and Git blob hash, and read the files in this delivery. With the existing common utility u:
const audit = eval("(" + verifierRaw + ")")(
  u,
  eval("(" + optimizedLocalRaw + ")"),
  eval("(" + literalLocalRaw + ")"),
  {row: JSON.parse(counterCandidateRaw).continuation_response.row}
);
Compare u.encoded(audit) byte-for-byte with positive_counter_audit.json.
The verifier contains independent geometry generation, all111 actual child checks, all five fresh local games, and independent crossing matching.

The positive source search is extension_pool0.json / extension_search0.json. Seven other configurations in extension_plan.json were not run after the positive was found. The bounded negative search checkpoint and exact local-size exclusions are linked from input_references.json; none implies global impossibility.

No original endpoint was read, no ref changed, and no source admission was performed.
