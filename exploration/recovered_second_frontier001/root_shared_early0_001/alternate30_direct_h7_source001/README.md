# Literal-domain direct ordinary H7 source

This package is a cold source gate for exactly 186,095 H7 starts in the broad O6=30 frame. Its fixed X cells are `[0,1,60,120]`, its prior O cells are `[4,30,31,33,62,91]`, and three additional X cells use the 246,905-position colex universe.

The literal selected mask is an authenticated input. It includes 186,091 quiet starts and four starts with a unique current winning hole. The latter indices are 243, 48,873, 60,218 and 124,075; their required O7 replies are 20, 100, 100 and 20. A selected start must be nonwinning for X, and its issued reply must block any unique current hole. All 60,810 unselected indices are outside this provider's contract.

The authority binds the original 1,651-row discovery008 pool, the selected mask, all eleven package executables, eighteen public-runtime inputs and two native inputs. Discovery metadata and the diagnostic saved selector provide no certificate validity. The 008 frame name describes its former search subset; the assembler checks its exact broad geometry and explicitly uses the canonical `alternate30_h7` name in source outputs.

## Cold admission

The assembler freshly checks every candidate's local planar games, then an independent C++ pass chooses actual crossing matchings from the candidate rows on the selected boards. It writes a full-universe little-endian uint32 selector, with zero on every unselected index, and drops unused rows. Any selected gap prevents assembly.

The verifier recompiles the native checker, requires `source.txt` to equal the normalized retained JSON rows, checks every selected matching again, and compares the whole raw-board census and flags against independent Python geometry. It then issues every selected ordinary H7 reply and calls the unchanged public certificate checker on each actual X/O board. The gate checks all excluded-domain rejections and records the four forced-hole bindings.

A complete virtual 56-step continuation is exercised for one actual start per retained support. The ordinary wrapper stops at the first actual O win or full-board draw while preserving the exact child payload; the virtual pure policy continues after virtual O wins. These execution fixtures accompany the public certificate checks and do not replace them.

## Runtime API and composition

The package exports `ordinary.Family` as `Family`. Its public operations are `reply(X7)`, `step(issued_state, Xmove)`, `completed_receipt()`, `proof_inputs()`, `pin_check()` and `close()`. States are owner-bound and issued; foreign, forged, closed and terminal continuations reject. Ordinary terminal states have result `OWIN` or `DRAW`.

The internal `source.Family` is the virtual pure provider. It never constructs the older b30 source family or adopts that family's completed receipts. It imports only the exactly pinned public pure-policy primitives and their runtime.

Both public hooks return that b30 API module. The ordinary family stores the child's original bound hook, then installs a dynamic child-to-ordinary bridge. A future authenticated parent can bind a larger pin union at the ordinary hook before its first public call. Construction does not call the public API prematurely. The gate checks the retained method identity and that a changed ordinary hook is actually reached by the child.

Public construction requires the complete receipt. A no-argument construction additionally binds the package's exact `complete.json` descriptor. Verifier-only construction is used before acceptance. The receipt and both real defaults are checked only after the complete cold gate succeeds.

## Scope and execution bounds

The receipt asserts a complete source and ordinary continuation for the literal selected H7 domain. It explicitly does not assert completion of the whole H7 frame, any H6 router, the ordinary opening, or a concrete Lean instance.

Assembly has a 1,200-second managed phase budget, including a separately bounded 120-second compiler subprocess and a 900-second selector subprocess. Verification has a 5,400-second budget, and the driver has a 6,900-second overall deadline. The 245,760-KiB RSS bound applies to the Python proof runtime, not to the compiler subprocess.

The accepted process-group cleanup and real-signal preflight are retained. Permanent export starts only after all managed children are reaped. Its limits are 24 files, 8 MiB per file, 32 MiB total raw data, 64 one-MiB gzip objects, 8 MiB aggregate gzip data and 12 MiB framed stdout. Successful export contains eighteen files, including the complete descriptor. Failed or interrupted runs preserve only diagnostic outputs and cannot export a completed descriptor or completed receipt.

Before launch, only input-shape/geometry audits and static source review have executed. The immutable workflow performs Python compilation, fresh native compilation and the actual cold gate. Its successful original source identity and output hashes must be independently recovered before the result is adopted.
