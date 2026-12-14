"""Exhaust every finite actual move before the permanent defense handoff."""
if not __debug__:
    raise RuntimeError('Assertions required')

from collections import Counter
import hashlib
import json
import resource
import time
from . import controller

s = controller.s


def verify(sources):
    started = time.monotonic()
    engine = controller._Engine(sources)
    counts = Counter()
    digest = hashlib.sha256()
    frontier = {}
    examples = {}
    last = started

    def step(node, xp):
        x, o = frozenset(node['x']), frozenset(node['o'])
        assert xp in s.BOARD-x-o
        answer = engine.advance(node, xp)
        xx, oo = frozenset(answer['x']), frozenset(answer['o'])
        assert xx == x | {xp} and not s.proof.v.won(xx)
        q = answer['reply']
        if answer['kind'] == 'DRAW':
            assert q is None and oo == o and xx | oo == s.BOARD
            assert not s.proof.v.won(oo)
        else:
            assert type(q) is int and q in s.BOARD-xx-o and oo == o | {q}
            assert len(xx) == len(oo)
            if answer['kind'] == 'OWIN':
                assert s.proof.v.won(oo)
            else:
                assert not s.proof.v.won(oo)
        counts['actual_calls'] += 1
        counts['actual_O'+str(len(oo))] += 1
        digest.update(json.dumps([sorted(xx), sorted(oo), q, answer['kind']],
                                 separators=(',', ':')).encode())
        if counts['actual_calls'] % 1000 == 0:
            s.proof.v.local_setup.cache_clear()
            s.proof.response.setup.cache_clear()
            s.proof.v.defender.cache_clear()
        return answer

    for a in sorted(controller.STARTS):
        x = s.BASE | {a}
        root = engine.start(sorted(x))
        assert root == {'kind': 'seventh', 'reply': 78,
                        'x': sorted(x), 'o': sorted(s.BEFORE)}
        counts['actual_O6_starts'] += 1
        for xp in sorted(s.BOARD-x-s.BEFORE):
            answer = step(root, xp)
            i = s.index_of(frozenset(answer['x']))
            assert i in s.REQUIRED and len(answer['o']) == 7
            if i in frontier:
                assert answer == frontier[i]
                counts['repeated_X7_paths_checked'] += 1
            else:
                frontier[i] = answer
            counts['ordered_X6_X7_histories'] += 1
        if time.monotonic()-last >= 10:
            print(json.dumps({'actual_starts': counts['actual_O6_starts'],
                              'actual_calls': counts['actual_calls'],
                              'seconds': time.monotonic()-started}), flush=True)
            last = time.monotonic()
    assert counts['actual_O6_starts'] == 112
    assert counts['ordered_X6_X7_histories'] == 112*113
    assert set(frontier) == s.REQUIRED

    for i, node in sorted(frontier.items()):
        if node['kind'] in ('handoff', 'OWIN'):
            counts['direct_'+node['kind']] += 1
            if node['kind'] == 'handoff':
                examples.setdefault('direct', node)
            continue
        assert node['kind'] == 'book' and i in sources.late
        counts['complete_actual_O8_books'] += 1
        kind = sources.late[i]['kind']
        label = 'quiet' if kind == 'book' else 'forced'+str(node['reply'])
        x, o = frozenset(node['x']), frozenset(node['o'])
        for xp in sorted(s.BOARD-x-o):
            answer = step(node, xp)
            assert len(answer['o']) == 8 and answer['kind'] in ('handoff', 'OWIN')
            counts['actual_book_leaves'] += 1
            counts['book_'+answer['kind']] += 1
            if answer['kind'] == 'handoff':
                examples.setdefault(label, answer)
        if time.monotonic()-last >= 10:
            print(json.dumps({'actual_books': counts['complete_actual_O8_books'],
                              'actual_calls': counts['actual_calls'],
                              'seconds': time.monotonic()-started}), flush=True)
            last = time.monotonic()
    assert counts['direct_handoff']+counts['direct_OWIN'] == 6194
    assert counts['complete_actual_O8_books'] == 246
    assert counts['actual_book_leaves'] == 246*111
    assert counts['actual_calls'] == 112*113+246*111
    assert set(examples) == {'direct', 'quiet', 'forced61', 'forced121'}
    finite_digest = digest.hexdigest()

    # The pure-defense theorem handles all future moves. These complete
    # sample plays check the real continuation interface, not that theorem.
    for label, initial in sorted(examples.items()):
        for selector in range(3):
            node = initial
            while node['kind'] == 'handoff':
                x, o = frozenset(node['x']), frozenset(node['o'])
                empty = s.BOARD-x-o
                threats = s.holes(o, x)
                choices = sorted(threats if threats else empty)
                if selector == 0:
                    xp = choices[0]
                elif selector == 1:
                    xp = choices[-1]
                else:
                    xp = choices[(sum(x)+3*sum(o)) % len(choices)]
                node = step(node, xp)
                counts['sample_permanent_replies'] += 1
            assert node['kind'] in ('OWIN', 'DRAW')
            counts['sample_complete_plays'] += 1
            counts['sample_terminal_'+node['kind']] += 1
    sources.pin_check()
    assert resource.getrusage(resource.RUSAGE_SELF).ru_maxrss <= 240*1024
    return {'format': 'BROAD-OWNS31-ACTUAL-VERIFIED-V1', 'complete': True,
            'actual_O6_starts': 112, 'unique_X7_states': len(frontier),
            'maximum_finite_handoff_round': 8, 'counts': dict(counts),
            'finite_binding_sha256': finite_digest,
            'complete_sample_binding_sha256': digest.hexdigest(),
            'all_pre_handoff_moves_executed': True,
            'all_future_play_histories_executed': False,
            'permanent_continuation_uses_pure_defense_theorem': True}
