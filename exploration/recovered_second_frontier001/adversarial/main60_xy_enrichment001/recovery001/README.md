# Main60 XY result recovery

This is a read-only V8 consumer for push run **49012155102**, attempt **1**, job **150753762903**, at source checkpoint **516834451056c011452d2bcf6402ddc59f122d4f**. It performs no native search, certificate replay, filesystem operation, or Git ref mutation.

## Invocation

Evaluate the pinned SHA256/gzip codec (02932c28d79adc3a9518f059b03ab49b71aba8bc) and Git SHA1 codec (484509f2cbd3bb13605dc0fec5b9e7fbb9852d54), then evaluate consumer.js to obtain its factory:

    const consumer = eval(consumerText)(codec, gitSha1);
    const result = consumer.decode(exactJobLog, {
      ...consumer.constants.run,
      authorityRaw,
      prior008Raw,
      baselineRows,
      requireSuccessful: true,
      expectedCompleteEnvelopes: 2,
      requireIdentical: true
    });

The external authority text must be blob bc56b738268957069eddb0aaef2ac1b821a7ed7c. prior008Raw contains the exact UTF8 texts for the nine roles named by that authority. Their bytes, SHA256 hashes and Git identities are checked before any result is accepted.

baselineRows is the ordered array of 35,137 normalized allocation rows from the thirteen authority-bound original journals. Its compact encoding is exactly JSON.stringify(rows) plus one newline, 2,522,336 bytes, SHA256 c4560cc7de4f9a44a405aa2ea1eeb75c3bdbf547f1da9caf2d6277bfc2d3d2ad. The exported baselineFromPieces function can derive it from the thirteen exact journal texts while checking every piece pin and original witness. A saved coverage selector cannot substitute for these originals.

Use requireSuccessful:false when recovering a stopped partial export. A partial export remains partial even when its envelopes and journals are authentic. expectedCompleteEnvelopes and requireIdentical are caller assertions about the observed log; the parser itself handles one to four separate complete envelopes and records interrupted prefixes.

## Checks

The consumer independently regenerates the 109 lines, colex boards and XY motion. It validates historical 75/88-input closures and the current 92/105-input closures, including exact private-copy provenance. It checks every initial zero, its mirrored index/token and tactical class, then derives the donor ordering and exact intersection U intersect XY(U).

Both journals have canonical-line SHA256 chains and the new lease. Every START is subject to the persistent phase/total proposal bounds. Each new allocation must be the exact XY image of an authenticated old original, with a consistent donor hash, actual legal colex witness, mandatory/fork-safe reply and reserved support disjoint from that actual board. A positive persisted before DONE remains recoverable. A dangling START stays unresolved. Donor proposals are distinct from Finder queries, which must remain zero.

Each phase report's journal pins must match byte prefixes of the exported journals. The fresh final report must match those complete journals and the exact remaining set. The consumer checks I subset remaining subset U, and requires remaining=I when every selected donor is resolved. It reconciles all gains, retained counts, native probe/check counts, live RSS samples, current code pins and selector/remaining manifests.

Repeated envelopes are authenticated separately. A later envelope cannot lose a prior protected member, journal, or complete journal record. Exact binary diagnostic members and torn bytes retain their Git identities.

## Scope

The native producer freshly reconstructs coverage and replays each new actual certificate. This consumer authenticates those output bytes and independently checks structural geometry, histories and accounting. It does not repeat the native union or local-game proofs. Neither this recovery nor a successful symmetry experiment is a complete main60 source or an opening proof.

The original baseline, donor census, new original/event journals, every available phase and fresh-check report, stopped diagnostics, raw payload, gzip/base64 envelope and job log must be retained together. Full selector arrays, retained-row tables and runtime copies remain in the Actions artifact; their exact pins are retained in the reports.
