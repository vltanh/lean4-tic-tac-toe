"""Fresh source replay and exhaustive ordinary-prefix binding.

The large completed normal_six theorem is an explicit pinned premise.
--full-sources also reruns its full source dependencies.  The default always
checks every new local game, matching, H8 reply and actual source interface.
"""
if not __debug__:
    raise RuntimeError('Run this proof with assertions enabled.')

from array import array
from collections import Counter
from contextlib import contextmanager
from itertools import combinations, product
from pathlib import Path
import argparse
import hashlib
import json
import resource
import subprocess
import sys
import tempfile
import time

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0,str(CASE))
from three_round import verify as v
from bulk_verify import verify as bulk
from initial0_outer_pair import data, domains as d, strategy as s


@contextmanager
def bounded_runtime():
    limits = resource.getrlimit(resource.RLIMIT_AS)
    finite = [n for n in limits if n != resource.RLIM_INFINITY]
    resource.setrlimit(resource.RLIMIT_AS,(min([512 << 20]+finite),limits[1]))
    original = v.defender
    counters = (v.nodes,v.terminals,v.max_round)
    raw = getattr(original,'recursive_solver',original)
    raw.cache_clear(); v.local_setup.cache_clear(); v.cache.clear(); v.verified_nodes.clear()
    completed = {}; calls = 0
    def exact(edges):
        nonlocal calls
        edges = tuple(edges)
        if edges not in completed:
            answer = raw(edges)
            if len(completed) >= 8192:
                completed.clear()
            completed[edges] = answer; calls += 1
            if calls % 128 == 0:
                raw.cache_clear()
        return completed[edges]
    exact.recursive_solver = raw
    exact.cache_clear = completed.clear
    v.defender = exact
    try:
        yield
    finally:
        v.defender = original
        raw.cache_clear(); v.local_setup.cache_clear(); v.cache.clear(); v.verified_nodes.clear()
        v.nodes,v.terminals,v.max_round = counters
        s.mapped_certificate.cache_clear()
        resource.setrlimit(resource.RLIMIT_AS,limits)


