"""Fresh new-source replay and complete initially-owned0 prefix composition.

The named published continuation theorems are exact hash-bound premises.
--full-sources additionally reruns their complete certificate gates.
"""
if not __debug__:
    raise RuntimeError('Assertions are required.')

from argparse import ArgumentParser
from collections import Counter
from itertools import combinations, product
from pathlib import Path
import hashlib
import json
import shutil
import subprocess
import sys
import tempfile
from time import monotonic

HERE=Path(__file__).resolve().parent
CASE=HERE.parent
sys.path.insert(0,str(CASE))
from initial0_prefix import domains as d, strategy as s, sources, setup
from initial0_normal import verify as normal_verify
from corner_prefix import verify as early_verify
from initial0_corner_roots import verify as small_verify
from initial0_startup_small import verify as startup_verify
from three_round import verify as v


def snapshot():
    _,own=sources.checked_files();result=dict(own)
    for binding in (normal_verify.snapshot(),early_verify.snapshot()):
        for name,digest in binding.items():
            assert name not in result or result[name]==digest
            result[name]=digest
    _,small_manifest=small_verify.data.load()
    for name,meta in small_manifest['files'].items():
        key='initial0_corner_roots/'+name
        assert hashlib.sha256((CASE/key).read_bytes()).hexdigest()==meta['sha256']
        result[key]=meta['sha256']
    for name,meta in small_manifest['dependencies'].items():
        assert hashlib.sha256((CASE/name).read_bytes()).hexdigest()==meta['sha256']
        assert name not in result or result[name]==meta['sha256']
        result[name]=meta['sha256']
    for name,meta in startup_verify.file_bindings().items():
        assert name not in result or result[name]==meta['sha256']
        result[name]=meta['sha256']
    return result


