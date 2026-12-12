"""Replay every early-91-exception certificate and its ordinary controller."""
from itertools import combinations
from math import comb
from pathlib import Path
import gzip
import hashlib
import json
import shutil
import sys
import tarfile
import tempfile
import time

HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent))
from bulk_verify.verify import require,unique_object,reject_constant,verify_many,load_table
from three_round.verify import BOARD,LINES
import three_round.verify as v
from early91_exception.domains import domains,LATE
from early91_exception.routing import check as run,Table

def verify_late_table(directory,name,spec):
    data,total=load_table(directory/(name+'.json'))
    table=Table(directory,name,spec)
    require(data==table.data and total==spec[3],'Wrong mixed table')
    used=set()
    for extra in combinations(data['variables'],table.degree):
        x=table.x|set(extra)
        require(not v.won(x),'Unexpected X win in mixed table')
        q,final_o,certificate=table.reply(x,table.o)
        require(final_o==table.o|{q},'Wrong final O set')
        if isinstance(certificate,dict):
            v.verify_node(certificate,(x,final_o))
            used.add(sum(comb(table.rank[p],k) for k,p in enumerate(extra,1)))
        else:
            v.check_cert(x,final_o,certificate)
    require(used==LATE[name],'Wrong later continuations')
    require(v.max_round==9,'Wrong late round bound')
    print('Verified',name,total,'entries, including',len(used),
          'complete109-response ninth-round books.',flush=True)

def read_json(path):
    with path.open() as stream:
        return json.load(stream,object_pairs_hook=unique_object,
                         parse_constant=reject_constant)

def main():
    require(__debug__,'Run with Python assertions enabled')
    start=time.monotonic()
    m=read_json(HERE/'manifest.json')
    require(set(m)=={'format','roots','max_round','entries','files'},'Wrong manifest schema')
    require(m['format']=='five-cube-early-91-exception-v1' and m['roots']==1 and
            m['max_round']==9 and m['entries']==740368,'Wrong stated domain')
    expected={'README.md','domains.py','routing.py','verify.py','tables.tar.gz'}
    require(set(m['files'])==expected,'Wrong file list')
    for name,meta in m['files'].items():
        data=(HERE/name).read_bytes()
        require(set(meta)=={'bytes','sha256'} and len(data)==meta['bytes'] and
                hashlib.sha256(data).hexdigest()==meta['sha256'],'File mismatch:'+name)
    specs=domains()
    expected={name+suffix for name in specs for suffix in ('.json','.coverage')}
    expected.update(name+'-late.json' for name in LATE)
    with tempfile.TemporaryDirectory(prefix='early-91-exception-independent-') as tmp:
        directory=Path(tmp)
        with tarfile.open(HERE/'tables.tar.gz','r:gz') as archive:
            members=archive.getmembers()
            require(len(members)==len(expected) and {x.name for x in members}==expected,
                    'Wrong or duplicate archive members')
            for member in members:
                require(member.isfile() and '/' not in member.name and '\\' not in member.name,
                        'Invalid table member')
                with archive.extractfile(member) as source:
                    with (directory/member.name).open('wb') as target:
                        shutil.copyfileobj(source,target)
        for name,(x,o,degree,total,excluded) in specs.items():
            d=read_json(directory/(name+'.json'))
            variables=BOARD-x-o
            require(d['base_x']==sorted(x) and d['base_o']==sorted(o) and
                    d['variables']==sorted(variables) and d['degree']==degree and
                    d['total']==total and
                    d['covered']==total-excluded-len(LATE.get(name,())),
                    'Wrong table domain:'+name)
            wins=set()
            for raw in LINES:
                line=set(raw)
                if line&o:continue
                need=line-x
                if len(need)>degree:continue
                for extra in combinations(sorted(variables-need),degree-len(need)):
                    wins.add(frozenset(need|set(extra)))
            require(len(wins)==excluded,'Wrong X-win domain:'+name)
        verify_many([(directory/(name+'.json'),directory/(name+'.coverage'))
                     for name in specs if name not in LATE])
        for name in LATE:
            verify_late_table(directory,name,specs[name])
        run(directory)
        require(v.max_round<=9,'Ordinary strategy exceeds round9')
    print('VERIFIED early-91-exception ordinary strategy; replay seconds',
          round(time.monotonic()-start,2),flush=True)

if __name__=='__main__':
    main()
