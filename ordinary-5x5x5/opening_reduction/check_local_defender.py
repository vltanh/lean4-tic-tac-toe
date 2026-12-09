"""Independent checks and optional hard-table replay for local_defender.py.

The production verification entry points continue to use their original
local solver.  This program changes an imported function only in its own
process when --hard-table is explicitly requested.
"""

from argparse import ArgumentParser
import gzip
import json
from pathlib import Path
import signal
import sys
from time import monotonic

CASE = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(CASE))
from four_round.verify import LINES, defender as original, transform
from opening_reduction.local_defender import defender as reduced


def local_games(final_o, axis, masks):
    o = set(final_o)
    planar = [[] for _ in range(5)]
    for line in LINES:
        if not o.isdisjoint(line):
            continue
        oriented = [transform(v, axis) for v in line]
        layers = {v % 5 for v in oriented}
        if len(layers) == 1:
            layer = next(iter(layers))
            planar[layer].append(masks[layer] & sum(1 << (v // 5) for v in oriented))
    return [tuple(sorted(set(edges))) for edges in planar]


def sample_tables():
    """First, middle, and last support of every available plain support table."""
    games = set()
    tables = []
    for path in sorted(CASE.rglob("*.json.gz")):
        with gzip.open(path, "rt") as source:
            data = json.load(source)
        if not isinstance(data, dict):
            continue
        rows = data.get("supports")
        if not isinstance(rows, list) or not rows:
            continue
        chosen = [rows[i] for i in sorted({0, len(rows) // 2, len(rows) - 1})]
        if not all(isinstance(row, list) and len(row) == 3
                   and isinstance(row[0], list) and type(row[1]) is int
                   and row[1] in range(3) and isinstance(row[2], list)
                   and len(row[2]) == 5 for row in chosen):
            continue
        tables.append(str(path.relative_to(CASE)))
        for row in chosen:
            games.update(local_games(*row))
    return tables, games


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--sample-tables", action="store_true")
    parser.add_argument("--hard-table", action="store_true")
    args = parser.parse_args()
    if not __debug__:
        raise RuntimeError("Python assertions must be enabled")
    start = monotonic()
    for chosen in range(1 << 15):
        edges = tuple(e for e in range(1, 16) if chosen >> (e - 1) & 1)
        assert reduced(edges) == original(edges), edges
    report = {"all_four_cell_target_families": 32768,
              "four_cell_comparison": "passed"}
    print("All32768 four-cell target families agree.", flush=True)
    if args.sample_tables:
        tables, games = sample_tables()
        passed = 0
        slow = 0

        def timed_out(signum, frame):
            raise TimeoutError

        previous_handler = signal.signal(signal.SIGALRM, timed_out)
        try:
            for edges in sorted(games):
                result = reduced(edges)
                assert result, edges
                try:
                    signal.setitimer(signal.ITIMER_REAL, 2)
                    expected = original(edges)
                except TimeoutError:
                    slow += 1
                else:
                    assert expected == result, edges
                    passed += 1
                finally:
                    signal.setitimer(signal.ITIMER_REAL, 0)
        finally:
            signal.signal(signal.SIGALRM, previous_handler)
        report["sample"] = {"tables": len(tables), "distinct_local_games": len(games),
                            "comparisons_passed": passed, "baseline_timeouts": slow}
        # A timeout is reported explicitly and is never counted as agreement.
        print("Sample", report["sample"], flush=True)
    if args.hard_table:
        from three_round import verify as common
        from diagonal_one.verify_post8 import verify
        path = CASE / "diagonal_one/tables/post8_d1_C_24.json.gz"
        with gzip.open(path, "rt") as source:
            data = json.load(source)
        scope = (data["target"], len(data["excluded_win_indices"]),
                 len(data["supports"]), len(data["late_repairs"]))
        assert scope == (234133, 3, 6502, 809)
        saved = common.defender
        try:
            common.defender = reduced
            verify(path)
        finally:
            common.defender = saved
        report["hard_table"] = {"file": str(path.relative_to(CASE)),
                                "replay": "passed", "nonwinning_positions": 234133,
                                "excluded_x_wins": 3, "handoffs": 6502,
                                "late_books": 809}
    report["elapsed_seconds_this_run"] = monotonic() - start
    report["full_two_round_strategy_replayed_with_reduced_solver"] = False
    print(json.dumps(report, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
