# Current proof frontier

**The ordinary 5×5×5 game from the empty board remains unsolved.** No entire
first-move class has been closed. The certificates below prove their stated
continuations; later-position counts are not a percentage of the full game.

## Complete continuations

The main prefix uses cell index `25*x+5*y+z`, fixed X marks `{1,120}`, and
O4=`{4,33,62,91}`.

| Starting domain | Complete result |
|---|---|
| All 32 main fifth-move fours | Every later opponent choice reaches an O win or permanent defense by O10. See the [prefix proof](opening_closure_prefix.md). |
| Nine quiet main fifth-move roots | Two literal covers, unused cells and coordinate symmetry handle all 1,035 next-X branches. Three roots are body-diagonal transversals. See the [nine-root proof](strategy_extensions/opening_transversal_roots.md). |
| All 117 both-corner fifth-move roots | X5=`{0,1,120,124,t}` is completely defended for every legal t, through O10. See the [both-corner controller](corner_prefix/README.md). |
| All 6,783 quiet fifth-move roots with 124 owned and 0 free | X5 contains `{1,120,124}`, with the main O4 and O5 not yet played. Every later legal X move is covered through O10. The [complete initially-owned-124 prefix](alternate_corner_prefix/README.md) handles all outer interceptions and four startup roots. |
| All sixteen nonstar fours created by early X6=124 after O5=0 | A forced O6 block and one planar source reply give a permanent defense at O7, for all 1,808 next-X positions. See the [early-interception proof](strategy_extensions/threat_closure_early124_nonstar.md). |
| 13,094 quiet early X6=124 interceptions and 22 additional delayed X7=124 interceptions after O5=0 | Exact entry into the completed outer/startup sources, with twelve literal collision guards, gives permanent defense by O8. The [source-reuse proof](strategy_extensions/opening_outer_reuse.md) checks all 1,479,622 next-X bindings and preserves the earlier controller branches. |
| Screened inner body-diagonal source | With X7 containing `{1,31,120}` and O7=`{0,4,33,62,91,93,124}`, every legal next X move receives a permanent defense. Delayed forced blocks can be adopted without another move. See the [companion transport](strategy_extensions/threat_closure_inner_body.md). |
| Larger normal corner family | All 7,160,125 nonwinning X7 positions containing `{19,100,120}`, against O6=`{0,4,33,62,91,124}`, close by O10. The [geometric strengthening](alternate_corner_normal/README.md) replaces a 5,461,512-case delay check with 78 direction checks, using unchanged source certificates. |
| Distinct fixed-X24 normal family | All 7,160,125 nonwinning X7 positions containing `{19,24,120}`, against the same O6, close by O10. Its [independent sources and controller](initial0_normal/README.md) regenerate this domain directly; no symmetry with the fixed-X100 family is assumed. The earlier initially-owned-0 prefix remains separate. |

The repository also retains its earlier complete normal, companion,
corner, double-interception and fixed-prefix families. Their starting
conditions must be established before invoking them.

## Logical reductions that still need source strategies

The [screened fork setup](strategy_extensions/opening_transversal_screened.md)
works for all 273,787 quiet main fifth-move positions. Its two virtual
completions have no current four or next-move double-four.

The [ordinary-source lift](strategy_extensions/opening_transversal_ordinary.md)
removes the stronger Maker–Breaker requirement. Three historical four-rich
carriers require at least ten X marks, so at most two forced blocks can
delay the counter. Virtual O cannot win before O10, and all virtual marks
become real before a possibly winning reply is used. **Complete ordinary
nonloss policies for the required source positions are still needed.**

The [119-root endpoint reduction](strategy_extensions/global_quiet_double_predecessor.md)
similarly reduces X4=`{1,4,120,a}`, O3=`{33,62,91}` to eight source frames
with 29,289 positions. It permits ordinary source policies and gives actual
source adoption by O9. Those policies have not been supplied.

## Concrete remaining obligations

The [O5=0 setup adapter](strategy_extensions/threat_closure_quiet_setup.md)
now includes the nine quiet roots, all sixteen early nonstar fours, and the
13,094 early/22 delayed source-reuse additions.
Within its initial domain of 260,104 quiet positions with both setup
corners free, it still has:

- **246,643** quiet early interceptions at X6=124;
- **740** delayed interceptions at X7=124 after an exterior block, comprising
  446 corner-star and 294 nonstar positions.

These are obligations of that particular controller. They do not exhaust
the full game's open branches. Other corner-owned roots, the broader
quiet-fork source families, earlier side branches, and the other opening
classes also need complete strategies. In the body-diagonal source route,
the outer ghost0 and ghost124 completions remain unresolved.

For those outer completions, a [two-source selector](strategy_extensions/threat_closure_outer_transfer.md)
always finds an admissible inner virtual input. The color exchange opens
five carriers and blocks four others. Supplying a valid defense of those
five new carriers is still an unresolved repair obligation; the note
records an exact limitation of retaining the other source reservations.

Failure of a matching catalog or a bounded optimizer does not show that
X wins. Passing a tactical screen does not show that O draws.

## Verification boundary

The recent additions are mathematical arguments with independently
replayed Python/C++ certificates. They are **not yet Lean formalizations**.
Small source adapters explicitly depend on previously completed large
source theorems; their fixture checks are not substitutes for those
theorems. Conditional adapters label their missing policy hypotheses.

The [extension verifier](strategy_extensions/verify.py) runs the small
checks. Larger existing source replays retain their separate commands.
