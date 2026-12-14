"""Independently replay the broad early-X91 ordinary strategy."""
from itertools import combinations
from math import comb
from pathlib import Path
import array
import gc
import hashlib
import json
import shutil
import subprocess
import sys
import tarfile
import tempfile
import time

HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent))
from bulk_verify.verify import (require,unique_object,reject_constant,load_table,
                               write_normalized,copy_coverage)
from three_round import verify as v
from early91.domains import domains,commutation_exceptions
from early91.routing import check_cores,check_prefix

MEMO_NODES=0
ARCHIVE_BYTES=37646038
ARCHIVE_SHA256='7c0ce351af2396c563b9117e83f0cfb0d724d84174c7b4fe2e02e6b25ddc105c'
PART_BYTES=3000000
PART_NAMES=[f'tables.tar.gz.part{i:02d}' for i in range(13)]


def release_memos(force=False):
    global MEMO_NODES
    if force or v.nodes-MEMO_NODES>=100:
        v.cache.clear();v.verified_nodes.clear();v.local_setup.cache_clear()
        MEMO_NODES=v.nodes
        gc.collect()


def read_json(path):
    with path.open() as stream:
        return json.load(stream,object_pairs_hook=unique_object,
                         parse_constant=reject_constant)


def check_manifest():
    manifest=read_json(HERE/'manifest.json')
    require(set(manifest)=={'format','roots','max_round','table_entries',
                           'nonwinning_entries','files','archive'},
            'Wrong manifest schema')
    require(manifest['format']=='five-cube-early-91-v1' and manifest['roots']==118 and
            manifest['max_round']==10 and manifest['table_entries']==21271115 and
            manifest['nonwinning_entries']==21271078,'Wrong theorem scope')
    archive=manifest['archive']
    require(set(archive)=={'bytes','sha256','ordered_parts'} and
            archive['bytes']==ARCHIVE_BYTES and archive['sha256']==ARCHIVE_SHA256 and
            archive['ordered_parts']==PART_NAMES,'Wrong archive metadata')
    expected={'README.md','domains.py','routing.py','verify.py','bulk_mixed.cpp'}|set(PART_NAMES)
    require(set(manifest['files'])==expected,'Wrong package file list')
    for name,meta in manifest['files'].items():
        raw=(HERE/name).read_bytes()
        require(set(meta)=={'bytes','sha256'} and len(raw)==meta['bytes'] and
                hashlib.sha256(raw).hexdigest()==meta['sha256'],'File mismatch:'+name)
        if name in PART_NAMES:
            index=PART_NAMES.index(name)
            require(len(raw)==min(PART_BYTES,ARCHIVE_BYTES-index*PART_BYTES),
                    'Wrong archive part size:'+name)
    return manifest


def join_archive(directory,manifest):
    destination=directory/'tables.tar.gz';digest=hashlib.sha256();total=0
    with destination.open('wb') as target:
        for name in manifest['archive']['ordered_parts']:
            with (HERE/name).open('rb') as source:
                while chunk:=source.read(1<<20):
                    target.write(chunk);digest.update(chunk);total+=len(chunk)
    require(total==ARCHIVE_BYTES and digest.hexdigest()==ARCHIVE_SHA256,
            'Reassembled archive does not match the frozen proof bytes')
    return destination


def decode(variables,degree,index):
    result=[];upper=len(variables)-1
    for r in range(degree,0,-1):
        while comb(upper,r)>index:upper-=1
        result.append(variables[upper]);index-=comb(upper,r);upper-=1
    require(index==0,'Invalid colex index')
    return set(result)


