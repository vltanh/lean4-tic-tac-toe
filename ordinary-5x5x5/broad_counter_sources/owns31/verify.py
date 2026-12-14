"""Fresh complete source replay followed by the actual ordinary controller."""
if not __debug__:
    raise RuntimeError('Assertions required')

from collections import Counter
import hashlib
import json
import resource
import subprocess
import sys
import time
if __package__:
    from . import source as s
else:
    import source as s
from importlib import import_module
actual = import_module(s.__package__+'.actual')
census = import_module(s.__package__+'.domains').census


def runtime_state():
    v = s.proof.v
    return (v.defender, v.cache, v.verified_nodes, v.nodes, v.terminals,
            v.max_round, resource.getrlimit(resource.RLIMIT_AS),
            s.proof.response.defender, s.proof.response.setup,
            s.proof.lift_response.defender, s.proof.lift_response.setup)


def verify():
    started = time.monotonic()
    # These are exact fresh subproofs, not merely saved completion receipts.
    for block in (61, 121):
        subprocess.run([sys.executable, '-B', str(s.FORCED[block].HERE/'verify.py')],
                       check=True, timeout=600)
    pins = s.proof_inputs()
    geometry = census()
    assert geometry['counts'] == {'quiet': 6216, 'current_four': 224, 'X_win': 1}
    sources = s._SourceFamily()
    before = runtime_state()
    counts = Counter()
    used = set()
    digest = hashlib.sha256()
    last = time.monotonic()
    with s.proof.response_runtime():
        for i in sorted(s.REQUIRED):
            x = s.decode(i)
            q, policy = sources.reply(x)
            o = s.BEFORE | {q}
            assert q in s.BOARD-x-s.BEFORE and not s.proof.v.won(x)
            assert policy['x'] == sorted(x) and policy['o'] == sorted(o)
            hs = s.holes(x)
            if hs:
                assert hs == {q}
                counts['single_four_roots'] += 1
            token = sources.coverage[i]
            if token:
                assert policy['mode'] == 'pure'
                s.flat(policy['certificate'])
                s.proof.v.check_cert(x, o, policy['certificate'])
                used.add(token)
                counts['direct_pure_O7'] += 1
            else:
                assert policy['mode'] == 'book' and not s.proof.v.won(o)
                record = sources.late[i]
                s.validate_record(i, record)
                node = policy['node']
                assert node['x'] == sorted(x) and node['o'] == sorted(o)
                assert node['unknown'] == []
                book = s.proof.v.indexed_book(node['book'])
                assert set(book) == s.BOARD-x-o and len(book) == 111
                counts[record['kind']+'_O8_books'] += 1
                for xp, entry in sorted(book.items()):
                    yp, cert = entry
                    xx, oo = x | {xp}, o | {yp}
                    assert type(yp) is int and yp in s.BOARD-xx-o
                    assert len(xx) == len(oo) == 8 and not s.proof.v.won(xx)
                    s.flat(cert)
                    # Recheck the actual matching even for forced-family
                    # leaves already independently covered by a subgate.
                    s.proof.v.check_cert(xx, oo, cert)
                    counts[record['kind']+'_pure_O8_leaves'] += 1
                    digest.update(json.dumps([i, xp, yp, cert],
                                             separators=(',', ':')).encode())
            digest.update(json.dumps([i, q, policy['mode']],
                                     separators=(',', ':')).encode())
            if i % 128 == 0:
                s.proof.v.local_setup.cache_clear()
                s.proof.v.defender.cache_clear()
            if time.monotonic()-last >= 10:
                print(json.dumps({'source_positions': sum(counts[k] for k in
                                  ('direct_pure_O7', 'book_O8_books', 'forced_O8_books')),
                                  'required': 6440, 'seconds': time.monotonic()-started}), flush=True)
                last = time.monotonic()
        assert counts == {'direct_pure_O7': 6194, 'single_four_roots': 224,
                          'forced_O8_books': 150, 'book_O8_books': 96,
                          'forced_pure_O8_leaves': 16650,
                          'book_pure_O8_leaves': 10656}
        assert used == set(range(1, len(sources.table['supports'])+1))
        actual_report = actual.verify(sources)
    after = runtime_state()
    assert all(before[i] is after[i] for i in (0, 1, 2, 7, 8, 9, 10))
    assert before[3:7] == after[3:7]
    sources.pin_check()
    assert s.proof_inputs() == pins
    report = {'format': s.VERIFIED, 'complete': True,
              'scope': 'All6440 nonwinning X7 containing {0,1,31,91,104}, before O6={4,20,33,43,62,78}; actual O6=78 controller for112 quiet X6 starts. No earlier opening claim.',
              'source_positions': 6440, 'maximum_source_round': 8,
              'counts': dict(counts), 'original_allocations': len(used),
              'fresh_all_local_games': True,
              'fresh_every_terminal_matching': True,
              'fresh_both_forced_subgates': True,
              'complete_actual_controller_gate': True,
              'pure_terminal_certificates_only': True,
              'discovery_code_imported': False, 'saved_matching_imported': False,
              'runtime_state_restored': True, 'earlier_opening_claimed': False,
              'source_binding_sha256': digest.hexdigest(),
              'actual': actual_report, 'proof_inputs': pins}
    raw = json.dumps(report, sort_keys=True, indent=2)+'\n'
    path = s.HERE/'verified.json'
    if path.exists():
        assert path.read_text() == raw
    else:
        temporary = s.HERE/'verified.next.json'
        temporary.write_text(raw)
        temporary.replace(path)
    completed = s.Family()
    for i in sorted(s.REQUIRED):
        assert completed.reply(s.decode(i)) == sources.reply(s.decode(i))
    assert s.proof_inputs() == pins
    print(json.dumps({'complete': True, 'positions': 6440,
                      'maximum_source_round': 8, 'verified': s.meta(path),
                      'seconds': time.monotonic()-started,
                      'peak_rss_kib': resource.getrusage(resource.RUSAGE_SELF).ru_maxrss},
                     sort_keys=True), flush=True)
    return report


if __name__ == '__main__':
    verify()