def fresh_geometry():
    points=tuple(product(range(5),repeat=3));lines=set()
    for a,b in combinations(points,2):
        delta=tuple(y-x for x,y in zip(a,b))
        if any(z not in (-4,0,4) for z in delta):continue
        lines.add(frozenset(sum(w*(x+t*z//4) for w,x,z in zip((25,5,1),a,delta))
                            for t in range(5)))
    assert len(lines)==109 and lines==set(d.LINES)=={frozenset(l) for l in v.LINES}
    result=d.census()
    assert result['initial_roots']==6783 and result['canonical_roots']==6552
    assert result['reachable_x6']==260008 and len(result['forced_sixth_states'])==372
    assert s.normal.B==d.B and s.normal.C==d.C and s.normal.MAX_ROUND==10
    assert s.early.d.E6==d.EARLY and s.early.d.H==frozenset((19,24,100,120))
    # Verify every allocation bit's actual pullback, including J's inverse.
    transports=0
    for name,mapping in d.MAPS.items():
        back=d.INVERSES[name]
        assert all(back[mapping[p]]==p and mapping[back[p]]==p for p in d.BOARD)
        assert {d.image(line,back) for line in lines}==lines
        for axis in range(3):
            for p in d.BOARD:
                z=v.ORIENTED[axis][p];masks=[0]*5;masks[z%5]=1<<(z//5)
                aa,mm=s.normal.image_certificate([axis,masks],back)
                actual={q for q in d.BOARD if mm[v.ORIENTED[aa][q]%5]>>(v.ORIENTED[aa][q]//5)&1}
                assert actual=={back[p]};transports+=1
    assert transports==750
    result['allocation_singleton_pullbacks']=transports
    return result


def composition(family,geometry):
    calls=0;modes=Counter();routes=Counter();outer_children={};early_children={};normal_samples={}

    def checked(parent,p,q,child):
        nonlocal calls
        x,o=s.cells(parent['x']),s.cells(parent['o'])
        assert p in d.BOARD-x-o and type(q) is int and q in d.BOARD-x-o-{p}
        assert s.cells(child['x'])==x|{p} and s.cells(child['o'])==o|{q}
        assert len(child['x'])==len(child['o'])<=10 and not d.won(x|{p})
        if child['mode']=='handoff':v.check_cert(set(child['x']),set(child['o']),child['certificate'])
        elif child['mode']=='OWIN':assert d.won(s.cells(child['o']))
        elif child['mode']=='DRAW':
            assert s.cells(child['x'])|s.cells(child['o'])==d.BOARD and not d.won(s.cells(child['o']))
        else:
            assert child['mode'] in {'prefix','sixth','normal_seventh','outer_seventh','forced_seventh',
                'normal_delegate','early_delegate','outer_delegate','small_delegate','startup_delegate'}
            assert not d.won(s.cells(child['o']))
        calls+=1;modes[child['mode']]+=1
        return child

    def canonical(parent,p):
        q,child=s.canonical_advance(parent,p,family)
        return q,checked(parent,p,q,child)

    def physical(parent,p):
        q,child=s.advance(parent,p,family)
        return q,checked(parent,p,q,child)

    for record in geometry['forced_sixth_states']:
        x=s.cells(record['x6']);h=record['hole'];o=d.O5|{h}
        assert d.holes(x,d.O5)=={h} and d.max_live(x,o)<=2
        mode='normal_seventh' if h==124 else 'forced_seventh'
        parent=s.state(mode,x,o,hole=h)
        for xp in d.BOARD-x-o:
            q,child=canonical(parent,xp);xx=x|{xp}
            if h==124:
                routes['already_normal']+=1
                assert child['mode'] in ('normal_delegate','handoff','OWIN','DRAW')
            else:
                expected,route=d.forced_route(xx,h);routes[route]+=1
                if expected is not None:assert q==expected
                if route=='normal_blocked':
                    assert d.holes(xx,d.C)=={h} and s.cells(child['o'])==d.C|{h}
                elif route in ('outer_direct','outer_commuted'):
                    assert child['mode'] in ('handoff','outer_delegate')
                    if route=='outer_direct':assert o==d.OUTER
                    else:assert d.holes(xx,d.OUTER)=={h} and s.cells(child['o'])==d.OUTER|{h}
                else:
                    assert route=='both_corner_commuted' and q==31 and child['mode']=='early_delegate'
                    assert s.cells(child['o'])==d.EARLY|{h}
            key=(tuple(child['x']),tuple(child['o']))
            if child['mode']=='outer_delegate':outer_children[key]=child
            if child['mode']=='early_delegate':early_children[key]=child
            if child['mode']=='normal_delegate':normal_samples.setdefault(child['delegate']['mode'],child)
    assert sum(routes.values())==372*113==42036
    assert routes['already_normal']==226 and len(early_children)==9
    expected_routes=dict(geometry['forced_x7_routes']);expected_routes['already_normal']=226
    assert dict(routes)==expected_routes

    # The O6/O7 exchanges adopt the exact same actual seventh position.
    # Exercise every next choice on all nontrivial adopted outer children.
    outer_responses=0;outer_later={}
    for parent in outer_children.values():
        x,o=s.cells(parent['x']),s.cells(parent['o'])
        for xp in d.BOARD-x-o:
            _,child=canonical(parent,xp)
            assert len(child['o'])==8
            if child['mode']=='outer_delegate':
                assert child['delegate']['kind']=='shared_late'
                outer_later[tuple(child['x']),tuple(child['o'])]=child
            else:assert child['mode']=='handoff'
            outer_responses+=1
    assert outer_responses==111*len(outer_children)
    outer_ninth_responses=0
    for parent in outer_later.values():
        for xp in d.BOARD-s.cells(parent['x'])-s.cells(parent['o']):
            _,child=canonical(parent,xp)
            assert child['mode']=='handoff' and len(child['o'])==9
            outer_ninth_responses+=1
    assert outer_ninth_responses==109*len(outer_later)
    early_responses=0
    for parent in early_children.values():
        for xp in d.BOARD-s.cells(parent['x'])-s.cells(parent['o']):
            _,child=canonical(parent,xp);early_responses+=1
            if child['mode']=='early_delegate':
                delegate=child['delegate']
                assert delegate['mode']=='later_table'
                table=family.early.later[delegate['label']]
                assert table.before==s.cells(child['o']) and table.base<=s.cells(child['x'])
                assert len(s.cells(child['x'])-table.base)==table.degree-1
            else:assert child['mode'] in ('handoff','OWIN')
    assert early_responses==999

    # Every delegated normal mode is an exact state in its completed source.
    # The source supplies the universal continuation; these calls check the
    # wrapper's live transition and certificate pullback for every X8 choice.
    normal_responses=0
    for parent in normal_samples.values():
        for xp in d.BOARD-s.cells(parent['x'])-s.cells(parent['o']):
            _,child=canonical(parent,xp);normal_responses+=1
            if child['mode']=='normal_delegate':
                inner=child['delegate']
                assert s.cells(inner['x'])==s.cells(child['x']) and s.cells(inner['o'])==s.cells(child['o'])

    # Replay all four physical singleton-source paths, retaining one copy of
    # each actual later book root so different move orders do not duplicate it.
    small_histories=0;small_later={}
    for root in sorted(d.SMALL|{d.STARTUP},key=lambda x:tuple(sorted(x))):
        q5,node5=s.start(root,family)
        assert s.cells(node5['x'])==root and s.cells(node5['o'])==d.K|{q5}
        for p6 in d.BOARD-root-d.K-{q5}:
            _,node6=physical(node5,p6)
            for p7 in d.BOARD-s.cells(node6['x'])-s.cells(node6['o']):
                _,child=physical(node6,p7);small_histories+=1
                if child['mode'] in ('small_delegate','startup_delegate'):
                    small_later[tuple(child['x']),tuple(child['o'])]=child
                else:assert child['mode'] in ('handoff','OWIN')
    assert small_histories==4*115*113==51980
    small_responses=0
    for parent in small_later.values():
        for xp in d.BOARD-s.cells(parent['x'])-s.cells(parent['o']):
            _,child=physical(parent,xp)
            assert child['mode'] in ('handoff','OWIN') and len(child['o'])==8
            small_responses+=1
    assert small_responses==111*len(small_later)

    # Genuine physical G and non-involutive J paths into the new source.
    physical_outer=0;physical_outer_later={}
    for name in ('G','J'):
        root=next(x for x in sorted(d.roots(),key=lambda x:tuple(sorted(x))) if d.normalize(x)[0]==name)
        q5,node5=s.start(root,family)
        _,node6=physical(node5,d.INVERSES[name][124])
        assert node6['canonical']['mode']=='outer_seventh'
        for p in d.BOARD-s.cells(node6['x'])-s.cells(node6['o']):
            _,child=physical(node6,p);physical_outer+=1
            if child['mode']=='prefix':
                assert child['canonical']['mode']=='outer_delegate'
                for z in d.BOARD-s.cells(child['x'])-s.cells(child['o']):
                    _,leaf=physical(child,z)
                    assert len(leaf['o'])==8
                    if leaf['mode']=='prefix':
                        assert leaf['canonical']['mode']=='outer_delegate'
                        assert leaf['canonical']['delegate']['kind']=='shared_late'
                        physical_outer_later[name,tuple(leaf['x']),tuple(leaf['o'])]=leaf
                    else:assert leaf['mode']=='handoff'
    assert physical_outer==226
    physical_outer_ninth=0
    for parent in physical_outer_later.values():
        for xp in d.BOARD-s.cells(parent['x'])-s.cells(parent['o']):
            _,leaf=physical(parent,xp)
            assert leaf['mode']=='handoff' and len(leaf['o'])==9
            physical_outer_ninth+=1
    assert physical_outer_ninth==109*len(physical_outer_later)
    return {'forced_seventh_histories':42036,'forced_routes':dict(routes),
            'adopted_outer_book_roots':len(outer_children),'adopted_outer_actual_replies':outer_responses,
            'adopted_outer_ninth_roots':len(outer_later),'adopted_outer_ninth_replies':outer_ninth_responses,
            'both_corner_roots':9,'both_corner_actual_replies':early_responses,
            'normal_delegate_modes':sorted(normal_samples),'normal_actual_replies':normal_responses,
            'small_physical_histories':small_histories,'small_later_roots':len(small_later),
            'small_actual_eighth_replies':small_responses,'physical_outer_calls':physical_outer,
            'physical_outer_ninth_replies':physical_outer_ninth,
            'actual_calls':calls,'actual_modes':dict(modes),'maximum_round':10}


def full_startup_copy():
    """Run its unchanged gate without rewriting its frozen receipt file."""
    expected=startup_verify.file_bindings()
    with tempfile.TemporaryDirectory(prefix='initial0-startup-premise-') as folder:
        copied=Path(folder);package=copied/'initial0_startup_small';package.mkdir()
        for relative in expected:
            first=relative.split('/')[0]
            if first=='initial0_startup_small':
                destination=copied/relative;destination.parent.mkdir(exist_ok=True)
                shutil.copyfile(CASE/relative,destination)
                assert hashlib.sha256(destination.read_bytes()).hexdigest()==expected[relative]['sha256']
            elif not (copied/first).exists():
                (copied/first).symlink_to(CASE/first,target_is_directory=True)
        subprocess.run([sys.executable,'-B',str(package/'verify.py')],check=True)
        report=json.loads((package/'verified.json').read_text())
        assert report['complete'] and report['maximum_round']==8
        assert startup_verify.file_bindings()==expected
        return report


def replay(*,compiler='c++',full_sources=False,composition_only=False,geometry_only=False,report=None):
    begun=monotonic()
    if geometry_only:
        result={'complete':False,'geometry_only':True,'geometry':fresh_geometry()}
    else:
        before=snapshot()
        dependencies=None
        if full_sources and not composition_only:
            dependencies={
                'initial0_normal':normal_verify.replay(compiler=compiler),
                'corner_prefix':early_verify.replay(compiler=compiler),
                'initial0_corner_roots':small_verify.run(compiler),
                'initial0_startup_small':full_startup_copy(),
            }
            assert all(item['complete'] for item in dependencies.values())
        family=s.Family()
        geometry=fresh_geometry()
        setup_report=setup.run()
        with small_verify.bounded_runtime():
            source_report=sources.verify_sources(family.outer,compiler,replay=not composition_only)
            routing=composition(family,geometry)
        assert snapshot()==before,'A package or named premise changed during the gate.'
        result={'complete':not composition_only,'new_source_full_replay':not composition_only,
                'published_sources_are_explicit_pinned_premises':True,
                'full_published_source_replay':bool(full_sources and not composition_only),
                'dependency_reports':dependencies,'source':source_report,'geometry':geometry,
                'actual_setup':setup_report,'actual_composition':routing,
                'initial_roots':6783,'maximum_round':10,'source_and_code_hashes':before,
                'empty_board_claim':False,'Lean_policy_bridge_claim':False}
    result['seconds']=round(monotonic()-begun,3)
    if report is not None:Path(report).write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:value for k,value in result.items() if k not in ('source_and_code_hashes','dependency_reports')},indent=2),flush=True)
    if result['complete']:print('VERIFIED all6,783 stated initially-owned0 fifth roots byO10.',flush=True)
    else:print('PARTIAL geometry/composition check; no complete-prefix claim.',flush=True)
    return result


if __name__=='__main__':
    parser=ArgumentParser(description=__doc__)
    parser.add_argument('--compiler',default='c++')
    parser.add_argument('--full-sources',action='store_true')
    modes=parser.add_mutually_exclusive_group()
    modes.add_argument('--composition-only',action='store_true')
    modes.add_argument('--geometry-only',action='store_true')
    parser.add_argument('--report',type=Path)
    args=parser.parse_args()
    replay(compiler=args.compiler,full_sources=args.full_sources,
           composition_only=args.composition_only,geometry_only=args.geometry_only,report=args.report)
