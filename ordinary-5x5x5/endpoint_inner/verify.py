"""Replay every endpoint-inner certificate and its ordinary controller."""
from itertools import combinations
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
from bulk_verify.verify import require,unique_object,reject_constant,verify_many
from three_round.verify import BOARD,LINES
from endpoint_inner.domains import domains
from endpoint_inner.routing import run

def read_json(path):
    with path.open() as stream:
        return json.load(stream,object_pairs_hook=unique_object,
                         parse_constant=reject_constant)

def main():
    require(__debug__,'Run with Python assertions enabled')
    start=time.monotonic()
    m=read_json(HERE/'manifest.json')
    require(set(m)=={'format','roots','max_round','entries','files'},'Wrong manifest schema')
    require(m['format']=='five-cube-endpoint-inner-v1' and m['roots']==6670 and
            m['max_round']==8 and m['entries']==7160118,'Wrong stated domain')
    expected={'README.md','domains.py','routing.py','verify.py','tables.tar.gz'}
    require(set(m['files'])==expected,'Wrong file list')
    for name,meta in m['files'].items():
        data=(HERE/name).read_bytes()
        require(set(meta)=={'bytes','sha256'} and len(data)==meta['bytes'] and
                hashlib.sha256(data).hexdigest()==meta['sha256'],'File mismatch:'+name)
    specs=domains()
    expected={name+suffix for name in specs for suffix in ('.json','.coverage')}
    with tempfile.TemporaryDirectory(prefix='endpoint-inner-independent-') as tmp:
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
                    d['total']==total and d['covered']==total-excluded,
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
        verify_many([(directory/(name+'.json'),directory/(name+'.coverage')) for name in specs])
        run(directory)
    print('VERIFIED endpoint-inner ordinary strategy; replay seconds',
          round(time.monotonic()-start,2),flush=True)

if __name__=='__main__':
    main()
