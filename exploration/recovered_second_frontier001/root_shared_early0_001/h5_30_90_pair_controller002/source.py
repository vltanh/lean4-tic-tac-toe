"""Ordinary 30/90 H5 composition over four authenticated H6 providers.

The provider reply and actual O6 are checked separately before exact child adoption.
Actual board ranks remain separate from the providers finite-stage ranks.
"""
if not __debug__:raise RuntimeError("Assertions required")
from dataclasses import dataclass
import hashlib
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
    remaining: int=115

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
    role: str
    child: object
    x: frozenset
    o: frozenset
    result: str
    remaining: int=0

def _bound_provider(api,parent,role):
    class _BoundProvider(api.Family):
        def _public(self,child=None):
            return parent._public(role,self,child)
    assert set(_BoundProvider.__dict__)-{"__module__","__doc__"}=={"_public"}
    for name,value in api.Family.__dict__.items():
        if callable(value) and name!="_public":
            assert getattr(_BoundProvider,name) is getattr(api.Family,name),name
    return _BoundProvider()

class Family:
    def __init__(self,root=None):
        self._open(root,True)

    @classmethod
    def _for_verifier(cls,root):
        self=cls.__new__(cls);self._open(root,False);return self

    def _open(self,root,require_completed):
        self._closed=False
        self._owner=object()
        self._issued=weakref.WeakKeyDictionary()
        self._children={}
        self._apis={}
        self._runtime=None
        self._receipt=None
        try:
            default=None
            if root is None:
                assert require_completed
                default=b.load(b.HERE/"complete.json")
                assert default["format"]=="H5-30-90-PAIR2-DEFAULT-V1"
                self.root=b.relative(default["root"],existing=False)
            else:self.root=Path(root)
            assert self.root.resolve()==self.root and self.root.parent==b.HERE/"runs"
            self._spec=b.authority()
            self._own=b.own_inputs(self._spec)
            self._dependencies={}
            self._child_receipts={}
            for role in b.ROLES:
                dep,receipt=b.dependency(self._spec,role)
                self._dependencies[role]=dep
                self._child_receipts[role]=receipt
            self._boundaries={role:b.merge(dep["proof_inputs"]) for role,dep in self._dependencies.items()}
            self._initial=b.merge(self._own,*self._boundaries.values())
            self._pins=b.merge(self._initial)
            # The full union precedes narrow90's constructor-time public access.
            for role in b.ROLES:
                api=b.provider_module(self._spec,role)
                self._apis[role]=api
                child=_bound_provider(api,self,role)
                self._children[role]=child
                assert child.proof_inputs()==self._boundaries[role]
                assert child.completed_receipt()==self._child_receipts[role]
                assert child.max_remaining()==b.MAX_REMAINING[role]
            if require_completed:
                report=b.load(self.root/"verified.json")
                assert report["format"]=="H5-30-90-PAIR2-COMPLETE-V1"
                assert report["complete_source"] is True and report["complete_local_H5_controller"] is True
                assert report["frame"]==d.frame()
                for key in ("whole_H5_router_complete","ordinary_opening_complete","concrete_Lean_instance"):
                    assert report[key] is False,key
                assert report["runtime_H5_starts"]==2 and report["runtime_X6_interfaces"]==230
                assert report["role_handoffs"]==d.ROLE_COUNTS and report["max_start_remaining"]==115
                assert report["rank_semantics"]=="actual_free_cells"
                assert report["child_rank_semantics"]==b.RANK_SEMANTICS
                assert report["ordinary_fixture_count"]==d.ORDINARY_FIXTURES
                assert report["fixture_batches"]==d.FIXTURE_BATCHES
                assert report["completed_child_inputs"]==self._boundaries
                for key in b.COMPLETION_FLAGS:assert report[key] is True,key
                assert report["child_validity_inherited_from_completed_receipts"] is True
                assert report["child_certificates_replayed"] is False
                outputs={str((self.root/name).relative_to(b.ROOT)):b.meta(self.root/name) for name in b.OUTPUTS}
                assert report["gate_outputs"]==outputs
                expected=b.merge(self._initial,outputs)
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

    def _public(self,role=None,provider=None,child=None):
        assert not self._closed
        self._runtime=b.public(self._pins,self._runtime)
        if role is None:
            assert provider is None and child is None
            return self._runtime
        assert role in self._apis
        api=self._apis[role]
        assert isinstance(provider,api.Family)
        if role in d.EARLY_ROLES:
            assert child is None and self._children.get(role) is provider
            result=api.b.public(provider._spec,self._pins)
            if provider._api is None:provider._api=result
            assert result is provider._api and result.runtime is self._runtime
            b.loaded_bound(self._pins)
            return result
        provider._runtime=api.b.public(self._pins,provider._runtime)
        assert provider._runtime is self._runtime
        if role=="narrow90":
            assert child is None or child is provider._child
            assert provider._api.runtime is self._runtime
            assert provider._api.response is self._runtime.proof.response
            return self._runtime
        assert role in d.FIXED_ROLES
        if child is None:return self._runtime
        names=[name for name,value in provider._children.items() if value is child]
        assert len(names)==1
        name=names[0];lower_api=provider._apis[name]
        lower=child._child if name=="direct" else child
        result=lower_api.b.public(lower._spec,self._pins)
        assert result.runtime is self._runtime
        if name in provider._public_apis:assert result is provider._public_apis[name]
        else:provider._public_apis[name]=result
        b.loaded_bound(self._pins)
        return result

    @staticmethod
    def _json_refs(value,refs,depth=0):
        assert depth<=32
        if isinstance(value,dict):
            assert type(value) is dict and all(type(k) is str for k in value)
            refs.append(value)
            for key in sorted(value):Family._json_refs(value[key],refs,depth+1)
        elif isinstance(value,list):
            assert type(value) is list;refs.append(value)
            for item in value:Family._json_refs(item,refs,depth+1)
        else:assert value is None or type(value) in (str,int,bool)

    def _child_value(self,role,child,refs):
        provider=self._children[role];api=self._apis[role]
        if role in d.EARLY_ROLES:
            assert type(child) is api._State and child.owner is provider._owner and child in provider._issued
            assert type(child.x) is frozenset and type(child.o) is frozenset
            assert type(child.remaining) is int and 0<=child.remaining<=113
            assert type(child.kind) is str and child.kind in ("start","pending","single","OWIN","DRAW")
            if child.kind=="pending":assert role=="exceptional4"
            assert child.remaining==(0 if child.kind in ("OWIN","DRAW") else len(d.BOARD-child.x-child.o))
            provider._check_state(child)
            nested,digest=provider._state_seal(child)
            refs.append(child);refs.extend(nested)
            return [role,"_State",digest]
        assert type(child) in (api._Wait,api._Continuation,api._Terminal)
        assert child.owner is provider._owner and child in provider._issued
        assert type(child.x) is frozenset and type(child.o) is frozenset
        assert type(child.remaining) is int and 0<=child.remaining<=b.MAX_REMAINING[role]
        refs.append(child)
        if role in d.FIXED_ROLES:
            provider._check_state(child)
            nested,digest=provider._seal(child)
            refs.extend(nested)
            return [role,type(child).__name__,digest]
        assert role=="narrow90"
        result=child.result if type(child) is api._Terminal else "CONTINUE"
        assert type(result) is str and result in ("CONTINUE","OWIN","DRAW")
        value=["narrow90",type(child).__name__,sorted(child.x),sorted(child.o),child.remaining,result]
        if type(child) is not api._Wait:
            assert type(child.child) is dict
            self._json_refs(child.child,refs);value.append(child.child)
            if type(child) is api._Continuation:
                assert api.b.payload_pin(child.child)==child.payload_pin
                value.append(list(child.payload_pin))
        return value

    def _seal(self,state):
        assert type(state) in (_Wait,_Continuation,_Terminal) and state.owner is self._owner
        assert type(state.x) is frozenset and type(state.o) is frozenset
        assert type(state.remaining) is int and 0<=state.remaining<=115
        assert state.remaining==(0 if type(state) is _Terminal else len(d.BOARD-state.x-state.o))
        if type(state) is not _Terminal:assert state.remaining>0
        refs=[]
        if type(state) is _Wait:
            value=["wait",sorted(state.x),sorted(state.o),state.remaining]
        else:
            assert type(state.role) is str and state.role in self._children
            child=self._child_value(state.role,state.child,refs)
            result=state.result if type(state) is _Terminal else "CONTINUE"
            assert type(result) is str and result in ("CONTINUE","OWIN","DRAW")
            value=["issued",sorted(state.x),sorted(state.o),state.remaining,state.role,result,child]
        raw=b.encoded(value);assert len(raw)<=4<<20
        return tuple(refs),hashlib.sha256(raw).hexdigest()

    def _issue(self,state):
        self._issued[state]=self._seal(state);return state

    def _check_state(self,state):
        assert type(state) in (_Wait,_Continuation,_Terminal) and state.owner is self._owner
        assert state in self._issued
        saved_refs,saved_digest=self._issued[state]
        refs,digest=self._seal(state)
        assert len(refs)==len(saved_refs) and all(a is z for a,z in zip(refs,saved_refs))
        assert digest==saved_digest,"Issued state or descendant payload was modified"

    def max_remaining(self):
        assert not self._closed;return 115

    def start(self,x5):
        assert not self._closed
        x=d.start(x5);self._public()
        return d.o5(x),self._issue(_Wait(self._owner,x,d.after(x)))

    def _child_result(self,role,child):
        self._child_value(role,child,[])
        api=self._apis[role]
        if role in d.EARLY_ROLES:
            return child.kind if child.kind in ("OWIN","DRAW") else "CONTINUE"
        return child.result if type(child) is api._Terminal else "CONTINUE"

    def _adopt(self,role,child,xx,oo):
        provider=self._children[role]
        result=self._child_result(role,child)
        assert child.owner is provider._owner and child.x==xx and child.o==oo
        if d.won(oo):
            assert result=="OWIN" and child.remaining==0
            return self._issue(_Terminal(self._owner,role,child,xx,oo,"OWIN"))
        assert result=="CONTINUE"
        remaining=len(d.BOARD-xx-oo);assert 0<remaining<115
        return self._issue(_Continuation(self._owner,role,child,xx,oo,remaining))

    def step(self,state,xp):
        assert not self._closed
        self._check_state(state)
        assert type(state) in (_Wait,_Continuation)
        x,o=state.x,state.o
        assert len(x)==len(o) and not x&o and not d.won(x) and not d.won(o)
        assert state.remaining==len(d.BOARD-x-o)>0
        assert type(xp) is int and xp in d.BOARD-x-o
        xx=x|{xp};assert not d.won(xx),"An X win precedes every O reply"
        if type(state) is _Wait:
            assert x in d.ROOTS and o==d.after(x) and state.remaining==115
            role,index,actual,canonical=d.route(xx)
            provider=self._children[role];self._public(role,provider)
            provider_reply,child=provider.start(xx)
            assert type(provider_reply) is int and provider_reply==canonical
            self._child_value(role,child,[])
            assert child.owner is provider._owner and child in provider._issued and child.x==xx
            if role in d.RETIMED_ROLES:
                # The canonical reply is already the actual O5. Only 91 is exposed.
                assert canonical in o and actual==91 and actual in d.BOARD-xx-o
                assert child.o==d.CANONICAL_BEFORE|{canonical}==o|{actual}
                assert type(child) is self._apis[role]._Wait
                assert child.remaining==b.MAX_REMAINING[role]
            else:
                assert role in d.EARLY_ROLES and actual==canonical==20
                assert child.kind=="start" and type(child.policy) is int and child.policy==index==0
                assert child.o==o|{actual} and child.remaining==113
            q=actual
        else:
            role=state.role;provider=self._children[role]
            assert state.child.owner is provider._owner
            assert state.child.x==x and state.child.o==o
            # Its separate rank was authenticated by _check_state; do not equate it to the outer rank.
            self._public(role,provider)
            q,child=provider.step(state.child,xp)
        if q is None:
            assert type(state) is _Continuation and state.remaining==1
            assert xx|o==d.BOARD and len(xx)==63 and len(o)==62
            assert self._child_result(role,child)=="DRAW" and child.owner is provider._owner
            assert child.x==xx and child.o==o and child.remaining==0
            return None,self._issue(_Terminal(self._owner,role,child,xx,o,"DRAW"))
        assert type(q) is int and q in d.BOARD-xx-o
        result=self._adopt(role,child,xx,o|{q});assert result.child is child
        assert result.remaining<state.remaining
        if type(result) is _Continuation:assert result.remaining==state.remaining-2
        return q,result

    def pin_check(self):
        assert not self._closed
        b.recheck(self._pins)
        for role,child in self._children.items():assert child.proof_inputs()==self._boundaries[role]

    def completed_receipt(self):
        assert not self._closed and self._receipt is not None,"Completed H5 receipt required"
        self.pin_check();return b.read(b.encoded(self._receipt))

    def proof_inputs(self):
        assert not self._closed and self._receipt is not None,"Completed H5 receipt required"
        self.pin_check();return b.merge(self._pins)

    def close(self):
        if self._closed:return
        self._closed=True;failure=None
        for child in self._children.values():
            try:child.close()
            except BaseException as error:
                if failure is None:failure=error
        self._children.clear();self._issued.clear();self._runtime=None
        if failure is not None:raise failure

def completed_receipt(root=None):
    family=Family(root)
    try:return family.completed_receipt()
    finally:family.close()

def proof_inputs(root=None):
    family=Family(root)
    try:return family.proof_inputs()
    finally:family.close()
