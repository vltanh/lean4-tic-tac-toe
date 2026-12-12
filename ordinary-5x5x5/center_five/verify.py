"""Independently replay the complete ordinary center-five defense."""
import array
import gc
import hashlib
import json
from math import comb
from pathlib import Path
import shutil
import subprocess
import sys
import tarfile
import tempfile
import time

HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent))
from bulk_verify.verify import (require,unique_object,reject_constant,load_table,
                               write_normalized)
import three_round.verify as v
from center_five.domains import X5,O5,FRAMES,TABLES,check_domains
from center_five.routing import run,check_helper38

PART_BYTES=3000000


def read_json(path):
    with path.open() as source:
        return json.load(source,object_pairs_hook=unique_object,parse_constant=reject_constant)


def check_manifest():
    data=read_json(HERE/'manifest.json')
    require(set(data)=={'format','base_x','base_o','max_round','table_entries',
                       'late_books','pending_tables','archive','files'},'Wrong manifest schema')
    require(data['format']=='five-cube-center-five-v1' and data['base_x']==sorted(X5) and
            data['base_o']==sorted(O5) and data['max_round']==10 and
            data['table_entries']==696080 and data['late_books']==1647,'Wrong theorem scope')
    require(data['pending_tables']==[],
            'Incomplete staging package; pending tables:'+str(data['pending_tables']))
    archive=data['archive']
    require(set(archive)=={'bytes','sha256','ordered_parts'} and
            type(archive['bytes'])is int and archive['bytes']>0,'Invalid archive metadata')
    total=archive['bytes']
    names=['tables.tar.gz'] if total<=PART_BYTES else \
        [f'tables.tar.gz.part{i:02d}' for i in range((total+PART_BYTES-1)//PART_BYTES)]
    require(archive['ordered_parts']==names,'Wrong archive part order')
    expected={'README.md','domains.py','routing.py','verify.py','bulk_mixed.cpp'}|set(names)
    require(set(data['files'])==expected,'Wrong package file list')
    for name,row in data['files'].items():
        raw=(HERE/name).read_bytes()
        require(set(row)=={'bytes','sha256'} and len(raw)==row['bytes'] and
                hashlib.sha256(raw).hexdigest()==row['sha256'],'File mismatch:'+name)
        if name in names:
            require(len(raw)==min(PART_BYTES,total-PART_BYTES*names.index(name)),
                    'Wrong archive part size:'+name)
    return data


def join_archive(directory,manifest):
    path=directory/'tables.tar.gz';digest=hashlib.sha256();total=0
    with path.open('wb') as target:
        for name in manifest['archive']['ordered_parts']:
            with (HERE/name).open('rb') as source:
                while chunk:=source.read(1<<20):
                    target.write(chunk);digest.update(chunk);total+=len(chunk)
    require(total==manifest['archive']['bytes'] and
            digest.hexdigest()==manifest['archive']['sha256'],'Joined archive mismatch')
    return path


def decode(variables,degree,index):
    points=[];upper=len(variables)-1
    for k in range(degree,0,-1):
        while comb(upper,k)>index:upper-=1
        points.append(variables[upper]);index-=comb(upper,k);upper-=1
    require(index==0,'Bad colex index')
    return set(points)


def clear_memos():
    v.cache.clear();v.verified_nodes.clear();v.local_setup.cache_clear();gc.collect()


def replay_table(directory,name,spec,executable):
    base,before,degree,total,direct,late_count,bound=spec
    table,n=load_table(directory/(name+'.json'))
    require(table['base_x']==sorted(base) and table['base_o']==sorted(before) and
            table['degree']==degree and n==total and table['covered']==direct,'Wrong domain:'+name)
    cv=array.array('I',(directory/(name+'.coverage')).read_bytes())
    if sys.byteorder!='little':cv.byteswap()
    require(cv.itemsize==4 and len(cv)==total,'Wrong coverage length:'+name)
    deferred={str(i) for i,t in enumerate(cv) if t==0xfffffffe}
    require(len(deferred)==late_count and all(t==0xfffffffe or 1<=t<=len(table['supports'])
            for t in cv),'Wrong direct/deferred domain:'+name)
    later=read_json(directory/(name+'-late.json'))
    require(set(later)==deferred,'Wrong late-book keys:'+name)
    normalized=directory/'normalized.txt';binary=directory/'coverage.bin'
    write_normalized(table,normalized)
    (binary).write_bytes((directory/(name+'.coverage')).read_bytes())
    subprocess.run([str(executable),str(normalized),str(binary)],check=True)
    clear_memos();v.nodes=v.terminals=v.max_round=0
    for done,(key,row) in enumerate(later.items(),1):
        index=int(key);require(str(index)==key and 0<=index<total,'Invalid late index')
        x=base|decode(table['variables'],degree,index)
        require(type(row['index'])is int and row['index']==index and row['x']==sorted(x) and
                row['o']==sorted(before) and row['unknown']==[] and not v.won(x),
                'Wrong late state:'+name)
        reply=row['reply'];require(type(reply)is int and reply in v.BOARD-x-before,
                                  'Illegal late reply:'+name)
        require(isinstance(row['certificate'],dict),'Expected complete response book:'+name)
        v.verify_node(row['certificate'],(x,before|{reply}))
        if done%100==0:
            clear_memos();print('LATE REPLAY',name,done,'/',late_count,flush=True)
    require(v.max_round<=bound,'Exceeded ordinary round bound:'+name)
    maximum=max(len(before)+1,v.max_round)
    print('VERIFIED TABLE',name,total,'parents;',direct,'direct;',late_count,
          'complete later books; maximum round',maximum,flush=True)
    result=total,direct,late_count,maximum
    clear_memos()
    return result


def main():
    require(__debug__,'Run with Python assertions enabled')
    started=time.monotonic();manifest=check_manifest();check_domains()
    members={name+suffix for name in TABLES for suffix in ('.json','.coverage','-late.json')}
    members.add('guard31_93.json')
    with tempfile.TemporaryDirectory(prefix='center-five-replay-') as temporary:
        directory=Path(temporary);archive_path=join_archive(directory,manifest)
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
        results=[replay_table(directory,name,spec,executable) for name,spec in TABLES.items()]
        require(sum(r[0] for r in results)==696080 and sum(r[1] for r in results)==694433 and
                sum(r[2] for r in results)==1647,'Wrong aggregate table domain')
        node=read_json(directory/'guard31_93.json');x,o=FRAMES['31_93']
        clear_memos();v.nodes=v.terminals=v.max_round=0
        v.verify_node(node,(set(x),set(o)))
        require(v.nodes==3 and v.terminals==321 and v.max_round==10,
                'Wrong 31/93 guard domain or bound')
        print('VERIFIED 31/93 guard:109 X9 replies,321 terminal replies,maxround10',flush=True)
        clear_memos()
        helper=check_helper38();outer=run()
        require(helper=={63:6105,13:110,88:1} and outer['x6_choices']==115 and
                outer['x6_x7_histories']==12995 and outer['total_terminal_prefixes']==25425,
                'Wrong opening routing scope')
    print('VERIFIED ordinary center-five nonlosing strategy from X5={14,29,62,98,113},'
          ' O5={4,41,72,81,112}; all 115 X6 choices; maximum round 10; seconds',
          round(time.monotonic()-started,2),flush=True)


if __name__=='__main__':main()
