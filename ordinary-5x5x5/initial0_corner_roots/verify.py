"""Default full replay: local games, every matching, books and actual routing."""
if not __debug__:
    raise RuntimeError('This proof requires Python assertions.')
from array import array
from collections import Counter
from contextlib import contextmanager
from itertools import product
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
sys.path.insert(0, str(CASE))
from three_round import verify as v
from bulk_verify import verify as bulk
from initial0_corner_roots import data, domains as d, strategy as s


@contextmanager
def bounded_runtime():
    limits = resource.getrlimit(resource.RLIMIT_AS)
    caps = [512 << 20] + [n for n in limits if n != resource.RLIM_INFINITY]
    resource.setrlimit(resource.RLIMIT_AS, (min(caps), limits[1]))
    original = v.defender
    original_counters = (v.nodes, v.terminals, v.max_round)
    raw = getattr(original, 'recursive_solver', original)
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
        raw.cache_clear(); v.local_setup.cache_clear()
        v.cache.clear(); v.verified_nodes.clear(); s._image_certificate.cache_clear()
        v.nodes, v.terminals, v.max_round = original_counters
        resource.setrlimit(resource.RLIMIT_AS, limits)


def fresh_lines():
    lines = set()
    for direction in product((-1, 0, 1), repeat=3):
        if not any(direction) or next(z for z in direction if z) != 1:
            continue
        for start in product(range(5), repeat=3):
            points = [tuple(start[j]+i*direction[j] for j in range(3)) for i in range(5)]
            if all(0 <= c < 5 for p in points for c in p):
                lines.add(frozenset(25*x+5*y+z for x,y,z in points))
    assert len(lines) == 109 and lines == {frozenset(line) for line in v.LINES}
    return lines


def geometry(lines):
    assert set(d.XY) == d.BOARD and all(d.XY[d.XY[p]] == p for p in d.BOARD)
    assert {d.image(line,d.XY) for line in lines} == lines
    assert d.image(d.K,d.XY) == d.K and d.XY[60] == 60 and d.XY[124] == 124
    assert d.XY[72] == 112
    assert set(d.ROOTS) == {frozenset({0,1,20,24,120}),
                           frozenset({0,1,20,100,120}),
                           frozenset({0,1,100,104,120})}
    result = {}
    for label,base in d.BASES.items():
        assert len(base) == 5 and not base&d.K and 60 not in base|d.K
        assert not any(line <= base for line in lines)
        assert max(len(line&base) for line in lines if not line&(d.K|{60})) <= 2
        reached = set(); counts = Counter()
        for a in d.BOARD-base-d.K-{60}:
            x6 = base|{a}; q6 = d.EARLY_REPLY[label] if a == 124 else 124
            o6 = d.K|{60,q6}
            assert q6 not in x6 and not any(line <= x6 for line in lines)
            for b in d.BOARD-x6-o6:
                x7 = x6|{b}
                assert not any(line <= x7 for line in lines)
                if a == 124:
                    assert x6 == base|{124} and o6 == d.K|{60,d.EARLY_REPLY[label]}
                    counts['early124'] += 1
                else:
                    assert o6 == d.BEFORE
                    reached.add(tuple(sorted(x7-base))); counts['table'] += 1
        assert counts == {'table':12882, 'early124':113}
        assert reached == set(d.pairs(label)) and len(reached) == 6441
        result[label] = dict(counts)
    return result


def verify_book(book, expected):
    assert set(book) == {'x','o','book','unknown'} and book['unknown'] == []
    assert v.cells(book['x']) == set(expected[0]) and v.cells(book['o']) == set(expected[1])
    v.cache.clear(); v.verified_nodes.clear(); v.max_round = 0
    v.verify_node(book, (set(expected[0]),set(expected[1])))
    assert v.max_round <= d.MAX_ROUND
    return v.max_round


def replay_sources(family, lines, compiler):
    result = {}
    with tempfile.TemporaryDirectory(prefix='initial0-corners-proof-') as tmp:
        tmp = Path(tmp); executable = tmp/'check'
        subprocess.run([compiler,'-O3','-std=c++20','-DFIVECUBE_BULK_ALLOW_DEFERRED',
                        str(CASE/'bulk_verify/check.cpp'),'-o',str(executable)],check=True)
        for label,frame in family.frames.items():
            table = frame['table']; tokens = frame['coverage']; base = d.BASES[label]
            assert set(table) == {'base_x','base_o','degree','variables','supports','total','covered'}
            pairs = d.pairs(label); assert len(pairs) == 6441
            forced = {}; wins = 0
            for index,pair in enumerate(pairs):
                x7 = base|set(pair)
                wins += any(line <= x7 for line in lines)
                holes = {next(iter(line-x7)) for line in lines
                         if not line&d.BEFORE and len(line&x7) == 4}
                assert len(holes) <= 1
                if holes: forced[index] = next(iter(holes))
            assert wins == 0 and len(forced) == (15 if label == 'star' else 12)
            deferred = {i for i,t in enumerate(tokens) if not t}
            assert deferred == set(map(int,frame['late']))
            for index in sorted(deferred):
                x7 = base|set(pairs[index]); entry = frame['late'][str(index)]
                q, book = entry['reply'], entry['book']
                assert type(q) is int and q in d.BOARD-x7-d.BEFORE
                if index in forced:
                    assert q == forced[index]
                else:
                    assert all(len(line&x7) <= 3 for line in lines if not line&d.BEFORE)
                assert len(book['book']) == 111
                assert all(isinstance(e,list) and len(e)==2 and isinstance(e[1],list)
                           and len(e[1])==2 for e in book['book'].values())
                assert verify_book(book, (x7,d.BEFORE|{q})) == 8
            early = frame['early124']
            assert len(early['book']) == 113
            early_round = verify_book(early, (base|{124},d.K|{60,d.EARLY_REPLY[label]}))
            normalized_input = tmp/(label+'.json')
            normalized_input.write_text(json.dumps(table,separators=(',',':'))+'\n')
            checked,total = bulk.load_table(normalized_input)
            assert total == 6441
            bulk.write_normalized(checked,tmp/(label+'.txt'))
            output = array('I', (t if t else 0xfffffffe for t in tokens))
            if sys.byteorder != 'little': output.byteswap()
            (tmp/(label+'.coverage')).write_bytes(output.tobytes())
            subprocess.run([str(executable),str(tmp/(label+'.txt')),
                            str(tmp/(label+'.coverage')),'--fresh-matchings'],check=True)
            result[label] = {'positions':6441,'direct':sum(bool(t) for t in tokens),
                             'late':len(deferred),'late_responses':111*len(deferred),
                             'current_fours':len(forced),'winning_exclusions':wins,
                             'original_allocations':len(table['supports']),
                             'early124_replies':113,'early124_maximum_round':early_round}
            print('SOURCE_PASSED',label,result[label],flush=True)
    return result


