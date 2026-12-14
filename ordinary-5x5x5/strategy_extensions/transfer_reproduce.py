"""Rebuild the frozen incomplete fixed-32 coverage experiment from supports.

Requires only Python's standard library, a C++20 compiler, and the support
inputs already in the repository. Generated domains and binaries live in a
temporary directory. The checked result is an exact 59,194-position gap;
this script is not a proof of a complete defensive strategy.
"""
from pathlib import Path
import argparse
import gc
import gzip
import hashlib
import json
import resource
import subprocess
import sys
import tempfile
import time

if not __debug__:
    raise SystemExit('Run this verifier with Python assertions enabled.')

HERE=Path(__file__).resolve().parent
ROOT=HERE.parent
sys.path.insert(0,str(ROOT))
from four_round.verify import BOARD,LINES,defender
from three_round.verify import local_setup
from transfer_zdd import prepare

BASE={1,32,93,120}
O7={0,4,31,33,62,91,124}
MEMORY=512*1024*1024


def load_json(path):
    opener=gzip.open if path.suffix=='.gz' else open
    with opener(path,'rt',encoding='utf-8') as source:
        return json.load(source)


def require_hash(path,expected):
    actual=hashlib.sha256(path.read_bytes()).hexdigest()
    assert actual==expected,f'Hash mismatch: {path.name}: {actual}'


def repair_rows():
    data=load_json(HERE/'transfer_repair_supports.json')
    assert data['format']=='five-cube-transfer-repair-supports-v1'
    rows=data['supports']
    assert isinstance(rows,list) and len(rows)==13
    forced=load_json(HERE/'transfer_forced57_complete.json')
    assert forced['final_o8']==sorted(O7|{57})
    axis,masks=forced['exception']['certificate']
    rows.append([forced['final_o8'],axis,masks])
    assert len(forced['supports'])==20
    for row in forced['supports']:
        axis,masks=row['certificate'];rows.append([forced['final_o8'],axis,masks])
    assert len(rows)==34
    return rows


