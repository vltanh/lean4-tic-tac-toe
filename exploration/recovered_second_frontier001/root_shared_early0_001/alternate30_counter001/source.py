"""Programmatic ordinary counter controller; completed H8 providers are mandatory."""
if not __debug__:raise RuntimeError("Assertions required")
from dataclasses import dataclass
from pathlib import Path
import weakref
if __package__:from . import common as b
else:import common as b
d=b.d

@dataclass(frozen=True,eq=False)
class _Pending:
    owner: object
    x: frozenset
    o: frozenset
    frame: str
    remaining: int

@dataclass(frozen=True,eq=False)
class _Continuation:
    owner: object
    x: frozenset
    o: frozenset
    frame: str
    remaining: int
    child: object

@dataclass(frozen=True,eq=False)
class _Terminal:
    owner: object
    x: frozenset
    o: frozenset
    frame: str
    remaining: int
    result: str
    child: object

class Family:
    def __init__(self,root=None):self._open(root,True)

    @classmethod
    def _for_verifier(cls,root):
        self=cls.__new__(cls);self._open(root,False);return self

    def _open(self,root,completed):
        self._closed=False;self._owner=object();self._issued=weakref.WeakSet()
        self._children={};self._receipt=None;self._completed_inputs=None
        try:
            default=None
            if root is None:
                assert completed
                default=b.load(b.HERE/"complete.json")
                assert default["format"]=="ALTERNATE30-COUNTER-DEFAULT-V1"
                self.root=b.ROOT/default["root"]
            else:self.root=Path(root)
            assert self.root.resolve()==self.root and self.root.parent==b.HERE/"runs"
            self._spec=b.authority()
            self._dependency,self._child_receipt=b.dependency(self._spec)
            self._pins=b.initial_inputs(self._spec,self._dependency)
            self._module=b.child_module(self._dependency,self._pins)
            self._StateClass=self._module._State
            original=self._module.Family
            parent=self
            class Bound(original):
                def _public(child):return parent._public(child)
            self._Child=Bound
            for key in ("__init__","reply","step","max_remaining","pin_check",
                        "completed_receipt","proof_inputs","close"):
                assert getattr(Bound,key) is getattr(original,key)
            # Set the bridge before the inherited constructor can load its runtime.
            for name in d.NAMES:
                child=object.__new__(Bound);child._bridge_parent=self
                self._children[name]=child
                original.__init__(child,name)
                assert child._bridge_parent is self
                assert child.root==b.ROOT/self._dependency["output_root"]
                assert child.completed_receipt()==self._child_receipt
                assert child.proof_inputs()==self._dependency["proof_inputs"]
                assert type(child.max_remaining()) is int
                assert child.max_remaining()==self._dependency["max_remaining"][name]
            self._maximum=1+max(self._dependency["max_remaining"].values())
            if completed:
                report=b.load(self.root/"verified.json",16<<20)
                assert report["format"]=="ALTERNATE30-COUNTER-COMPLETE-V1"
                assert report["complete_counter_controller"] is True
                assert report["domain"]==d.domain()
                assert report["child_scope"]==self._dependency["scope"]
                assert report["child_receipt"]==b.part(self._dependency["receipt"])
                assert report["child_proof_inputs"]==self._dependency["proof_inputs"]
                assert report["runtime_H7_starts"]==d.PARENTS
                assert report["runtime_forced_H8_handoffs"]==d.PARENTS
                assert report["runtime_off_counter_OWIN_samples"]==d.PARENTS
                assert report["compiled_X8_interfaces"]==d.INTERFACES
                assert report["compiled_actual_OWIN_branches"]==d.OFF_COUNTER_WINS
                assert report["max_reply_remaining"]==self._maximum
                assert report["whole_H6_router_complete"] is False
                assert report["ordinary_opening_complete"] is False and report["concrete_Lean_instance"] is False
                assert report["proof_inputs"]==b.receipt_inputs(self._spec,self._dependency,self.root)
                self._receipt=report
                self._completed_inputs=b.merge(report["proof_inputs"],
                    {str((self.root/"verified.json").relative_to(b.ROOT)):b.meta(self.root/"verified.json")})
                if default is not None:
                    assert default["root"]==str(self.root.relative_to(b.ROOT))
                    assert default["authority"]==b.meta(b.HERE/"authority.json")
                    assert default["verified"]==b.meta(self.root/"verified.json")
                    self._completed_inputs=b.merge(self._completed_inputs,
                        {str((b.HERE/"complete.json").relative_to(b.ROOT)):b.meta(b.HERE/"complete.json")})
            self.pin_check()
        except BaseException:
            self.close()
            raise

    def _public(self,child=None):
        # A future authenticated parent may override only this hook to extend
        # the immutable input union; the standalone boundary remains exact.
        assert not self._closed
        b.child_identities(self._module)
        if child is None:
            b.loaded_bound(self._pins);return None
        return b.public_for(self,child,self._pins)

    def _issue(self,state):
        self._issued.add(state);return state

    def _child_state(self,name,state):
        assert name in d.NAMES and type(state) is self._StateClass
        family=self._children[name]
        assert state.owner is family._owner and state in family._issued
        assert isinstance(state.x,frozenset) and isinstance(state.o,frozenset)
        assert not state.x&state.o and not d.won(state.x)
        assert type(state.remaining) is int and 0<=state.remaining<=b.MAX_CHILD_REMAINING
        assert state.kind in ("pure","finite","OWIN","DRAW")
        if state.kind=="finite":assert state.remaining>0
        else:assert state.remaining==0
        return state

    def _wrap(self,previous,xp,q,child):
        name=previous.frame;child=self._child_state(name,child)
        xx=previous.x|{xp}
        assert child.x==xx and not d.won(xx)
        if q is None:
            assert child.kind=="DRAW" and child.o==previous.o
            assert xx|previous.o==d.BOARD and not d.won(previous.o)
            assert len(xx)==63 and len(previous.o)==62
            result=self._issue(_Terminal(self._owner,xx,previous.o,name,0,"DRAW",child))
        else:
            assert type(q) is int and q in d.BOARD-xx-previous.o
            oo=previous.o|{q}
            assert child.o==oo and child.kind!="DRAW" and len(xx)==len(oo)
            if child.kind=="OWIN":assert d.won(oo)
            if d.won(oo):
                result=self._issue(_Terminal(self._owner,xx,oo,name,0,"OWIN",child))
            else:
                assert child.kind in ("pure","finite")
                result=self._issue(_Continuation(self._owner,xx,oo,name,child.remaining,child))
        if previous.remaining:assert result.remaining<previous.remaining
        else:assert result.remaining==0
        return result

    def reply(self,x7):
        assert not self._closed
        x=d.cells(x7,7);assert d.admits(x)
        self._public()
        q=d.route(x);name=d.name_for_reply(q);oo=d.BEFORE|{q}
        assert q in d.BOARD-x-d.BEFORE and not d.won(x) and not d.won(oo)
        index=d.h8_index(name,x|{d.forced_cell(name)})
        assert d.selected(name,index) and d.selected(name,index,self._dependency["scope"])
        remaining=1+self._dependency["max_remaining"][name]
        return q,self._issue(_Pending(self._owner,x,oo,name,remaining))

    def step(self,state,xp):
        assert not self._closed and state in self._issued and state.owner is self._owner
        assert isinstance(state,(_Pending,_Continuation)) and state.frame in d.NAMES
        assert type(xp) is int and xp in d.BOARD-state.x-state.o
        xx=state.x|{xp}
        # An O win cannot excuse an earlier actual X win.
        assert not d.won(state.x) and not d.won(state.o) and not d.won(xx)
        self._public()
        if isinstance(state,_Pending):
            name=state.frame;finish=d.forced_cell(name)
            assert d.admits(state.x) and d.name_for_reply(d.route(state.x))==name
            assert state.o==d.before(name)
            assert state.remaining==1+self._dependency["max_remaining"][name]
            if xp!=finish:
                assert finish in d.BOARD-xx-state.o
                oo=state.o|{finish};assert d.won(oo) and len(xx)==len(oo)==8
                return finish,self._issue(_Terminal(self._owner,xx,oo,name,0,"OWIN",None))
            index=d.h8_index(name,xx)
            assert d.selected(name,index) and d.selected(name,index,self._dependency["scope"])
            q,child=self._children[name].reply(xx)
            assert q is not None
        else:
            self._child_state(state.frame,state.child)
            assert state.x==state.child.x and state.o==state.child.o
            assert state.remaining==state.child.remaining
            q,child=self._children[state.frame].step(state.child,xp)
        return q,self._wrap(state,xp,q,child)

    def max_remaining(self):
        assert not self._closed
        return self._maximum

    def completed_receipt(self):
        assert not self._closed and self._receipt is not None
        return b.read(b.encoded(self._receipt))

    def proof_inputs(self):
        assert not self._closed and self._completed_inputs is not None
        return b.merge(self._completed_inputs)

    def pin_check(self):
        assert not self._closed
        b.recheck(self._pins)
        for child in self._children.values():child.pin_check()
        if self._completed_inputs is not None:b.recheck(self._completed_inputs)
        self._public()

    def close(self):
        if getattr(self,"_closed",True):return
        self._closed=True
        for child in self._children.values():
            if hasattr(child,"_closed"):child.close()
        self._issued.clear()