def replay_table(directory,name,spec,executable):
    path=directory/(name+'.json');data,total=load_table(path)
    x,o=map(set,spec);degree=8-len(x);variables=sorted(v.BOARD-x-o)
    require(data['base_x']==sorted(x) and data['base_o']==sorted(o) and
            len(o)==7 and data['degree']==degree and
            data['variables']==variables and total==comb(len(variables),degree),
            'Wrong table domain:'+name)
    cv=array.array('I');cv.frombytes((directory/(name+'.coverage')).read_bytes())
    if sys.byteorder!='little':cv.byteswap()
    require(len(cv)==total,'Wrong table length:'+name)
    late=read_json(directory/(name+'-late.json'))
    deferred={str(i) for i,t in enumerate(cv) if t==0xfffffffe}
    require(set(late)==deferred,'Wrong deferred continuation domain:'+name)
    rank={p:i for i,p in enumerate(variables)};wins=set()
    for raw in v.LINES:
        line=set(raw)
        if line&o:continue
        needed=line-x
        if len(needed)>degree:continue
        for extra in combinations(sorted(set(variables)-needed),degree-len(needed)):
            wins.add(sum(comb(rank[p],j) for j,p in enumerate(sorted(needed|set(extra)),1)))
    require({i for i,t in enumerate(cv) if t==0xffffffff}==wins,
            'Wrong X-win exclusions:'+name)
    require(data['covered']==total-len(wins)-len(late),
            'Wrong direct coverage count:'+name)
    normalized=directory/'normalized.txt';binary=directory/'coverage.bin'
    write_normalized(data,normalized)
    copy_coverage(directory/(name+'.coverage'),binary,total)
    subprocess.run([str(executable),str(normalized),str(binary)],check=True)
    for completed,(key,row) in enumerate(late.items(),1):
        index=int(key)
        require(str(index)==key and 0<=index<total,'Invalid late key')
        xx=x|decode(variables,degree,index)
        require(v.cells(row['x'])==xx and v.cells(row['o'])==o and
                row.get('unknown',[])==[] and not v.won(xx),'Wrong late state')
        q=row['reply'];require(type(q)is int and q in v.BOARD-xx-o,'Illegal late reply')
        certificate=row['certificate']
        require(isinstance(certificate,dict),'Late sentinel requires a full response book')
        v.verify_node(certificate,(xx,o|{q}))
        release_memos()
        if completed%100==0:
            print('LATE REPLAY',name,completed,'/',len(late),'complete books',flush=True)
    print('VERIFIED TABLE',name,total-len(wins),'nonwinning entries;',
          len(late),'later response books',flush=True)
    release_memos(force=True)
    return total,total-len(wins),len(late)


def main():
    require(__debug__,'Run Python with assertions enabled')
    start=time.monotonic();manifest=check_manifest()
    specs=domains();require(len(specs)==30,'Wrong table count')
    members={name+suffix for name in specs for suffix in ('.json','.coverage','-late.json')}
    members.add('commutation_books.json')
    with tempfile.TemporaryDirectory(prefix='early-91-independent-') as temp:
        directory=Path(temp)
        archive_path=join_archive(directory,manifest)
        with tarfile.open(archive_path,'r:gz') as archive:
            actual=archive.getmembers()
            require(len(actual)==len(members) and {r.name for r in actual}==members,
                    'Wrong or duplicate archive members')
            for member in actual:
                require(member.isfile() and '/' not in member.name and '\\' not in member.name,
                        'Invalid archive member')
                with archive.extractfile(member) as source:
                    with (directory/member.name).open('wb') as target:shutil.copyfileobj(source,target)
        executable=directory/'check'
        subprocess.run(['c++','-O3','-std=c++20',str(HERE/'bulk_mixed.cpp'),
                        '-o',str(executable)],check=True)
        totals=[replay_table(directory,name,spec,executable) for name,spec in specs.items()]
        require(sum(t[0] for t in totals)==21271115 and
                sum(t[1] for t in totals)==21271078,'Wrong aggregate table domain')
        cases=commutation_exceptions();books=read_json(directory/'commutation_books.json')
        require(set(books)==set(cases) and len(books)==147,'Wrong commutation domain')
        for completed,(key,expected) in enumerate(cases.items(),1):
            row=books[key];x,o=v.cells(expected['x7']),v.cells(expected['o6'])
            require(row['core']==expected['core'] and v.cells(row['x'])==x and
                    v.cells(row['o'])==o and row['reply']==expected['forced'] and
                    row.get('unknown',[])==[],'Wrong commutation response')
            v.verify_node(row['certificate'],(x,o|{row['reply']}))
            release_memos()
            if completed%25==0:print('COMMUTATION REPLAY',completed,'/147',flush=True)
        check_cores();counts=check_prefix()
        require(counts['post_x4_roots']==118 and
                counts['x4_x5_x6_x7_histories']==179408970,'Wrong routing domain')
        require(v.max_round<=10,'Ordinary strategy exceeds round10')
    print('VERIFIED early91 ordinary strategy:118 fourth-move choices;',
          '179408970 ordered opening histories; maximum round',v.max_round,
          '; seconds',round(time.monotonic()-start,2),flush=True)


if __name__=='__main__':main()
