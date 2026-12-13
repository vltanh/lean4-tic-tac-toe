"""Ordinary O6/O7 exchanges with exact completed-provider payload handoffs."""
if not __debug__:
    raise RuntimeError("Assertions required")
from dataclasses import dataclass
from pathlib import Path
import weakref
if __package__:
    from . import common as b
else:
    import common as b
d=b.d

@dataclass(frozen=True,eq=False)
class _Wait:
    owner: object
    x: frozenset
    o: frozenset
    forced_q: int
    remaining: int

@dataclass(frozen=True,eq=False)
class _Continuation:
    owner: object
    role: str
    child: object
    x: frozenset
    o: frozenset
    remaining: int

@dataclass(frozen=True,eq=False)
class _Terminal:
    owner: object
    x: frozenset
    o: frozenset
    result: str
    child: object
    remaining: int=0

def _bound_child(api,parent):
    class _BoundChild(api.Family):
        def _public(self,child=None):
            assert not self._closed
            return parent._public(self if child is None else child)
    inherited=("__init__","_open","reply","step","completed_receipt","proof_inputs","pin_check","close")
    for name in inherited:
        assert getattr(_BoundChild,name) is getattr(api.Family,name),name
    if hasattr(api.Family,"max_remaining"):
        assert _BoundChild.max_remaining is api.Family.max_remaining
    return _BoundChild()

