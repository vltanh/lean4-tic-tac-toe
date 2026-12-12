"""Optional exact test of one transferable reply in the ordinary core game.

When X first completes a designated antipodal axis pair, O must either
win immediately or spend that turn outside the component.  The pair is
not an X winning target.  The test refutes this particular local promise;
it does not refute more general coordination between the two cores.
"""

from functools import lru_cache
from pathlib import Path
import json
import sys

from center_global_counter import core_game

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from opening_reduction.local_defender import defender
from opening_reduction.residual import (active_cells, after_move, antichain,
                                        bits, compact, maximal_moves)


def check_axis_pass(state_limit=200_000):
    _, initial_x, initial_o, pairs = core_game()
    states = 0
    defender.cache_clear()

    def count():
        nonlocal states
        states += 1
        if states > state_limit:
            raise RuntimeError("Completion-pass state cap reached; result is inconclusive")

    def ordered_replies(a, b, forced, available):
        replies = tuple(forced) if forced else tuple(available)
        return sorted(replies, key=lambda point: sum(
            10 if edge & point and edge.bit_count() == 2 else
            1 if edge & point else 0 for edge in b), reverse=True)

    @lru_cache(None)
    def ordinary(x, o):
        count()
        if 0 in x:
            return False
        if 0 in o:
            return True
        if any(edge.bit_count() < 2 for edge in x):
            return False
        if defender(x):
            return True
        for move in maximal_moves(x, o, active_cells(x, o)):
            a, b = after_move(x, o, True, move)
            if 0 in a:
                return False
            if any(edge.bit_count() == 1 for edge in b):
                continue
            forced = {edge for edge in a if edge.bit_count() == 1}
            if len(forced) > 1:
                return False
            for reply in ordered_replies(a, b, forced,
                                         maximal_moves(a, b, active_cells(a, b))):
                c, d = compact(*after_move(a, b, False, reply))
                if ordinary(c, d):
                    break
            else:
                return False
        return True

    def pack(x, o, pair):
        cells = tuple(bits(active_cells(x, o) | pair))

        def relabel(edge):
            return sum(1 << i for i, cell in enumerate(cells) if edge & cell)

        return (tuple(sorted(map(relabel, x))), tuple(sorted(map(relabel, o))),
                relabel(pair))

    @lru_cache(None)
    def pending(x, o, pair):
        count()
        if 0 in x:
            return False
        if 0 in o:
            return True
        if any(edge.bit_count() < 2 for edge in x):
            return False
        # Preventing the pair entirely is a sufficient way to satisfy
        # the promise.  Otherwise its completion only triggers a pass.
        if defender(x + (pair,)):
            return True
        # Enumerate all active moves before the trigger.  No extension of
        # the incidence-domination lemma to this special event is assumed.
        for move in bits(active_cells(x, o) | pair):
            a, b = after_move(x, o, True, move)
            remaining = pair & ~move
            if 0 in a:
                return False
            if any(edge.bit_count() == 1 for edge in b):
                continue  # An immediate actual O win needs no transferred move.
            if not remaining:
                if not ordinary(*compact(a, b)):
                    return False
                continue  # O omitted its local response; X acts next again.
            forced = {edge for edge in a if edge.bit_count() == 1}
            if len(forced) > 1:
                return False
            for reply in ordered_replies(a, b, forced,
                                         bits(active_cells(a, b) | remaining)):
                c, d = after_move(a, b, False, reply)
                if reply & remaining:
                    successful = ordinary(*compact(c, d))
                else:
                    successful = pending(*pack(c, d, remaining))
                if successful:
                    break
            else:
                return False
        return True

    result = pending(antichain(initial_x), antichain(initial_o), pairs["axis"][0])
    assert not result
    return {"scope": "one fixed axis-pair completion pass in the unchanged local game",
            "o_nonlosing_with_required_pass": result, "total_states": states,
            "pending_trigger_states": pending.cache_info().currsize,
            "ordinary_states": ordinary.cache_info().currsize}


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled.")
    print(json.dumps(check_axis_pass(), indent=2, sort_keys=True))
