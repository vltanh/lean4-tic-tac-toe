"""Independent finite audit of protected-pair composition's actual policy.

Checks all 1,225 pairs of five-cell port-augmented 3/4-target games in the
specified census and eight three-component cyclic examples. An extra outside
cell exercises spare O moves. The unrestricted proof is in the companion
Markdown document; this finite audit is not used as an induction premise.
"""
from functools import lru_cache
from itertools import product
import json


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit
        mask ^= bit


@lru_cache(None)
def local_defend(targets, board, x, o):
    if any(t & x == t for t in targets):
        return False
    free = board & ~(x | o)
    for a in bits(free):
        xx = x | a
        if any(t & xx == t for t in targets):
            return False
        replies = free ^ a
        if replies and not any(local_defend(targets, board, xx, o | b)
                               for b in bits(replies)):
            return False
    return True


def check_policy(games, board, port_masks):
    """Explore every actual X move under the constructive composition policy."""
    assert board >= 0
    for targets, component in games:
        assert component >= 0 and not component & ~board
        assert all(t > 0 and not t & ~component for t in targets)
    all_targets = {t for targets, _ in games for t in targets}
    pair_of = {p: pair for pair in port_masks for p in bits(pair)}
    assert sum(pair.bit_count() for pair in port_masks) == len(pair_of)
    for pair in port_masks:
        assert pair.bit_count() == 2
        for targets, component in games:
            if component & pair:
                assert component & pair == pair and pair in targets
    for i, (_, left) in enumerate(games):
        for _, right in games[i+1:]:
            shared = left & right
            assert shared == sum(pair for pair in port_masks if pair & shared)
    for targets, component in games:
        assert local_defend(targets, component, 0, 0)
    counts = {'positions': 0, 'virtual_pair_rounds': 0,
              'simultaneous_shared_moves': 0, 'ignored_ghost_moves': 0,
              'extra_o_claims': 0}

    @lru_cache(None)
    def visit(x, o, virtual_x, virtual_o):
        counts['positions'] += 1
        for i, (targets, component) in enumerate(games):
            vx, vo = virtual_x[i], virtual_o[i]
            assert not vx & vo and not (vx | vo) & ~component
            assert not (x & component) & ~vx
            assert not vo & ~o
            assert not (o & component) & ~(vx | vo)
            assert local_defend(targets, component, vx, vo)
        for a in bits(board & ~(x | o)):
            xx = x | a
            assert not any(t & xx == t for t in all_targets)
            vx, vo = list(virtual_x), list(virtual_o)
            active = [i for i, (_, component) in enumerate(games)
                      if a & component and not a & vx[i]]
            counts['ignored_ghost_moves'] += sum(bool(a & old) for old in vx)
            for i in active:
                assert not a & vo[i]
                vx[i] |= a
            free = board & ~(xx | o)
            if not free:
                continue
            if len(active) > 1:
                counts['simultaneous_shared_moves'] += 1
                reply = pair_of[a] ^ a
                assert reply & free
                assert all(local_defend(games[i][0], games[i][1], vx[i], vo[i] | reply)
                           for i in active)
            elif active:
                i, = active
                targets, component = games[i]
                candidates = component & ~(vx[i] | vo[i])
                if candidates:
                    reply = next(b for b in bits(candidates)
                                 if local_defend(targets, component, vx[i], vo[i] | b))
                else:
                    reply = next(bits(free))
            else:
                reply = next(bits(free))
            assert reply & free and reply.bit_count() == 1
            oo = o | reply
            for i, (targets, component) in enumerate(games):
                if not reply & component or reply & (vx[i] | vo[i]):
                    continue
                if i in active:
                    # This is the local policy's actual O response.
                    vo[i] |= reply
                else:
                    pair = pair_of.get(reply, 0)
                    mate = pair ^ reply if pair else 0
                    if mate and not mate & (vx[i] | vo[i]):
                        # The other component has not received the private X
                        # move. Resolve its interface as a whole virtual round.
                        vx[i] |= mate
                        vo[i] |= reply
                        counts['virtual_pair_rounds'] += 1
                    else:
                        # An additional actual O mark is harmless by the
                        # standard monotonicity of a Maker--Breaker defense.
                        vo[i] |= reply
                        counts['extra_o_claims'] += 1
                assert local_defend(targets, component, vx[i], vo[i])
            visit(xx, oo, tuple(vx), tuple(vo))
    visit(0, 0, (0,)*len(games), (0,)*len(games))
    return counts


def run():
    optional = [t for t in range(32) if t.bit_count() in (3,4) and t & 3 != 3]
    families = set()
    for choice in range(1 << len(optional)):
        rows = {3} | {t for i, t in enumerate(optional) if choice >> i & 1}
        rows = tuple(sorted(t for t in rows if not any(s != t and s & t == s for s in rows)))
        if local_defend(rows, 31, 0, 0):
            families.add(rows)
    assert len(optional) == 9 and len(families) == 35
    totals = {}
    number = 0
    for first, second in product(sorted(families), repeat=2):
        mapped = tuple(sorted((t & 3) | ((t & 28) << 3) for t in second))
        counts = check_policy(((first,31), (mapped,227)), 511, (3,))
        for name, value in counts.items():
            totals[name] = totals.get(name, 0) + value
        number += 1
    assert number == 1225

    # Three ports {0,1},{2,3},{4,5}, each shared by two components in a cycle.
    # Each local game also has two private cells and one triple meeting an interface.
    pairs = (3,12,48)
    cycles = 0
    for choices in product(range(2), repeat=3):
        games = []
        for i, choice in enumerate(choices):
            left, right = pairs[i], pairs[(i+1)%3]
            a = list(bits(left))[choice]
            private = (1 << (6+2*i)) | (1 << (7+2*i))
            targets = tuple(sorted((left,right,a|private)))
            games.append((targets,left|right|private))
        counts = check_policy(tuple(games), 8191, pairs)
        for name, value in counts.items():
            totals[name] += value
        cycles += 1
    assert cycles == 8
    assert all(totals[name] > 0 for name in totals)
    return {'five_cell_local_families': len(families),
            'two_component_games': number, 'cyclic_three_component_games': cycles,
            'policy_events': totals}


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run with assertions enabled.')
    print(json.dumps(run(), indent=2))
