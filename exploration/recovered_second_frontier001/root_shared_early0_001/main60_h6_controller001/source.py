"""Ordinary H6 wrapper preserving the completed main60 opaque states."""
if not __debug__:
    raise RuntimeError("Assertions required")
from dataclasses import dataclass
from pathlib import Path
import sys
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
    remaining: int=3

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

def _bound_child(api,own_inputs,dependency):
    class _BoundChild(api.Family):
        """Only the loaded-module closure is enlarged; policy methods are inherited."""
        def _public(self):
            assert not self._closed
            if self._runtime is None:
                sys.dont_write_bytecode=True
                sys.path[:0]=[str(b.CASE),str(b.CASE/"strategy_extensions")]
                from last4_early104_guards import runtime
                self._runtime=runtime
            runtime=self._runtime
            assert set(map(frozenset,runtime.proof.v.LINES))==set(api.d.LINES)==set(d.LINES)
            assert Path(runtime.__file__).resolve()==b.CASE/"last4_early104_guards/runtime.py"
            # Cached access rechecks the same immutable union as initial access.
            b.loaded_bound(self._adapter_union)
            return runtime
    for name in ("_open","reply","step","_state","_row","completed_receipt","proof_inputs","pin_check","close"):
        assert getattr(_BoundChild,name) is getattr(api.Family,name),name
    child=_BoundChild()
    try:
        boundary=child.proof_inputs()
        assert boundary==dependency["proof_inputs"]
        assert b.meta(child.root/"verified.json")==b.part(dependency["receipt"])
        receipt=child.completed_receipt()
        assert receipt["complete_source"] is True and receipt["local_H7_only"] is True
        assert receipt["base_x"]==sorted(d.BASE) and receipt["before_o6"]==sorted(d.AFTER)
        assert receipt["nonwinning_positions"]==d.CHILD_NONWINNING
        assert receipt["excluded_X_win_indices"]==sorted(d.CHILD_WINS)
        child._adapter_union=b.merge(own_inputs,boundary)
        return child,boundary
    except BaseException:
        child.close()
        raise

class Family:
    def __init__(self):
        self._open(require_completed=True)

    @classmethod
    def _for_verifier(cls):
        self=cls.__new__(cls);self._open(require_completed=False);return self

    def _open(self,require_completed):
        self._closed=False;self._owner=object();self._issued=weakref.WeakSet()
        self._spec=b.authority();self._dependency=b.dependency(self._spec)
        self._own=b.own_inputs(self._spec);self._api=b.child_module(self._spec)
        self._child,self._child_boundary=_bound_child(self._api,self._own,self._dependency)
        self._pins=b.merge(self._own,self._child_boundary)
        self._receipt=None
        try:
            if require_completed:
                report=b.load(b.HERE/"verified.json",16<<20)
                assert report["format"]=="MAIN60-H6-ADAPTER-COMPLETE-V1"
                assert report["complete_local_H6_controller"] is True and report["frame"]==d.frame()
                assert report["whole_H6_router_complete"] is False and report["ordinary_opening_complete"] is False
                assert report["concrete_Lean_instance"] is False
                assert report["compiled_legal_X7_interfaces"]==d.INTERFACES
                assert report["runtime_H6_starts"]==d.ROOTS and report["max_start_remaining"]==3
                assert report["completed_child_inputs"]==self._child_boundary
                for key in ("all_excluded_X7_wins_unreachable","all_child_payload_identities_preserved",
                            "all_inherited_policy_methods_unchanged","actual_ordinary_timing_checked",
                            "closed_and_foreign_states_rejected","runtime_restored_after_nested_exception",
                            "completed_child_required_in_verifier"):
                    assert report[key] is True,key
                assert report["child_archive_replayed"] is False
                assert report["child_validity_inherited_from_completed_receipt"] is True
                outputs=report["gate_outputs"]
                assert len(outputs)==4
                assert {Path(name).name for name in outputs}=={"geometry.json","h6_flags.bin","x7_multiplicity.bin","runtime.json"}
                for name in outputs:assert b.safe(name).is_relative_to(b.HERE/"runs")
                self._pins=b.merge(self._pins,outputs)
                assert report["proof_inputs"]==self._pins
                self._pins[str((b.HERE/"verified.json").relative_to(b.ROOT))]=b.meta(b.HERE/"verified.json")
                self._receipt=report
            self.pin_check()
        except BaseException:
            self.close()
            raise

    def _issue(self,state):
        self._issued.add(state);return state

    def start(self,x6):
        assert not self._closed
        x=d.cells(x6);assert d.admits(x)
        assert 60 in d.BOARD-x-d.BEFORE and not d.won(d.AFTER)
        assert not d.holes(x,d.AFTER)
        return 60,self._issue(_Wait(self._owner,x,d.AFTER))

    def _adopt(self,child,xx,oo):
        assert isinstance(child,self._api._State) and child.owner is self._child._owner
        assert child.x==xx and child.o==oo and child.remaining in (0,1,2)
        if d.won(oo):
            return self._issue(_Terminal(self._owner,xx,oo,"OWIN",child))
        return self._issue(_Continuation(self._owner,child))

    def step(self,state,xp):
        assert not self._closed and isinstance(state,(_Wait,_Continuation))
        assert state.owner is self._owner and state in self._issued
        x,o=state.x,state.o
        assert len(x)==len(o) and not x&o and not d.won(x) and not d.won(o)
        assert type(xp) is int and xp in d.BOARD-x-o
        xx=x|{xp};assert not d.won(xx)
        if isinstance(state,_Wait):
            assert state.remaining==3 and d.admits(x) and o==d.AFTER
            q,child=self._child.reply(xx)
        else:
            assert state.child.owner is self._child._owner
            q,child=self._child.step(state.child,xp)
        if q is None:
            assert isinstance(state,_Continuation) and state.remaining==0
            assert child=="DRAW" and xx|o==d.BOARD and len(xx)==63 and len(o)==62
            return None,self._issue(_Terminal(self._owner,xx,o,"DRAW",None))
        assert type(q) is int and q in d.BOARD-xx-o
        oo=o|{q};result=self._adopt(child,xx,oo)
        assert result.x==xx and result.o==oo and result.child is child
        if state.remaining:assert result.remaining<state.remaining
        else:assert result.remaining==0
        return q,result

    def pin_check(self):
        assert not self._closed
        b.recheck(self._pins)
        assert self._child.proof_inputs()==self._child_boundary

    def completed_receipt(self):
        assert not self._closed and self._receipt is not None,"Completed H6 receipt required"
        self.pin_check();return b.read(b.encoded(self._receipt))

    def proof_inputs(self):
        assert not self._closed and self._receipt is not None,"Completed H6 receipt required"
        self.pin_check();return b.merge(self._pins)

    def close(self):
        if not self._closed:
            self._closed=True
            if hasattr(self,"_child"):self._child.close()
            self._issued.clear()

def completed_receipt():
    family=Family()
    try:return family.completed_receipt()
    finally:family.close()

def proof_inputs():
    family=Family()
    try:return family.proof_inputs()
    finally:family.close()
