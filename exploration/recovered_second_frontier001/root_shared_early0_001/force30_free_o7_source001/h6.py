"""Ordinary O6=30 controller for all114 H6 predecessors of the H7 source."""
if not __debug__:raise RuntimeError("Assertions required")
from dataclasses import dataclass
import weakref
if __package__:
    from . import source
else:import source
b=source.b
d=b.d

@dataclass(frozen=True,eq=False)
class _Wait:
    owner: object
    x: frozenset
    o: frozenset
    remaining: int

@dataclass(frozen=True,eq=False)
class _Continuation:
    owner: object
    child: object
    @property
    def x(self):return self.child.x
    @property
    def o(self):return self.child.o
    @property
    def remaining(self):return self.child.remaining

@dataclass(frozen=True,eq=False)
class _Terminal:
    owner: object
    x: frozenset
    o: frozenset
    result: str
    child: object
    remaining: int=0

class Family:
    def __init__(self,root=None):self._open(root,True)

    @classmethod
    def _for_verifier(cls,root):
        self=cls.__new__(cls);self._open(root,False);return self

    def _open(self,root,completed):
        self._closed=False;self._owner=object();self._issued=weakref.WeakSet()
        self._child=source.Family(root) if completed else source.Family._for_verifier(root)

    def _issue(self,state):
        self._issued.add(state);return state

    def start(self,x6):
        assert not self._closed
        x=d.cells(x6);assert d.admits_h6(x)
        assert 30 in d.BOARD-x-d.O5 and d.holes(x,d.O5)=={30}
        assert not d.won(d.BEFORE) and not d.holes(x,d.BEFORE)
        return 30,self._issue(_Wait(self._owner,x,d.BEFORE,self._child.max_remaining()+1))

    def step(self,state,xp):
        assert not self._closed and isinstance(state,(_Wait,_Continuation))
        assert state.owner is self._owner and state in self._issued
        x,o=state.x,state.o
        assert len(x)==len(o) and not x&o and not d.won(x) and not d.won(o)
        assert type(xp) is int and xp in d.BOARD-x-o
        xx=x|{xp};assert not d.won(xx)
        if isinstance(state,_Wait):
            assert d.admits_h6(x) and o==d.BEFORE
            assert state.remaining==self._child.max_remaining()+1
            q,child=self._child.reply(xx)
        else:
            assert state.child.owner is self._child._owner
            q,child=self._child.step(state.child,xp)
        assert isinstance(child,source._State) and child.owner is self._child._owner
        assert child in self._child._issued and child.x==xx
        if q is None:
            assert isinstance(state,_Continuation) and state.remaining==0 and child.kind=="DRAW"
            assert child.o==o and xx|o==d.BOARD and len(xx)==63 and len(o)==62
            return None,self._issue(_Terminal(self._owner,xx,o,"DRAW",child))
        assert type(q) is int and q in d.BOARD-xx-o
        oo=o|{q};assert child.o==oo
        if d.won(oo):
            result=self._issue(_Terminal(self._owner,xx,oo,"OWIN",child))
        else:
            assert child.kind in ("pure","finite")
            result=self._issue(_Continuation(self._owner,child))
        assert result.child is child and result.x==xx and result.o==oo
        if state.remaining:assert result.remaining<state.remaining
        else:assert result.remaining==0
        return q,result

    def pin_check(self):
        assert not self._closed;self._child.pin_check()

    def completed_receipt(self):
        assert not self._closed
        report=self._child.completed_receipt()
        assert report["complete_local_H6_controller"] is True
        return report

    def proof_inputs(self):
        assert not self._closed
        return self._child.proof_inputs()

    def close(self):
        if not self._closed:
            self._closed=True;self._child.close();self._issued.clear()

def completed_receipt(root=None):
    family=Family(root)
    try:return family.completed_receipt()
    finally:family.close()

def proof_inputs(root=None):
    family=Family(root)
    try:return family.proof_inputs()
    finally:family.close()
