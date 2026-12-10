"""Fresh source proofs and ordinary composition of 6,783 initial-X124 roots.

The default mode rebuilds every source proof. The optional composition-only
mode checks the dispatcher and exact domains, but makes no complete claim.
"""
if not __debug__:
    raise RuntimeError('Run with assertions enabled.')

from argparse import ArgumentParser
from collections import Counter
import hashlib
from itertools import combinations
import json
from pathlib import Path
import sys
from time import monotonic

HERE=Path(__file__).resolve().parent
CASE=HERE.parent
sys.path.insert(0,str(CASE))
from alternate_corner_prefix import strategy as s, setup, sources
from alternate_corner_normal import verify as normal_verify
from alternate_corner_normal.sources import bounded_runtime
from corner_prefix import verify as early_verify
from three_round import verify as v


def snapshot():
    _, own = sources.checked_files()
    result = {'alternate_corner_prefix/'+name: digest for name, digest in own.items()}
    for dependency in (normal_verify.snapshot(), early_verify.snapshot()):
        for name, digest in dependency.items():
            assert name not in result or result[name] == digest
            result[name] = digest
    for name in ('bulk_verify/verify.py', 'bulk_verify/check.cpp',
                 'matching_reduction/hall_components.hpp'):
        result[name] = hashlib.sha256((CASE/name).read_bytes()).hexdigest()
    return result


def source_domains():
    """The full possible X6 sets, with no discovery data or source tokens."""
    d=s.d
    assert set(d.LINES)=={frozenset(e) for e in v.LINES}
    canonical={frozenset(pair) for pair in combinations(sorted(d.BOARD-d.B-d.K-{0,24,124}),2)
               if not d.holes(d.B|frozenset(pair),d.K)}
    assert len(canonical)==6552
    lines=[e for e in d.LINES if not e&s.O5 and e&d.B]
    wins=[e for e in lines if len(e&d.B)>=2]
    forced={};counts=Counter();histories=Counter()
    for values in combinations(sorted(d.BOARD-d.B-s.O5),3):
        extra=frozenset(values)
        predecessors=sum(frozenset(pair) in canonical for pair in combinations(values,2))
        if not predecessors:
            continue
        x=d.B|extra
        assert not any(e<=x for e in wins)
        hs={next(iter(e-x)) for e in lines if len(e&x)==4}
        assert len(hs)<=1
        if hs:
            h,=hs;forced[x]=h
            assert h in d.BOARD-x-s.O5
            assert all(e&(s.O5|{h}) or len(e&x)<=2 for e in d.LINES)
            label='forced124' if h==124 else 'forced'
        elif 124 in x:
            assert d.B|{124}<=x and 24 not in x|s.O5
            # A quiet X6 has at most three marks on any live line. Hence
            # none of its X7 continuations is a winning exclusion.
            assert all(e&s.OUTER_BEFORE or len(e&x)<=3 for e in d.LINES)
            label='outer'
        else:
            assert not x&d.C and d.B<=x
            assert all(e&d.C or len(e&x)<=3 for e in d.LINES)
            label='normal'
        counts[label]+=1;histories[label]+=predecessors
    assert counts=={'normal':253090,'outer':6546,'forced':370,'forced124':2}
    assert sum(histories.values())==6552*115==753480
    assert len(forced)==372
    return forced,{'distinct_x6':sum(counts.values()),'sets':dict(counts),
                   'ordered_histories':dict(histories),'canonical_initial_roots':len(canonical)}


