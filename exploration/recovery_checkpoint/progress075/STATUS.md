# Recovery checkpoint 075

This checkpoint preserves successful main24 fanout batches 1 and 3 from run 48991559481 at commit `0dafe7a2944d64965cf4f9e714ec5324f9a4fd6c`.

| Batch | Selected roots | Complete cold-checked roots | Checked terminal occurrences | Still missing child bindings |
| --- | ---: | ---: | ---: | ---: |
| 1 | 122 | 78 | 8658 | 129 |
| 3 | 122 | 75 | 8325 | 118 |

Together these disjoint batches add 153 complete roots and 16,983 checked terminal occurrences. The prior pilot added 71 roots, and 64 older completed roots were already separated from the fanout. Thus 288 distinct roots in this single-four gap family have complete independent subset receipts so far. This count does not imply completion of main24, an earlier opening or the whole game.

Every compact member, gzip envelope, journal chain, actual parent and child partition, exact batch selection, full cold terminal digest and 46-input proof closure was checked during recovery. All candidate and partial policies are retained unchanged. Local certificate validity is established by the reviewed independent public checker in the successful Actions jobs.

PR #3 remains at `185ce4579e28b6cdbc4bf6e2bf839867ec5c86c8`. A fully paginated snapshot of all 11 pull-request workflows accounts for 123 jobs: 113 have succeeded and 10 are still running, with no failures observed. Its dedicated new ordinary117 job has succeeded.

The remaining main24 fanout jobs, the 45-book main60 reuse gate, the five-board main60 repair, main33 reuse and fourth124/third119 composition continue. The whole game remains unresolved.
