"""Ordinary finite H7 source on a literal domain, with opaque issued states."""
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
                assert default["format"]=="ADAPTIVE-H7-FINITE-DEFAULT-V1"
                self.root=b.ROOT/default["root"]
            else:self.root=Path(root)
            assert self.root.resolve()==self.root and self.root.is_relative_to(b.HERE/"runs")
            self._spec=b.authority();self._pins=b.merge(b.initial_inputs(self._spec),b.data_inputs(self.root))
            self._entries,self._index=b.data(self._spec,self.root)
            if completed:
                report=b.load(self.root/"verified.json",16<<20)
                assert report["format"]=="ADAPTIVE-H7-FINITE-COMPLETE-V1"
                assert report["complete_source"] is True and report["complete_declared_domain"] is True
                assert report["scope"]==d.scope() and report["statistics"]==d.statistics()
                assert report["runtime_source_replies"]==len(d.INDICES)
                assert report["runtime_finite_callbacks"]==d.statistics()["callbacks"]
                assert report["runtime_finite_terminals"]==d.statistics()["terminals"]
                assert report["max_reply_remaining"]==2
                assert report["fresh_donor_priority_match_attempts"]==d.FIRST_FIT_CHECKS
                for flag in ("all_native_interfaces_fresh","all_native_matchings_fresh",
                             "all_pure_leaves_public_checked","all_OWIN_leaves_actual",
                             "all_runtime_callbacks_replayed","all_child_payload_identities_preserved",
                             "ordinary_OWIN_stops","full_board_DRAW_guard_checked",
                             "runtime_restored_after_nested_exception","all_adaptive_books_reconstructed",
                             "all_selected_H9_rows_reconstructed","all_donor_selectors_fresh",
                             "issued_state_mutations_rejected"):
                    assert report[flag] is True,flag
                for flag in ("complete_broad_H7_source","whole_H6_router_complete",
                             "ordinary_opening_complete","concrete_Lean_instance"):
                    assert report[flag] is False,flag
                expected=b.receipt_inputs(self._spec,self.root)
                assert report["proof_inputs"]==expected
                self._pins=expected
                self._pins[str((self.root/"verified.json").relative_to(b.ROOT))]=b.meta(self.root/"verified.json")
                self._receipt=report
            if default is not None:
                assert default["authority"]==b.meta(b.HERE/"authority.json")
                assert default["verified"]==b.meta(self.root/"verified.json")
                self._pins[str((b.HERE/"complete.json").relative_to(b.ROOT))]=b.meta(b.HERE/"complete.json")
            self.pin_check()
            self._stream=(self.root/"finite.policies.jsonl").open("rb")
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
        policy,digest=self._issued[state]
        assert state.policy is policy and self._fingerprint(state)==digest,"Issued state was modified"

    def _pure(self,x,o,cert):
        return self._public().pure_policy(x,o,cert)

    def _pure_state(self,x,o,payload):
        x,o=d.cells(x),d.cells(o)
        assert set(payload)=={"mode","remaining","x","o","certificate"}
        assert payload["mode"]=="pure" and payload["remaining"]==0
        assert payload["x"]==sorted(x) and payload["o"]==sorted(o)
        assert len(x)==len(o) and not x&o and not d.won(x)
        p.flat(payload["certificate"])
        kind="OWIN" if d.won(o) else "pure"
        return self._issue(_State(self._owner,x,o,0,kind,payload))

    def _state(self,x,o,policy,remaining):
        x,o=d.cells(x),d.cells(o)
        assert len(x)==len(o) and not x&o and not d.won(x)
        if isinstance(policy,dict):
            assert type(remaining) is int and remaining in (1,2) and not d.won(o)
            assert set(policy)=={"x","o","book","unknown"} and policy["unknown"]==[]
            assert policy["x"]==sorted(x) and policy["o"]==sorted(o)
            assert set(policy["book"])=={str(v) for v in d.BOARD-x-o}
            return self._issue(_State(self._owner,x,o,remaining,"finite",policy))
        if policy=="OWIN":
            assert d.won(o)
            return self._issue(_State(self._owner,x,o,0,"OWIN",policy))
        p.flat(policy)
        return self._pure_state(x,o,self._pure(x,o,policy))

    def _row(self,index):
        assert not self._closed and index in self._entries
        item=self._entries[index]
        self._stream.seek(item["offset"]);raw=self._stream.read(item["bytes"])
        import hashlib
        assert {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}==b.part(item)
        row=b.read(raw);assert b.encoded(row)==raw
        assert set(row)=={"index","reply","node"} and row["index"]==index and row["reply"]==item["reply"]
        return row,item

    def reply(self,x7):
        assert not self._closed
        x=d.cells(x7);index=d.index_of(x)
        assert index in d.INDICES and not d.won(x)
        self._public()
        row,item=self._row(index);q=row["reply"]
        assert p.legal_reply(x,d.BEFORE,q) and d.entry_reply_valid(x,q)
        return q,self._state(x,d.BEFORE|{q},row["node"],item["remaining"])

    def step(self,state,xp):
        assert not self._closed
        self._check_state(state)
        assert state.kind in ("pure","finite")
        self._public()
        assert type(xp) is int and xp in d.BOARD-state.x-state.o
        xx=state.x|{xp};assert not d.won(xx)
        if state.kind=="finite":
            assert state.remaining in (1,2) and not d.won(state.o)
            q,child=state.policy["book"][str(xp)]
            assert p.legal_reply(xx,state.o,q)
            result=self._state(xx,state.o|{q},child,state.remaining-1)
            assert result.remaining<state.remaining
            return q,result
        assert state.remaining==0
        q,payload=self._public().pure_step(state.policy,xp)
        if q is None:
            assert payload=={"mode":"DRAW","remaining":0,"x":sorted(xx),"o":sorted(state.o)}
            assert xx|state.o==d.BOARD and len(xx)==63 and len(state.o)==62
            return None,self._issue(_State(self._owner,xx,state.o,0,"DRAW",payload))
        assert p.legal_reply(xx,state.o,q)
        return q,self._pure_state(xx,state.o|{q},payload)

    def max_remaining(self):
        assert not self._closed
        return self._index["statistics"]["max_remaining"]

    def pin_check(self):
        assert not self._closed;b.recheck(self._pins)

    def completed_receipt(self):
        assert not self._closed and self._receipt is not None,"Completed literal H7 source receipt required"
        self.pin_check();return b.read(b.encoded(self._receipt))

    def proof_inputs(self):
        assert not self._closed and self._receipt is not None,"Completed literal H7 source receipt required"
        self.pin_check();return b.merge(self._pins)

    def close(self):
        if not self._closed:
            self._closed=True
            if self._stream is not None:self._stream.close()
            self._issued.clear()
            for name in ("_stream","_api","_entries","_index"):setattr(self,name,None)

def completed_receipt(root=None):
    family=Family(root)
    try:return family.completed_receipt()
    finally:family.close()

def proof_inputs(root=None):
    family=Family(root)
    try:return family.proof_inputs()
    finally:family.close()
