# Optional local-game solver using logical move reduction

`local_defender.py` implements exact Maker–Breaker minimax for the local
support games. The production verifier continues to use the original solver
in `four_round/verify.py`. This prototype does not change a certificate's
targets, accepted positions, or ordinary-game controller.

## Proof obligations

The residual target family contains the unoccupied cells still needed for
each Maker target. Breaker has no winning target family. Maker wins upon
completing a target; a draw is a successful defense.

1. **Incidence domination.** Specialize the two-color lemma in
   [README.md](README.md) to an empty O target family. If every target
   containing a also contains b, b weakly dominates a for either player.
   It suffices to examine one representative of each maximal incidence
   signature for Maker and for Breaker. This changes the quantified move
   domain by a proved strategy transport, rather than merely caching moves.
2. **Minimal targets and relabeling.** Remove target supersets and duplicate
   targets, then bijectively relabel active cells. These operations preserve
   the game. Cells absent from every target are dominated by active cells.
3. **Threats.** A target of size zero or one at Maker's turn prevents a
   defense. After a Maker move, two distinct singleton targets defeat every
   Breaker reply. One singleton forces its unique block.
4. **Pairing terminal.** A bipartite matching assigns two distinct cells
   to each residual target, with no cell assigned twice. Answering Maker's
   first move in an assigned pair by taking the other member prevents every
   target. Thus a successful matching is a sufficient defensive certificate.
   Failure to find this matching makes no assertion about the game and
   falls through to exact minimax.

At every nonterminal recursion, one Maker and one Breaker move occur, so the
number of active cells strictly decreases after removing the played cells.
Searching only maximal signatures preserves both a successful defensive
strategy and a successful attack. The bounded memo table affects performance
only: an evicted state is recomputed from the rules when needed.

## Independent validation and measured scope

The complete unpruned reference agrees with the prototype on all **32,768**
target families on four cells, including nonminimal target families.
The first/middle/last-support sample across 82 compressed tables gave 666
distinct local games; all 666 agreed with the original solver, with no
baseline timeout.

The prototype also passed an independent complete replay of
`diagonal_one/tables/post8_d1_C_24.json.gz`: **234,133 nonwinning positions**,
**3 genuine X-win exclusions**, **6,502 handoffs**, and **809 late response
books**. The table replay changes only the imported local solver inside its
own process. Every occupancy, local-game, matching, and response-book check
still runs. This is not a replay of the complete two-round strategy under
the prototype.

One fresh-process hard-table run took 36.16 seconds. Runtime depends on
hardware, process load, cache state, and the replay configuration; no portable
speedup factor is claimed. The deterministic checked counts are recorded in
[local_defender_report.json](local_defender_report.json).

## Reproduction

From the repository root:

```sh
python3 -B ordinary-5x5x5/opening_reduction/check_local_defender.py
python3 -B ordinary-5x5x5/opening_reduction/check_local_defender.py --sample-tables
python3 -B ordinary-5x5x5/opening_reduction/check_local_defender.py --hard-table
```

The optional sample takes the first, middle, and last support of each
available compressed table with the ordinary `[final_o,axis,masks]` schema.
Each original-solver comparison has a two-second time limit; a timeout is
reported and never counted as agreement. The exhaustive four-cell check
and full hard-table replay have no such cutoff.
