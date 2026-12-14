"""Eight-H5 composition with actual-free-cell outer rank and exact issued children.

Seven fixed-O30 providers and narrow90 retain finite-stage child ranks.
Shared9 retains family79 through its canonical and XY states.
All nine completed default boundaries and real constructors are checked before use.
Issued states own exact provider handles; unused provider graphs are retired.
"""
if not __debug__:raise RuntimeError("Assertions required")
from dataclasses import dataclass
import gc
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
    handle: object
    child: object
    x: frozenset
    o: frozenset
    remaining: int

@dataclass(frozen=True,eq=False)
class _Terminal:
    owner: object
    role: str
    handle: object
    child: object
    x: frozenset
    o: frozenset
    result: str
    remaining: int=0

def _retire_provider(provider,close,lifecycle,counted=True):
    # The finalizer arguments never include the handle or an issued outer state.
    try:close(provider)
    except BaseException as error:
        if not lifecycle["errors"]:
            lifecycle["errors"].append((type(error).__name__,str(error)[:256]))
    finally:
        provider.__dict__.clear()
        provider._closed=True
        if counted:lifecycle["retired"]+=1

class _ProviderHandle:
    __slots__=("owner","role","api","provider","generation","closed","_finalizer","__weakref__")
    def __init__(self,owner,role,api,provider,generation,lifecycle):
        self.owner=owner;self.role=role;self.api=api;self.provider=provider
        self.generation=generation;self.closed=False
        self._finalizer=weakref.finalize(self,_retire_provider,provider,api.Family.close,lifecycle)
    def close(self):
        if self.closed:return
        self.closed=True
        self._finalizer()

