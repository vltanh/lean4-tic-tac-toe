"""Independently verify a new 110-position family and one isolated handoff.

Each local target game is checked once per retained support, and one matching
per support proves all safe choices of the final variable X cell. No move
histories or four-subset table are traversed.
"""
from pathlib import Path
import json
import sys

if not __debug__:
    raise SystemExit('Run this verifier with Python assertions enabled.')

HERE=Path(__file__).resolve().parent;ROOT=HERE.parent
sys.path.insert(0,str(ROOT))
from four_round.verify import BOARD,LINES
from three_round.verify import local_setup,check_cert
from matching_reduction.alternating import deletion_frontier


def check(path=HERE/'transfer_forced57_complete.json'):
    data=json.loads(path.read_text())
    assert set(data)=={'fixed_x7','final_o8','supports','exception'}
    assert data['fixed_x7']==[1,7,32,82,93,107,120]
    assert data['final_o8']==[0,4,31,33,57,62,91,124]
    fixed=set(data['fixed_x7']);o=set(data['final_o8'])
    domain=BOARD-fixed-o
    assert fixed=={1,7,32,82,93,107,120}
    assert o=={0,4,31,33,57,62,91,124}
    assert len(domain)==110 and not fixed&o
    assert all(len(set(line)-fixed)>=2 for line in LINES if not set(line)&o)
    covered=set();matching_count=0
    assert isinstance(data['supports'],list) and len(data['supports'])==20
    for row in data['supports']:
        assert set(row)=={'source_row','certificate'}
        assert isinstance(row['certificate'],list) and len(row['certificate'])==2
        axis,masks=row['certificate']
        assert type(axis) is int and axis in (0,1,2)
        assert isinstance(masks,list) and len(masks)==5
        assert all(type(m) is int and 0<=m<1<<25 for m in masks)
        local,cross=local_setup(frozenset(o),axis,tuple(masks))
        assert not local&(fixed|o)
        result=deletion_frontier(cross,BOARD-fixed-o-local)
        assert result is not None
        safe,matching=result;matching_count+=1
        covered|=set(safe)&domain
    assert domain<=covered,sorted(domain-covered)
    exception={1,32,55,56,58,59,93,120}
    assert set(data['exception'])=={'x8','source_row','certificate'}
    assert data['exception']['x8']==sorted(exception)
    assert not any(set(line)<=exception for line in LINES)
    check_cert(exception,o,data['exception']['certificate'])
    print('VERIFIED',len(domain),'one-variable positions with',matching_count,
          'matchings, plus one isolated handoff',flush=True)
    return data


if __name__=='__main__':
    check()
