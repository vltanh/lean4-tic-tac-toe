"""Replay three complete tables and their guarded ordinary-game application."""
from itertools import combinations
from math import comb
from pathlib import Path
import gzip
import hashlib
import json
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent))
from bulk_verify.verify import require, unique_object, reject_constant, verify_many
from four_round.verify import LINES

XBASE = {1,31,57,120}
O6 = {0,4,33,62,91,124}
CHOICES = (83,5,109)
SPECS = (
    ('first',83,XBASE,4,6672865,6672876),
    ('second',5,XBASE|{83},3,234136,234136),
    ('third',109,XBASE|{83,5},2,6216,6216),
)


def read_json(path):
    opener = gzip.open if path.suffix=='.gz' else open
    with opener(path,'rt') as source:
        return json.load(source,object_pairs_hook=unique_object,
                         parse_constant=reject_constant)


def check_manifest():
    manifest = read_json(HERE/'manifest.json')
    require(manifest['format']=='five-cube-inner-diagonal-v1',
            'Incorrect manifest format')
    expected = {'README.md','verify.py'} | {
        name+suffix for name,*_ in SPECS
        for suffix in ('.json.gz','.coverage.gz')}
    require(set(manifest['files'])==expected,'Incorrect manifest file list')
    for name,entry in manifest['files'].items():
        data = (HERE/name).read_bytes()
        require(len(data)==entry['bytes'] and
                hashlib.sha256(data).hexdigest()==entry['sha256'],
                'File differs from manifest: '+name)


def check_domains():
    total = 0
    for name,q,fixed_x,degree,covered,count in SPECS:
        d = read_json(HERE/(name+'.json.gz'))
        fixed_o = O6|{q}
        require(d['base_x']==sorted(fixed_x) and
                d['base_o']==sorted(fixed_o) and d['degree']==degree,
                'Incorrect table base: '+name)
        require(d['variables']==sorted(set(range(125))-fixed_x-fixed_o),
                'Incorrect variable universe: '+name)
        require(d['covered']==covered and d['total']==count and
                count==comb(len(d['variables']),degree),
                'Incorrect table count: '+name)
        total += covered
    require(total==6913217,'Incorrect total nonwinning domain')


def ordinary_guard():
    """Cover every X7 state in which the prescribed O7 blocks every four."""
    bit = lambda p: 1<<p
    masks = tuple(sum(map(bit,l)) for l in LINES)
    require(len(masks)==len(set(masks))==109,'Incorrect winning-line geometry')
    xb,ob = sum(map(bit,XBASE)),sum(map(bit,O6))
    variables = sorted(set(range(125))-XBASE-O6)
    require(len(variables)==115,'Incorrect seventh-move universe')
    counts = {q:0 for q in CHOICES}
    terminal = outside_guard = 0
    for triple in combinations(variables,3):
        x = xb|sum(map(bit,triple))
        if any(x&m==m for m in masks):
            terminal += 1
            continue
        q = next(p for p in CHOICES if not x&bit(p))
        o = ob|bit(q)
        if any(not m&o and (m&x).bit_count()==4 for m in masks):
            outside_guard += 1
            continue
        i = CHOICES.index(q)
        _,_,fixed_x,degree,_,_ = SPECS[i]
        fixed_mask = sum(map(bit,fixed_x))
        require(x&fixed_mask==fixed_mask and not x&o and
                (x&~fixed_mask).bit_count()==degree-1,
                'Ordinary continuation is outside its table domain')
        counts[q] += 1
    require(sum(counts.values())+terminal+outside_guard==comb(115,3),
            'Incomplete ordinary predecessor domain')
    require(terminal==1,'Unexpected earlier X-win count')
    require(counts=={83:240420,5:6328,109:112} and outside_guard==44,
            'Incorrect guarded ordinary predecessor count')
    print('Verified guarded ordinary O7 routing:',counts,
          '; outside guard:',outside_guard,'; earlier X win:',terminal,flush=True)
    # X7 has no surviving four after O7. Consequently no single legal X8
    # move wins, so the independently checked X-win table exclusions cannot
    # occur in this ordinary continuation.


def main():
    require(__debug__,'Run Python with assertions enabled')
    check_manifest()
    check_domains()
    verify_many([(HERE/(name+'.json.gz'),HERE/(name+'.coverage.gz'))
                 for name,*_ in SPECS])
    ordinary_guard()
    print('VERIFIED inner-diagonal family: 6,913,217 permanent defenses; '
          '11 genuine X-win exclusions; guarded ordinary handoff by O8.')


if __name__=='__main__':
    main()
