"""Candidate H8 books from exact, freshly checked quiet H7 shadows.

Old selectors are lookup hints only. Every used shadow and every actual leaf
is independently accepted by the public checker. No source completeness
receipt is produced by this discovery program.
"""
if not __debug__:
    raise RuntimeError('Assertions required')

from array import array
from collections import Counter
from pathlib import Path
import argparse
import fcntl
import json
import os
import sys
import time

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
import common as r
d = r.d


def token_array(path):
    raw = path.read_bytes()
    assert len(raw) == 4*d.TOTAL
    values = array('I')
    values.frombytes(raw)
    if sys.byteorder != 'little':
        values.byteswap()
    assert values.itemsize == 4 and len(values) == d.TOTAL
    return values


def snapshot_input(path):
    manifest = r.read(path/'manifest.json')
    assert manifest['candidate_only'] is True and manifest['complete_source'] is False
    for name, pin in manifest['files'].items():
        assert r.meta(path/name) == pin
    table = r.read(path/'table.json')
    assert table['frame'] == d.frame() and table['candidate_only'] is True
    rows = [r.normalize(row) for row in table['supports']]
    tokens = token_array(path/'table.coverage')
    assert max(tokens) <= len(rows)
    return rows, tokens


def state_key(x, before):
    return str(next(iter(before-d.BEFORE)))+':'+','.join(map(str, sorted(x)))


def actual_check(x, before, q, cert):
    assert len(x) == 8 and len(before) == 7 and not x & before
    assert d.status(x, before)['kind'] == 'quiet'
    assert type(q) is int and q in d.BOARD-x-before and r.flat(cert)
    r.v.check_cert(set(x), set(before | {q}), cert)


