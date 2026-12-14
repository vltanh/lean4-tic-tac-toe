"""Independent domain and complete finite-book replay for four fifth roots."""
if not __debug__:raise RuntimeError('Assertions are required.')
from collections import Counter
from pathlib import Path
import hashlib,json,time
from seven_fifth_roots import outer as s, data
from seven_fifth_roots.row_verify import fresh_lines
from corner_normal.tables import bounded_runtime
from three_round import verify as v
HERE=Path(__file__).resolve().parent

def run():
    started=time.monotonic();lines=fresh_lines();assert lines=={frozenset(l) for l in v.LINES}
    counts=Counter();roots=[];fixtures={}
    for motion,g in enumerate(s.MAPS):
        assert set(g)==s.BOARD and all(g[g[p]]==p for p in s.BOARD)
        assert {s.image(line,g) for line in lines}==lines and s.image(s.K,g)==s.K
        for m,f in s.BASES.items():
            root=s.image(f,g);roots.append(sorted(root))
            assert all(len(line&root)<=2 for line in lines if not line&(s.K|{0}))
            for a in sorted(s.BOARD-root-(s.K|{0})):
                x6=root|{a};assert not v.won(set(x6))
                assert all(len(line&x6)<=3 for line in lines if not line&(s.K|{0}))
                q6=g[24] if a==124 else 124;o6=s.K|{0,q6}
                for b in sorted(s.BOARD-x6-o6):
                    x7=x6|{b};assert not v.won(set(x7))
                    if a==124:
                        canonical=s.image(x7,g)
                        assert f|{124}<=canonical and not canonical&(s.K|{0,24})
                        counts['book']+=1
                    else:
                        assert o6==s.C
                        canonical=s.image(x7,g);assert s.normal.d.position(canonical)==canonical
                        route,h=s.normal.d.classify(canonical)
                        counts['normal']+=1
                        fixtures.setdefault((m,motion,route),(root,a,b))
    assert len(roots)==4 and sum(counts.values())==4*115*113==51980
    assert counts=={'book':452,'normal':51528}
    print('GEOMETRY',dict(counts),'fixtures',len(fixtures),flush=True)
    proof={};interfaces=0
    with bounded_runtime():
        family=s.Family()
        for marker,book in family.books.items():
            v.cache.clear();v.verified_nodes.clear();v.max_round=0
            v.verify_node(book,(set(book['x']),set(book['o'])))
            assert v.max_round==7
            name='outer'+str(marker)+'_book.json';proof[name]=data.book_hash('outer'+str(marker))
        for m,f in s.BASES.items():
            for motion,g in enumerate(s.MAPS):
                root=s.image(f,g);q5,n5=s.fifth(root);q6,n6=s.advance(n5,124,family)
                assert q5==0 and q6==g[24]
                for b in sorted(s.BOARD-root-{124}-(s.K|{0,q6})):
                    q7,n7=s.advance(n6,b,family);interfaces+=1
                    assert s.actual_state(n7)==(root|{124,b},s.K|{0,q6,q7})
                    assert n7['mode'] in ('handoff','OWIN')
        for (m,motion,route),(root,a,b) in sorted(fixtures.items()):
            q5,n5=s.fifth(root);q6,n6=s.advance(n5,a,family);q7,n7=s.advance(n6,b,family);interfaces+=1
            assert q5==0 and q6==124
            assert s.actual_state(n7)==(root|{a,b},s.K|{0,124,q7})
            assert len(n7['o'])==7
            print('SOURCE_INTERFACE',m,motion,route,flush=True)
    sources={}
    # Bind the exact published composition and all package manifests it names.
    for package in ('normal_six','normal_universal','normal_companion','normal_seventh','inner_seventh','both_inner','endpoint93','clean_forced_companions','nonstar_companions'):
        directory=s.CASE/package
        for path in sorted(directory.glob('*.py')):
            sources[str(path.relative_to(s.CASE))]=hashlib.sha256(path.read_bytes()).hexdigest()
        manifest=directory/'manifest.json'
        if manifest.exists():sources[str(manifest.relative_to(s.CASE))]=hashlib.sha256(manifest.read_bytes()).hexdigest()
    return {'complete':True,'x5_roots':roots,'o4':sorted(s.K),'o5':0,'maximum_round':10,'prefix_histories':51980,'routing_counts':dict(counts),'complete_new_h7_replies':226,'physical_book_replays':452,'actual_interface_calls':interfaces,'source_routes':sorted({key[2] for key in fixtures}),'published_source_coverage_repeated':False,'new_book_hashes':proof,'published_source_hashes':sources,'seconds':round(time.monotonic()-started,3)}

