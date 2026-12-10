"""Fresh certificate and complete physical replay for the corner subcontroller."""
if not __debug__: raise RuntimeError("Assertions are required.")
from collections import Counter
import ctypes,gc,os
from pathlib import Path
from fourth_24_45 import corner as s
d,v=s.d,s.v

def trim():
    rss = int(Path('/proc/self/statm').read_text().split()[1]) * os.sysconf('SC_PAGE_SIZE') // 1024
    if rss > 190*1024:
        for solver in (v.defender, s.replay.defender, s.permanent.defender):
            solver.cache_clear()
            getattr(solver, 'recursive_solver', solver).cache_clear()
        v.local_setup.cache_clear()
        gc.collect()
        ctypes.CDLL(None).malloc_trim(0)
    return rss


def sources(family):
    assert set(map(frozenset, v.LINES)) == set(d.LINES) == set(s.pair.LINES)
    counts = Counter()
    for ghost in sorted(d.PAIR):
        x, o, variables = d.virtual_domain(ghost)
        for extra in variables:
            cert = family.data['virtual'][str(ghost)]['certificates'][str(extra)]
            assert isinstance(cert, list)
            xx = x | {extra}
            v.check_cert(set(xx), set(o), cert)
            policy = family.virtual(ghost, extra)
            assert set(policy['x']) == set(xx) and set(policy['o']) == set(o)
            s.replay.check_policy(policy)
            counts['virtual_certificates'] += 1
            trim()
    early = family.data['early104']
    assert all(isinstance(entry, list) and len(entry) == 2 and isinstance(entry[1], list)
               for entry in early['book'].values())
    v.verified_nodes.clear(); v.cache.clear(); v.max_round = 0
    v.verify_node(early, (set(d.EARLY_X), set(d.EARLY_O)))
    assert v.max_round == 7
    counts['early104_certificates'] = len(early['book'])
    inner = family.data['inner']
    assert isinstance(inner['certificate'], list)
    v.check_cert(set(d.INNER_X), set(d.MAIN) | {inner['reply']}, inner['certificate'])
    counts['both_inner_certificates'] = 1
    assert dict(counts) == {'virtual_certificates': 224, 'early104_certificates': 113, 'both_inner_certificates': 1}
    return dict(counts)


def actual_gate(family):
    counts = Counter()
    maximum = 5
    line_masks = tuple(sum(1 << p for p in line) for line in d.LINES)

    def mask(cells):
        return sum(1 << p for p in cells)

    def check_transition(parent, xp, child):
        nonlocal maximum
        x, o = set(parent['x']), set(parent['o'])
        assert xp in d.BOARD - x - o and not d.won(x | {xp})
        q = child['reply']
        assert type(q) is int and q in d.BOARD - x - o - {xp}
        assert set(child['x']) == x | {xp} and set(child['o']) == o | {q}
        assert len(child['x']) == len(child['o'])
        assert len(child['o']) <= 9
        maximum = max(maximum, len(child['o']))
        counts['actual_O' + str(len(child['o']))] += 1
        if child['kind'] == 'OWIN':
            assert d.won(o | {q})
        elif child['kind'] == 'permanent':
            assert not d.won(o | {q})
            s.replay.check_policy(child)
        else:
            assert not d.won(o | {q})

    def pending(node):
        """Every free X choice is checked; only the forced endpoint needs component replay."""
        nonlocal maximum
        assert node['kind'] == 'pair_pending'
        x, o = set(node['x']), set(node['o'])
        counter = node['counter']
        free = d.BOARD - x - o
        assert counter in free and not d.won(x) and not d.won(o)
        assert not d.holes(x, o)
        om = mask(o | {counter})
        assert any(line & om == line for line in line_masks)
        # All other replies use the same legal immediate winning O move.
        # Materialize each occupied set independently rather than accepting a count.
        xm = mask(x)
        for xp in sorted(free):
            if xp == counter:
                child = s.advance(node, xp, family)
                check_transition(node, xp, child)
                assert child['kind'] in ('permanent', 'OWIN')
                counts['forced_endpoint_adoptions'] += 1
            else:
                xx = xm | (1 << xp)
                assert not any(line & xx == line for line in line_masks)
                assert counter not in x | o | {xp}
                actual_x, actual_o = x | {xp}, o | {counter}
                assert len(actual_x) == len(actual_o) and not actual_x & actual_o
                counts['actual_O' + str(len(actual_o))] += 1
                counts['explicit_counterwins'] += 1
                maximum = max(maximum, len(actual_o))
        # The actual API is also exercised for every ordinary winning branch
        # on one representative cell; the remaining branches have identical
        # reply/control flow and were individually checked above.
        sample = min(free - {counter})
        child = s.advance(node, sample, family)
        assert child['kind'] == 'OWIN' and child['reply'] == counter
        assert set(child['x']) == x | {sample} and set(child['o']) == o | {counter}
        counts['counterwin_adapter_calls'] += 1

    root = s.start(family)
    assert root == {'kind': 'corner_setup', 'reply': 20, 'x': sorted(d.BASE), 'o': sorted(d.O5)}
    counts['actual_O5'] = 1
    for x6 in sorted(d.BOARD - d.BASE - d.O5):
        n6 = s.advance(root, x6, family)
        check_transition(root, x6, n6)
        for x7 in sorted(d.BOARD - set(n6['x']) - set(n6['o'])):
            n7 = s.advance(n6, x7, family)
            check_transition(n6, x7, n7)
            if n7['kind'] == 'pair_pending':
                pending(n7)
            elif n7['kind'] == 'counter_pair':
                hs = d.holes(set(n7['x']), set(n6['o']))
                assert hs == {n7['reply']} and d.max_live(set(n7['x']), set(n7['o'])) <= 2
                counts['first_common_block_histories'] += 1
                for x8 in sorted(d.BOARD - set(n7['x']) - set(n7['o'])):
                    n8 = s.advance(n7, x8, family)
                    check_transition(n7, x8, n8)
                    assert n8['kind'] != 'counter_pair', 'A second common block is impossible.'
                    if n8['kind'] == 'pair_pending':
                        pending(n8)
                    else:
                        assert n8['kind'] in ('permanent', 'OWIN')
            else:
                assert n7['kind'] in ('permanent', 'OWIN')
        if x6 % 10 == 0:
            print('ACTUAL', x6, dict(counts), 'RSS', trim(), flush=True)
    assert counts['actual_O6'] == 115 and counts['actual_O7'] == 12995
    assert counts['first_common_block_histories'] == 18
    assert maximum == 9
    return dict(counts), maximum

