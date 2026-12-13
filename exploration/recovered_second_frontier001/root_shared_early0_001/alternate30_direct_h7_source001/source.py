"""Literal-domain pure H7 source; virtual O wins do not stop its continuation."""
if not __debug__:raise RuntimeError("Assertions required")
from dataclasses import dataclass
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
        self._closed=False;self._owner=object();self._issued=weakref.WeakSet()
        self._api=None;self._receipt=None
        try:
            default=None
            if root is None:
                assert completed
                default=b.load(b.HERE/"complete.json")
                assert default["format"]=="ALTERNATE30-DIRECT-H7-DEFAULT-V1"
                self.root=b.ROOT/default["root"]
            else:self.root=Path(root)
            assert self.root.resolve()==self.root and self.root.parent==b.HERE/"runs"
            self._spec=b.authority();self._pins=b.merge(b.initial_inputs(self._spec),b.data_inputs(self.root))
            self._rows,self._tokens,self._mask=b.data(self._spec,self.root)
            self._replies=[next(iter(frozenset(row[0])-d.BEFORE)) for row in self._rows]
            if completed:
                report=b.load(self.root/"verified.json")
                assert report["format"]=="ALTERNATE30-DIRECT-H7-COMPLETE-V1"
                assert report["complete_source"] is True and report["complete_ordinary_H7"] is True
                assert report["scope"]==b.scope(self._spec)
                assert report["raw_positions"]==d.TOTAL
                assert report["selected_positions"]==report["direct_positions"]==d.SELECTED
                assert report["excluded_positions"]==d.TOTAL-d.SELECTED
                assert report["original_supports"]==len(self._rows)
                assert report["runtime_source_replies"]==report["runtime_ordinary_replies"]==d.SELECTED
                assert report["runtime_outside_domain_rejections"]==d.TOTAL-d.SELECTED
                assert report["forced_initial_replies_checked"]==4 and report["max_reply_remaining"]==0
                for flag in ("all_selected_matchings_fresh","all_direct_certificates_public_checked",
                             "all_selected_X7_nonwinning","all_initial_forced_holes_blocked",
                             "all_child_payload_identities_preserved","all_ordinary_terminal_guards_checked",
                             "closed_and_foreign_states_rejected","runtime_restored_after_nested_exception"):
                    assert report[flag] is True,flag
                for flag in ("whole_H7_frame_complete","whole_H6_router_complete",
                             "ordinary_opening_complete","concrete_Lean_instance","candidate_validity_inherited"):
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
        except BaseException:
            self.close();raise

    def _public(self):
        assert not self._closed
        api=b.public(self._spec,self._pins)
        if self._api is None:self._api=api
        assert api is self._api
        return api

    def _issue(self,state):
        self._issued.add(state);return state

    def _pure(self,x,o,cert):
        return self._public().pure_policy(x,o,cert)

    def _pure_state(self,x,o,payload):
        x,o=d.cells(x),d.cells(o)
        assert set(payload)=={"mode","remaining","x","o","certificate"}
        assert payload["mode"]=="pure" and payload["remaining"]==0
        assert payload["x"]==sorted(x) and payload["o"]==sorted(o)
        assert len(x)==len(o) and not x&o and not d.won(x)
        p.flat(payload["certificate"])
        return self._issue(_State(self._owner,x,o,0,"pure",payload))

    def reply(self,x7):
        assert not self._closed
        x=d.cells(x7);index=d.index_of(x)
        assert d.selected(self._mask,index),"Outside authenticated literal source domain"
        assert not d.won(x)
        token=self._tokens[index];assert 0<token<=len(self._rows)
        oo,axis,masks=self._rows[token-1];q=self._replies[token-1]
        assert p.legal_reply(x,d.BEFORE,q) and oo==sorted(d.BEFORE|{q})
        forced=d.holes(x,d.BEFORE)
        assert len(forced)<=1 and (not forced or forced=={q})
        return q,self._pure_state(x,d.BEFORE|{q},self._pure(x,d.BEFORE|{q},[axis,list(masks)]))

    def step(self,state,xp):
        assert not self._closed and isinstance(state,_State)
        assert state.owner is self._owner and state in self._issued
        assert state.kind=="pure" and state.remaining==0
        assert type(xp) is int and xp in d.BOARD-state.x-state.o
        xx=state.x|{xp};assert not d.won(xx)
        q,payload=self._public().pure_step(state.policy,xp)
        if q is None:
            assert payload=={"mode":"DRAW","remaining":0,"x":sorted(xx),"o":sorted(state.o)}
            assert xx|state.o==d.BOARD and len(xx)==63 and len(state.o)==62
            return None,self._issue(_State(self._owner,xx,state.o,0,"DRAW",payload))
        assert p.legal_reply(xx,state.o,q)
        return q,self._pure_state(xx,state.o|{q},payload)

    def max_remaining(self):
        assert not self._closed;return 0

    def pin_check(self):
        assert not self._closed;b.recheck(self._pins)

    def completed_receipt(self):
        assert not self._closed and self._receipt is not None,"Completed literal-domain H7 receipt required"
        self.pin_check();return b.read(b.encoded(self._receipt))

    def proof_inputs(self):
        assert not self._closed and self._receipt is not None,"Completed literal-domain H7 receipt required"
        self.pin_check();return b.merge(self._pins)

    def close(self):
        if not self._closed:
            self._closed=True;self._issued.clear()
            for name in ("_api","_rows","_tokens","_mask"):setattr(self,name,None)

def completed_receipt(root=None):
    family=Family(root)
    try:return family.completed_receipt()
    finally:family.close()

def proof_inputs(root=None):
    family=Family(root)
    try:return family.proof_inputs()
    finally:family.close()