def run(a):
    started = time.monotonic()
    pools = []
    pins = r.inputs()
    pins[r.relative(Path(__file__))] = r.meta(Path(__file__))
    for path in a.snapshots:
        rows, tokens = snapshot_input(path)
        pools.append((rows, tokens, r.relative(path)))
        for name in ('manifest.json', 'table.json', 'table.coverage'):
            pins[r.relative(path/name)] = r.meta(path/name)

    # Independently reconstruct all 56 forced parents. The selected subset is
    # determined only by the immutable first snapshot's missing selectors.
    tasks = {}
    all_forced = []
    for index in range(d.TOTAL):
        x = d.decode(index)
        s = d.status(x)
        if s['kind'] != 'four':
            continue
        h, = s['holes']
        all_forced.append(index)
        if pools[0][1][index]:
            continue
        before = d.BEFORE | {h}
        children = tuple(sorted(d.BOARD-x-before))
        assert len(children) == 111
        for xp in children:
            xx = x | {xp}
            assert d.status(xx, before)['kind'] == 'quiet'
        tasks[index] = (x, h, before, children)
    assert len(all_forced) == 56
    identity = {'format': 'NORMAL31-FORCED-BOOK-INPUTS-V1', 'inputs': pins,
                'frame': d.frame(), 'all_forced_indices': all_forced,
                'assigned_indices': sorted(tasks), 'candidate_only': True}
    r.atomic(a.output/'inputs.json', identity, immutable=True)
    expected = {state_key(x | {xp}, before)
                for x, h, before, children in tasks.values() for xp in children}
    accepted = {}
    counts = Counter()
    checked_shadows = set()
    journal = a.output/'positive.jsonl'
    stopped = False

    def admit(xx, before, q, cert, provenance, *, write=True):
        key = state_key(xx, before)
        assert key in expected
        actual_check(xx, before, q, cert)
        record = {'x8': sorted(xx), 'before_o7': sorted(before), 'reply': q,
                  'certificate': cert, 'provenance': provenance,
                  'public_checked': True, 'candidate_only': True}
        if key not in accepted:
            with r.commit_section():
                if write:
                    r.append(journal, record)
                accepted[key] = record

    def save():
        complete, partial, missing = {}, {}, {}
        for index, (x, h, before, children) in sorted(tasks.items()):
            book, unknown = {}, []
            for xp in children:
                xx = x | {xp}
                key = state_key(xx, before)
                if key in accepted:
                    row = accepted[key]
                    book[str(xp)] = [row['reply'], row['certificate']]
                else:
                    unknown.append(xp)
                    missing[key] = {'x8': sorted(xx), 'before_o7': sorted(before)}
            node = {'x': sorted(x), 'o': sorted(before), 'book': book, 'unknown': unknown}
            (partial if unknown else complete)[str(index)] = {'reply': h, 'node': node}
        report = {'candidate_only': True, 'complete_source': False,
                  'assigned_parents': len(tasks), 'completed_parents': len(complete),
                  'partial_parents': len(partial), 'complete_assigned_catalog': not partial,
                  'accepted_distinct_H8': len(accepted), 'missing_distinct_H8': len(missing),
                  'missing_ordered_bindings': sum(len(v['node']['unknown']) for v in partial.values()),
                  'counts': dict(counts), 'budget_stopped': stopped,
                  'seconds': time.monotonic()-started}
        r.atomic(a.output/'candidate.json', {'format': 'NORMAL31-FORCED-BOOK-CANDIDATES-V1',
                 'entries': complete, 'partial_entries': partial, 'report': report, 'inputs': pins})
        r.atomic(a.output/'late.json', {'format': 'NORMAL31-FORCED-LATE-CANDIDATES-V1',
                 'candidate_only': True, 'complete_source': False, 'entries': complete})
        r.atomic(a.output/'missing.json', {'candidate_only': True,
                 'targets': [missing[key] for key in sorted(missing)]})
        print(json.dumps(report, sort_keys=True), flush=True)

    old = r.runtime.state()
    try:
        with r.runtime.bounded_runtime(), r.deadline(a.seconds):
            if journal.exists():
                raw = journal.read_bytes()
                end = raw.rfind(b'\n')+1
                if end < len(raw):
                    with journal.open('r+b') as stream:
                        stream.truncate(end)
                        stream.flush()
                        os.fsync(stream.fileno())
                    raw = raw[:end]
                for line in raw.splitlines():
                    row = json.loads(line, object_pairs_hook=r.v.unique_object)
                    assert row['public_checked'] is True and row['candidate_only'] is True
                    admit(frozenset(row['x8']), frozenset(row['before_o7']), row['reply'],
                          row['certificate'], row['provenance'], write=False)
                    counts['restored_actual_checks'] += 1
            for index, (x, h, before, children) in sorted(tasks.items()):
                for xp in children:
                    xx = x | {xp}
                    if state_key(xx, before) in accepted:
                        continue
                    found = False
                    for erased in sorted(xx-d.BASE):
                        shadow = xx-{erased}
                        si = d.index_of(shadow)
                        for rows, tokens, label in pools:
                            token = tokens[si]
                            if not token:
                                continue
                            final_o, axis, masks = rows[token-1]
                            virtual_o = frozenset(final_o)
                            q, = virtual_o-d.BEFORE
                            if q in xx:
                                continue
                            if q != h and d.status(xx, virtual_o)['holes'] != [h]:
                                continue
                            cert = [axis, list(masks)]
                            shadow_key = (label, si, token)
                            if shadow_key not in checked_shadows:
                                r.check_certificate(shadow, virtual_o, cert)
                                checked_shadows.add(shadow_key)
                                counts['fresh_distinct_shadow_checks'] += 1
                            reply, child = r.proof.response.defensive_response(xx, virtual_o, erased, cert)
                            assert reply is not None and r.flat(child)
                            if q == h:
                                actual, kind = reply, 'same_O7'
                            else:
                                assert reply == h
                                actual, kind = q, 'forced_O7_O8_exchange'
                            assert virtual_o | {reply} == before | {actual}
                            admit(xx, before, actual, child, {'kind': kind, 'snapshot': label,
                                  'token': token, 'shadow_index': si, 'erased_X': erased,
                                  'virtual_O7': q, 'virtual_O8': reply})
                            counts[kind] += 1
                            found = True
                            break
                        if found:
                            break
                with r.commit_section():
                    save()
                r.runtime.collect_and_check()
    except r.BudgetStop:
        stopped = True
    finally:
        assert r.runtime.state() == old
        assert all(r.meta(d.ROOT/name) == pin for name, pin in pins.items())
        save()


if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--snapshot', type=Path, action='append', required=True, dest='snapshots')
    p.add_argument('--output', type=Path, required=True)
    p.add_argument('--seconds', type=float, default=170)
    a = p.parse_args()
    assert 0 < a.seconds <= 170
    a.snapshots = [path.resolve() for path in a.snapshots]
    a.output = a.output.resolve()
    assert a.output.is_relative_to(HERE)
    a.output.mkdir(parents=True, exist_ok=True)
    with (a.output/'writer.lock').open('a') as lock:
        fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        run(a)
