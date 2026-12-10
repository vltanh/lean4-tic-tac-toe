"""Additional early81 fifth roots using only the completed source inventory.

The default public verifier replays the 112-root controller and the six
additional equal-turn X6 frontiers. Family requires its complete byte-bound receipt.
"""
if not __debug__:
    raise RuntimeError('Assertions are required.')

from pathlib import Path
from . import base_strategy as base
from .proof import proof_inputs, completed_receipt

s=base.s
HERE=Path(__file__).resolve().parent
EXTRA=frozenset({41,83,104,112})
DOMAIN=base.A|EXTRA
assert len(DOMAIN)==116 and DOMAIN==base.BOARD-base.F-base.O5


class _Engine(base._Engine):
    def start(self,raw):
        x=base.cells(raw)
        assert len(x)==5 and base.F<=x and not x&base.O4
        a,=x-base.F
        assert a in DOMAIN
        if a in base.A:
            return base._Engine.start(self,raw)
        assert a in EXTRA and not s.v.won(x)
        return {'kind':'extra_sixth','reply':20,'x':sorted(x),'o':sorted(base.O5)}

    def advance(self,state,xp):
        if state['kind']!='extra_sixth':
            return base._Engine.advance(self,state,xp)
        x,o=base.cells(state['x']),base.cells(state['o'])
        assert state==self.start(sorted(x)) and o==base.O5
        assert type(xp)is int and xp in base.BOARD-x-o
        xx=x|{xp};assert len(xx)==6 and not s.v.won(xx)
        variables=xx-base.F
        earlier=sorted(variables&base.A)
        if earlier:
            a=earlier[0];inserted,=variables-{a}
            parent=base._Engine.start(self,sorted(base.F|{a}))
            answer=base._Engine.advance(self,parent,inserted)
            assert base.cells(answer['x'])==xx
            return answer
        assert len(variables)==2 and variables<=EXTRA
        assert not s.holes(xx,o,self.lines) and not s.fork(xx,o,self.lines)
        if 104 in variables:
            assert 31 in base.BOARD-xx-o
            return {'kind':'interception104','reply':31,'x':sorted(xx),
                    'o':sorted(o|{31}),'which':'take31'}
        owned=variables&{41,83};assert owned
        assert 104 in base.BOARD-xx-o
        return {'kind':'interception_pair','reply':104,'x':sorted(xx),
                'o':sorted(o|{104}),'owned':min(owned)}



class Family(_Engine):
    """Executable 116-root policy, bound to the complete public proof receipt."""
    def __init__(self):
        completed_receipt()
        super().__init__()
        self.pin_check()

def start(x5,family):return family.start(x5)
def advance(node,xp,family):return family.advance(node,xp)