def routing(family):
    counts = Counter(); modes = Counter(); later_states = set(); later_calls = 0
    maximum = 0
    for physical in d.ROOTS:
        q5,node5 = s.fifth(physical)
        assert q5 == 60 and s.actual_state(node5) == (physical,d.K|{60})
        for a in d.BOARD-physical-d.K-{60}:
            q6,node6 = s.advance(node5,a,family)
            x6,o6 = physical|{a},d.K|{60,q6}
            assert q6 in d.BOARD-x6-d.K-{60} and s.actual_state(node6) == (x6,o6)
            for b in d.BOARD-x6-o6:
                q7,node7 = s.advance(node6,b,family)
                x7,o7 = x6|{b},o6|{q7}
                assert q7 in d.BOARD-x7-o6 and s.actual_state(node7) == (x7,o7)
                assert not v.won(set(x7))
                counts[tuple(sorted(physical))] += 1; modes[node7['mode']] += 1
                maximum = max(maximum,len(o7))
                if node7['mode'] == 'book':
                    signature = (tuple(sorted(x7)),tuple(sorted(o7)))
                    if signature in later_states: continue
                    later_states.add(signature)
                    for c in d.BOARD-x7-o7:
                        q8,leaf = s.advance(node7,c,family)
                        assert q8 in d.BOARD-x7-o7-{c}
                        assert s.actual_state(leaf) == (x7|{c},o7|{q8})
                        assert leaf['mode'] in ('handoff','OWIN')
                        assert not v.won(set(x7|{c}))
                        v.check_cert(set(x7|{c}),set(o7|{q8}),leaf['actual_certificate'])
                        later_calls += 1; maximum = max(maximum,8)
                else:
                    assert node7['mode'] in ('handoff','OWIN')
                    v.check_cert(set(x7),set(o7),node7['actual_certificate'])
            if a % 25 == 0:
                print('ROUTING_PROGRESS',sorted(physical),a,sum(counts.values()),flush=True)
        assert counts[tuple(sorted(physical))] == 12995
        print('ROOT_PASSED',sorted(physical),12995,flush=True)
    assert len(counts) == 3 and sum(counts.values()) == 38985
    assert maximum <= d.MAX_ROUND
    return {'prefix_histories':38985,'per_root':12995,'modes':dict(modes),
            'distinct_late_actual_states':len(later_states),
            'actual_late_response_calls':later_calls,'maximum_round':maximum}


def run(compiler='c++'):
    started = time.monotonic()
    family = s.Family(); manifest = family.manifest
    expected_theorem = {'x5_roots':[sorted(root) for root in d.ROOTS],
                        'o4':sorted(d.K),'maximum_handoff_round':8}
    assert manifest['theorem'] == expected_theorem
    initial_manifest = (HERE/'manifest.json').read_bytes()
    lines = fresh_lines(); geometry_report = geometry(lines)
    with bounded_runtime():
        sources = replay_sources(family,lines,compiler)
        actual = routing(family)
    assert initial_manifest == (HERE/'manifest.json').read_bytes()
    _, final_manifest = data.load()
    assert final_manifest == manifest
    report = {'complete':True,'theorem':expected_theorem,'source_tables':sources,
              'geometry':geometry_report,'actual_routing':actual,
              'fresh_local_games':True,'fresh_per_position_matchings':True,
              'manifest_sha256':hashlib.sha256(initial_manifest).hexdigest(),
              'files':manifest['files'],'dependencies':manifest['dependencies'],
              'seconds':round(time.monotonic()-started,3),
              'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    print(json.dumps(report,indent=2),flush=True)
    print('VERIFIED all three fifth roots, 38,985 prefixes, maximum handoff round eight.',flush=True)
    return report


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--compiler',default='c++')
    parser.add_argument('--report',type=Path)
    args = parser.parse_args(); result = run(args.compiler)
    if args.report:
        args.report.write_text(json.dumps(result,indent=2)+'\n')
