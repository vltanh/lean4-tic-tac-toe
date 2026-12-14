# Exceptional H5 30/90/91: exact singleton census and adaptive targets

The three unclosed interfaces are:
- H5=30, O5=90, X6=91: X={0,1,30,60,91,120}, O={4,31,33,62,90}.
- H5=91, O5=30, X6=32: X={0,1,32,60,91,120}, O={4,30,31,33,62}.
- H5=91, O5=30, X6=34: X={0,1,34,60,91,120}, O={4,30,31,33,62}.

All actual prefixes are legal and nonterminal. Both colors have live maximum1 at these X6/O5 boards. All114 legal O6 moves leave each of113 legal X7 children nonwinning. No O6 is a win or creates a four. The derivation checks38,646 actual X7 timing cases.

The accepted24 planar lower-bound templates reconstruct all4,096 table values; fresh images/containments cover all221 patterns used here. For every legal O6 and all three axes, a flat five-plane support plus disjoint crossing-pair certificate requires more than the113 free cells. Best requirements are114,116,116. This excludes that specific certificate class only. It does not prove an ordinary strategy impossible.

The proposed adaptive continuation fixes O6=20 and chooses O7 separately after each actual X7. Each book retains all113 children. The two H5=91 books share the board containing both32 and34, giving338 distinct boards across339 history bindings. Every child has at least one O7 not excluded by the generic capacity bound; this supplies priorities, not a certificate.

The earlier113 forced children for O6=32/X7=34 are preserved explicitly as UNKNOWN and are outside this new query domain. Their X6=90 member also represents H5=90/O5=30/X6=91. No own-move reordering or previously accepted policy is used as new validity.

Run the pinned derivation with the raw input strings in references.json, then the target builder. The full derivation and targets reproduce exactly. No local native/Python execution, workflow output read or ref mutation occurred.