def _bound_provider(api,parent,role):
    class _BoundProvider(api.Family):
        def _public(self,child=None):
            return parent._public(role,self,child)
    assert set(_BoundProvider.__dict__)-{"__module__","__doc__"}=={"_public"}
    for name,value in api.Family.__dict__.items():
        if callable(value) and name!="_public":
            assert getattr(_BoundProvider,name) is getattr(api.Family,name),name
    assert api.Family.__new__ is object.__new__
    child=_BoundProvider.__new__(_BoundProvider)
    assert role not in parent._constructing
    parent._constructing[role]=child
    try:api.Family.__init__(child)
    except BaseException:
        assert parent._constructing.pop(role) is child
        _retire_provider(child,api.Family.close,parent._lifecycle,False)
        raise
    return child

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
        self._handles=weakref.WeakValueDictionary()
        self._claims=weakref.WeakKeyDictionary()
        self._constructing={}
        self._generations={role:0 for role in b.ROLES}
        self._constructor_checked=[]
        self._lifecycle={"opened":0,"retired":0,"peak_live":0,"errors":[]}
        self._apis={}
        self._method_contracts={}
        self._runtime=None
        self._receipt=None
        try:
            default=None
            if root is None:
                assert require_completed
                default=b.load(b.HERE/"complete.json")
                assert default["format"]=="H5-EIGHT20-LAZY-DEFAULT-V1"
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
            # The full static union precedes narrow90's constructor-time public access.
            for role in b.ROLES:
                api=b.provider_module(self._spec,role);self._apis[role]=api
                methods=tuple((name,getattr(api.Family,name)) for name,value in sorted(api.Family.__dict__.items())
                              if callable(value) and name!="_public")
                self._method_contracts[role]=(api.Family,methods)
            for role in b.ROLES:
                handle=self._acquire(role)
                self._constructor_checked.append(role)
                handle.close();handle=None;gc.collect()
                self._check_lifecycle()
            assert self._constructor_checked==list(b.ROLES)
            assert not self._handles and not self._claims and not self._constructing
            if require_completed:
                report=b.load(self.root/"verified.json")
                assert report["format"]=="H5-EIGHT20-LAZY-COMPLETE-V1"
                assert report["complete_source"] is True and report["complete_local_H5_controller"] is True
                assert report["frame"]==d.frame()
                for key in ("whole_H5_router_complete","ordinary_opening_complete","concrete_Lean_instance"):
                    assert report[key] is False,key
                assert report["runtime_H5_starts"]==8 and report["runtime_X6_interfaces"]==920
                assert report["role_handoffs"]==d.ROLE_COUNTS and report["max_start_remaining"]==115
                assert report["rank_semantics"]=="actual_free_cells"
                assert report["child_rank_semantics"]==b.RANK_SEMANTICS
                assert report["ordinary_fixture_count"]==d.ORDINARY_FIXTURES
                assert report["fixture_batches"]==d.FIXTURE_BATCHES
                assert report["completed_child_inputs"]==self._boundaries
                for key in b.COMPLETION_FLAGS:assert report[key] is True,key
                assert report["provider_lifetime"]==b.LIFETIME_EXPECTED
                assert report["runtime_provider_constructions"]==report["runtime_provider_retirements"]==9
                assert report["failed_explicit_provider_constructors_checked"]==9
                assert report["failed_default_missing_descriptor_checked"]==1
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

    def _check_lifecycle(self):
        assert not self._lifecycle["errors"],("Provider cleanup failed",self._lifecycle["errors"])

    def _static_role(self,role):
        assert type(role) is str and role in b.ROLES
        api=self._apis[role]
        assert api is b.provider_module(self._spec,role)
        family_class,methods=self._method_contracts[role]
        assert api.Family is family_class
        names=tuple(name for name,value in sorted(api.Family.__dict__.items()) if callable(value) and name!="_public")
        assert names==tuple(name for name,value in methods)
        assert all(getattr(api.Family,name) is value for name,value in methods)
        return api

    def _check_handle(self,handle):
        assert type(handle) is _ProviderHandle and handle.owner is self._owner
        assert handle in self._claims and type(handle.closed) is bool and not handle.closed
        role,api,provider,generation,finalizer=self._claims[handle]
        assert type(handle.role) is str and handle.role==role and role in b.ROLES
        assert handle.api is api is self._static_role(role) and handle.provider is provider
        assert type(handle.generation) is int and handle.generation==generation>0
        assert handle._finalizer is finalizer and finalizer.alive
        assert isinstance(provider,api.Family) and provider._closed is False
        return provider,api

    def _provider_registered(self,role,provider):
        if self._constructing.get(role) is provider:return True
        for handle in tuple(self._claims):
            if not handle.closed and handle.role==role:
                exact,api=self._check_handle(handle)
                if exact is provider:return True
        return False

    def _acquire(self,role):
        assert not self._closed and type(role) is str and role in b.ROLES
        self._check_lifecycle()
        handle=self._handles.get(role)
        if handle is not None:
            if not handle.closed:
                self._check_handle(handle)
                return handle
            del self._handles[role]
        gc.collect()
        api=self._static_role(role)
        child=None;handle=None
        try:
            child=_bound_provider(api,self,role)
            assert child.proof_inputs()==self._boundaries[role]
            assert child.completed_receipt()==self._child_receipts[role]
            assert child.max_remaining()==b.MAX_REMAINING[role]
            assert not ({"start","step","proof_inputs","completed_receipt","close"}&set(child.__dict__))
            generation=self._generations[role]+1
            handle=_ProviderHandle(self._owner,role,api,child,generation,self._lifecycle)
            self._generations[role]=generation
            self._claims[handle]=(role,api,child,generation,handle._finalizer)
            self._handles[role]=handle
            self._lifecycle["opened"]+=1
            live=sum(not item.closed for item in self._claims)
            self._lifecycle["peak_live"]=max(self._lifecycle["peak_live"],live)
            self._check_handle(handle)
            return handle
        except BaseException:
            if handle is not None:handle.close()
            elif child is not None:_retire_provider(child,api.Family.close,self._lifecycle,False)
            raise
        finally:
            if child is not None:
                assert self._constructing.pop(role) is child

    def _public(self,role=None,provider=None,child=None):
        assert not self._closed
        self._check_lifecycle()
        self._runtime=b.public(self._pins,self._runtime)
        if role is None:
            assert provider is None and child is None
            return self._runtime
        assert role in self._apis
        api=self._apis[role]
        assert isinstance(provider,api.Family) and self._provider_registered(role,provider)
        if role in d.EARLY_ROLES:
            assert child is None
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

    def _child_value(self,handle,child,refs):
        provider,api=self._check_handle(handle);role=handle.role
        refs.extend((handle,provider,api,handle._finalizer))
        if role in d.EARLY_ROLES:
            assert type(child) is api._State and child.owner is provider._owner and child in provider._issued
            assert type(child.x) is frozenset and type(child.o) is frozenset
            assert type(child.remaining) is int and 0<=child.remaining<=113
            assert type(child.family_value) is int and child.family_value in d.SHARED_REACHED_VALUES
            assert type(child.kind) is str and child.kind in ("start","counter","pending","single","mirror","OWIN","DRAW")
            assert child.remaining==(0 if child.kind in ("OWIN","DRAW") else len(d.BOARD-child.x-child.o))
            provider._check_state(child)
            nested,digest=provider._state_seal(child)
            refs.append(child);refs.extend(nested)
            return [role,"_State",child.family_value,digest]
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
            assert type(state.role) is str and state.role in b.ROLES
            assert state.handle.role==state.role
            child=self._child_value(state.handle,state.child,refs)
            result=state.result if type(state) is _Terminal else "CONTINUE"
            assert type(result) is str and result in ("CONTINUE","OWIN","DRAW")
            value=["issued",sorted(state.x),sorted(state.o),state.remaining,state.role,state.handle.generation,result,child]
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
        return d.O5,self._issue(_Wait(self._owner,x,d.AFTER))

    def _child_result(self,handle,child):
        self._child_value(handle,child,[])
        role,api=handle.role,handle.api
        if role in d.EARLY_ROLES:
            return child.kind if child.kind in ("OWIN","DRAW") else "CONTINUE"
        return child.result if type(child) is api._Terminal else "CONTINUE"

    def _adopt(self,handle,child,xx,oo):
        provider,api=self._check_handle(handle);role=handle.role
        result=self._child_result(handle,child)
        assert child.owner is provider._owner and child.x==xx and child.o==oo
        if d.won(oo):
            assert result=="OWIN" and child.remaining==0
            return self._issue(_Terminal(self._owner,role,handle,child,xx,oo,"OWIN"))
        assert result=="CONTINUE"
        remaining=len(d.BOARD-xx-oo);assert 0<remaining<115
        return self._issue(_Continuation(self._owner,role,handle,child,xx,oo,remaining))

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
            assert x in d.ROOTS and o==d.AFTER and state.remaining==115
            role,index,expected=d.route(xx)
            handle=self._acquire(role);provider,api=self._check_handle(handle)
            self._public(role,provider)
            q,child=provider.start(xx)
            assert q==expected
            if role in d.EARLY_ROLES:
                _,_,family_value,projection=d.EARLY_ROUTES[index]
                assert child.family_value==family_value
                assert child.kind==("start" if projection=="canonical" else "mirror")
                if projection=="xy":assert child.policy.family_value==family_value
        else:
            role=state.role;handle=state.handle;provider,api=self._check_handle(handle)
            assert state.child.owner is provider._owner
            assert state.child.x==x and state.child.o==o
            # Its separate rank was authenticated by _check_state; do not equate it to the outer rank.
            self._public(role,provider)
            q,child=provider.step(state.child,xp)
        if q is None:
            assert type(state) is _Continuation and state.remaining==1
            assert xx|o==d.BOARD and len(xx)==63 and len(o)==62
            assert self._child_result(handle,child)=="DRAW" and child.owner is provider._owner
            assert child.x==xx and child.o==o and child.remaining==0
            return None,self._issue(_Terminal(self._owner,role,handle,child,xx,o,"DRAW"))
        assert type(q) is int and q in d.BOARD-xx-o
        result=self._adopt(handle,child,xx,o|{q});assert result.child is child and result.handle is handle
        assert result.remaining<state.remaining
        if type(result) is _Continuation:assert result.remaining==state.remaining-2
        return q,result

    def pin_check(self):
        assert not self._closed
        self._check_lifecycle()
        assert set(self._apis)==set(self._method_contracts)==set(self._boundaries)==set(b.ROLES)
        assert self._constructor_checked==list(b.ROLES) and not self._constructing
        b.recheck(self._pins)
        for role in b.ROLES:
            self._static_role(role)
            assert self._boundaries[role]==b.merge(self._dependencies[role]["proof_inputs"])
        for handle in tuple(self._claims):
            child,api=self._check_handle(handle)
            assert child.proof_inputs()==self._boundaries[handle.role]
    def completed_receipt(self):
        assert not self._closed and self._receipt is not None,"Completed H5 receipt required"
        self.pin_check();return b.read(b.encoded(self._receipt))

    def proof_inputs(self):
        assert not self._closed and self._receipt is not None,"Completed H5 receipt required"
        self.pin_check();return b.merge(self._pins)

    def close(self):
        if self._closed:return
        self._closed=True
        handles=tuple(self._claims)
        for handle in handles:handle.close()
        for role,child in tuple(self._constructing.items()):
            _retire_provider(child,self._apis[role].Family.close,self._lifecycle,False)
        self._constructing.clear();self._handles.clear();self._claims.clear()
        self._issued.clear();self._runtime=None;self._receipt=None
        self._apis.clear();self._method_contracts.clear()
        for name in ("_spec","_own","_dependencies","_child_receipts","_boundaries","_initial","_pins"):
            value=getattr(self,name,None)
            if type(value) is dict:value.clear()
        handles=();handle=None;child=None;gc.collect()
        self._check_lifecycle()
def completed_receipt(root=None):
    family=Family(root)
    try:return family.completed_receipt()
    finally:family.close()

def proof_inputs(root=None):
    family=Family(root)
    try:return family.proof_inputs()
    finally:family.close()
