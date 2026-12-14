"""All117 fifth continuations after X4={0,1,43,91}, O4={4,20,33,62}."""
if not __debug__:
    raise RuntimeError('Assertions required.')
from pathlib import Path
from . import normal_strategy as normal
from .special104_main import source104 as special

HERE=Path(__file__).resolve().parent;ROOT=normal.ROOT
BOARD=normal.BOARD;BASE=normal.BASE;O4=normal.O4
DOMAIN=BOARD-BASE-O4
assert len(DOMAIN)==117

def proof_inputs():
    result={}
    for source in (normal,special):
        for name,pin in source.proof_inputs().items():
            assert name not in result or result[name]==pin
            result[name]=pin
    for path in (HERE/'strategy.py',HERE/'verify.py',HERE/'normal_verified.json',
                 HERE/'special104_main/verified.json'):
        result[str(path.relative_to(ROOT))]=normal.small.meta(path)
    return dict(sorted(result.items()))

class Family:
    def __init__(self,require_complete=True):
        self.normal=normal.Family();self.special=special.Family();self.inputs=proof_inputs()
        if require_complete:
            report=normal.small.read(HERE/'verified.json')
            assert report['format']=='GENERAL43-GUARD-VERIFIED-V1' and report['complete'] is True
            assert report['fifth_roots']==117 and report['maximum_round']==8
            assert report['complete_fourth_continuation'] is True
            assert report['proof_inputs']==self.inputs
        self.pin_check()

    def pin_check(self):
        assert all((ROOT/name).resolve().is_relative_to(ROOT) and normal.small.meta(ROOT/name)==pin
                   for name,pin in self.inputs.items())

    def start(self,x5):
        x=normal.cells(x5)
        assert len(x)==5 and BASE<=x and not x&O4
        a,=x-BASE;assert a in DOMAIN
        source='special104' if a==104 else 'normal'
        inner=(self.special if a==104 else self.normal).start(sorted(x))
        assert 'family'not in inner and inner['x']==sorted(x)
        assert inner['o']==sorted(O4|{inner['reply']})
        return {'family':source,**inner}

    def advance(self,node,xp):
        source=node['family'];assert source in ('normal','special104')
        inner={k:z for k,z in node.items()if k!='family'}
        child=(self.normal if source=='normal' else self.special).advance(inner,xp)
        assert 'family'not in child
        return {'family':source,**child}

def start(x5,family):return family.start(x5)
def advance(node,xp,family):return family.advance(node,xp)