def composition(family):
    d=s.d;calls=0;modes=Counter();forced_routes=Counter();transports=0

    def checked(parent,p,q,child):
        nonlocal calls
        x,o=s.cells(parent['x']),s.cells(parent['o'])
        assert p in d.BOARD-x-o and q in d.BOARD-x-o-{p}
        assert s.cells(child['x'])==x|{p} and s.cells(child['o'])==o|{q}
        assert len(child['x'])==len(child['o']) and len(child['o'])<=10
        assert not d.won(x|{p})
        mode=child['mode']
        if mode=='handoff':
            v.check_cert(set(child['x']),set(child['o']),child['certificate'])
        elif mode=='OWIN':
            assert d.won(s.cells(child['o']))
        elif mode=='DRAW':
            assert set(child['x'])|set(child['o'])==set(d.BOARD)
            assert not d.won(s.cells(child['o']))
        else:
            assert mode in {'alternate_corner_prefix', 'sixth', 'startup_reuse_sixth',
                            'normal_seventh', 'outer_seventh', 'forced_sixth', 'early124_seventh',
                            'outer_later', 'startup_sixth', 'startup_seventh', 'startup_later',
                            'normal_delegate', 'early_delegate'}
            assert not d.won(s.cells(child['o']))
        if mode in ('normal_delegate','early_delegate'):
            delegate=child['delegate']
            assert delegate['x']==child['x'] and delegate['o']==child['o']
        calls+=1;modes[mode]+=1
        return child

    def response(parent,p):
        q,child=s.canonical_advance(parent,p,family)
        return q,checked(parent,p,q,child)

    def physical(parent,p):
        q,child=s.advance(parent,p,family)
        return q,checked(parent,p,q,child)

    # Check all singleton support images, not merely a few full allocations.
    # Line preservation plus this cellwise identity transports every certified
    # local allocation and every crossing pair on all physical branches.
    for f in (*s.BACK.values(),s.XY):
        assert set(f)==set(d.BOARD)
        assert {s.image(e,f) for e in d.LINES}==set(d.LINES)
        for axis in range(3):
            for p in d.BOARD:
                z=v.ORIENTED[axis][p];masks=[0]*5;masks[z%5]=1<<(z//5)
                a,ms=s.image_certificate([axis,masks],f)
                points={q for q in d.BOARD if ms[v.ORIENTED[a][q]%5]>>(v.ORIENTED[a][q]//5)&1}
                assert points=={f[p]};transports+=1
    assert transports==1500

    forced,scope=source_domains()
    early_roots={};outer_late_roots={};normal_samples={}
    for x6,h in sorted(forced.items(),key=lambda row:tuple(sorted(row[0]))):
        mode='normal_seventh' if h==124 else 'forced_sixth'
        parent=s.state(mode,x6,s.O5|{h},hole=h)
        for p in d.BOARD-x6-(s.O5|{h}):
            q,child=response(parent,p);x7=x6|{p}
            if h==124:
                forced_routes['already_normal']+=1
                assert child['mode'] in ('normal_delegate','handoff','OWIN','DRAW')
            elif 124 not in x7:
                forced_routes['normal_commutation']+=1
                assert q==124 and s.cells(child['o'])==d.C|{h}
                assert d.holes(x7,d.C)=={h}
                assert child['mode'] in ('normal_delegate','handoff','OWIN','DRAW')
            elif h==24 or 24 not in x7:
                forced_routes['outer_actual' if h==24 else 'outer_commutation']+=1
                if h==24:
                    assert s.cells(parent['o'])==s.OUTER_BEFORE
                    assert s.cells(child['o'])==s.OUTER_BEFORE|{q}
                else:
                    assert q==24 and s.cells(child['o'])==s.OUTER_BEFORE|{h}
                    assert d.holes(x7,s.OUTER_BEFORE)=={h}
                assert child['mode'] in ('handoff','OWIN','outer_later')
            else:
                forced_routes['both_corner_commutation']+=1
                assert q==31 and child['mode']=='early_delegate'
                assert s.cells(child['o'])==s.early.d.E6|{h}
                fixed=frozenset((19,24,100,120,124))
                assert fixed<=x7 and not (x7-fixed)&{0,31,93,124}
                a=min(x7-fixed);virtual_x5=s.early.d.H|{a}
                assert not d.holes(virtual_x5,d.K)
                assert not d.holes(virtual_x5|{124},s.O5)
                assert d.holes(x7,s.early.d.E6)=={h}
                early_roots[tuple(child['x']),tuple(child['o'])]=child
            if child['mode']=='outer_later':
                outer_late_roots[tuple(child['x']),tuple(child['o'])]=child
            if child['mode']=='normal_delegate':
                normal_samples.setdefault(child['delegate']['mode'],child)
    assert sum(forced_routes.values())==372*113==42036
    assert forced_routes['already_normal']==226
    assert len(early_roots)==9

    # Every nontrivial commuted child is exercised for every next X move.
    # Its later table/book, if any, is exactly the already-proved dependency
    # state; no fictional move is inserted when the child is adopted.
    early_replies=0
    for parent in early_roots.values():
        for p in d.BOARD-s.cells(parent['x'])-s.cells(parent['o']):
            _,child=response(parent,p);early_replies+=1
            assert child['mode'] in ('handoff','OWIN','early_delegate')
            if child['mode']=='early_delegate':
                delegated=child['delegate']
                assert delegated['mode']=='later_table'
                table=family.early.later[delegated['label']]
                xx=s.cells(child['x'])
                assert table.before==s.cells(child['o']) and table.base<=xx
                assert len(xx-table.base)==table.degree-1
    assert early_replies==9*111==999

    outer_replies=0
    for parent in outer_late_roots.values():
        for p in d.BOARD-s.cells(parent['x'])-s.cells(parent['o']):
            _,child=response(parent,p);outer_replies+=1
            assert child['mode'] in ('handoff','OWIN') and len(child['o'])==8
    assert outer_replies==111*len(outer_late_roots)

    # The three initially intercepted outer-pair roots are genuine physical
    # paths. Their X6 collision at canonical24 adopts the both-corner source.
    startup_reuse=0;startup_interception_calls=0
    for pair in combinations((20,24,100,104),2):
        x5=d.A|{124}|frozenset(pair)
        if not (x5&{24,100} and x5&{20,104}):
            continue
        q5,parent=s.start(x5)
        if x5==s.STARTUP:
            assert q5==0 and parent['canonical']['mode']=='startup_sixth'
            continue
        assert parent['canonical']['mode']=='startup_reuse_sixth'
        orientation=parent['orientation'];back=s.BACK[orientation]
        _,child=physical(parent,back[24]);startup_reuse+=1
        assert child['canonical']['mode']=='early124_seventh'
        for p in d.BOARD-s.cells(child['x'])-s.cells(child['o']):
            _,last=physical(child,p);startup_interception_calls+=1
            assert last['mode']=='alternate_corner_prefix'
            assert last['canonical']['mode']=='early_delegate'
    assert startup_reuse==3 and startup_interception_calls==339

    # Exercise all actual startup moves with the wrapper itself, including
    # both placements of the free corner and all later child responses.
    _,root=s.start(s.STARTUP);startup_histories=startup_later=0
    for p6 in d.BOARD-s.STARTUP-s.O5:
        _,node6=physical(root,p6)
        for p7 in d.BOARD-s.cells(node6['x'])-s.cells(node6['o']):
            _,node7=physical(node6,p7);startup_histories+=1
            if node7['mode']=='alternate_corner_prefix':
                assert node7['canonical']['mode']=='startup_later'
                for p8 in d.BOARD-s.cells(node7['x'])-s.cells(node7['o']):
                    _,leaf=physical(node7,p8);startup_later+=1
                    assert leaf['mode'] in ('handoff','OWIN') and len(leaf['o'])==8
            else:
                assert node7['mode'] in ('handoff','OWIN') and len(node7['o'])==7
    assert startup_histories==12995 and startup_later==444

    # A real physical complete trajectory through each normalization checks
    # the certificate pullback and the unchanged delegated occupied sets.
    physical_normal=0
    roots=(frozenset((1,2,3,120,124)),frozenset((1,2,24,120,124)))
    for x5 in roots:
        _,node=s.start(x5)
        orientation=node['orientation'];back=s.BACK[orientation]
        assert node['canonical']['mode']=='sixth'
        cx=s.cells(node['canonical']['x'])
        p6=next(p for p in sorted(d.BOARD-cx-s.O5-{24,31,93,124}) if not d.holes(cx|{p},s.O5))
        _,node=physical(node,back[p6]);assert node['canonical']['mode']=='normal_seventh'
        cx=s.cells(node['canonical']['x'])
        p7=next(p for p in sorted(d.BOARD-cx-d.C-{31,93}) if not d.holes(cx|{p},d.C))
        _,node=physical(node,back[p7]);assert node['canonical']['mode']=='normal_delegate'
        delegated=node['canonical']['delegate'];assert delegated['mode']=='counter93'
        _,leaf=physical(node,back[93])
        assert leaf['mode']=='handoff' and len(leaf['o'])==8;physical_normal+=1
    assert physical_normal==2
    return {'canonical_source_scopes':scope,'cellwise_transport_checks':transports,
            'forced_x6_roots':len(forced),'forced_x6_x7_histories':sum(forced_routes.values()),
            'forced_routes':dict(forced_routes),'both_corner_commuted_roots':len(early_roots),
            'both_corner_actual_x8_replies':early_replies,
            'outer_commuted_later_roots':len(outer_late_roots),'outer_actual_x8_replies':outer_replies,
            'startup_reuse_roots':startup_reuse,'startup_interception_calls':startup_interception_calls,
            'startup_actual_x6_x7_histories':startup_histories,'startup_actual_x8_replies':startup_later,
            'physical_normal_trajectories':physical_normal,'actual_calls':calls,'actual_modes':dict(modes)}


def replay(*, compiler='c++', composition_only=False, geometry_only=False, report=None):
    started = monotonic()
    if geometry_only:
        setup_report = setup.verify()
        _, scopes = source_domains()
        result = {'complete': False, 'geometry_only': True, 'setup': setup_report,
                  'canonical_source_scopes': scopes, 'empty_board_claim': False}
    else:
        before = snapshot()
        dependencies = {}
        if not composition_only:
            dependencies['normal'] = normal_verify.replay(compiler=compiler)
            dependencies['early'] = early_verify.replay(compiler=compiler)
            assert dependencies['normal']['complete'] and dependencies['early']['complete']
            assert dependencies['normal']['maximum_round'] == 10
            assert dependencies['early']['maximum_round'] == 10
        source_report = sources.verify_sources(compiler=compiler, replay=not composition_only)
        setup_report = setup.verify()
        with bounded_runtime():
            family = s.Family()
            routing = composition(family)
        assert snapshot() == before
        result = {'complete': not composition_only, 'complete_composition': True,
                  'verification_mode': 'composition-only' if composition_only else 'full',
                  'initial_x_base': sorted(s.d.A | {124}), 'initial_o4': sorted(s.d.K),
                  'initial_constraints': {'X_count': 5, 'cell0_free': True, 'no_current_X_four': True},
                  'initial_roots': 6783, 'maximum_round': 10, 'empty_board_claim': False,
                  'source_coverage_replayed': not composition_only,
                  'complete_dependencies_replayed': not composition_only,
                  'sources': source_report, 'setup': setup_report, 'routing': routing,
                  'source_and_code_hashes': before}
    result['seconds'] = round(monotonic()-started, 3)
    if report is not None:
        Path(report).write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps({key: value for key, value in result.items()
                     if key != 'source_and_code_hashes'}, indent=2), flush=True)
    if result['complete']:
        print('VERIFIED all 6,783 quiet initially-X124 roots through O10.', flush=True)
    else:
        print('PARTIAL CHECK ONLY; no complete prefix result from this mode.', flush=True)
    return result


if __name__ == '__main__':
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--compiler', default='c++')
    modes = parser.add_mutually_exclusive_group()
    modes.add_argument('--composition-only', action='store_true')
    modes.add_argument('--geometry-only', action='store_true')
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    replay(compiler=args.compiler, composition_only=args.composition_only,
           geometry_only=args.geometry_only, report=args.report)
