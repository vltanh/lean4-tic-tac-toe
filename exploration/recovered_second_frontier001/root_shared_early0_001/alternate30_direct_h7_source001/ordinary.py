"""Ordinary H7 reply/step wrapper over the exact selected pure source."""
if not __debug__:raise RuntimeError("Assertions required")
from dataclasses import dataclass
import weakref
if __package__:from . import source
else:import source
b=source.b
d=b.d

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
        self._child_public=self._child._public
        # Resolve the parent hook dynamically so an authenticated outer pin union can bind once.
        self._child._public=lambda:self._public()

    def _public(self):
        assert not self._closed;return self._child_public()

    def _issue(self,state):
        self._issued.add(state);return state

    def _wrap(self,child):
        assert isinstance(child,source._State) and child.owner is self._child._owner
        assert child in self._child._issued and child.kind=="pure" and child.remaining==0
        if d.won(child.o):return self._issue(_Terminal(self._owner,child.x,child.o,"OWIN",child))
        return self._issue(_Continuation(self._owner,child))

    def reply(self,x7):
        assert not self._closed and not d.won(d.BEFORE)
        x=d.cells(x7)
        q,child=self._child.reply(x)
        assert type(q) is int and q in d.BOARD-x-d.BEFORE
        assert child.x==x and child.o==d.BEFORE|{q}
        result=self._wrap(child)
        assert result.child is child
        return q,result

    def step(self,state,xp):
        assert not self._closed and isinstance(state,_Continuation)
        assert state.owner is self._owner and state in self._issued
        x,o=state.x,state.o
        assert len(x)==len(o) and not x&o and not d.won(x) and not d.won(o)
        assert state.remaining==0 and state.child.owner is self._child._owner
        assert type(xp) is int and xp in d.BOARD-x-o
        xx=x|{xp};assert not d.won(xx)
        q,child=self._child.step(state.child,xp)
        assert isinstance(child,source._State) and child.owner is self._child._owner
        assert child in self._child._issued and child.x==xx
        if q is None:
            assert child.kind=="DRAW" and child.remaining==0
            assert child.o==o and xx|o==d.BOARD and len(xx)==63 and len(o)==62
            return None,self._issue(_Terminal(self._owner,xx,o,"DRAW",child))
        assert type(q) is int and q in d.BOARD-xx-o and child.o==o|{q}
        result=self._wrap(child);assert result.child is child and result.remaining==0
        return q,result

    def max_remaining(self):
        assert not self._closed;return 0

    def pin_check(self):
        assert not self._closed;self._child.pin_check()

    def completed_receipt(self):
        assert not self._closed
        report=self._child.completed_receipt();assert report["complete_ordinary_H7"] is True
        return report

    def proof_inputs(self):
        assert not self._closed;return self._child.proof_inputs()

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
