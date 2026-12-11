"""Exact source bindings for the marker114 controller under construction."""
if not __debug__:
    raise RuntimeError("Assertions required")
from pathlib import Path
import sys

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[1]
CASE=ROOT/"ordinary-5x5x5"
sys.path.insert(0,str(CASE))
from early81_guard.proof import BOARD, lines, holes, fork, v, meta, response_runtime
from delayed_counter import response

F=frozenset({0,1,91,114})
O5=frozenset({4,20,33,43,62})
R=frozenset({41,83,104})

def pure(x,o,cert):
    assert isinstance(cert,list) and len(cert)==2
    v.check_cert(set(x),set(o),cert)
    return {'mode':'pure','x':sorted(x),'o':sorted(o),'certificate':cert}

def proof_inputs():
    from .ghost41 import source as g41
    from .ghost83 import source as g83
    from .literals import source as literal
    from .take31 import source as take
    result={}
    for source in (g41,g83,literal,take):
        result.update(source.proof_inputs())
        result[str((source.HERE/'verified.json').relative_to(ROOT))]=meta(source.HERE/'verified.json')
    for name in ('__init__.py','sources.py','controller.py','geometry.py','geometry.json','actual.py','verify.py'):
        result[str((HERE/name).relative_to(ROOT))]=meta(HERE/name)
    return dict(sorted(result.items()))

class _SourceFamily:
    def __init__(self):
        from .ghost41.source import Family as Ghost41
        from .ghost83.source import Family as Ghost83
        from .literals.source import Family as Literal
        from .take31.source import Family as Take31
        import json
        self.inputs=proof_inputs();self.lines=lines()
        self.ghosts={41:Ghost41(),83:Ghost83()}
        self.literals=Literal();self.take31=Take31()
        geometry=json.loads((HERE/'geometry.json').read_text())
        assert geometry['fixed_x']==sorted(F) and geometry['o5']==sorted(O5)
        self.special104={tuple(x) for x in geometry['selected104']}
        self.small={tuple(row['x7']) for row in geometry['small_interceptions']}
        assert len(self.special104)==6 and len(self.small)==125
        self.pin_check()

    def pin_check(self):
        assert proof_inputs()==self.inputs

    def ghost(self,u,x):
        x=frozenset(x);o=O5|(R-{u})
        assert u in R and F|{u}<=x and len(x)==7 and not x&o
        assert not v.won(x) and not holes(x,o,self.lines) and not fork(x,o,self.lines)
        if u in self.ghosts:
            return pure(x,o,self.ghosts[u].lookup(x,o))
        assert tuple(sorted(x)) in self.special104
        policy=self.literals.selected104(x)
        assert policy['x']==sorted(x) and policy['o']==sorted(o)
        return policy

    def step(self,policy,xp):
        x,o=frozenset(policy['x']),frozenset(policy['o'])
        assert len(x)==len(o) and xp in BOARD-x-o
        xx=x|{xp};assert not v.won(xx)
        if policy['mode']=='pure':
            q,cert=response.defensive_response(xx,o,xp,policy['certificate'])
            assert type(q)is int
            return q,pure(xx,o|{q},cert)
        assert policy['mode']=='book'
        node=policy['node']
        assert node['x']==sorted(x) and node['o']==sorted(o) and node['unknown']==[]
        entries=v.indexed_book(node['book'])
        assert set(entries)==BOARD-x-o
        q,cert=entries[xp]
        assert type(q)is int and q in BOARD-xx-o and isinstance(cert,list)
        return q,pure(xx,o|{q},cert)

    def small_reply(self,x):
        x=frozenset(x);assert tuple(sorted(x)) in self.small
        q,policy=self.literals.small_reply(x)
        assert policy['x']==sorted(x) and policy['o']==sorted(O5|{104,q})
        assert q in BOARD-x-O5-{104}
        return q,policy

    def owned104_reply(self,which,x):
        x=frozenset(x);assert which in ('take31','owns31')
        before=O5|{31 if which=='take31' else 78}
        q,policy=self.take31.reply(x) if which=='take31' else self.literals.owns31_reply(x)
        assert policy['x']==sorted(x) and policy['o']==sorted(before|{q})
        assert q in BOARD-x-before
        return q,policy
