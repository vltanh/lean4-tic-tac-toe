# Conditional public-source packet

This preparation remains conditional on the unchanged Lean004 receiver accepting the actual original successful compilation. No original Lean004 output was read and no public ref was changed.

After that acceptance, prepareHard24PublicSourcePacket(u, git, consumerRaw, transport, refs, observed) re-runs the exact frozen receiver, enumerates every generated Lean source and audit script, computes all Git identities, and returns a scoped public certificate manifest and README. The literal source text remains at transport.files[path].text so the large archive is not duplicated. Preserve every returned source. Failed observations, missing sources, changed bytes and a different receiver are rejected.

The three proposed existing-file replacements are pinned against public PR head e0434aa29996b9a4b6d7f8a09c3a5b4ef21f584b and are unchanged from the Lean003 plan. All public foundation versions are retained, including the three newer Common modules. Root must recheck the current public head before applying them. A fresh integrated public FiveCube build and axiom audit remain required after the actual source is accepted and staged.

Eight synthetic cases passed with the frozen Lean004 receiver and fixture. The positive fixture was not compiled and is not formal evidence; it tests source transport and packet assembly only. The actual-use precondition is root's independently authenticated original run, numeric binding and frozen receiver result. Root alone may stage the returned source blobs or change PR refs.

Before actual acceptance, only these review files may be archived on the research branch. The three entries labeled conditional_public_replacement are proposed public edits, not research-tree mutations.
