#!/usr/bin/env python3
"""Independent source-binding audit of two published-prefix consequences.

This is a logical composition audit.  Complete published source theorems are
explicit premises; it does not repeat their giant archive coverage gates.
It regenerates geometry, calls the actual quiet_setup entry on every claimed
X5/X6 history, and freshly checks all critical first-diagonal lookup leaves.
No public source file is modified.
"""
from argparse import ArgumentParser
from array import array
from collections import Counter
from itertools import combinations, product
from math import comb
from pathlib import Path
import ast
import gzip
import hashlib
import json
import resource
import subprocess
import sys
import tarfile
import time

if not __debug__:
    raise RuntimeError('Assertions are required for this independent audit.')

EXT = Path(__file__).resolve().parent
CASE = EXT.parent
ROOT = CASE.parent
PINNED_SOURCE_HEAD = '5e059e206c88d0704a7e49c170f5e3fb8a80d98e'
PINNED_SOURCE_SNAPSHOT_SHA256 = 'dbc0bf9de8636c2b0c8d08cf6bef3b570f5b7d11af10fa8deb387eb12c56e4d6'
sys.path[:0] = [str(CASE), str(EXT)]

from three_round import verify as v
from corner_normal.tables import bounded_runtime
from corner_normal.strategy import image_certificate
from first_diagonal import domains as fd, verify as fdv
from forced_fifth_clean import verify as cleanv
from forced_fifth_neighbors import verify as neighborsv
import threat_closure_quiet_setup as quiet
import opening_outer_reuse as outer

BOARD = frozenset(range(125))
A = frozenset((1, 120))
K = frozenset((4, 33, 62, 91))
O5 = K | {0}
C = O5 | {124}
BIT = tuple(1 << p for p in range(125))


def mask(x):
    return sum(BIT[p] for p in x)


def digest(path):
    h = hashlib.sha256()
    with Path(path).open('rb') as f:
        for chunk in iter(lambda: f.read(1 << 20), b''):
            h.update(chunk)
    return h.hexdigest()


