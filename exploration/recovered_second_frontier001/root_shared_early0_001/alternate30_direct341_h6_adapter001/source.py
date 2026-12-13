"""Ordinary H6 wrapper on the exact341 additional direct-source starts."""
if not __debug__:raise RuntimeError("Assertions required")
from dataclasses import dataclass
from pathlib import Path
import weakref
if __package__:from . import common as b
else:import common as b
d=b.d

@dataclass(frozen=True,eq=False)
class _Wait:
    owner: object
    x: frozenset
    o: frozenset
    remaining: int=1

@dataclass(frozen=True,eq=False)
class _Continuation:
    owner: object
    child: object
    x: frozenset
    o: frozenset
    payload_pin: tuple
    remaining: int=0

@dataclass(frozen=True,eq=False)
class _Terminal:
    owner: object
    x: frozenset
    o: frozenset
    result: str
    child: object
    remaining: int=0

class Family:
    def __init__(self):self._open(True)

    @classmethod
    def _for_verifier(cls):
        self=cls.__new__(cls);self._open(False);return self

    def _open(self,completed):
        self._closed=False;self._owner=object();self._issued=weakref.WeakSet()
        self._public_api=None;self._child=None;self._receipt=None
        try:
            self._spec=b.authority()
            self._dependency,self._child_receipt=b.dependency(self._spec)
            self._own=b.own_inputs(self._spec)
            self._child_boundary=b.merge(self._dependency["proof_inputs"])
            self._pins=b.merge(self._own,self._child_boundary)
            assert len(self._pins)==52
            self._module=b.child_module(self._dependency)
            self._child=self._module.Family()
            assert self._child.completed_receipt()==self._child_receipt
            assert self._child.proof_inputs()==self._child_boundary and self._child.max_remaining()==0
            self._original_child_hook=self._child._public
            assert self._original_child_hook.__self__ is self._child
            assert self._original_child_hook.__func__ is self._module.Family._public
            assert self._child._child_public.__self__ is self._child._child
            assert self._child._child_public.__func__ is self._module.source.Family._public
            self._child._public=lambda:self._public(self._child)
            # A parent may extend the authenticated pin union before the first public call.
            if completed:
                path=b.HERE/"verified.json";report=b.load(path)
                assert report["format"]=="ALTERNATE30-DIRECT341-H6-COMPLETE-V1"
                assert report["complete_local_H6_controller"] is True and report["frame"]==d.frame()
                assert report["runtime_H6_starts"]==341 and report["runtime_X7_interfaces"]==38533
                assert report["runtime_outside_domain_rejections"]==6214
                assert report["direct_interfaces"]==38533 and report["max_start_remaining"]==1
                assert report["first_interface_OWIN"]==0 and len(report["ordinary_fixtures"])==32
                assert report["geometry_transcript"]==d.GEOMETRY_TRANSCRIPT
                assert report["handoff_sha256"]==self._spec["expected"]["handoff_sha256"]
                assert report["completed_child_inputs"]==self._child_boundary
                for key in ("all_child_payload_identities_preserved","ordinary_terminal_timing_checked",
                            "closed_foreign_and_fabricated_states_rejected","mutated_payload_rejected",
                            "authenticated_parent_bridge_checked","runtime_restored_after_nested_exception",
                            "premature_DRAW_rejected","actual_X_win_rejected_before_child_reply",
                            "completed_child_required_in_verifier","child_validity_inherited_from_completed_receipt"):
                    assert report[key] is True,key
                for key in ("whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance",
                            "child_certificates_replayed"):
                    assert report[key] is False,key
                outputs=report["gate_outputs"];assert len(outputs)==2
                assert {Path(name).name for name in outputs}=={"geometry.json","runtime.json"}
                parents=set()
                for name in outputs:
                    path_out=b.relative(name)
                    assert path_out.parent.parent==b.HERE/"runs"
                    parents.add(path_out.parent)
                assert len(parents)==1
                self._pins=b.merge(self._pins,outputs)
                assert len(self._pins)==54 and report["proof_inputs"]==self._pins
                self._pins[str(path.relative_to(b.ROOT))]=b.meta(path)
                assert len(self._pins)==55
                self._receipt=report
            self.pin_check()
        except BaseException:self.close();raise

    def _public(self,child=None):
        assert not self._closed and (child is None or child is self._child)
        self._public_api=b.public(self._module,self._child,self._pins,self._public_api)
        return self._public_api

    def _issue(self,state):
        self._issued.add(state);return state

    def max_remaining(self):
        assert not self._closed;return 1

    def start(self,x6):
        assert not self._closed
        x=d.cells(x6);assert d.admits(x) and not d.won(x) and not d.won(d.BEFORE)
        assert not d.holes(x,d.BEFORE) and 30 in d.BOARD-x-d.BEFORE
        assert not d.won(d.AFTER) and not d.holes(x,d.AFTER)
        return 30,self._issue(_Wait(self._owner,x,d.AFTER))

    def _adopt(self,child,x,o,q):
        assert isinstance(child,(self._module._Continuation,self._module._Terminal))
        assert child.owner is self._child._owner and child in self._child._issued
        assert child.x==x and child.o==o and child.remaining==0
        if q is not None:assert len(x)==len(o)
        else:assert len(x)==len(o)+1
        assert not x&o and not d.won(x)
        if isinstance(child,self._module._Terminal):
            if child.result=="DRAW":
                assert q is None and x|o==d.BOARD and len(x)==63 and len(o)==62
                assert not d.won(o)
            else:assert child.result=="OWIN" and q is not None and d.won(o)
            return self._issue(_Terminal(self._owner,x,o,child.result,child))
        assert q is not None and not d.won(o)
        return self._issue(_Continuation(self._owner,child,x,o,b.payload_pin(child)))

    def step(self,state,xp):
        assert not self._closed and isinstance(state,(_Wait,_Continuation))
        assert state.owner is self._owner and state in self._issued
        x,o=state.x,state.o
        assert len(x)==len(o) and not x&o and not d.won(x) and not d.won(o)
        assert type(xp) is int and xp in d.BOARD-x-o
        xx=x|{xp};assert not d.won(xx),"An X win precedes every O reply"
        if isinstance(state,_Wait):
            assert state.remaining==1 and d.admits(x) and o==d.AFTER
            q,child=self._child.reply(xx)
        else:
            assert state.remaining==0
            assert state.child.owner is self._child._owner and state.child in self._child._issued
            assert state.child.x==x and state.child.o==o and state.child.remaining==0
            assert b.payload_pin(state.child)==state.payload_pin
            q,child=self._child.step(state.child,xp)
        if q is None:
            assert isinstance(state,_Continuation) and xx|o==d.BOARD and len(xx)==63 and len(o)==62
            result=self._adopt(child,xx,o,None)
        else:
            assert type(q) is int and q in d.BOARD-xx-o
            result=self._adopt(child,xx,o|{q},q)
        assert result.child is child and result.remaining==0
        return q,result

    def pin_check(self):
        assert not self._closed
        b.recheck(self._pins)
        assert self._child.proof_inputs()==self._child_boundary

    def completed_receipt(self):
        assert not self._closed and self._receipt is not None,"Completed additional341 H6 receipt required"
        self.pin_check();return b.read(b.encoded(self._receipt))

    def proof_inputs(self):
        assert not self._closed and self._receipt is not None,"Completed additional341 H6 receipt required"
        self.pin_check();return b.merge(self._pins)

    def close(self):
        if not self._closed:
            self._closed=True;self._issued.clear()
            if self._child is not None:self._child.close()
            self._public_api=None

def completed_receipt():
    family=Family()
    try:return family.completed_receipt()
    finally:family.close()

def proof_inputs():
    family=Family()
    try:return family.proof_inputs()
    finally:family.close()

