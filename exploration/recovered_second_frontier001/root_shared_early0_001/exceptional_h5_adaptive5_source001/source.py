"""Three canonical H5=91 exceptional H6 controllers with pure and forced-response branches.

Only actual O wins or a full actual board stop the ordinary controller.
Pure descendants continue through O wins. Rank counts actual free cells.
"""
if not __debug__:raise RuntimeError("Assertions required")
from dataclasses import dataclass
import hashlib
from pathlib import Path
from types import MappingProxyType
import weakref
if __package__:
    from . import common as b
    from . import policy as p
else:
    import common as b
    import policy as p
d=b.d

@dataclass(frozen=True,eq=False)
class _Virtual:
    owner: object
    x: frozenset
    o: frozenset
    kind: str
    policy: object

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
        self._closed=False;self._owner=object()
        self._issued=weakref.WeakKeyDictionary();self._virtual_issued=weakref.WeakKeyDictionary()
        self._stream=None;self._api=None;self._receipt=None
        try:
            default=None
            if root is None:
                assert completed
                default=b.load(b.HERE/"complete.json")
                assert set(default)=={"format","root","authority","verified"}
                assert default["format"]=="EXCEPTIONAL-H5-ADAPTIVE5-DEFAULT-V1"
                self.root=b.ROOT/default["root"]
            else:self.root=Path(root)
            assert self.root.resolve()==self.root and self.root.parent==b.HERE/"runs"
            self._spec=b.authority();self._pins=b.merge(b.initial_inputs(self._spec),b.data_inputs(self.root))
            records,bindings,witnesses,index=b.data(self._spec,self.root)
            self._rows=MappingProxyType({t:(r["frame"],r["offset"],r["bytes"],r["sha256"]) for t,r in records.items()})
            self._bindings=MappingProxyType({key:(v["cell"],v["token"],v["reply"]) for key,v in bindings.items()})
            self._witnesses=MappingProxyType({t:(v["frame"],v["index"],v["cell"]) for t,v in witnesses.items()})
            if completed:
                report=b.load(self.root/"verified.json",2<<20)
                assert report["format"]=="EXCEPTIONAL-H5-ADAPTIVE5-COMPLETE-V1"
                assert report["complete_source"] is True and report["complete_local_H6_controller"] is True
                assert report["scope"]==d.scope() and report["statistics"]==d.statistics()
                assert report["rank_semantics"]=="actual_free_cells" and report["max_start_remaining"]==113
                assert report["runtime_H6_starts"]==3 and report["runtime_H7_interfaces"]==339
                assert report["pure_bindings"]==339 and report["selected_supports"]==119
                assert report["used_supports"]==119 and report["planar_local_games"]==595
                assert report["pure_fixture_steps"]==6661
                assert report["runtime_counter_H8_interfaces"]==333 and report["ordinary_root_fixture_count"]==669
                assert report["runtime_access_scope"]=="authenticated_cache_inside_bounded_phases"
                assert report["strict_rehash_at_every_runtime_callback"] is False
                for flag in b.COMPLETE_FLAGS:assert report[flag] is True,flag
                for flag in ("whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance",
                             "candidate_validity_inherited","saved_candidate_selector_used"):
                    assert report[flag] is False,flag
                expected=b.receipt_inputs(self._spec,self.root);assert report["proof_inputs"]==expected
                self._pins=expected
                self._pins[str((self.root/"verified.json").relative_to(b.ROOT))]=b.meta(self.root/"verified.json")
                self._receipt=report
            if default is not None:
                assert default["authority"]==b.meta(b.HERE/"authority.json")
                assert default["verified"]==b.meta(self.root/"verified.json")
                self._pins[str((b.HERE/"complete.json").relative_to(b.ROOT))]=b.meta(b.HERE/"complete.json")
            self.pin_check();self._stream=(self.root/"policies.jsonl").open("rb")
            # A later authenticated parent may install its public hook first.
        except BaseException:self.close();raise
    def _public(self):
        assert not self._closed
        api=b.public(self._spec,self._pins)
        if self._api is None:self._api=api
        assert api is self._api;return api
    @staticmethod
    def _json_refs(value,refs,depth=0):
        assert depth<=16
        if type(value) is dict:
            assert all(type(k) is str for k in value)
            refs.append(value)
            for key in sorted(value):Family._json_refs(value[key],refs,depth+1)
        elif type(value) is list:
            refs.append(value)
            for item in value:Family._json_refs(item,refs,depth+1)
        else:assert value is None or type(value) in (str,int,bool)
    def _virtual_seal(self,value):
        assert type(value) is _Virtual and value.owner is self._owner
        assert type(value.x) is frozenset and type(value.o) is frozenset
        assert type(value.kind) is str and value.kind in ("pure","DRAW")
        refs=[];self._json_refs(value.policy,refs)
        raw=[sorted(value.x),sorted(value.o),value.kind,value.policy]
        return tuple(refs),hashlib.sha256(b.encoded(raw)).hexdigest()
    @staticmethod
    def _same_seal(current,saved):
        refs,digest=current;old,expected=saved
        assert len(refs)==len(old) and all(x is y for x,y in zip(refs,old)) and digest==expected,"Issued descendant changed"
    def _check_virtual(self,value):
        assert type(value) is _Virtual and value.owner is self._owner and value in self._virtual_issued
        self._same_seal(self._virtual_seal(value),self._virtual_issued[value])
    def _virtual(self,x,o,kind,payload):
        x,o=d.cells(x),d.cells(o)
        assert not x&o and not d.won(x)
        if kind=="pure":
            assert len(x)==len(o)
            assert set(payload)=={"mode","remaining","x","o","certificate"}
            assert payload["mode"]=="pure" and payload["remaining"]==0
            assert payload["x"]==sorted(x) and payload["o"]==sorted(o)
            p.flat(payload["certificate"])
        else:
            assert kind=="DRAW" and x|o==d.BOARD and len(x)==63 and len(o)==62
            assert payload=={"mode":"DRAW","remaining":0,"x":sorted(x),"o":sorted(o)}
        value=_Virtual(self._owner,x,o,kind,payload)
        self._virtual_issued[value]=self._virtual_seal(value);return value
    def _state_seal(self,state):
        assert type(state) is _State and state.owner is self._owner
        assert type(state.x) is frozenset and type(state.o) is frozenset
        assert type(state.remaining) is int and type(state.kind) is str
        refs=[]
        def value(v,depth=0):
            assert depth<=16
            if type(v) is _Virtual:
                self._check_virtual(v);vv,digest=self._virtual_seal(v);refs.append(v);refs.extend(vv)
                return ["virtual",sorted(v.x),sorted(v.o),v.kind,v.policy]
            if type(v) is list:
                refs.append(v);return [value(c,depth+1) for c in v]
            assert v is None or type(v) in (int,str);return v
        raw=[sorted(state.x),sorted(state.o),state.remaining,state.kind,value(state.policy)]
        return tuple(refs),hashlib.sha256(b.encoded(raw)).hexdigest()
    def _check_state(self,state):
        assert type(state) is _State and state.owner is self._owner and state in self._issued
        self._same_seal(self._state_seal(state),self._issued[state])
    def _issue(self,x,o,kind,payload):
        x,o=d.cells(x),d.cells(o);assert not x&o and not d.won(x)
        if d.won(o):
            assert len(x)==len(o);kind="OWIN"
        if kind=="DRAW":
            assert x|o==d.BOARD and len(x)==63 and len(o)==62 and not d.won(o)
            self._check_virtual(payload);assert payload.kind=="DRAW"
            assert payload.x==x and payload.o==o
        elif kind!="OWIN":
            assert kind in ("start","pending","single") and len(x)==len(o)
            assert x|o!=d.BOARD and not d.won(o)
            if kind=="start":
                assert type(payload) is int and payload in range(d.ROOT_COUNT)
                assert x==d.BASES[payload] and o==d.BEFORES[payload]
            elif kind=="pending":
                assert type(payload) is list and len(payload)==3
                a,q,value=payload;self._check_virtual(value)
                assert type(a) is int and a==d.A and type(q) is int and q==d.FORCED_REPLY
                f=d.pending_frame(x,o)
                assert f in range(d.ROOT_COUNT,d.FRAME_COUNT) and value.kind=="pure"
                assert value.x==x|{a} and value.o==o|{q}
                assert a in d.BOARD-x-o and d.B in o and d.won(o|{a})
            else:
                self._check_virtual(payload);assert payload.kind=="pure"
                assert payload.x==x and payload.o==o
        rank=0 if kind in ("OWIN","DRAW") else len(d.BOARD-x-o)
        assert 0<=rank<=113
        state=_State(self._owner,x,o,rank,kind,payload)
        self._issued[state]=self._state_seal(state);return state
    def _ordinary(self,value):
        self._check_virtual(value)
        kind="DRAW" if value.kind=="DRAW" else "single"
        return self._issue(value.x,value.o,kind,value)
    def _row(self,token):
        assert not self._closed and type(token) is int and token in self._rows
        f,offset,size,digest=self._rows[token]
        self._stream.seek(offset);raw=self._stream.read(size)
        assert len(raw)==size and hashlib.sha256(raw).hexdigest()==digest
        record=p.record(b.read(raw));assert record[0]==f and b.encoded(record)==raw
        return record
    def _leaf(self,f,index):
        cell,token,q=self._bindings[(f,index)]
        assert cell==d.VARIABLES[f][index]
        ff,row=self._row(token);assert ff==f
        x=d.decode(f,index);o=d.BEFORES[f]
        assert frozenset(row[0])==o|{q} and p.legal_reply(x,o,q)
        h=d.holes(x,o);assert not h or h==frozenset((q,))
        payload=self._public().pure_policy(x,o|{q},row[1:])
        return q,self._virtual(x,o|{q},"pure",payload)
    def _virtual_step(self,value,xp):
        self._check_virtual(value)
        assert value.kind=="pure" and type(xp) is int and xp in d.BOARD-value.x-value.o
        xx=value.x|{xp};assert not d.won(xx)
        q,payload=self._public().pure_step(value.policy,xp)
        if q is None:
            assert payload=={"mode":"DRAW","remaining":0,"x":sorted(xx),"o":sorted(value.o)}
            assert xx|value.o==d.BOARD and len(xx)==63 and len(value.o)==62
            return None,self._virtual(xx,value.o,"DRAW",payload)
        assert p.legal_reply(xx,value.o,q)
        return q,self._virtual(xx,value.o|{q},"pure",payload)
    def start(self,x6):
        assert not self._closed
        f=d.root_index(x6);x=d.cells(x6);assert not d.won(x)
        self._public()
        return 20,self._issue(x,d.BEFORES[f],"start",f)
    reply=start
    def step(self,state,xp):
        assert not self._closed
        self._check_state(state)
        assert state.kind in ("start","pending","single")
        assert state.remaining==len(d.BOARD-state.x-state.o)>0
        assert type(xp) is int and xp in d.BOARD-state.x-state.o
        xx=state.x|{xp};assert not d.won(xx),"X wins before the O reply"
        self._public()
        if state.kind=="start":
            f=state.policy;assert type(f) is int and f in range(d.ROOT_COUNT)
            assert state.x==d.BASES[f] and state.o==d.BEFORES[f]
            forced_frame=d.COUNTER_FRAMES.get((f,xp))
            if forced_frame is not None:
                assert p.legal_reply(xx,state.o,d.B) and not d.won(state.o|{d.B})
                q,value=self._leaf(forced_frame,d.SELECTED[forced_frame][0])
                assert q==d.FORCED_REPLY and value.x==xx|{d.A}
                assert value.o==state.o|{d.B,q}
                return d.B,self._issue(xx,state.o|{d.B},"pending",[d.A,q,value])
            q,value=self._leaf(f,d.VARIABLES[f].index(xp))
            assert value.x==xx and value.o==state.o|{q}
            return q,self._ordinary(value)
        if state.kind=="pending":
            a,q,value=state.policy;self._check_virtual(value)
            assert a==d.A and a in d.BOARD-state.x-state.o and d.B in state.o
            if xp==a:
                assert value.x==xx
                if q is None:
                    assert value.kind=="DRAW" and value.o==state.o and xx|state.o==d.BOARD
                    return None,self._ordinary(value)
                assert p.legal_reply(xx,state.o,q) and value.o==state.o|{q}
                return q,self._ordinary(value)
            assert q is not None,"A full virtual book leaves only the endpoint"
            assert p.legal_reply(xx,state.o,a) and d.won(state.o|{a})
            return a,self._issue(xx,state.o|{a},"OWIN",None)
        value=state.policy;self._check_virtual(value)
        assert value.x==state.x and value.o==state.o and value.kind=="pure"
        q,child=self._virtual_step(value,xp);return q,self._ordinary(child)
    def max_remaining(self):
        assert not self._closed;return 113
    def pin_check(self):
        assert not self._closed;b.recheck(self._pins)
    def completed_receipt(self):
        assert not self._closed and self._receipt is not None,"Completed cold source required"
        self.pin_check();return b.read(b.encoded(self._receipt))
    def proof_inputs(self):
        assert not self._closed and self._receipt is not None,"Completed cold source required"
        self.pin_check();return b.merge(self._pins)
    def close(self):
        if not self._closed:
            self._closed=True
            if self._stream is not None:self._stream.close()
            self._issued.clear();self._virtual_issued.clear()
            for name in ("_stream","_api","_rows","_bindings","_witnesses"):setattr(self,name,None)
def completed_receipt(root=None):
    family=Family(root)
    try:return family.completed_receipt()
    finally:family.close()
def proof_inputs(root=None):
    family=Family(root)
    try:return family.proof_inputs()
    finally:family.close()