def generate_lines():
    result = set()
    # Independent endpoint generation, including both orientations.
    for p in product(range(5), repeat=3):
        for q in product(range(5), repeat=3):
            delta = tuple(b-a for a, b in zip(p, q))
            if not any(delta) or any(t not in (-4, 0, 4) for t in delta):
                continue
            step = tuple(t//4 for t in delta)
            result.add(frozenset(25*(p[0]+i*step[0])+5*(p[1]+i*step[1])+p[2]+i*step[2]
                                 for i in range(5)))
    assert len(result) == 109
    assert all(len(e & f) <= 1 for e, f in combinations(result, 2))
    return tuple(sorted(result, key=lambda e: tuple(sorted(e))))


LINES = generate_lines()
MASKS = tuple(mask(e) for e in LINES)
LIVE_K = tuple(m for m in MASKS if not m & mask(K))
LIVE_O5 = tuple(m for m in MASKS if not m & mask(O5))


def won(x):
    b = mask(x)
    return any(b & m == m for m in MASKS)


def fours(x, o):
    b, c = mask(x), mask(o)
    return [(next(iter(e-x)), e) for e, m in zip(LINES, MASKS)
            if not m & c and (m & b).bit_count() == 4]


def max_live(x, o):
    b, c = mask(x), mask(o)
    return max((m & b).bit_count() for m in MASKS if not m & c)


def checked_dependencies():
    assert set(LINES) == set(quiet.LINES) == set(outer.d.LINES)
    assert set(LINES) == {frozenset(e) for e in v.LINES}
    assert quiet.B == quiet.normal.d.A == A and quiet.O4 == K
    assert quiet.O5 == O5 and quiet.C == quiet.normal.d.C == C
    assert fd.B == {1, 57, 120} and fd.O5 == set(O5)
    fdv.check_manifest()
    cleanv.check_manifest(CASE/'forced_fifth_clean')
    neighborsv.check_manifest(CASE/'forced_fifth_neighbors')
    report, source_hashes = outer.source_dependency()
    assert report['maximum_reused_source_round'] == 8
    names = set(source_hashes)
    for package in ('first_diagonal', 'forced_fifth_clean', 'forced_fifth_neighbors'):
        mf = json.loads((CASE/package/'manifest.json').read_text())
        names.add(package+'/manifest.json')
        names.update(package+'/'+name for name in mf['files'])
    for package in ('normal_six', 'forced_fifth121'):
        names.update(str(p.relative_to(CASE)) for p in (CASE/package).iterdir() if p.is_file())
    names.update('strategy_extensions/'+name for name in outer.OWN_FILES)
    names.update('strategy_extensions/'+name for name in (
        'threat_closure_quiet_setup.py', 'threat_closure_quiet_setup.md',
        'opening_transversal_roots.py', 'opening_transversal_roots.json',
        'threat_closure_early124_nonstar.py', 'threat_closure_early124_nonstar.json',
        'threat_closure_corner_family.py', 'threat_closure_replay.py'))
    names.update(('three_round/verify.py', 'three_round/lift_response.py',
                  'corner_normal/strategy.py', 'corner_normal/tables.py'))
    # Documentation is recorded by the immutable theorem commit, not a runtime gate.
    # This permits later explanatory edits without changing any proof premise.
    hashes = {name: digest(CASE/name) for name in sorted(names)
              if Path(name).suffix.lower() != '.md'}
    snapshot = hashlib.sha256(json.dumps(hashes, sort_keys=True,
        separators=(',', ':')).encode()).hexdigest()
    assert snapshot == PINNED_SOURCE_SNAPSHOT_SHA256, 'Published premise bytes changed.'
    # Enumerate every explicit unresolved branch in the actual controller.
    tree = ast.parse((EXT/'threat_closure_quiet_setup.py').read_text())
    sites = []
    for node in ast.walk(tree):
        if isinstance(node, ast.Raise) and isinstance(node.exc, ast.Call):
            call = node.exc
            if isinstance(call.func, ast.Name) and call.func.id == 'OpenBranch':
                assert isinstance(call.args[0], ast.Constant)
                sites.append(call.args[0].value)
    assert sorted(sites) == ['delayed_124', 'early_124']
    return hashes, report


def census():
    prior = set(quiet.quiet_roots.book().roots)
    assert len(prior) == 9 and all(max_live(x, K) <= 2 for x in prior)
    variables = sorted(BOARD-A-C)
    assert len(variables) == 117
    good, bad, labels = [], set(), Counter()
    quiet_count = 0
    am = mask(A)
    for extra in combinations(variables, 3):
        b = am | mask(extra)
        if any((m & b).bit_count() == 4 for m in LIVE_K):
            continue
        x = A | frozenset(extra)
        assert not won(x)
        quiet_count += 1
        early = x | {124}
        current = fours(early, O5)
        assert len(current) <= 1 and not won(early)
        if current:
            h, line = current[0]
            label = 'row_four' if line & A else 'nonstar_four'
            if label == 'row_four':
                assert h in (121, 122, 123)
            else:
                assert h in quiet.early_nonstar.ROOTS
        elif x in prior:
            label = 'prior_nine'
        elif ((100 in x and 24 not in x) or (20 in x and 104 not in x)
              or {24, 104} <= x):
            label = 'outer_or_startup'
            assert outer.accepts_quiet(early)
        else:
            bad.add(b)
            continue
        labels[label] += 1
        good.append(x)
    assert quiet_count == 260104 and len(good) == 13461 and len(bad) == 246643
    assert labels == {'row_four': 342, 'nonstar_four': 16,
                      'prior_nine': 9, 'outer_or_startup': 13094}

    pending0 = set()
    types = {}
    for line in LINES:
        if line & C:
            continue
        for h in line-A:
            base = A | (line-{h})
            if line & A:
                assert len(base) == 5
                if h in quiet.clean.HOLES:
                    continue
                assert h in (20, 24, 100, 104)
                for p in BOARD-base-C-{h}:
                    item = (base | {p}, h)
                    pending0.add(item)
                    types[item] = 'star'
            else:
                assert len(base) == 6
                item = (base, h)
                pending0.add(item)
                types[item] = 'nonstar'
    assert len(pending0) == 762
    adopted = set(outer.d.all_delayed_domain())
    pending = pending0-adopted
    assert len(pending) == 740
    assert Counter(types[item] for item in pending) == {'star': 446, 'nonstar': 294}
    public_report, _, public_pending = outer.d.residual_census()
    assert pending == set(public_pending)
    predecessors = Counter()
    histories = 0
    for x6, h in pending:
        assert fours(x6, O5) == [(h, next(e for e in LINES if not e & O5 and e-x6 == {h}))]
        for p in x6-A:
            y = x6-{p}
            if fours(y, K):
                continue
            assert len(y) == 5 and not y & C and not won(y)
            predecessors[mask(y)] += 1
            histories += 1
    assert histories == 2514 and len(predecessors) == 1933
    assert Counter(predecessors.values()) == {1: 1352, 2: 581}
    assert set(predecessors) <= bad, 'An apparently complete X5 has an unresolved delayed child.'
    return good, pending, types, {'initial_quiet': quiet_count, 'closed_whole_x5': len(good),
        'early_labels': dict(labels), 'early_pending': len(bad), 'delayed_pending': len(pending),
        'delayed_predecessor_histories': histories, 'delayed_distinct_predecessors': len(predecessors),
        'delayed_predecessors_outside_early_pending': 0, 'public_residual': public_report}


def whole_root_entries(good):
    counts = Counter()
    postponed = {}
    early_nodes = []
    start = time.monotonic()
    for ri, x5 in enumerate(sorted(good, key=lambda x: tuple(sorted(x))), 1):
        q5, initial = quiet.start(x5)
        assert q5 == 0 and initial['x'] == sorted(x5) and initial['o'] == sorted(O5)
        available = BOARD-x5-O5
        assert len(available) == 115
        for xp in available:
            x6 = x5 | {xp}
            q6, child = quiet.after_six(x6)  # Actual published entry, no mock source.
            assert q6 in BOARD-x6-O5 and not won(x6)
            actual_o = O5 | {q6}
            assert child['x'] == sorted(x6) and child['o'] == sorted(actual_o)
            assert len(x6) == len(actual_o) == 6
            counts['actual_X5_X6_entries'] += 1
            mode = child['mode']
            if mode == 'normal_wait':
                assert q6 == 124 and actual_o == C and not quiet.fours(x6, C)
                # Every one of113 later moves is in normal_six.position:
                # existing live incidence <=3, one added mark cannot win.
                assert A <= x6 and not x6 & C
                counts['normal_wait'] += 1
                counts['normal_X7_domain_bindings'] += 113
            elif mode == 'postponed':
                assert child['hole'] == q6 != 124 and xp != 124
                postponed[x6, q6] = child
                counts['postponed'] += 1
            else:
                assert mode == 'delegated'
                assert child['state']['x'] == child['x'] and child['state']['o'] == child['o']
                name = child['source']
                counts[name] += 1
                if xp == 124:
                    early_nodes.append(child)
                if name == 'outer_reuse':
                    node = child['state']
                    orientation = node['orientation']
                    mapping = outer.d.ALL_MAPS[orientation]
                    b = outer.d.SOURCE_B if node['parent'] == 'outer124' else outer.d.STARTUP
                    o = outer.d.SOURCE_O if node['parent'] == 'outer124' else outer.d.STARTUP_O
                    assert b <= outer.d.image(x6, mapping)
                    assert outer.d.image(actual_o, mapping) == o
                    assert max_live(x6, actual_o) <= 3
                elif name == 'quiet_fifth_roots':
                    assert child['permanent_defense'] is True
                    assert child['state']['kind'] == 'permanent'
                elif name == 'early124_nonstar':
                    assert quiet.early_nonstar.ROOTS[q6][:2] == (x6, actual_o)
                else:
                    assert name in ('forced_fifth_clean', 'forced_fifth121', 'forced_fifth_neighbors')
                    assert child['state']['mode'] == 'prefix'
        if ri % 1000 == 0:
            print('WHOLE_ROOTS', ri, 'entries', counts['actual_X5_X6_entries'],
                  'seconds', round(time.monotonic()-start, 3), flush=True)
    assert counts['actual_X5_X6_entries'] == 13461*115
    assert len(early_nodes) == 13461

    # The only unresolved branch after a postponed block is X7=124.
    # Check every distinct such state reached from the whole-root set.
    for (x6, h), child in postponed.items():
        o6 = O5 | {h}
        assert max_live(x6, o6) <= 2
        for xp in BOARD-x6-o6:
            x7 = x6 | {xp}
            assert not won(x7)
            if xp == 124:
                assert outer.accepts_delayed(x6, h)
                assert (x6, h) in outer.d.all_delayed_domain()
                counts['delayed_existing_source_bindings'] += 1
            else:
                assert quiet.normal.d.position(x7) == x7
                assert {q for q, _ in fours(x7, C)} == {h}
                assert not any(e-C == {q} for e in LINES for q in BOARD-x7-C
                               if len(e & C) == 4)
                # The certified normal source must reply h. Actual124 and
                # virtualh produce exactly these same equal-turn sets.
                assert (C | {h}) == o6 | {124}
                counts['retimed_normal_X7_bindings'] += 1
    counts['distinct_postponed_positions'] = len(postponed)
    counts['early_nodes_checked'] = len(early_nodes)
    return dict(counts)


class FirstTable:
    def __init__(self, name, archive):
        self.name = name
        self.base, self.before, self.degree, self.total, self.wins = fd.table_domains()[name]
        if name == fdv.MAIN:
            raw_json = gzip.decompress((fdv.HERE/'main.json.gz').read_bytes())
            raw_coverage = gzip.decompress((fdv.HERE/'main.coverage.gz').read_bytes())
        else:
            raw_json = archive.extractfile(name+'.json').read()
            raw_coverage = archive.extractfile(name+'.coverage').read()
        self.data = json.loads(raw_json, object_pairs_hook=v.unique_object)
        self.base, self.before = frozenset(self.base), frozenset(self.before)
        assert self.data['base_x'] == sorted(self.base) and self.data['base_o'] == sorted(self.before)
        assert self.data['degree'] == self.degree and self.data['total'] == self.total
        self.variables = sorted(BOARD-self.base-self.before)
        assert self.data['variables'] == self.variables
        self.rank = {p: i for i, p in enumerate(self.variables)}
        assert len(raw_coverage) == 4*self.total
        self.tokens = array('I')
        self.tokens.frombytes(raw_coverage)
        assert self.tokens.itemsize == 4
        if sys.byteorder != 'little':
            self.tokens.byteswap()

    def find(self, x):
        assert self.base <= x and not x & self.before and not won(x)
        extra = sorted(x-self.base)
        assert len(extra) == self.degree
        index = sum(comb(self.rank[p], i) for i, p in enumerate(extra, 1))
        token = self.tokens[index]
        assert 1 <= token <= len(self.data['supports'])
        final, axis, masks = self.data['supports'][token-1]
        final = frozenset(final)
        q, = final-self.before
        assert final == self.before | {q} and q in BOARD-x-self.before
        return q, [axis, masks]


def delayed_first_diagonal(pending, types):
    identity = tuple(range(125))
    xy = tuple(25*(p//5 % 5)+5*(p//25)+p % 5 for p in range(125))
    maps = (('identity', identity), ('XY', xy))
    for _, mapping in maps:
        assert {frozenset(mapping[p] for p in e) for e in LINES} == set(LINES)
        assert frozenset(mapping[p] for p in O5) == O5
        assert all(mapping[mapping[p]] == p for p in BOARD)
    rows = []
    for x6, h in sorted(pending, key=lambda t: (tuple(sorted(t[0])), t[1])):
        witnesses = []
        for name, mapping in maps:
            y6 = frozenset(mapping[p] for p in x6)
            hh = mapping[h]
            for p in y6-frozenset(fd.B):
                y5 = y6-{p}
                if frozenset(fd.B) <= y5 and not y5 & (O5 | {31, 93, 124}):
                    assert len(y5) == 5 and p in BOARD-y5-O5
                    assert not won(y5) and not fours(y5, O5)
                    witnesses.append((name, mapping, y5, p, y6, hh))
        if not witnesses:
            continue
        name, mapping, y5, p, y6, hh = witnesses[0]
        assert fours(y6, O5)[0][0] == hh and len(fours(y6, O5)) == 1
        # A nonlosing ordinary source cannot bypass this block with O6 win.
        assert not any(won(O5 | {q}) for q in BOARD-y6-O5)
        assert frozenset(mapping[t] for t in O5 | {h}) == O5 | {hh}
        assert frozenset(mapping[t] for t in x6) == y6
        assert max_live(y6, O5 | {hh}) <= 2
        rows.append({'x6': x6, 'hole': h, 'type': types[x6, h], 'orientation': name,
                     'mapping': mapping, 'source_x5': y5, 'source_x6_move': p,
                     'source_x6': y6, 'source_hole': hh, 'witnesses': len(witnesses)})
    assert len(rows) == 32 and Counter(r['type'] for r in rows) == {'star': 8, 'nonstar': 24}

    counts = Counter()
    checked = set()
    tables = {}
    pair_schemas = {}
    guards = {(tuple(row['line']), row['forced_o7']): row
              for row in fdv.read_json(fdv.HERE/'guards.json.gz')}
    assert len(guards) == 48
    expected_members = {name+suffix for name in fd.table_domains() if name != fdv.MAIN
                        for suffix in ('.json', '.coverage')}
    with tarfile.open(fdv.HERE/'small_tables.tar.gz', 'r:gz') as archive:
        members = archive.getmembers()
        assert len(members) == len(expected_members)
        assert {m.name for m in members} == expected_members
        assert all(m.isfile() and '/' not in m.name and '\\' not in m.name for m in members)

        def table(label):
            if label not in tables:
                tables[label] = FirstTable(label, archive)
            return tables[label]

        def actual_check(x, o, q, cert, mapping):
            xx = frozenset(mapping[p] for p in x)
            oo = frozenset(mapping[p] for p in o | {q})
            moved = image_certificate(cert, mapping)
            assert len(xx) == len(oo) and not xx & oo and not won(xx)
            code = mask(xx), mask(oo), moved[0], tuple(moved[1])
            if code not in checked:
                v.check_cert(set(xx), set(oo), moved)
                checked.add(code)
                if len(checked) % 256 == 0:
                    v.local_setup.cache_clear()
                    v.defender.cache_clear()
            counts['actual_terminal_bindings'] += 1

        for ri, row in enumerate(rows, 1):
            y6, h, mapping = row['source_x6'], row['source_hole'], row['mapping']
            source_line = fours(y6, O5)[0][1]
            pair_name = 'tactical8-'+'-'.join(map(str, sorted(source_line)))+'-block-'+str(h)
            base, before, degree, total, exclusions = fd.table_domains()[pair_name]
            assert frozenset(base) == y6 and frozenset(before) == O5 | {h, 124}
            assert degree == 2 and total == 6216 and exclusions == 0
            if pair_name not in pair_schemas:
                raw = archive.extractfile(pair_name+'.json').read()
                schema = json.loads(raw, object_pairs_hook=v.unique_object)
                assert schema['base_x'] == sorted(base) and schema['base_o'] == sorted(before)
                assert schema['degree'] == degree and schema['total'] == total
                assert schema['variables'] == sorted(BOARD-frozenset(base)-frozenset(before))
                pair_schemas[pair_name] = schema
            for p7 in BOARD-y6-(O5 | {h, 124}):
                xx = y6 | {p7}
                assert len(xx) == 7 and not won(xx)
                assert frozenset(base) <= xx and len(xx-frozenset(base)) == degree-1
                actual_x = frozenset(mapping[p] for p in xx)
                actual_o = frozenset(mapping[p] for p in before)
                assert actual_x == row['x6'] | {mapping[p7]}
                assert actual_o == O5 | {row['hole'], 124}
                counts['non124_X7_table_entries'] += 1
            y7 = y6 | {124}
            o6 = O5 | {h}
            assert 124 in BOARD-y6-o6 and not fours(y7, o6)
            assert 122 in BOARD-y7-o6
            o7 = o6 | {122}
            actual_x7 = row['x6'] | {124}
            actual_o7 = O5 | {row['hole'], mapping[122]}
            assert frozenset(mapping[p] for p in y7) == actual_x7
            assert frozenset(mapping[p] for p in o7) == actual_o7
            row['actual_o7_reply'] = mapping[122]
            source_line = fours(y6, O5)[0][1]
            for p in BOARD-y7-o7:
                y8 = y7 | {p}
                assert not won(y8)
                counts['critical_X8_choices'] += 1
                if h == 31:
                    t = table(fdv.MAIN)
                    assert t.before == o7
                    q, cert = t.find(y8)
                    actual_check(y8, o7, q, cert, mapping)
                    counts['normal_table'] += 1
                elif 31 in y7:
                    assert h in (5, 83, 109)
                    if h != 5:
                        t = table(f'body124-collision-122-{h}')
                        assert t.before == o7
                        q, cert = t.find(y8)
                        actual_check(y8, o7, q, cert, mapping)
                        counts['collision_table'] += 1
                    else:
                        q8 = next(q for q in (24, 100, 104) if q not in y8 | o7)
                        o8 = o7 | {q8}
                        assert not won(o8) and max_live(y8, o8) <= 3
                        t = table(f'collision9-122-5-{q8}')
                        assert t.base <= y8 and t.before == o8
                        assert len(y8-t.base) == t.degree-1
                        for p9 in BOARD-y8-o8:
                            y9 = y8 | {p9}
                            q9, cert = t.find(y9)
                            actual_check(y9, o8, q9, cert, mapping)
                            counts['corner_H9_choices'] += 1
                        counts['corner_H9_parent'] += 1
                elif p == 31:
                    literal = guards[tuple(sorted(source_line)), h]
                    assert frozenset(literal['x']) == y8 and frozenset(literal['o']) == o7
                    q, cert = literal['reply'], literal['certificate']
                    assert q in BOARD-y8-o7
                    actual_check(y8, o7, q, cert, mapping)
                    counts['guard_literal'] += 1
                else:
                    virtual_o7 = O5 | {122, 31}
                    assert not y8 & virtual_o7 and not won(y8)
                    assert {q for q, _ in fours(y8, virtual_o7)} == {h}
                    t = table(fdv.MAIN)
                    assert t.before == virtual_o7
                    q, cert = t.find(y8)
                    assert q == h and o7 | {31} == virtual_o7 | {h}
                    actual_check(y8, o7, 31, cert, mapping)
                    counts['commuted_normal_table'] += 1
            if ri % 8 == 0:
                print('FIRST_DIAGONAL', ri, 'critical_X8', counts['critical_X8_choices'],
                      'fresh_distinct_certificates', len(checked), flush=True)
    assert counts['critical_X8_choices'] == 32*111
    counts['source_O6_adoptions'] = len(rows)
    assert counts['non124_X7_table_entries'] == len(rows)*112
    counts['source_all_X7_bindings'] = counts['non124_X7_table_entries']+len(rows)
    counts['pair_table_schemas_bound'] = len(pair_schemas)
    counts['fresh_distinct_certificates'] = len(checked)
    counts['loaded_tables'] = len(tables)
    encoded = [{key: sorted(value) if isinstance(value, frozenset) else value
                for key, value in row.items() if key != 'mapping'} for row in rows]
    return dict(counts), encoded


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--report', type=Path, default=EXT/'main_prefix_reuse_audit.json')
    args = parser.parse_args()
    started = time.monotonic()
    with bounded_runtime():
        hashes, premise = checked_dependencies()
        good, pending, types, geometry = census()
        print('CENSUS', json.dumps(geometry, sort_keys=True), flush=True)
        calls = whole_root_entries(good)
        print('WHOLE_ENTRY_BINDINGS', json.dumps(calls, sort_keys=True), flush=True)
        first, rows = delayed_first_diagonal(pending, types)
        assert all(digest(CASE/name) == value for name, value in hashes.items())
        result = {'complete_logical_source_binding_audit': True,
                  'verification_mode': 'published-premise composition plus selected actual certificates',
                  'full_source_archive_replay_performed': False,
                  'full_source_replay': False,
                  'pinned_source_head': PINNED_SOURCE_HEAD,
                  'pinned_source_snapshot_sha256': PINNED_SOURCE_SNAPSHOT_SHA256,
                  'audit_code_sha256': digest(Path(__file__)),
                  'published_source_theorems_are_explicit_premises': True,
                  'whole_quiet_maximum_round': 10, 'new_delayed_maximum_round': 9,
                  'whole_quiet': geometry, 'actual_whole_root_entries': calls,
                  'new_first_diagonal': first, 'new_first_diagonal_rows': rows,
                  'published_outer_source_report': premise, 'source_and_code_hashes': hashes,
                  'public_sources_changed': False, 'empty_board_solution_claimed': False,
                  'peak_rss_kib': resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
                  'seconds': round(time.monotonic()-started, 3)}
        args.report.parent.mkdir(parents=True, exist_ok=True)
        args.report.write_text(json.dumps(result, sort_keys=True, separators=(',', ':'))+'\n')
    print('VERIFIED 13,461 whole quiet roots and 32 additional delayed source adoptions.', flush=True)
    print(json.dumps({k: result[k] for k in ('seconds', 'peak_rss_kib', 'new_first_diagonal')}, sort_keys=True), flush=True)


if __name__ == '__main__':
    main()
