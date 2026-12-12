"""Exact first30 occupied-set transports, with published sources as premises.

This is a finite geometry/interface census, not a source-archive replay or a
complete earlier first30 opening controller.
"""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
from itertools import combinations
from math import comb
from pathlib import Path
import hashlib
import json
import sys

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE = ROOT/'ordinary-5x5x5'
sys.dont_write_bytecode = True
sys.path[:0] = [str(ROOT),str(CASE)]
from exploration.recovered_second_frontier001.components.parameterized_second001 import geometry as g
from forced_fifth_clean import strategy as clean
from normal_six import domains as normal

BOARD, LINES, MOTIONS = g.BOARD, g.LINES, g.MOTIONS
P3 = frozenset((0,31,62))
P4 = P3 | {124}
P5 = P4 | {33}
P6 = P5 | {91}
CORE = frozenset((30,93))
SOURCE_O4 = frozenset((4,33,62,91))


def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()


def meta(path):
    raw = Path(path).read_bytes()
    return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}


def image(raw,motion):
    return frozenset(motion[p] for p in raw)


def inverse(motion):
    return tuple(motion.index(p) for p in BOARD)


def motion_record(index):
    m = MOTIONS[index]
    return {'index':index,'canonical_to_actual':list(m),'actual_to_canonical':list(inverse(m))}


def first30_normal():
    matches = [i for i,m in enumerate(MOTIONS)
               if image(normal.A,m) == CORE and image(normal.C,m) == P6]
    assert matches == [64,65]
    assert normal.A == {1,120} and normal.C == {0,4,33,62,91,124}
    assert set(normal.LINES) == set(LINES)
    wins = normal.winning_roots()
    assert len(wins) == 740
    for i in matches:
        m = MOTIONS[i]
        assert {image(e,m) for e in LINES} == set(LINES)
        assert all(len(x)==7 and CORE<=image(x,m) and not image(x,m)&P6
                   and g.won(image(x,m)) for x in wins)
    raw = comb(len(BOARD-CORE-P6),5)
    assert raw == 167549733
    return {'canonical_base_X':sorted(normal.A),'canonical_before_O6':sorted(normal.C),
            'actual_base_X':sorted(CORE),'actual_before_O6':sorted(P6),
            'motions':[motion_record(i) for i in matches],
            'raw_H7':raw,'genuine_X_win_exclusions':len(wins),'nonwinning_H7':raw-len(wins),
            'source':'ordinary-5x5x5/normal_six/strategy.py',
            'source_interface':'Family(); start(x7,family); advance(node,xp,family)',
            'source_theorem':'Published complete normal_six ordinary continuation; all constituent source theorems are explicit premises.',
            'published_maximum_handoff_round':10,
            'payload_rule':'Retain the source node unchanged under the outer coordinate wrapper. Transform only actual inputs/outputs. Continue handoff certificates at their exact actual board; recognize only actual OWIN or full-board DRAW.',
            'new_H7_source_search_needed':False,
            'earlier_H6_or_H5_closure_claimed':False}


def eight_fifths():
    task = ROOT/'exploration/recovered_second_frontier001/root_earlier_fours001/retiming001.json'
    data = json.loads(task.read_text())
    assert data['geometry_only'] is True and data['complete_earlier_guard_source'] is False
    rows = data['needed_first30_fifths']
    assert len(rows) == 8
    motion = MOTIONS[64];pull = inverse(motion)
    assert image(SOURCE_O4,motion) == P4
    expected = [101,26,51,76,21,6,11,16]
    roots = [];counts = Counter();binding = hashlib.sha256()
    for number,row in enumerate(rows):
        actual_x = frozenset(row['transported_X5'])
        actual_h = row['transported_forced_O5']
        x = image(actual_x,pull);h = pull[actual_h]
        assert row['fourth_index'] == number and h == expected[number]
        assert h in clean.HOLES and g.holes(actual_x,P4) == {actual_h}
        q,node = clean.initial(h)
        assert q == h and frozenset(node['x']) == x
        assert frozenset(node['o']) == SOURCE_O4|{h}
        assert image(node['x'],motion) == actual_x
        assert image(node['o'],motion) == P4|{actual_h}
        assert max(len(e&x) for e in LINES if not e&(SOURCE_O4|{h})) <= 1
        for xp in sorted(BOARD-x-(SOURCE_O4|{h})):
            q6,n6 = clean.advance(node,xp)
            xx,oo = x|{xp},SOURCE_O4|{h,q6}
            assert frozenset(n6['x']) == xx and frozenset(n6['o']) == oo
            assert q6 in BOARD-xx-(SOURCE_O4|{h}) and not g.won(xx)
            assert image(oo,motion) == (P4|{actual_h,motion[q6]})
            counts['X6_bindings'] += 1
            for yp in sorted(BOARD-xx-oo):
                q7,n7 = clean.advance(n6,yp)
                xxx,ooo = xx|{yp},oo|{q7}
                assert q7 in BOARD-xxx-oo and not g.won(xxx)
                assert frozenset(n7['x']) == xxx and frozenset(n7['o']) == ooo
                assert n7['mode'] in ('main','eighth')
                actual_x7,actual_o7 = image(xxx,motion),image(ooo,motion)
                assert actual_x|{motion[xp],motion[yp]} == actual_x7
                assert P4|{actual_h,motion[q6],motion[q7]} == actual_o7
                counts['X7_bindings'] += 1
                counts['post_O7_'+n7['mode']] += 1
                binding.update(encoded([number,xp,q6,yp,q7,n7['mode'],sorted(actual_x7),sorted(actual_o7)]))
        roots.append({'fourth_index':number,'actual_X5':sorted(actual_x),
                      'actual_before_O4':sorted(P4),'actual_forced_O5':actual_h,
                      'source_X5':sorted(x),'source_before_O4':sorted(SOURCE_O4),
                      'source_forced_O5':h,'source_priority':list(clean.Root(h).priority)})
    assert counts['X6_bindings'] == 8*115 and counts['X7_bindings'] == 8*115*113
    return {'tasks':str(task.relative_to(ROOT)),'tasks_pin':meta(task),
            'source':'ordinary-5x5x5/forced_fifth_clean/strategy.py',
            'source_interface':'initial(source_hole); advance(node,xp,Family(source_hole))',
            'source_theorem':'Published complete twenty forced-fifth ordinary source; preserve its source premises and compressed archive pins.',
            'canonical_to_actual_motion':64,'roots':roots,'checked_prefix_bindings':dict(counts),
            'binding_sha256':binding.hexdigest(),'source_archives_replayed':False,
            'new_source_search_needed':False,'published_maximum_handoff_round':10}


