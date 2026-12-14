"""Fresh complete replay of the ordinary ghost83 source through O8.

The projection sentinel is reconstructed from independently replayed pure
X7/O7 certificates. It means one legal X insertion into that permanent
Maker--Breaker defense, not an unverified later-game checkpoint.
"""
if not __debug__:
    raise RuntimeError('Assertions are required.')

from array import array
from collections import Counter
from itertools import combinations
from pathlib import Path
from time import monotonic
import hashlib
import json
import resource
import sys
from .proof import lines, holes, fork, meta, v, ROOT, CASE
from .proof import source_runtime

from . import data
from .proof import proof_inputs, deterministic

HERE = Path(__file__).resolve().parent
OUT = data.root()/'early81_ghost83_extension'
BOARD = frozenset(range(125))
BASE = frozenset({0, 1, 81, 83, 91})
BEFORE = frozenset({4, 20, 33, 41, 43, 62, 104})
PROJECT, WIN = 0xfffffffe, 0xffffffff


def read(path):
    def reject(_):
        raise ValueError('Nonfinite JSON')
    return json.loads(path.read_bytes(), object_pairs_hook=v.unique_object,
                      parse_constant=reject)


def binary(path, count):
    raw = path.read_bytes()
    assert len(raw) == 4*count
    result = array('I');result.frombytes(raw)
    assert result.itemsize == 4
    if sys.byteorder != 'little':
        result.byteswap()
    return result


def verify():
    started = monotonic();ls = lines()
    assert set(ls) == set(map(frozenset, v.LINES))
    variables = tuple(sorted(BOARD-BASE-BEFORE))
    assert len(variables) == 113
    seed = read(OUT/'pair_seed.json')
    assert seed['format'] == 'early0-pure-post-O7-v1'
    assert seed['base_x'] == sorted(BASE) and seed['fixed_o'] == sorted(BEFORE)
    assert seed['degree'] == 2 and seed['variables'] == list(variables)
    assert seed['total'] == 6328 and seed['required'] == 6316
    pairs = binary(OUT/'pair_seed.coverage', 6328)
    assert all(t == 0 or 1 <= t <= len(seed['supports']) for t in pairs)
    table = read(OUT/'table.json')
    assert set(table) == {'format','base_x','base_o','degree','variables',
                          'total','counts','supports'}
    assert table['format'] == 'early0-ghost83-one-step-extension-v1'
    assert table['base_x'] == sorted(BASE) and table['base_o'] == sorted(BEFORE)
    assert table['degree'] == 3 and table['variables'] == list(variables)
    assert table['total'] == 234136
    coverage = binary(OUT/'table.coverage', 234136)
    assert all(t in (PROJECT,WIN) or 1 <= t <= len(table['supports']) for t in coverage)
    inputs = proof_inputs()
    pins = proof_inputs()
    before = (v.defender,v.cache,v.verified_nodes,v.nodes,v.terminals,v.max_round,
              resource.getrlimit(resource.RLIMIT_AS))
    counts = Counter();excluded = [];pair_used = set();direct_used = set()
    digest = hashlib.sha256();win_rows = []
    with source_runtime():
        for j in range(1,113):
            for i in range(j):
                index = i+j*(j-1)//2;x = BASE | {variables[i],variables[j]}
                assert not v.won(x)
                hs = holes(x,BEFORE,ls)
                if hs:
                    excluded.append(index);assert not pairs[index]
                else:
                    assert not fork(x,BEFORE,ls)
                    counts['safe_X7_roots'] += 1
                if pairs[index]:
                    assert not hs
                    v.check_cert(x,BEFORE,seed['supports'][pairs[index]-1])
                    pair_used.add(pairs[index]);counts['fresh_pure_pair_certificates'] += 1
        assert len(excluded) == 12 and excluded == seed['excluded']
        assert counts['safe_X7_roots'] == 6316
        assert counts['fresh_pure_pair_certificates'] == seed['covered'] == 4663
        assert pair_used == set(range(1,len(seed['supports'])+1))
        print('PURE PAIRS',counts['fresh_pure_pair_certificates'],flush=True)
        index = 0
        for k in range(2,113):
            for j in range(1,k):
                for i in range(j):
                    x = BASE | {variables[i],variables[j],variables[k]}
                    token = coverage[index]
                    won = any(line <= x for line in ls)
                    projection = any(pairs[p] for p in (
                        i+j*(j-1)//2,i+k*(k-1)//2,j+k*(k-1)//2))
                    if won:
                        assert token == WIN
                        counts['X_wins'] += 1;win_rows.append(sorted(x))
                    elif projection:
                        assert token == PROJECT
                        counts['projection_positions'] += 1
                    else:
                        assert token not in (WIN,PROJECT)
                        row = table['supports'][token-1]
                        assert isinstance(row,list) and len(row) == 3
                        final_o = v.cells(row[0])
                        assert BEFORE < final_o and len(final_o) == 8
                        q, = final_o-BEFORE
                        assert q in BOARD-x-BEFORE
                        v.check_cert(x,final_o,row[1:])
                        direct_used.add(token);counts['fresh_direct_H8_certificates'] += 1
                    digest.update(index.to_bytes(4,'little')+int(token).to_bytes(4,'little'))
                    index += 1
            if k % 12 == 0:
                print('H8 PREFIX',k,index,dict(counts),flush=True)
        assert index == 234136 and counts['X_wins'] == 4
        assert counts['projection_positions'] == 221785
        assert counts['fresh_direct_H8_certificates'] == 12347
        assert direct_used == set(range(1,len(table['supports'])+1))
        assert table['counts'] == {'projection':221785,'direct':12347,'X_wins':4}
    after = (v.defender,v.cache,v.verified_nodes,v.nodes,v.terminals,v.max_round,
             resource.getrlimit(resource.RLIMIT_AS))
    assert all(a is b for a,b in zip(before[:3],after[:3])) and before[3:] == after[3:]
    assert proof_inputs() == pins
    report = {'format':'EARLY0-GHOST83-ORDINARY-EXTENSION-VERIFIED-V1',
              'complete':True,'maximum_source_round':8,
              'scope':'All6316 equal-turn safe X7/O7 roots of the fixed ghost83 frame; '
                      'a pure seed or a complete one-response extension. No earlier controller claim.',
              'counts':dict(counts),'winning_X8_sets':win_rows,
              'projection_semantics':'One legal insertion into an independently checked pure permanent defense.',
              'native_discovery_imported':False,'saved_semantic_checkpoints_trusted':False,
              'all_nonprojection_actual_matchings_fresh':True,
              'verifier_state_and_AS_restored':True,'binding_sha256':digest.hexdigest(),
              'proof_inputs':pins,'seconds':round(monotonic()-started,3),
              'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    print(json.dumps({k:z for k,z in report.items() if k!='proof_inputs'},sort_keys=True),flush=True)

    return deterministic(report)
