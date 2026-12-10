"""Actual physical-coordinate O replies for seven complete fifth-X roots."""
if not __debug__:raise RuntimeError('Run with assertions enabled.')
from seven_fifth_roots import row,outer,data
from three_round import verify as v
BOARD=frozenset(range(125));O4=frozenset((4,33,62,91))
ROOTS=frozenset(row.ROOTS.values())|frozenset(outer.image(f,g) for f in outer.BASES.values() for g in outer.MAPS)
assert len(ROOTS)==7

class Family:
    def __init__(self):
        self.rows=None;self.outers=None
    def get(self,source):
        if source=='row':
            if self.rows is None:self.rows=row.Family()
            return self.rows
        assert source=='outer'
        if self.outers is None:self.outers=outer.Family()
        return self.outers

def wrap(source,child):
    module=row if source=='row' else outer
    x,o=module.actual_state(child)
    assert len(x)==len(o)<=10 and not x&o and not v.won(set(x))
    mode=module.status(child) if source=='row' else child['mode']
    if mode=='OWIN':
        assert v.won(set(o));return {'mode':'OWIN','x':sorted(x),'o':sorted(o)}
    if mode=='handoff':
        cert=child['actual_certificate'];v.check_cert(set(x),set(o),cert)
        return {'mode':'handoff','x':sorted(x),'o':sorted(o),'certificate':cert}
    return {'mode':'seven_fifth_roots','source':source,'state':child,'x':sorted(x),'o':sorted(o)}

def start(x5):
    x=frozenset(v.cells(list(x5)));assert x in ROOTS
    data.load()
    source='row' if x in row.ROOTS.values() else 'outer'
    module=row if source=='row' else outer
    q,child=module.fifth(x)
    assert q in BOARD-x-O4
    node=wrap(source,child);assert node['x']==sorted(x) and node['o']==sorted(O4|{q})
    return q,node

def advance(node,xp,family=None):
    family=Family() if family is None else family
    x,o=frozenset(v.cells(node['x'])),frozenset(v.cells(node['o']))
    assert node['mode']=='seven_fifth_roots' and len(x)==len(o) and not x&o
    assert not v.won(set(x)) and not v.won(set(o))
    assert type(xp) is int and xp in BOARD-x-o
    source=node['source'];assert source in ('row','outer')
    module=row if source=='row' else outer
    assert module.actual_state(node['state'])==(x,o)
    q,child=module.advance(node['state'],xp,family.get(source))
    assert type(q) is int and q in BOARD-x-o-{xp}
    result=wrap(source,child)
    assert result['x']==sorted(x|{xp}) and result['o']==sorted(o|{q})
    return q,result
