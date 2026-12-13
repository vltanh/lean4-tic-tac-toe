"""Ordinary H6 ownership wrapper for the unchanged narrow force90 source."""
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
    remaining: int=2

@dataclass(frozen=True,eq=False)
class _Continuation:
    owner: object
    child: object
    x: frozenset
    o: frozenset
    remaining: int
    payload_pin: tuple

@dataclass(frozen=True,eq=False)
class _Terminal:
    owner: object
    x: frozenset
    o: frozenset
    result: str
    child: object
    remaining: int=0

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
        self._runtime=None
        self._child=None
        self._receipt=None
        try:
            self._spec=b.authority()
            self._dependency,self._child_receipt=b.dependency()
            self._own=b.own_inputs(self._spec)
            self._child_boundary=b.merge(self._dependency["proof_inputs"])
            self._pins=b.merge(self._own,self._child_boundary)
            self._api=b.child_module(self._dependency)
            self._child=self._api.Family("force90")
            assert self._child.receipt==self._child_receipt
            assert self._child.proof_inputs()==self._child_boundary
            assert self._child.max_reply_remaining==1
            assert self._child.frame.spec()==d.child_frame()
            self._public()
            if require_completed:
                path=b.HERE/"verified.json"
                report=b.load(path)
                assert report["format"]=="NARROW90-ORDINARY-H6-COMPLETE-V1"
                assert report["complete_local_H6_controller"] is True and report["frame"]==d.frame()
                assert report["whole_H6_router_complete"] is False
                assert report["ordinary_opening_complete"] is False and report["concrete_Lean_instance"] is False
                assert report["runtime_H6_starts"]==114 and report["runtime_X7_interfaces"]==12882
                assert report["direct_interfaces"]==12880 and report["finite_interfaces"]==2
                assert report["finite_callbacks_checked"]==222 and report["max_start_remaining"]==2
                assert report["handoff_sha256"]==d.EXPECTED_HANDOFF_SHA256
                assert report["finite_callback_sha256"]==d.EXPECTED_FINITE_SHA256
                assert report["first_interface_OWIN"]==report["finite_interface_OWIN"]==0
                assert report["completed_child_inputs"]==self._child_boundary
                for key in ("all_child_payload_identities_preserved","ordinary_terminal_timing_checked",
                            "closed_foreign_and_fabricated_states_rejected",
                            "mutated_legacy_payload_rejected","runtime_restored_after_nested_exception",
                            "completed_child_required_in_verifier"):
                    assert report[key] is True,key
                assert report["child_validity_inherited_from_completed_receipt"] is True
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
        assert self._api.runtime is self._runtime
        assert self._api.response is self._runtime.proof.response
        return self._runtime

    def _issue(self,value):
        self._issued.add(value)
        return value

    def max_remaining(self):
        assert not self._closed
        return 2

    def start(self,x6):
        assert not self._closed
        x=d.cells(x6)
        assert d.admits(x) and d.holes(x,d.BEFORE)=={90}
        assert 90 in d.BOARD-x-d.BEFORE
        assert not d.won(d.AFTER) and not d.holes(x,d.AFTER)
        return 90,self._issue(_Wait(self._owner,x,d.AFTER))

    def _adopt(self,child,xx,oo):
        assert isinstance(child,dict)
        assert child["x"]==sorted(xx) and child["o"]==sorted(oo)
        remaining=child["remaining"]
        assert type(remaining) is int and remaining in (0,1)
        assert (child["mode"]=="pure" and remaining==0) or (child["mode"]=="book" and remaining==1)
        if d.won(oo):
            return self._issue(_Terminal(self._owner,xx,oo,"OWIN",child))
        return self._issue(_Continuation(self._owner,child,xx,oo,remaining,b.payload_pin(child)))

    def step(self,state,xp):
        assert not self._closed and isinstance(state,(_Wait,_Continuation))
        assert state.owner is self._owner and state in self._issued
        x,o=state.x,state.o
        assert len(x)==len(o) and not x&o and not d.won(x) and not d.won(o)
        assert type(xp) is int and xp in d.BOARD-x-o
        xx=x|{xp}
        assert not d.won(xx),"An X win precedes every O reply"
        if isinstance(state,_Wait):
            assert state.remaining==2 and d.admits(x) and o==d.AFTER
            q,child=self._child.reply(xx)
        else:
            assert b.payload_pin(state.child)==state.payload_pin
            assert state.child["x"]==sorted(x) and state.child["o"]==sorted(o)
            assert state.child["remaining"]==state.remaining
            self._public(self._child)
            q,child=self._child.step(state.child,xp)
        if q is None:
            assert isinstance(state,_Continuation) and state.remaining==0
            assert xx|o==d.BOARD and len(xx)==63 and len(o)==62
            assert child=={"mode":"DRAW","remaining":0,"x":sorted(xx),"o":sorted(o)}
            return None,self._issue(_Terminal(self._owner,xx,o,"DRAW",child))
        assert type(q) is int and q in d.BOARD-xx-o
        result=self._adopt(child,xx,o|{q})
        assert result.child is child
        if state.remaining:
            assert result.remaining<state.remaining
        else:
            assert result.remaining==0
        return q,result

    def pin_check(self):
        assert not self._closed
        b.recheck(self._pins)
        assert self._child.proof_inputs()==self._child_boundary

    def completed_receipt(self):
        assert not self._closed and self._receipt is not None,"Completed narrow90 H6 receipt required"
        self.pin_check()
        return b.read(b.encoded(self._receipt))

    def proof_inputs(self):
        assert not self._closed and self._receipt is not None,"Completed narrow90 H6 receipt required"
        self.pin_check()
        return b.merge(self._pins)

    def close(self):
        if self._closed:
            return
        self._closed=True
        self._issued.clear()
        self._runtime=None
        self._child=None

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
