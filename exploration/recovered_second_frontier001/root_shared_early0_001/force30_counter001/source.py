"""Ordinary force30 counter: preserve exact pure payloads across delayed handoff."""
if not __debug__:raise RuntimeError("Assertions required")
from dataclasses import dataclass
from pathlib import Path
import weakref
if __package__:
    from . import common as b
    from . import collision
else:
    import common as b
    import collision
d=b.d

@dataclass(frozen=True,eq=False)
class _Wait:
    owner: object
    x: frozenset
    o: frozenset
    variable: int
    remaining: int

@dataclass(frozen=True,eq=False)
class _Pending:
    owner: object
    x: frozenset
    o: frozenset
    variable: int
    saved_move: int
    virtual: object
    remaining: int=1

@dataclass(frozen=True,eq=False)
class _Continuation:
    owner: object
    provider: object
    payload: object
    @property
    def x(self):return self.provider.boards(self.payload)[0]
    @property
    def o(self):return self.provider.boards(self.payload)[1]
    @property
    def remaining(self):return self.provider.remaining(self.payload)

@dataclass(frozen=True,eq=False)
class _Terminal:
    owner: object
    x: frozenset
    o: frozenset
    result: str
    payload: object
    provider: object
    remaining: int=0

class Family:
    def __init__(self,root=None):self._open(root,True)
    @classmethod
    def _for_verifier(cls,root):
        self=cls.__new__(cls);self._open(root,False);return self

    def _open(self,root,require_completed):
        self._closed=False;self._owner=object();self._issued=weakref.WeakSet()
        self._spec=b.authority();self._pins=b.initial_inputs(self._spec)
        descriptor=None
        if root is None:
            assert require_completed
            descriptor=b.load(b.HERE/"complete.json")
            assert descriptor["format"]=="FORCE30-H6-DEFAULT-V1"
            root=b.ROOT/descriptor["root"]
        self.root=Path(root)
        assert self.root.resolve()==self.root and self.root.is_relative_to(b.HERE/"runs")
        self._api=self._public()
        self._data=b.load_source(self._spec,self.root,self._api)
        self._pins[str((self.root/"source.json").relative_to(b.ROOT))]=b.meta(self.root/"source.json")
        self._pure=collision.Pure(self._api)
        self._collision=collision.Provider(self._api,self._data)
        self._collision_boundary=self._collision.proof_inputs()
        self._pins=b.merge(self._pins,self._collision_boundary)
        self._start_remaining=max(2,self._collision.max_remaining+1)
        self._receipt=None
        try:
            if require_completed:
                report=b.load(self.root/"verified.json")
                assert report["format"]=="FORCE30-H6-COUNTER-COMPLETE-V1"
                assert report["complete_controller"] is True and report["frame"]==d.frame()
                assert report["whole_H6_router_complete"] is False
                assert report["ordinary_opening_complete"] is False and report["concrete_Lean_instance"] is False
                assert report["route_counts"]==d.COUNTS and report["fresh_initial_certificates"]==225
                assert report["runtime_H6_starts"]==114 and report["runtime_X7_interfaces"]==12882
                assert report["runtime_delayed_handoffs"]==12432 and report["runtime_O8_OWIN_samples"]==12432
                assert report["native_O8_win_branches"]==1367520
                assert report["fresh_delayed_child_certificates"]==12432
                assert report["collision"]=={"kind":self._collision.kind,"proof_inputs":self._collision_boundary}
                assert report["max_start_remaining"]==self._start_remaining
                for key in ("fresh_all_initial_local_games","fresh_all_initial_actual_matchings",
                    "all_delayed_actual_child_matchings_checked","native_all_O8_win_deviations_checked",
                    "exact_pure_payload_identity_preserved","saved_move_replayed_on_virtual_endpoint34",
                    "actual_ordinary_timing_checked","foreign_fabricated_closed_terminal_reuse_rejected",
                    "runtime_restored_after_nested_exception","pure_virtual_full_board_DRAW_checked",
                    "loaded_python_inputs_bound","candidate_inputs_supply_no_validity"):
                    assert report[key] is True,key
                outputs=report["gate_outputs"]
                assert len(outputs)==3 and {Path(name).name for name in outputs}=={
                    "geometry.json","certificates.json","runtime.json"}
                assert all(b.safe(name).parent==self.root for name in outputs)
                self._pins=b.merge(self._pins,outputs)
                assert report["proof_inputs"]==self._pins
                self._pins[str((self.root/"verified.json").relative_to(b.ROOT))]=b.meta(self.root/"verified.json")
                self._receipt=report
            if descriptor is not None:
                assert descriptor["authority"]==b.meta(b.HERE/"authority.json")
                assert descriptor["verified"]==b.meta(self.root/"verified.json")
                self._pins[str((b.HERE/"complete.json").relative_to(b.ROOT))]=b.meta(b.HERE/"complete.json")
            self.pin_check()
        except BaseException:
            self.close();raise

    def _public(self):
        assert not self._closed
        api=b.public(self._spec,self._pins)
        if hasattr(self,"_api"):assert api is self._api
        return api

    def _issue(self,value):self._issued.add(value);return value

    def _endpoint(self,value,endpoint):
        record=self._data["targets"][d.endpoint_key(value,endpoint)]
        oo,axis,masks=self._data["supports"][record["token"]-1]
        payload=self._pure.policy(record["x"],oo,[axis,masks])
        assert record["reply"]==66-endpoint
        return record["reply"],payload

    def start(self,x6):
        assert not self._closed
        x=d.cells(x6);value=d.variable(x)
        assert 30 in d.BOARD-x-d.BEFORE and not d.won(d.AFTER) and not d.holes(x,d.AFTER)
        return 30,self._issue(_Wait(self._owner,x,d.AFTER,value,self._start_remaining))

    def _adopt(self,provider,payload,xx,oo):
        assert provider in (self._pure,self._collision)
        assert provider.boards(payload)==(xx,oo)
        remaining=provider.remaining(payload)
        assert type(remaining) is int and 0<=remaining<=provider.max_remaining
        if d.won(oo):return self._issue(_Terminal(self._owner,xx,oo,"OWIN",payload,provider))
        return self._issue(_Continuation(self._owner,provider,payload))

    def step(self,state,xp):
        assert not self._closed and isinstance(state,(_Wait,_Pending,_Continuation))
        assert state.owner is self._owner and state in self._issued
        x,o=state.x,state.o
        assert len(x)==len(o) and not x&o and not d.won(x) and not d.won(o)
        assert type(xp) is int and xp in d.BOARD-x-o
        xx=x|{xp};assert not d.won(xx)
        self._public()
        if isinstance(state,_Wait):
            value=state.variable
            assert d.variable(x)==value and o==d.AFTER and state.remaining==self._start_remaining
            if value in d.ENDPOINTS:
                if xp==66-value:
                    provider=self._collision;q,payload=provider.reply(xx)
                else:
                    provider=self._pure;q,payload=self._endpoint(xp,value)
            elif xp in d.ENDPOINTS:
                provider=self._pure;q,payload=self._endpoint(value,xp)
            else:
                q,virtual=self._endpoint(value,34)
                assert q==32 and q in d.BOARD-xx-o
                assert self._pure.boards(virtual)==(d.BASE|{value,34},o|{32})
                assert xp in d.BOARD-(d.BASE|{value,34})-(o|{32})
                result=self._issue(_Pending(self._owner,xx,o|{32},value,xp,virtual))
                assert not d.won(result.o) and result.remaining<state.remaining
                return q,result
        elif isinstance(state,_Pending):
            assert x==d.BASE|{state.variable,state.saved_move} and o==d.AFTER|{32}
            assert state.variable in d.REGULAR and state.saved_move not in d.ENDPOINTS
            assert self._pure.boards(state.virtual)==(d.BASE|{state.variable,34},o)
            if xp!=34:
                assert 34 in d.BOARD-xx-o and d.won(o|{34})
                return 34,self._issue(_Terminal(self._owner,xx,o|{34},"OWIN",None,None))
            # 34 already belongs to virtual X. Replay the saved actual X7 move.
            provider=self._pure;q,payload=provider.step(state.virtual,state.saved_move)
        else:
            provider=state.provider
            assert provider in (self._pure,self._collision)
            q,payload=provider.step(state.payload,xp)
        if q is None:
            assert isinstance(state,_Continuation) and state.remaining==0
            assert provider.boards(payload)==(xx,o) and provider.remaining(payload)==0
            assert xx|o==d.BOARD and len(xx)==63 and len(o)==62
            return None,self._issue(_Terminal(self._owner,xx,o,"DRAW",payload,provider))
        assert type(q) is int and q in d.BOARD-xx-o
        result=self._adopt(provider,payload,xx,o|{q})
        assert result.payload is payload and result.x==xx and result.o==o|{q}
        if state.remaining:assert result.remaining<state.remaining
        else:assert result.remaining==0
        return q,result

    def pin_check(self):
        assert not self._closed
        b.recheck(self._pins)
        assert self._collision.proof_inputs()==self._collision_boundary

    def proof_inputs(self):
        assert not self._closed and self._receipt is not None,"Completed force30 receipt required"
        self.pin_check();return b.merge(self._pins)

    def completed_receipt(self):
        assert not self._closed and self._receipt is not None,"Completed force30 receipt required"
        self.pin_check();return b.read(b.encoded(self._receipt))

    def close(self):
        if not self._closed:
            self._closed=True;self._issued.clear()
            if hasattr(self,"_pure"):self._pure.close()
            if hasattr(self,"_collision"):self._collision.close()

def proof_inputs():
    family=Family()
    try:return family.proof_inputs()
    finally:family.close()

def completed_receipt():
    family=Family()
    try:return family.completed_receipt()
    finally:family.close()
