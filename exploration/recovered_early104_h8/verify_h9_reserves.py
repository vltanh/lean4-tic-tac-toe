"""Fresh, standalone replay of four literal H9 reserve books.

Imports no discovery engine, source bitmap, native coverage kernel, or prior
source receipt. These four finite policies do not complete either main source.
"""
if not __debug__:
    raise RuntimeError('Assertions required.')
from itertools import combinations
from pathlib import Path
import hashlib
import json
import resource
import sys
import time
import domains as d

sys.path[:0]=[str(d.CASE),str(d.CASE/'strategy_extensions')]
from early81_guard import proof

TARGETS={63:{68209:103,132578:23},123:{115686:23,203733:103}}


def meta(path):
    b=Path(path).read_bytes();return {'bytes':len(b),'sha256':hashlib.sha256(b).hexdigest()}
def raw(value):return (json.dumps(value,sort_keys=True,separators=(',',':'))+'\n').encode()
def read(path):return json.loads(Path(path).read_text(),object_pairs_hook=proof.v.unique_object,
                               parse_constant=lambda _:(_ for _ in ()).throw(ValueError('Nonfinite JSON')))


def main():
    started=time.monotonic();coordinates=[(p//25,p//5%5,p%5) for p in range(125)];ls=set()
    for a,b in combinations(range(125),2):
        delta=tuple(coordinates[b][j]-coordinates[a][j] for j in range(3))
        if all(t in (-4,0,4) for t in delta):
            ls.add(frozenset(sum((coordinates[a][j]+k*delta[j]//4)*(25,5,1)[j]
                                for j in range(3)) for k in range(5)))
    assert len(ls)==109 and ls==set(d.LINES)==set(map(frozenset,proof.v.LINES))
    books={};paths=[Path(__file__),d.HERE/'domains.py',d.CASE/'early81_guard/proof.py']
    paths += [d.CASE/n for n in proof.SHARED]
    for ghost,targets in TARGETS.items():
        for index in targets:
            p=d.HERE/'h9'/f'ghost{ghost}_{index}'/'book.json';paths.append(p);books[ghost,index]=read(p)
    pins={str(p.relative_to(d.ROOT)):meta(p) for p in sorted(set(paths))}
    old_as=resource.getrlimit(resource.RLIMIT_AS)
    finite=[512<<20]+[v for v in old_as if v!=resource.RLIM_INFINITY]
    cap=min(finite);aliases=(proof.v.defender,proof.response.defender,proof.lift_response.defender)
    terminals=0;catalog={};records=[]
    try:
        with proof.source_runtime():
            resource.setrlimit(resource.RLIMIT_AS,(cap,old_as[1]))
            proof.v.local_setup.cache_clear()
            for ghost,targets in TARGETS.items():
                base,before,_=d.frame(ghost);catalog[str(ghost)]={}
                for index,q in targets.items():
                    x=d.decode(ghost,index);o=before|{q};node=books[ghost,index]
                    assert {next(iter(e-x)) for e in ls if not e&before and len(e&x)==4}=={q}
                    assert len(x)==len(o)==8 and not x&o and not proof.v.won(x)
                    assert node['x']==sorted(x) and node['o']==sorted(o) and node['unknown']==[]
                    children=proof.v.indexed_book(node['book']);assert set(children)==d.BOARD-x-o and len(children)==109
                    for p,(reply,cert) in children.items():
                        xx=x|{p};assert not proof.v.won(xx)
                        assert type(reply)is int and reply in d.BOARD-xx-o
                        assert isinstance(cert,list) and len(cert)==2 and type(cert[0])is int
                        assert isinstance(cert[1],list) and len(cert[1])==5
                        assert all(type(m)is int and 0<=m<1<<25 for m in cert[1])
                        proof.v.check_cert(set(xx),set(o)|{reply},cert);terminals+=1
                    catalog[str(ghost)][str(index)]={'reply':q,'node':node}
                    records.append({'ghost':ghost,'index':index,'reply':q,'children':109,'max_source_round':9})
            proof.v.local_setup.cache_clear()
    finally:
        resource.setrlimit(resource.RLIMIT_AS,old_as)
    assert aliases==(proof.v.defender,proof.response.defender,proof.lift_response.defender)
    assert resource.getrlimit(resource.RLIMIT_AS)==old_as and terminals==436
    assert {str(p.relative_to(d.ROOT)):meta(p) for p in sorted(set(paths))}==pins
    output=d.HERE/'h9/complete';output.mkdir(parents=True,exist_ok=True)
    data={'format':'EARLY104-MAIN-H8-PURE-H9-RESERVES-V1','roots':catalog}
    catalog_path=output/'catalog.json';catalog_bytes=raw(data)
    if catalog_path.exists():assert catalog_path.read_bytes()==catalog_bytes
    else:catalog_path.write_bytes(catalog_bytes)
    report={'format':'EARLY104-MAIN-H8-H9-RESERVES-VERIFIED-V1','complete_reserve_catalog':True,
            'whole_main_source_complete':False,'roots':4,'actual_H9_replies':436,
            'all_leaves_flat_pure':True,'maximum_source_round':9,'remaining_after_O8':1,
            'no_virtual_OWIN_shortcuts':True,'source_bitmap_or_discovery_imported':False,
            'actual_roots':records,'catalog':meta(catalog_path),'proof_inputs':pins}
    path=output/'verified.json';content=raw(report)
    if path.exists():assert path.read_bytes()==content
    else:path.write_bytes(content)
    print(json.dumps({'passed':True,'roots':4,'actual_H9_replies':436,
                      'seconds':time.monotonic()-started,'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
                      'report':meta(path)}))


if __name__=='__main__':main()