def fresh_geometry():
    # Endpoint construction is independent of domains.py's start/direction
    # enumeration and of both certificate-checking implementations.
    points = tuple(product(range(5),repeat=3)); lines = set()
    for first,last in combinations(points,2):
        delta = tuple(b-a for a,b in zip(first,last))
        if any(n not in (-4,0,4) for n in delta):
            continue
        step = tuple(n//4 for n in delta)
        lines.add(frozenset(25*(first[0]+i*step[0])+5*(first[1]+i*step[1])+first[2]+i*step[2]
                            for i in range(5)))
    assert len(lines) == 109 and lines == set(d.LINES) == {frozenset(line) for line in v.LINES}
    assert all(len(left&right) <= 1 for left,right in combinations(lines,2))
    assert set(s.XY) == d.BOARD and all(s.XY[s.XY[p]] == p for p in d.BOARD)
    assert {s.image(line,s.XY) for line in lines} == lines
    assert s.image(d.K,s.XY) == d.K and s.image(d.C,s.XY) == d.C
    assert s.XY[24] == 104 and s.XY[124] == 124 and s.XY[0] == 0
    result = d.geometry()
    assert len(d.roots()) == 228
    assert len(d.INITIAL_T) == 114
    assert all(d.canonical_fifth(d.INITIAL|{p}) == (p in d.INITIAL_T)
               for p in d.BOARD-d.INITIAL)
    assert all(len(x) == 5 and not x&d.K and not d.won(x) and not d.holes(x,d.K) for x in d.roots())
    return result


def replay_source(family,compiler):
    source = family.outer
    table,tokens,books = source.table,source.tokens,source.books
    assert {i for i,t in enumerate(tokens) if not t} == d.DEFERRED == set(books)
    later = forced_late = quiet_late = 0
    for index in sorted(d.DEFERRED):
        x7 = d.BASE|set(d.PAIRS[index]); book = books[index]
        o7 = frozenset(v.cells(book['o'])); q, = o7-d.BEFORE
        assert o7 == d.BEFORE|{q} and q in d.BOARD-x7-d.BEFORE
        hs = d.holes(x7,d.BEFORE)
        assert len(hs) <= 1 and (not hs or hs == {q})
        forced_late += bool(hs); quiet_late += not hs
        assert book['x'] == sorted(x7) and book['o'] == sorted(o7)
        assert book['unknown'] == [] and len(book['book']) == 111
        assert all(isinstance(entry,list) and len(entry) == 2 and
                   isinstance(entry[1],list) and len(entry[1]) == 2
                   for entry in book['book'].values())
        v.verified_nodes.clear(); v.max_round = 0
        v.verify_node(book,(set(x7),set(o7)))
        assert v.max_round == 8
        later += 111
    assert (forced_late,quiet_late,later) == (14,2,1776)
    # Exact late roots have now been proved.  A temporary deferred sentinel
    # is permitted only for this fully checked, regenerated zero-token set.
    with tempfile.TemporaryDirectory(prefix='outer-pair-public-proof-') as folder:
        temp = Path(folder)
        original = temp/'source.json'
        original.write_text(json.dumps(table,separators=(',',':'))+'\n')
        checked,total = bulk.load_table(original)
        assert total == 6441 and len(checked['supports']) == 571
        bulk.write_normalized(checked,temp/'source.txt')
        normalized = array('I',tokens)
        for index in d.DEFERRED:
            assert normalized[index] == 0
            normalized[index] = 0xfffffffe
        if sys.byteorder != 'little':
            normalized.byteswap()
        (temp/'coverage.bin').write_bytes(normalized.tobytes())
        subprocess.run([compiler,'-O3','-std=c++20','-DFIVECUBE_BULK_ALLOW_DEFERRED',
                        str(CASE/'bulk_verify/check.cpp'),'-o',str(temp/'check')],check=True)
        subprocess.run([str(temp/'check'),str(temp/'source.txt'),str(temp/'coverage.bin'),
                        '--fresh-matchings'],check=True)
    result = {'positions':6441,'direct_positions':6425,'deferred_positions':16,
              'deferred_indices':sorted(d.DEFERRED),'forced_late':forced_late,
              'quiet_late':quiet_late,'actual_later_replies':later,
              'winning_exclusions':0,'current_four_positions':15,
              'original_allocations':571,'fresh_local_games':True,
              'fresh_position_matchings':6425,'maximum_round':8}
    print('SOURCE_PASSED',json.dumps(result),flush=True)
    return result


def composition(family,geometry,source_report):
    counts = Counter(); first = {}; forced = {}
    for motion,mapping in enumerate(s.MAPS):
        for t in geometry['initial_t']:
            canonical_x5 = d.INITIAL|{t}
            physical_x5 = s.image(canonical_x5,mapping)
            q5,node5 = s.fifth(physical_x5)
            assert q5 == 0 and s.actual_state(node5) == (physical_x5,d.K|{0})
            first[motion,t] = node5
            for p in d.BOARD-canonical_x5-d.K-{0}:
                q6,node6 = s.advance(node5,mapping[p],family)
                xx = canonical_x5|{p}
                assert s.actual_state(node6) == (s.image(xx,mapping),d.K|{0,q6})
                assert not d.won(xx)
                counts['actual_sixth_calls'] += 1
                if node6['mode'] == 'normal_seventh':
                    assert set(node6['o']) == d.C
                    # All113 legal next marks give an exact nonwinning
                    # normal_six input, independently of their order.
                    assert d.A <= xx and d.live_max(xx,d.C) <= 3
                    counts['normal_seventh_bindings'] += 113
                elif node6['mode'] == 'outer_seventh':
                    assert p == 124 and d.BASE <= xx and set(node6['o']) == d.BEFORE
                    assert d.live_max(xx,d.BEFORE) <= 3
                    counts['outer_seventh_bindings'] += 113
                else:
                    assert node6['mode'] == 'blocked_seventh'
                    h = node6['hole']
                    assert d.holes(xx,d.K|{0}) == {h}
                    assert d.live_max(xx,d.K|{0,h}) <= 2
                    forced[motion,tuple(sorted(xx)),h] = node6
                    counts['forced_seventh_histories'] += 113
    assert counts == {'actual_sixth_calls':26220,'normal_seventh_bindings':2934384,
                       'outer_seventh_bindings':25764,'forced_seventh_histories':2712}
    assert len(first) == 228 and len(forced) == 12

    # Each unordered pair is reachable in both orders.  Use one order
    # here; all ordered histories were bound above to this exact state.
    source_calls = late_calls = 0
    for motion,mapping in enumerate(s.MAPS):
        for index,(a,b) in enumerate(d.PAIRS):
            node5 = first[motion,a]
            q6,node6 = s.advance(node5,mapping[124],family)
            assert q6 == mapping[24]
            q7,child = s.advance(node6,mapping[b],family)
            actual_x = s.image(d.BASE|{a,b},mapping)
            actual_o = s.image(d.BEFORE,mapping)|{q7}
            assert q7 in d.BOARD-actual_x-s.image(d.BEFORE,mapping)
            assert s.actual_state(child) == (actual_x,actual_o)
            source_calls += 1
            if child['mode'] == 'outer':
                assert child['delegate']['reserve_index'] == index
                for p8 in d.BOARD-actual_x-actual_o:
                    q8,leaf = s.advance(child,p8,family)
                    assert s.actual_state(leaf) == (actual_x|{p8},actual_o|{q8})
                    assert leaf['mode'] == 'handoff' and len(leaf['o']) == 8
                    late_calls += 1
            else:
                assert child['mode'] == 'handoff' and len(child['o']) == 7
    assert source_calls == 12882 and late_calls == 2*source_report['actual_later_replies']

    retimings = normal_interfaces = normal_advances = source_collisions = 0
    for (motion,_,h),node6 in forced.items():
        mapping = s.MAPS[motion]
        x6,o6 = frozenset(node6['x']),frozenset(node6['o'])
        for p7 in d.BOARD-x6-o6:
            x7 = x6|{p7}
            assert not d.won(x7)
            if p7 == 124:
                assert d.BASE <= x7 and d.holes(x7,d.BEFORE) == {h}
                assert o6|{24} == d.BEFORE|{h}
                q7,child = s.advance(node6,mapping[p7],family)
                assert q7 == mapping[24]
                source_collisions += 1
            else:
                assert d.A <= x7 and not x7&d.C and d.holes(x7,d.C) == {h}
                assert o6|{124} == d.C|{h}
                if p7 in (2,31,93):
                    q7,child = s.advance(node6,mapping[p7],family)
                    assert q7 == 124
                    assert s.actual_state(child) == (s.image(x7,mapping),s.image(o6|{124},mapping))
                    normal_interfaces += 1
                    if child['mode'] == 'normal':
                        p8 = 31 if 31 not in x7 else 93
                        assert p8 not in x7|o6|{124}
                        q8,leaf = s.advance(child,mapping[p8],family)
                        assert s.actual_state(leaf) == (s.image(x7|{p8},mapping),s.image(o6|{124},mapping)|{q8})
                        assert len(leaf['o']) <= 10
                        normal_advances += 1
            retimings += 1
    assert retimings == 1356 and source_collisions == 12 and normal_interfaces == 36

    return {'canonical_initial_roots':114,'physical_initial_roots':228,
            'all_ordinary_X6_X7_histories':2962860, **dict(counts),
            'actual_distinct_source_calls':source_calls,'actual_late_calls':late_calls,
            'distinct_forced_retimings':retimings,
            'actual_source_collision_calls':source_collisions,
            'actual_normal_start_calls':normal_interfaces,
            'actual_normal_advance_calls':normal_advances,
            'maximum_ordinary_round':10}


def verify(*,compiler='c++',full_sources=False,report=None):
    started = time.monotonic()
    manifest = data.checked_manifest()
    initial_manifest = (HERE/'manifest.json').read_bytes()
    original,limits = v.defender,resource.getrlimit(resource.RLIMIT_AS)
    original_counters = (v.nodes,v.terminals,v.max_round)
    with bounded_runtime():
        if full_sources:
            subprocess.run([sys.executable,'-B',str(CASE/'normal_six/verify.py'),
                            '--full-sources'],check=True)
        family = s.Family()
        assert family.outer.manifest == manifest
        geometry = fresh_geometry()
        source_started = time.monotonic()
        source = replay_source(family,compiler)
        source_seconds = time.monotonic()-source_started
        composition_started = time.monotonic()
        actual = composition(family,geometry,source)
        composition_seconds = time.monotonic()-composition_started
    assert v.defender is original and resource.getrlimit(resource.RLIMIT_AS) == limits
    assert (v.nodes,v.terminals,v.max_round) == original_counters
    assert (HERE/'manifest.json').read_bytes() == initial_manifest
    assert data.checked_manifest() == manifest
    result = {'format':data.FORMAT,'complete':True,'theorem':data.theorem(),
              'source':source,'geometry':geometry,'actual_composition':actual,
              'normal_six_is_explicit_published_premise':True,
              'full_published_source_replay':full_sources,
              'new_source_full_replay':True,'maximum_ordinary_round':10,
              'source_seconds':round(source_seconds,3),
              'composition_seconds':round(composition_seconds,3),
              'seconds':round(time.monotonic()-started,3),
              'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
              'manifest_sha256':hashlib.sha256(initial_manifest).hexdigest(),
              'files':manifest['files'],'dependencies':manifest['dependencies'],
              'empty_board_claim':False,'Lean_policy_bridge_claim':False}
    if report is not None:
        Path(report).write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(result,indent=2),flush=True)
    print('VERIFIED all6,441 new source positions and all228 ordinary fifth roots, maximum O10.',flush=True)
    return result


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--compiler',default='c++')
    parser.add_argument('--full-sources',action='store_true')
    parser.add_argument('--report',type=Path)
    args = parser.parse_args()
    verify(compiler=args.compiler,full_sources=args.full_sources,report=args.report)
