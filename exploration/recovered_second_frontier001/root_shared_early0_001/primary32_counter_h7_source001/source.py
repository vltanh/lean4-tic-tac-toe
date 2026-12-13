"""Ordinary O7=32 counter on an exact 53,262-board H7 domain."""
if not __debug__:raise RuntimeError("Assertions required")
from dataclasses import dataclass
import hashlib
from pathlib import Path
import weakref
if __package__:
    from . import common as b
    from . import policy as p
else:
    import common as b
    import policy as p
d=b.d

@dataclass(frozen=True,eq=False)
class _State:
    owner: object
    x: frozenset
    o: frozenset
    remaining: int
    kind: str
    policy: object

class Family:
    def __init__(self,root=None):self._open(root,True)

    @classmethod
    def _for_verifier(cls,root):
        self=cls.__new__(cls);self._open(root,False);return self

    def _open(self,root,completed):
        self._closed=False;self._owner=object();self._issued=weakref.WeakKeyDictionary()
        self._stream=None;self._api=None;self._receipt=None
        try:
            default=None
            if root is None:
                assert completed
                default=b.load(b.HERE/"complete.json")
                assert default["format"]=="PRIMARY32-COUNTER-DEFAULT-V1"
                self.root=b.ROOT/default["root"]
            else:self.root=Path(root)
            assert self.root.resolve()==self.root and self.root.is_relative_to(b.HERE/"runs")
            self._spec=b.authority();self._pins=b.merge(b.initial_inputs(self._spec),b.data_inputs(self.root))
            self._rows,self._bindings,self._index=b.data(self._spec,self.root)
            if completed:
                report=b.load(self.root/"verified.json",2<<20)
                assert report["format"]=="PRIMARY32-COUNTER-COMPLETE-V1"
                assert report["complete_source"] is True and report["complete_declared_domain"] is True
                assert report["scope"]==d.scope() and report["statistics"]==d.statistics()
                assert report["runtime_source_replies"]==d.SELECTED
                assert report["runtime_counter_callbacks"]==2*d.SELECTED
                assert report["runtime_actual_OWIN_samples"]==d.SELECTED
                assert report["runtime_pure_handoffs"]==d.SELECTED and report["max_reply_remaining"]==1
                assert report["native_counter_callbacks"]==111*d.SELECTED
                assert report["native_actual_OWIN_deviations"]==110*d.SELECTED
                assert report["selected_supports"]==d.SUPPORTS
                assert report["public_certificate_witnesses"]==d.SUPPORTS
                for flag in ("all_native_interfaces_fresh","all_native_matchings_fresh",
                             "all_selected_supports_public_checked","all_OWIN_deviations_actual",
                             "all_runtime_forced_handoffs_replayed","all_runtime_OWIN_samples_actual",
                             "all_child_payload_identities_preserved","ordinary_OWIN_stops",
                             "full_board_DRAW_guard_checked","runtime_restored_after_nested_exception",
                             "issued_state_mutations_rejected","all_required_batches_complete",
                             "fresh_explicit_and_no_argument_defaults_checked"):
                    assert report[flag] is True,flag
                for flag in ("whole_H7_frame_complete","whole_H6_router_complete",
                             "ordinary_opening_complete","concrete_Lean_instance"):
                    assert report[flag] is False,flag
                expected=b.receipt_inputs(self._spec,self.root)
                assert report["proof_inputs"]==expected
                self._pins=expected
                self._pins[str((self.root/"verified.json").relative_to(b.ROOT))]=b.meta(self.root/"verified.json")
                self._receipt=report
            if default is not None:
                assert set(default)=={"format","root","authority","verified"}
                assert default["authority"]==b.meta(b.HERE/"authority.json")
                assert default["verified"]==b.meta(self.root/"verified.json")
                self._pins[str((b.HERE/"complete.json").relative_to(b.ROOT))]=b.meta(b.HERE/"complete.json")
            self.pin_check()
            self._stream=(self.root/"policies.jsonl").open("rb")
            # Public runtime loading is deferred for a later authenticated parent bridge.
        except BaseException:
            self.close();raise

    def _public(self):
        assert not self._closed
        api=b.public(self._spec,self._pins)
        if self._api is None:self._api=api
        assert api is self._api
        return api

    @staticmethod
    def _fingerprint(state):
        return hashlib.sha256(b.encoded([sorted(state.x),sorted(state.o),
            state.remaining,state.kind,state.policy])).hexdigest()

    def _issue(self,state):
        assert state.owner is self._owner
        self._issued[state]=(state.policy,self._fingerprint(state))
        return state

    def _check_state(self,state):
        assert isinstance(state,_State) and state.owner is self._owner and state in self._issued
        assert type(state.x) is frozenset and type(state.o) is frozenset
        assert type(state.remaining) is int and type(state.kind) is str
        policy,digest=self._issued[state]
        assert state.policy is policy and self._fingerprint(state)==digest,"Issued state was modified"

    def _pure_state(self,x,o,payload):
        x,o=d.cells(x),d.cells(o)
        assert set(payload)=={"mode","remaining","x","o","certificate"}
        assert payload["mode"]=="pure" and payload["remaining"]==0
        assert payload["x"]==sorted(x) and payload["o"]==sorted(o)
        assert len(x)==len(o) and not x&o and not d.won(x)
        p.flat(payload["certificate"])
        kind="OWIN" if d.won(o) else "pure"
        return self._issue(_State(self._owner,x,o,0,kind,payload))

    def _row(self,token):
        assert not self._closed and type(token) is int and token in self._rows
        item=self._rows[token]
        self._stream.seek(item["offset"]);raw=self._stream.read(item["bytes"])
        assert {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}==b.part(item)
        row=p.normalize(b.read(raw));assert b.encoded(row)==raw
        return row

    def reply(self,x7):
        assert not self._closed
        x=d.cells(x7);index=d.index_of(x)
        assert index in d.INDEX_SET and not d.won(x)
        assert not {d.O7,d.FORCED_X8}&(x|d.BEFORE)
        self._public()
        binding=self._bindings[index];oo,axis,masks=self._row(binding["token"])
        q=binding["reply"]
        assert frozenset(oo)==d.H8_BEFORE|{q}
        assert p.legal_reply(x|{d.FORCED_X8},d.H8_BEFORE,q)
        pending={"index":index,"H8_index":binding["H8_index"],"token":binding["token"],
            "reply":q,"certificate":[axis,masks]}
        state=self._issue(_State(self._owner,x,d.H8_BEFORE,1,"counter",pending))
        assert not d.won(state.o)
        return d.O7,state

    def step(self,state,xp):
        assert not self._closed
        self._check_state(state)
        assert state.kind in ("counter","pure")
        self._public()
        assert type(xp) is int and xp in d.BOARD-state.x-state.o
        xx=state.x|{xp};assert not d.won(xx)
        if state.kind=="counter":
            assert state.remaining==1 and state.o==d.H8_BEFORE and not d.won(state.o)
            item=state.policy
            assert item["index"]==d.index_of(state.x)
            assert item["H8_index"]==d.TO_H8[item["index"]]
            if xp!=d.FORCED_X8:
                q=d.FORCED_X8;assert p.legal_reply(xx,state.o,q) and d.won(state.o|{q})
                return q,self._issue(_State(self._owner,xx,state.o|{q},0,"OWIN","OWIN"))
            assert d.index8(xx)==item["H8_index"]
            q=item["reply"];assert p.legal_reply(xx,state.o,q)
            payload=self._public().pure_policy(xx,state.o|{q},item["certificate"])
            result=self._pure_state(xx,state.o|{q},payload)
            assert result.kind=="pure"
            return q,result
        assert state.remaining==0
        q,payload=self._public().pure_step(state.policy,xp)
        if q is None:
            assert payload=={"mode":"DRAW","remaining":0,"x":sorted(xx),"o":sorted(state.o)}
            assert xx|state.o==d.BOARD and len(xx)==63 and len(state.o)==62 and not d.won(state.o)
            return None,self._issue(_State(self._owner,xx,state.o,0,"DRAW",payload))
        assert p.legal_reply(xx,state.o,q)
        return q,self._pure_state(xx,state.o|{q},payload)

    def max_remaining(self):
        assert not self._closed;return 1

    def pin_check(self):
        assert not self._closed;b.recheck(self._pins)

    def completed_receipt(self):
        assert not self._closed and self._receipt is not None,"Completed 53,262-board source receipt required"
        self.pin_check();return b.read(b.encoded(self._receipt))

    def proof_inputs(self):
        assert not self._closed and self._receipt is not None,"Completed 53,262-board source receipt required"
        self.pin_check();return b.merge(self._pins)

    def close(self):
        if not self._closed:
            self._closed=True
            if self._stream is not None:self._stream.close()
            self._issued.clear()
            for name in ("_stream","_api","_rows","_bindings","_index"):setattr(self,name,None)

def completed_receipt(root=None):
    family=Family(root)
    try:return family.completed_receipt()
    finally:family.close()

def proof_inputs(root=None):
    family=Family(root)
    try:return family.proof_inputs()
    finally:family.close()
