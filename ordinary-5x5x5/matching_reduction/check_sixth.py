"""Replay all 115 sixth moves with one matching per support, not per move."""
from pathlib import Path
import json
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
from four_round.verify import BOARD, setup, covers_twice
from matching_reduction.alternating import deletion_frontier


def run():
    x5 = frozenset((1, 57, 67, 90, 120))
    o5 = frozenset((0, 4, 33, 62, 91))
    domain = BOARD - x5 - o5
    covered = set()
    summaries = []
    original_checks = comparison_checks = 0
    source = HERE.parent / 'four_round' / 'sixth-move-handoffs.txt'
    rows = [raw for raw in source.read_text().splitlines() if raw.strip()]
    for number, raw in enumerate(rows):
        left, right = raw.split('|')
        r, reply, axis, *masks = map(int, left.split())
        assert r == 6
        advertised = set(map(int, right.split()))
        o, local, cross = setup(r, reply, axis, tuple(masks), x5, o5)
        spare = BOARD - x5 - o - local
        result = deletion_frontier(cross, spare)
        assert result is not None
        safe, matching = result
        actual = domain & safe
        assert advertised <= actual
        assert not covered & advertised
        covered |= advertised
        original_checks += len(advertised)
        # Independent agreement check for the new theorem's implementation.
        for p in domain:
            ordinary = p not in local | o and covers_twice(cross, spare - {p})
            assert (p in actual) == ordinary, (number, p)
            comparison_checks += 1
        summaries.append({'row': number, 'reply': reply, 'crossing_lines': len(cross),
                          'spare_cells': len(spare), 'safe_deletions': len(actual),
                          'mandatory_cells': sorted(spare - safe),
                          'advertised_moves': len(advertised),
                          'safe_moves': sorted(actual)})
    assert covered == domain and len(domain) == 115
    # Find a smaller cover greedily. This is only witness selection; exact
    # union equality, independently checked below, certifies the result.
    uncovered, selected = set(domain), []
    while uncovered:
        best = max(summaries, key=lambda row: len(set(row['safe_moves']) & uncovered))
        assert set(best['safe_moves']) & uncovered
        selected.append(best['row'])
        uncovered -= set(best['safe_moves'])
    assert set().union(*(set(summaries[i]['safe_moves']) for i in selected)) == domain
    result = {'all_sixth_moves': len(domain), 'old_assigned_matching_checks': original_checks,
              'new_matching_checks': len(summaries), 'independent_comparison_checks': comparison_checks,
              'selected_row_count': len(selected), 'selected_rows': selected, 'rows': summaries}
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    assert __debug__
    run()
