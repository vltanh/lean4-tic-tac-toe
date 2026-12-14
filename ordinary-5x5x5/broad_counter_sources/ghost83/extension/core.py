"""Independently checked partial pure source; safe zeros are unavailable."""
if not __debug__:raise RuntimeError('Assertions required')
from array import array
from pathlib import Path
import hashlib,json,sys
if __package__:
    from . import domains as d
else:
    import domains as d
HERE=Path(__file__).resolve().parent;ROOT=d.ROOT;CASE=d.CASE
sys.path[:0]=[str(CASE),str(CASE/'strategy_extensions')]
from early81_guard import proof
v=proof.v
BASE,BEFORE,VARIABLES=d.frame(83)
FORMAT='BROAD83-PURE-CORE-VERIFIED-V1'

def meta(path):
    raw=path.read_bytes();return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}
def read(path):
    raw=path.read_bytes();assert len(raw)<=8<<20
    def reject(_):raise ValueError('Nonfinite JSON')
    return json.loads(raw,object_pairs_hook=v.unique_object,parse_constant=reject)
def binary(path,total):
    raw=path.read_bytes();assert len(raw)==4*total
    out=array('I');out.frombytes(raw)
    if sys.byteorder!='little':out.byteswap()
    assert out.itemsize==4 and len(out)==total;return out
def proof_inputs():
    paths=[HERE/n for n in ('__init__.py','domains.py','core.py','verify_core.py','core_check.cpp','core.json','core.coverage')]
    paths += [CASE/'early81_guard/proof.py',CASE/'bulk_verify/check.cpp',CASE/'matching_reduction/hall_components.hpp']
    paths += [CASE/n for n in proof.SHARED]
    return {str(p.relative_to(ROOT)):meta(p) for p in sorted(set(paths))}

class Family:
    def __init__(self,*,_gate=False):
        self.data=read(HERE/'core.json')
        assert set(self.data)=={'format','base_x','fixed_o','degree','variables','total','supports'}
        assert self.data['format']=='BROAD83-PURE-CORE-V1'
        assert self.data['base_x']==sorted(BASE) and self.data['fixed_o']==sorted(BEFORE)
        assert self.data['degree']==3 and self.data['variables']==list(VARIABLES) and self.data['total']==d.TOTAL
        self.rows=self.data['supports'];assert isinstance(self.rows,list) and self.rows
        for row in self.rows:
            assert isinstance(row,list) and len(row)==2
            axis,masks=row;assert type(axis)is int and axis in range(3) and isinstance(masks,list) and len(masks)==5
            assert all(type(m)is int and 0<=m<1<<25 for m in masks)
        self.tokens=binary(HERE/'core.coverage',d.TOTAL)
        assert all(0<=t<=len(self.rows) for t in self.tokens)
        self.pins=proof_inputs()
        if not _gate:
            r=read(HERE/'core_verified.json')
            assert r['format']==FORMAT and r['complete_subset'] is True and r['whole_source_complete'] is False
            assert r['proof_inputs']==self.pins
            assert r['direct_positions']==sum(bool(t) for t in self.tokens)
    def token(self,x7):return self.tokens[d.index_of(83,x7)]
    def policy(self,x7):
        x=frozenset(x7);token=self.token(x)
        if not token:raise KeyError('This safe root is outside the proved pure core.')
        cert=self.rows[token-1]
        return {'mode':'pure','x':sorted(x),'o':sorted(BEFORE),'certificate':[cert[0],list(cert[1])],'remaining':0}
