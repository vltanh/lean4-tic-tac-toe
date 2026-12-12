"""Exact earlier-block reductions, conditional on named ordinary providers."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
from collections import Counter
import hashlib
import json
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT))
from exploration.recovered_second_frontier001.components.generic_prefix001 import normal_geometry as g
from exploration.recovered_second_frontier001.components.generic_prefix001 import earlier_fours as early

O3 = frozenset((0,31,62))
O4 = O3 | {124}
O5 = O4 | {33}
R = (1,0,2,4,3)
M52 = tuple(25*R[p//5%5]+5*R[p//25]+R[p%5] for p in range(125))
XY = tuple(25*(p//5%5)+5*(p//25)+p%5 for p in range(125))


def image(x, m):
    return frozenset(m[p] for p in x)


def winning_replies(o, x):
    return {next(iter(e-o)) for e in g.LINES if len(e&o)==4 and not (e-o)&x}


def build():
    earlier = early.build()
    assert earlier == json.loads((early.HERE/'earlier_fours.json').read_text())
    assert all(M52[M52[p]] == p for p in g.BOARD)
    assert {image(e,M52) for e in g.LINES} == set(g.LINES)
    assert image(O3,M52) == O3 and M52[1] == 30 and M52[124] == 93 and M52[93] == 124
    fifths = {frozenset(e['x5']):e for e in earlier['fifth_entries']}
    counts = Counter()
    digest = hashlib.sha256()
    shadow_rows = []
    for x, entry in sorted(fifths.items(), key=lambda row:tuple(sorted(row[0]))):
        h = entry['forced_o5']
        actual = O4 | {h}
        if 33 in x:
            if h == 123:
                assert x == {1,3,33,63,93}
                counts['literal_forced123_fifths'] += 1
                continue
            assert h in (3,63)
            for xp in sorted(g.BOARD-x-actual):
                xx = x | {xp}
                assert not g.won(xx) and not g.holes(xx,actual)
                if h == 63:
                    q, label, motion = (120,'intercept4',tuple(range(125))) if xp == 4 else (4,'main',tuple(range(125)))
                    base = frozenset((1,4,33,93)) if xp == 4 else frozenset((1,33,93))
                    target_before = frozenset((0,31,62,63,120,124)) if xp == 4 else frozenset((0,4,31,62,63,124))
                else:
                    q, label, motion = (104,'midpoint',XY) if xp == 24 else (24,'midpoint',tuple(range(125)))
                    base = frozenset((1,33,63,93))
                    target_before = frozenset((0,3,24,31,62,124))
                assert q in g.BOARD-xx-actual
                assert base <= image(xx,motion) and image(actual | {q},motion) == target_before
                # At most one old X lies on any unblocked line, so neither
                # this X6 nor any legal X7 has a winning line.
                assert max(len(e&x) for e in g.LINES if not e&(actual | {q})) <= 1
                counts['owned33_direct_H7_source_entries'] += 1
                digest.update(g.encoded(['owned33',entry['index'],xp,q,label,motion==XY]))
            continue
        for xp in sorted(g.BOARD-x-actual):
            xx = x | {xp}
            assert not g.won(xx)
            if h == 33:
                assert actual == O5
                label = 'early91' if 91 in xx else 'normal'
                counts['compatible33_'+label] += 1
                digest.update(g.encoded(['compatible33',entry['index'],xp,label]))
            elif xp != 33:
                assert not xx & O5 and g.holes(xx,O5) == {h}
                assert not winning_replies(O5,xx)
                assert 33 in g.BOARD-xx-actual
                assert actual | {33} == O5 | {h}
                label = 'early91' if 91 in xx else 'normal'
                counts['forced_h_then33_'+label] += 1
                digest.update(g.encoded(['sixth_swap',entry['index'],xp,h,label]))
            else:
                # This shadow is in the quiet early33 fifth domain. Its
                # reply63 and the mandatory sixth reply h are swapped.
                assert h != 63 and 63 not in xx
                p = min(x-{1,93})
                shadow = xx-{p}
                assert len(shadow)==5 and {1,33,93}<=shadow and not shadow&O4
                assert not g.won(shadow) and not g.holes(shadow,O4)
                assert p in g.BOARD-shadow-(O4 | {63})
                assert g.holes(xx,O4 | {63}) == {h}
                assert not winning_replies(O4 | {63},xx)
                assert 63 in g.BOARD-xx-actual and actual | {63} == O4 | {63,h}
                counts['quiet_early33_shadow_swaps'] += 1
                shadow_rows.append({'fifth_index':entry['index'],'shadow_X5':sorted(shadow),
                                    'shadow_O5':63,'inserted_X6':p,'mandatory_shadow_O6':h,
                                    'actual_X6':sorted(xx),'actual_O6':63})
                digest.update(g.encoded(shadow_rows[-1]))
    assert counts['literal_forced123_fifths']==1
    assert counts['owned33_direct_H7_source_entries']==230
    assert counts['quiet_early33_shadow_swaps']==28
    assert sum(v for k,v in counts.items() if k.startswith(('compatible33_','forced_h_then33_'))) == 3307

    fourth = Counter()
    first30 = []
    for entry in earlier['fourth_entries']:
        x4 = frozenset(entry['x4'])
        h = entry['forced_o4']
        after4 = O3 | {h}
        shadow = x4 | {93}
        assert shadow in fifths and fifths[shadow]['forced_o5'] == h
        for xp in sorted(g.BOARD-x4-after4):
            x5 = x4 | {xp}
            assert not g.won(x5)
            if xp == 124:
                q = 93
                xx, oo = image(x5,M52), image(after4 | {q},M52)
                hh = M52[h]
                assert {30,93} <= xx and len(xx)==5 and not xx&O4
                assert oo == O4 | {hh} and g.holes(xx,O4)=={hh}
                first30.append({'fourth_index':entry['index'],'actual_X5':sorted(x5),
                                'actual_O5':93,'transported_X5':sorted(xx),
                                'transported_before_O4':sorted(O4),'transported_forced_O5':hh})
                fourth['first30_forced_fifth_transports'] += 1
            elif xp == 93:
                assert x5 == shadow and after4 | {124} == O4 | {h}
                fourth['direct_first1_fifth_retimings'] += 1
            else:
                actual = after4 | {124}
                assert xp in g.BOARD-shadow-actual
                assert max(len(e&x4) for e in g.LINES if not e&actual) <= 1
                for p in sorted(g.BOARD-x5-actual):
                    xx = x5 | {p}
                    assert not g.won(xx)
                    if p != 93:
                        assert 93 in g.BOARD-xx-actual and g.won(actual | {93})
                        fourth['actual_O6_wins'] += 1
                    else:
                        assert xx == shadow | {xp}
                        fourth['first1_fifth_policy_next_steps'] += 1
                    digest.update(g.encoded(['fourth',entry['index'],xp,p]))
    assert dict(fourth) == {'first1_fifth_policy_next_steps':920,'actual_O6_wins':104880,
                           'direct_first1_fifth_retimings':8,'first30_forced_fifth_transports':8}
    return {'format':'EARLIER-FOUR-ORDINARY-RETIMING-GEOMETRY-V1','geometry_only':True,
            'complete_earlier_guard_source':False,'empty_board_claimed':False,
            'fifth_roots':32,'fifth_counts':dict(sorted(counts.items())),
            'fourth_roots':8,'fourth_counts':dict(sorted(fourth.items())),
            'quiet_early33_shadows':shadow_rows,'needed_first30_fifths':first30,
            'binding_sha256':digest.hexdigest(),
            'required_complete_contracts':['shared normal ordinary sixth','shared early91 ordinary sixth',
                'quiet early33 ordinary fifth','shared early33 main/intercept4/midpoint pure H7 sources',
                'literal forced123 fifth','eight transported first30 forced fifths'],
            'acyclic_use':'The quiet early33 controller must exclude the three current-four fifths; these guards are not its premises.',
            'proof_inputs':{str(p.relative_to(ROOT)):g.meta(p) for p in
                (Path(__file__),Path(g.__file__),Path(early.__file__),early.HERE/'earlier_fours.json')}}


if __name__ == '__main__':
    report=build();path=HERE/'retiming001.json'
    with path.open('xb') as stream:stream.write(g.encoded(report))
    print(json.dumps({'path':str(path.relative_to(ROOT)),**g.meta(path),
                      'fifth_counts':report['fifth_counts'],'fourth_counts':report['fourth_counts']},sort_keys=True))
