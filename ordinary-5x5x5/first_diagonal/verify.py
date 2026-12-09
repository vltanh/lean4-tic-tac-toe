"""Independently replay the complete first-diagonal ordinary strategy."""
from itertools import combinations
from pathlib import Path
import gzip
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
from bulk_verify.verify import require,unique_object,reject_constant,verify_many,sorted_cells
from three_round.verify import BOARD,LINES,check_cert,won
from normal_eight.verify import main as verify_normal
from inner_diagonal.verify import main as verify_inner
from first_diagonal.domains import B,O5,F,table_domains
from first_diagonal.corner import verify as verify_corner

MAIN='body124-122-default31'


def read_json(path):
    opener=gzip.open if path.suffix=='.gz' else open
    with opener(path,'rt') as source:
        return json.load(source,object_pairs_hook=unique_object,parse_constant=reject_constant)


def check_manifest():
    d=read_json(HERE/'manifest.json')
    require(set(d)=={'format','roots','max_round','ordered_x5_x6_x7_histories','files'},
            'Incorrect manifest schema')
    require(d['format']=='five-cube-first-diagonal-v1' and d['roots']==6441 and
            d['max_round']==9 and d['ordered_x5_x6_x7_histories']==83700795,
            'Incorrect stated strategy domain')
    expected={'README.md','verify.py','domains.py','corner.py','routing.cpp',
              'main.json.gz','main.coverage.gz','small_tables.tar.gz','guards.json.gz'}
    require(set(d['files'])==expected,'Incorrect package file list')
    for name,entry in d['files'].items():
        require(set(entry)=={'bytes','sha256'},'Incorrect manifest entry')
        data=(HERE/name).read_bytes()
        require(len(data)==entry['bytes'] and hashlib.sha256(data).hexdigest()==entry['sha256'],
                'File differs from manifest: '+name)


def unpack_tables(directory,domains):
    for suffix in ('.json','.coverage'):
        with gzip.open(HERE/('main'+suffix+'.gz'),'rb') as source:
            with (directory/(MAIN+suffix)).open('wb') as target:
                shutil.copyfileobj(source,target)
    expected={name+suffix for name in domains if name!=MAIN
              for suffix in ('.json','.coverage')}
    with tarfile.open(HERE/'small_tables.tar.gz','r:gz') as archive:
        members=archive.getmembers()
        require(len(members)==len(expected) and {m.name for m in members}==expected,
                'Incomplete or duplicate small-table archive')
        for member in members:
            require(member.isfile() and '/' not in member.name and '\\' not in member.name,
                    'Invalid table archive member')
            with archive.extractfile(member) as source:
                with (directory/member.name).open('wb') as target:
                    shutil.copyfileobj(source,target)


def check_domains(directory,domains):
    for name,(x,o,degree,total,expected_wins) in domains.items():
        d=read_json(directory/(name+'.json'))
        variables=BOARD-x-o
        require(d['base_x']==sorted(x) and d['base_o']==sorted(o) and
                d['degree']==degree and d['variables']==sorted(variables),
                'Incorrect table domain: '+name)
        require(d['total']==total and d['covered']==total-expected_wins,
                'Incorrect table counts: '+name)
        wins=set()
        for raw in LINES:
            line=set(raw)
            if line&o:continue
            missing=line-x
            if len(missing)>degree:continue
            for rest in combinations(sorted(variables-missing),degree-len(missing)):
                wins.add(frozenset(missing|set(rest)))
        require(len(wins)==expected_wins,'Incorrect genuine X-win domain: '+name)


def verify_guards():
    o6=O5|{122}
    expected={}
    for raw in LINES:
        line=set(raw)
        if line&o6 or len(line&F)!=1 or 31 in line:continue
        for y in line-F:
            x=F|(line-F-{y})|{31}
            expected[(tuple(sorted(line)),y)]=(x,o6|{y})
    require(len(expected)==48,'Incorrect forced-reply guard domain')
    rows=read_json(HERE/'guards.json.gz')
    require(isinstance(rows,list) and len(rows)==48,'Incorrect guard archive size')
    seen=set()
    for row in rows:
        require(set(row)=={'line','forced_o7','x','o','reply','certificate'},
                'Incorrect guard row schema')
        line=sorted_cells(row['line'],'guard line')
        y=row['forced_o7'];key=(tuple(sorted(line)),y)
        require(type(y) is int and key in expected and key not in seen,
                'Unexpected or duplicate guard')
        seen.add(key)
        x,o=expected[key]
        require(sorted_cells(row['x'],'guard X')==x and
                sorted_cells(row['o'],'guard O')==o,'Incorrect guard occupied sets')
        q=row['reply']
        require(type(q) is int and q in BOARD-x-o and not won(x) and not won(o),
                'Invalid ordinary guard reply')
        check_cert(x,o|{q},row['certificate'])
    require(seen==set(expected),'Incomplete guard domain')
    print('Verified all48 forced-reply exceptional X8 leaves.',flush=True)


def main():
    require(__debug__,'Run Python with assertions enabled')
    started=time.monotonic()
    check_manifest()
    # Shared families are replayed, not accepted as unverified dependencies.
    verify_normal()
    verify_inner()
    domains=table_domains()
    with tempfile.TemporaryDirectory(prefix='first-diagonal-independent-') as temporary:
        directory=Path(temporary)
        unpack_tables(directory,domains)
        check_domains(directory,domains)
        verify_many([(directory/(name+'.json'),directory/(name+'.coverage'))
                     for name in domains])
        verify_guards()
        verify_corner(directory)
        compiler=shutil.which('c++') or shutil.which('g++')
        require(compiler is not None,'A C++20 compiler is required')
        executable=directory/'routing'
        subprocess.run([compiler,'-O3','-std=c++20',str(HERE/'routing.cpp'),
                        '-o',str(executable)],check=True)
        subprocess.run([str(executable)],check=True)
    print('VERIFIED first-diagonal ordinary strategy: all6,441 five-round roots; '
          '83,700,795 ordered X5/X6/X7 histories; permanent defense or O win by O9.',flush=True)
    print('Replay seconds',round(time.monotonic()-started,2),flush=True)


if __name__=='__main__':
    main()