class Family:
    def __init__(self):
        self._open(require_completed=True)

    @classmethod
    def _for_verifier(cls):
        self=cls.__new__(cls)
        self._open(require_completed=False)
        return self

    def _open(self,require_completed):
        self._closed=False
        self._owner=object()
        self._issued=weakref.WeakSet()
        self._children={}
        self._apis={}
        self._runtime=None
        self._receipt=None
        try:
            self._spec=b.authority()
            self._own=b.own_inputs(self._spec)
            self._dependencies={}
            self._child_receipts={}
            for role in b.ROLES:
                dep,receipt=b.dependency(self._spec,role)
                self._dependencies[role]=dep
                self._child_receipts[role]=receipt
            self._boundaries={role:b.merge(dep["proof_inputs"])
                              for role,dep in self._dependencies.items()}
            self._pins=b.merge(self._own,*self._boundaries.values())
            self._limits={role:receipt["max_reply_remaining"]
                          for role,receipt in self._child_receipts.items()}
            self._maximum=1+max(self._limits.values())
            for role in b.ROLES:
                api=b.provider_module(self._spec,role)
                self._apis[role]=api
                child=_bound_child(api,self)
                self._children[role]=child
                assert child.proof_inputs()==self._boundaries[role]
                assert child.completed_receipt()==self._child_receipts[role]
                if role=="broad30":
                    assert child.max_remaining()==self._limits[role]
            if require_completed:
                path=b.HERE/"verified.json"
                report=b.load(path)
                assert report["format"]=="RETIMING44-ORDINARY-H6-COMPLETE-V1"
                assert report["complete_local_H6_controller"] is True
                assert report["frame"]==d.frame()
                assert report["whole_H6_router_complete"] is False
                assert report["ordinary_opening_complete"] is False
                assert report["concrete_Lean_instance"] is False
                assert report["runtime_H6_starts"]==d.ROOTS
                assert report["runtime_X7_interfaces"]==d.INTERFACES
                assert report["main60_handoffs"]==d.MAIN_HANDOFFS
                assert report["broad30_handoffs"]==d.BROAD_HANDOFFS
                assert report["max_start_remaining"]==self._maximum
                assert report["completed_child_inputs"]==self._boundaries
                for key in ("exact_actual_virtual_board_equalities","all_earlier_terminals_checked",
                            "all_child_payload_identities_preserved","inherited_policy_methods_unchanged",
                            "closed_foreign_and_fabricated_states_rejected",
                            "runtime_restored_after_nested_exception",
                            "completed_children_required_in_verifier","ordinary_terminal_timing_checked"):
                    assert report[key] is True,key
                assert report["child_validity_inherited_from_completed_receipts"] is True
                assert report["child_certificates_replayed"] is False
                outputs=report["gate_outputs"]
                assert len(outputs)==2
                assert {Path(name).name for name in outputs}=={"geometry.json","runtime.json"}
                for name in outputs:
                    assert b.relative(name).is_relative_to(b.HERE/"runs")
                self._pins=b.merge(self._pins,outputs)
                assert report["proof_inputs"]==self._pins
                self._pins[str(path.relative_to(b.ROOT))]=b.meta(path)
                self._receipt=report
            self.pin_check()
        except BaseException:
            self.close()
            raise

    def _public(self,child=None):
        assert not self._closed
        self._runtime=b.public(self._pins,self._runtime)
        return self._runtime

    def _issue(self,state):
        self._issued.add(state)
        return state

    def max_remaining(self):
        assert not self._closed
        return self._maximum

    def start(self,x6):
        assert not self._closed
        x=d.cells(x6)
        assert x in d.ROOT_REPLY
        q=d.ROOT_REPLY[x]
        assert q in d.BOARD-x-d.BEFORE and d.holes(x,d.BEFORE)=={q}
        o=d.BEFORE|{q}
        assert not d.won(x) and not d.won(o) and not d.holes(x,o)
        return q,self._issue(_Wait(self._owner,x,o,q,self._maximum))

    def _adopt(self,role,child,xx,oo):
        assert role in self._children
        assert child.owner is self._children[role]._owner
        assert child.x==xx and child.o==oo
        assert type(child.remaining) is int and 0<=child.remaining<=self._limits[role]
        if d.won(oo):
            return self._issue(_Terminal(self._owner,xx,oo,"OWIN",child))
        assert getattr(child,"result",None) not in ("OWIN","DRAW")
        return self._issue(_Continuation(self._owner,role,child,xx,oo,child.remaining))

    def step(self,state,xp):
        assert not self._closed and isinstance(state,(_Wait,_Continuation))
        assert state.owner is self._owner and state in self._issued
        x,o=state.x,state.o
        assert isinstance(x,frozenset) and isinstance(o,frozenset)
        assert len(x)==len(o) and not x&o and not d.won(x) and not d.won(o)
        assert type(xp) is int and xp in d.BOARD-x-o
        xx=x|{xp}
        assert not d.won(xx),"An X win precedes every O reply"
        if isinstance(state,_Wait):
            assert d.ROOT_REPLY.get(x)==state.forced_q
            assert o==d.BEFORE|{state.forced_q} and state.remaining==self._maximum
            role,q,index=d.route(x,state.forced_q,xp)
            virtual_q,child=self._children[role].reply(xx)
            assert virtual_q==state.forced_q
            virtual_o=d.MAIN_BEFORE if role=="main60" else d.BROAD_BEFORE
            assert virtual_o|{virtual_q}==o|{q}
        else:
            role=state.role
            assert role in self._children
            assert state.child.owner is self._children[role]._owner
            assert state.child.x==x and state.child.o==o
            assert state.child.remaining==state.remaining
            q,child=self._children[role].step(state.child,xp)
        if q is None:
            assert isinstance(state,_Continuation)
            assert xx|o==d.BOARD and len(xx)==63 and len(o)==62
            if role=="main60":
                assert state.remaining==0 and child=="DRAW"
            else:
                assert child.owner is self._children[role]._owner
                assert child.x==xx and child.o==o and child.remaining==0
                assert child.result=="DRAW"
            return None,self._issue(_Terminal(self._owner,xx,o,"DRAW",child))
        assert type(q) is int and q in d.BOARD-xx-o
        result=self._adopt(role,child,xx,o|{q})
        assert result.child is child
        if state.remaining:
            assert result.remaining<state.remaining
        else:
            assert result.remaining==0
        return q,result

    def pin_check(self):
        assert not self._closed
        b.recheck(self._pins)
        for role,child in self._children.items():
            assert child.proof_inputs()==self._boundaries[role]

    def completed_receipt(self):
        assert not self._closed and self._receipt is not None,"Completed retiming receipt required"
        self.pin_check()
        return b.read(b.encoded(self._receipt))

    def proof_inputs(self):
        assert not self._closed and self._receipt is not None,"Completed retiming receipt required"
        self.pin_check()
        return b.merge(self._pins)

    def close(self):
        if self._closed:
            return
        self._closed=True
        failure=None
        for child in self._children.values():
            try:
                child.close()
            except BaseException as error:
                if failure is None:
                    failure=error
        self._children.clear()
        self._issued.clear()
        self._runtime=None
        if failure is not None:
            raise failure

def completed_receipt():
    family=Family()
    try:
        return family.completed_receipt()
    finally:
        family.close()

def proof_inputs():
    family=Family()
    try:
        return family.proof_inputs()
    finally:
        family.close()