def regenerate(rows,name,binary,directory,expected,pretty=False,validate_local=True):
    normalized=directory/(name+'.input')
    with normalized.open('w',encoding='ascii') as output:
        print('TRANSFER-POOL-V1',32,len(rows),file=output)
        for i,row in enumerate(rows):
            assert isinstance(row,list) and len(row)==3
            o,axis,masks=row
            assert isinstance(o,list) and o==sorted(set(o)) and len(o)==8
            assert all(type(p) is int and p in BOARD for p in o)
            assert O7<=set(o) and len(set(o)-O7)==1
            assert type(axis) is int and axis in (0,1,2)
            assert isinstance(masks,list) and len(masks)==5
            assert all(type(m) is int and 0<=m<1<<25 for m in masks)
            print(i,len(o),*o,axis,*masks,file=output)
    path=directory/name
    with path.open('w',encoding='ascii') as output:
        subprocess.run([str(binary),str(normalized)],stdout=output,check=True)
    domains=[json.loads(line) for line in path.read_text().splitlines()]
    if pretty:
        path.write_text(''.join(json.dumps(row)+'\n' for row in domains))
    require_hash(path,expected['sha256'])
    assert path.stat().st_size==expected['bytes']
    if validate_local:
        for i,domain in enumerate(domains,1):
            o,axis,masks=rows[domain['row']];o=frozenset(o)
            assert not o&BASE
            local,_=local_setup(o,axis,tuple(masks))
            assert not local&(BASE|o)
            if i%2000==0:
                local_setup.cache_clear();defender.cache_clear();gc.collect()
        local_setup.cache_clear();defender.cache_clear();gc.collect()
    print('REGENERATED',name,len(domains),'domains; exact hash matched',flush=True)
    return path,len(domains)


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--normal-expansion',type=Path,default=ROOT/'normal_expansion',
                        help='Directory containing pair_1_121.json.gz and pair_1_122.json.gz.')
    parser.add_argument('--domains-only',action='store_true',
                        help='Recheck support games and all domain hashes, without the ZDD phase.')
    parser.add_argument('--report',type=Path)
    args=parser.parse_args()
    resource.setrlimit(resource.RLIMIT_AS,(MEMORY,MEMORY))
    manifest=load_json(HERE/'transfer_zdd_32_expanded_manifest.json')
    expected={row['file']:row for row in manifest['files']}
    inputs={row['file']:row for row in manifest['reproduction_inputs']}
    source_paths=[ROOT/'normal_eight/table.json.gz',
                  args.normal_expansion/'pair_1_121.json.gz',
                  args.normal_expansion/'pair_1_122.json.gz']
    logical=['normal_eight/table.json.gz','normal_expansion/pair_1_121.json.gz',
             'normal_expansion/pair_1_122.json.gz']
    for name,path in zip(logical,source_paths):require_hash(path,inputs[name]['sha256'])
    for name in ('transfer_repair_supports.json','transfer_forced57_complete.json'):
        require_hash(HERE/name,inputs['strategy_extensions/'+name]['sha256'])
    started=time.monotonic()
    with tempfile.TemporaryDirectory(prefix='fivecube-transfer-reproduce-') as tmp:
        directory=Path(tmp);pool_binary=directory/'pool';zdd_binary=directory/'zdd'
        subprocess.run(['c++','-O3','-std=c++20',str(HERE/'transfer_pool.cpp'),
                        '-o',str(pool_binary)],check=True)
        paths=[];count=0
        data=load_json(source_paths[0])
        assert data['base_x']==[1,57,93,120] and data['base_o']==sorted(O7)
        assert len(data['supports'])==39966
        name='transfer_pool_32.jsonl'
        path,n=regenerate(data['supports'],name,pool_binary,directory,expected[name])
        paths.append(path);count+=n;del data;gc.collect()
        name='transfer_repairs_32_domains.jsonl'
        path,n=regenerate(repair_rows(),name,pool_binary,directory,expected[name],pretty=True)
        paths.append(path);count+=n
        for variant,source,rows_count in zip((121,122),source_paths[1:],(44054,39612)):
            data=load_json(source)
            assert data['base_x']==[1,93,120,variant] and data['base_o']==sorted(O7)
            assert len(data['supports'])==rows_count
            name=f'transfer_from_{variant}_to_32.jsonl'
            path,n=regenerate(data['supports'],name,pool_binary,directory,expected[name])
            paths.append(path);count+=n;del data;gc.collect()
        assert count==55584==manifest['domains']
        if args.domains_only:
            print('VERIFIED all 55,584 regenerated domains and local games; ZDD phase skipped.',flush=True)
            return
        subprocess.run(['c++','-O3','-std=c++20',str(HERE/'transfer_zdd.cpp'),
                        '-o',str(zdd_binary)],check=True)
        subprocess.run([str(zdd_binary),'--selftest'],check=True)
        stream=directory/'coverage.input'
        _,domains,wins=prepare(32,paths,stream)
        result=subprocess.run([str(zdd_binary),str(stream),'2000000'],
                              text=True,stdout=subprocess.PIPE,check=True)
        report=json.loads(result.stdout)
        assert report['status']=='uncovered'
        assert report['initial']==6672864 and report['remaining']==59194
        assert report['processed']==report['domains']==55584
        assert report['peak_nodes']<=2000000
        for witness in report['witnesses']:
            chosen=set(witness);assert len(chosen)==4
            assert not any(set(win)<=chosen for win in wins)
            assert not any(chosen<=set(row['allowed']) and
                           all(len(chosen&set(cells))<=q for q,cells in row['cuts'])
                           for row in domains)
        report['total_seconds']=time.monotonic()-started
        if args.report:args.report.write_text(json.dumps(report,indent=2)+'\n')
        print('VERIFIED exact incomplete fixed-32 coverage: 6,613,670 covered, '
              '59,194 uncovered nonwinning positions.',flush=True)


if __name__=='__main__':main()