def earlier_frame_boundaries():
    alternatives = [(i,sorted(image(P4,m)-P3)) for i,m in enumerate(MOTIONS)
                    if m[1]==1 and P3<image(P4,m)]
    assert alternatives == [(0,[124]),(1,[124])]
    movers = [i for i,m in enumerate(MOTIONS) if image(P3|{93},m)==P4]
    assert movers == list(range(48,60))
    assert not any(MOTIONS[i][1]==1 for i in movers)
    assert image({1,124},MOTIONS[52]) == CORE
    assert image(P3|{93},MOTIONS[52]) == P4
    p4_stabilizer = [m for m in MOTIONS if image(P4,m)==P4]
    orbit1 = sorted({m[1] for m in p4_stabilizer})
    orbit30 = sorted({m[30] for m in p4_stabilizer})
    assert not set(orbit1)&set(orbit30)
    first31 = [i for i,m in enumerate(MOTIONS)
               if m[1]==1 and m[62]==62 and m[31]==91 and m[91]==31]
    assert first31 == [12,13]
    return {'first1_normal_O4_completion_images':alternatives,
            'O4_124_interception':{'actual_X4_contains':[1,124],
                'actual_before_O3':sorted(P3),'actual_reply_O4':93,
                'required_free_cell':93,'motion':52,'target_X4_contains':sorted(CORE),
                'target_after_O4':sorted(P4),'physical_quiet_X4':comb(119,2)},
            'both_93_124_owned':{'physical_X4':119,'requires_separate_collision_policy':True},
            'normal_O4_stabilizer_first1_orbit':orbit1,
            'normal_O4_stabilizer_first30_orbit':orbit30,
            'first31_route':{'actual_X2':[1,31],'actual_reply_O2':91,
                'canonical_X2':[1,91],'canonical_reply_O2':31,'motions':first31,
                'requires_completed_second91':True},
            'limit':'The finite motion screen concerns exact occupied-set reuse of these named frames only. It is not a nonexistence assertion for other move choices or strategies.'}


def build():
    inputs = [Path(__file__),Path(g.__file__),Path(normal.__file__),
              CASE/'normal_six/strategy.py',CASE/'normal_six/verify.py',CASE/'normal_six/README.md',
              Path(clean.__file__),Path(clean.d.__file__),CASE/'forced_fifth_clean/manifest.json',
              CASE/'forced_fifth_clean/README.md']
    return {'format':'FIRST30-EXACT-PUBLISHED-SOURCE-TRANSPORTS-V1',
            'geometry_and_prefix_interfaces_only':True,'source_archives_replayed':False,
            'complete_earlier_first30_controller':False,'first_class_claim':False,
            'lines':109,'motions':192,'normal_H7':first30_normal(),
            'eight_forced_fifths':eight_fifths(),'earlier_boundaries':earlier_frame_boundaries(),
            'remaining_broad_prefix_obligations':['All other post-O4 first30 fifths require an actual ordinary source; the H7 theorem alone does not supply earlier moves.',
                'A generalized first30 early33 or early91 family is not inferred by replacing the fixed mark in first1 sources.',
                'The generic first1 both93/124 collision and early0 interception remain separate occupied-set contracts.'],
            'proof_inputs':{str(p.relative_to(ROOT)):meta(p) for p in inputs}}


if __name__ == '__main__':
    report=build();path=HERE/'first30_transports.json'
    with path.open('xb') as stream:
        stream.write(encoded(report))
    print(json.dumps({'path':str(path.relative_to(ROOT)),**meta(path),
                      'normal_H7':report['normal_H7']['nonwinning_H7'],
                      'eight_fifths':report['eight_forced_fifths']['checked_prefix_bindings']},sort_keys=True))
