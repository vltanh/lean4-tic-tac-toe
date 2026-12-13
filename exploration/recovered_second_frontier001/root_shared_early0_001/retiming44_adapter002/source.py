"""Ordinary retiming on forty-four H6 roots with four sealed completed children."""
if not __debug__:
    raise RuntimeError("Assertions required")
from dataclasses import dataclass
import hashlib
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
    forced_q: int
    remaining: int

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

def _bound_child(api,parent):
    class _BoundChild(api.Family):
        def _public(self):
            assert not self._closed
            return parent._public(self)
    assert set(_BoundChild.__dict__)-{"__module__","__doc__"}=={"_public"}
    for name,value in api.Family.__dict__.items():
        if callable(value) and name!="_public":
            assert getattr(_BoundChild,name) is getattr(api.Family,name),name
    return _BoundChild()

class Family:
    def __init__(self,root=None):
        self._open(root,require_completed=True)

    @classmethod
    def _for_verifier(cls,root):
        self=cls.__new__(cls)
        self._open(root,require_completed=False)
        return self

    def _open(self,root,require_completed):
        self._closed=False
        self._owner=object()
        self._issued=weakref.WeakKeyDictionary()
        self._children={}
        self._apis={}
        self._public_apis={}
        self._runtime=None
        self._receipt=None
        try:
            default=None
            if root is None:
                assert require_completed
                default=b.load(b.HERE/"complete.json")
                assert default["format"]=="RETIMING44-ORDINARY-DEFAULT-V2"
                self.root=b.relative(default["root"],existing=False)
            else:
                self.root=Path(root)
            assert self.root.resolve()==self.root and self.root.parent==b.HERE/"runs"
            self._spec=b.authority()
            self._own=b.own_inputs(self._spec)
            self._dependencies={}
            self._child_receipts={}
            for role in b.ROLES:
                dep,receipt=b.dependency(self._spec,role)
                self._dependencies[role]=dep
                self._child_receipts[role]=receipt
            self._boundaries={role:b.merge(dep["proof_inputs"])
                              for role,dep in self._dependencies.items()}
            self._initial=b.merge(self._own,*self._boundaries.values())
            self._pins=b.merge(self._initial)
            self._limits=dict(b.MAX_REMAINING)
            self._maximum=1+max(self._limits.values())
            assert self._maximum==3
            # Every child constructor defers public access; the full union exists first.
            for role in b.ROLES:
                api=b.provider_module(self._spec,role)
                self._apis[role]=api
                child=_bound_child(api,self)
                self._children[role]=child
                assert child.proof_inputs()==self._boundaries[role]
                assert child.completed_receipt()==self._child_receipts[role]
                if role!="main60":
                    assert child.max_remaining()==self._limits[role]
                if role=="direct":
                    assert type(child._child) is api.source.Family
                    assert child._child_public.__func__ is api.source.Family._public
                    assert set(child._child.__dict__)&{"reply","step"}==set()
            if require_completed:
                path=self.root/"verified.json"
                report=b.load(path)
                assert report["format"]=="RETIMING44-ORDINARY-H6-COMPLETE-V2"
                assert report["complete_local_H6_controller"] is True and report["frame"]==d.frame()
                for key in ("whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"):
                    assert report[key] is False,key
                assert report["runtime_H6_starts"]==44 and report["runtime_X7_interfaces"]==4972
                assert report["role_handoffs"]==d.ROLE_COUNTS
                assert report["max_start_remaining"]==3 and report["ordinary_fixture_count"]==88
                assert report["completed_child_inputs"]==self._boundaries
                for key in b.COMPLETION_FLAGS:
                    assert report[key] is True,key
                assert report["child_validity_inherited_from_completed_receipts"] is True
                assert report["child_certificates_replayed"] is False
                outputs={str((self.root/name).relative_to(b.ROOT)):b.meta(self.root/name)
                         for name in b.OUTPUTS}
                assert report["gate_outputs"]==outputs
                expected=b.merge(self._initial,outputs)
                assert report["proof_inputs"]==expected
                self._pins=expected
                self._pins[str(path.relative_to(b.ROOT))]=b.meta(path)
                self._receipt=report
            if default is not None:
                assert default["authority"]==b.meta(b.HERE/"authority.json")
                assert default["verified"]==b.meta(self.root/"verified.json")
                self._pins[str((b.HERE/"complete.json").relative_to(b.ROOT))]=b.meta(b.HERE/"complete.json")
            self.pin_check()
        except BaseException:
            self.close()
            raise

    def _public(self,child=None):
        assert not self._closed
        self._runtime=b.public(self._pins,self._runtime)
        if child is None:
            return self._runtime
        roles=[role for role,value in self._children.items() if value is child]
        assert len(roles)==1
        role=roles[0]
        if role=="main60":
            return self._runtime
        api=self._apis[role]
        lower=child._child if role=="direct" else child
        # Each original common.public preserves its own primitive/path/method checks.
        result=api.b.public(lower._spec,self._pins)
        assert result.runtime is self._runtime
        if role in self._public_apis:
            assert result is self._public_apis[role]
        else:
            self._public_apis[role]=result
        b.loaded_bound(self._pins)
        return result

    @staticmethod
    def _json_refs(value,refs,depth=0):
        assert depth<=24
        if isinstance(value,dict):
            assert type(value) is dict and all(type(k) is str for k in value)
            refs.append(value)
            for key in sorted(value):
                Family._json_refs(value[key],refs,depth+1)
        elif isinstance(value,list):
            assert type(value) is list
            refs.append(value)
            for item in value:
                Family._json_refs(item,refs,depth+1)
        else:
            assert value is None or type(value) in (str,int,bool)

    def _child_value(self,role,value,refs,lower=False):
        provider=self._children[role]
        api=self._apis[role]
        if role=="main60":
            if value=="DRAW":
                assert type(value) is str
                return ["DRAW"]
            assert type(value) is api._State and value.owner is provider._owner
            kind="finite" if isinstance(value.policy,dict) else "pure"
        elif role=="direct" and not lower:
            assert type(value) in (api._Continuation,api._Terminal)
            assert value.owner is provider._owner and value in provider._issued
            refs.append(value)
            assert type(value.x) is frozenset and type(value.o) is frozenset
            assert type(value.remaining) is int and value.remaining==0
            result=value.result if type(value) is api._Terminal else "CONTINUE"
            assert result in ("CONTINUE","OWIN","DRAW")
            return ["ordinary",sorted(value.x),sorted(value.o),value.remaining,result,
                    self._child_value(role,value.child,refs,True)]
        else:
            if role=="direct":
                assert type(value) is api.source._State
                assert value.owner is provider._child._owner and value in provider._child._issued
            else:
                assert type(value) is api._State and value.owner is provider._owner
                assert value in provider._issued
            kind=value.kind
            assert type(kind) is str and kind in ("finite","pure","OWIN","DRAW")
        refs.append(value)
        assert type(value.x) is frozenset and type(value.o) is frozenset
        assert type(value.remaining) is int and 0<=value.remaining<=self._limits[role]
        self._json_refs(value.policy,refs)
        return ["state",sorted(value.x),sorted(value.o),value.remaining,kind,value.policy]

    def _seal(self,state):
        assert type(state) in (_Wait,_Continuation,_Terminal) and state.owner is self._owner
        assert type(state.x) is frozenset and type(state.o) is frozenset
        assert type(state.remaining) is int and 0<=state.remaining<=3
        refs=[]
        if type(state) is _Wait:
            assert type(state.forced_q) is int
            value=["wait",sorted(state.x),sorted(state.o),state.remaining,state.forced_q]
        else:
            assert type(state.role) is str and state.role in self._children
            child=self._child_value(state.role,state.child,refs)
            result=state.result if type(state) is _Terminal else "CONTINUE"
            assert type(result) is str and result in ("CONTINUE","OWIN","DRAW")
            value=["issued",sorted(state.x),sorted(state.o),state.remaining,state.role,result,child]
        raw=b.encoded(value)
        assert len(raw)<=2<<20
        return tuple(refs),hashlib.sha256(raw).hexdigest()

    def _issue(self,state):
        self._issued[state]=self._seal(state)
        return state

    def _check_state(self,state):
        assert type(state) in (_Wait,_Continuation,_Terminal) and state.owner is self._owner
        assert state in self._issued
        saved_refs,saved_digest=self._issued[state]
        refs,digest=self._seal(state)
        assert len(refs)==len(saved_refs) and all(a is z for a,z in zip(refs,saved_refs))
        assert digest==saved_digest,"Issued state or descendant payload was modified"

    def max_remaining(self):
        assert not self._closed
        return self._maximum

    def start(self,x6):
        assert not self._closed
        x=d.cells(x6)
        assert x in d.ROOT_REPLY
        self._public()
        q=d.ROOT_REPLY[x]
        assert q in d.BOARD-x-d.BEFORE and d.holes(x,d.BEFORE)=={q}
        o=d.BEFORE|{q}
        assert not d.won(x) and not d.won(o) and not d.holes(x,o)
        return q,self._issue(_Wait(self._owner,x,o,q,3))

    def _adopt(self,role,child,xx,oo):
        assert role in self._children
        assert child.owner is self._children[role]._owner
        assert child.x==xx and child.o==oo
        assert type(child.remaining) is int and 0<=child.remaining<=self._limits[role]
        terminal=getattr(child,"result",getattr(child,"kind",None))
        if d.won(oo):
            if role!="main60":
                assert terminal=="OWIN"
            return self._issue(_Terminal(self._owner,role,child,xx,oo,"OWIN"))
        assert terminal not in ("OWIN","DRAW")
        return self._issue(_Continuation(self._owner,role,child,xx,oo,child.remaining))

    def step(self,state,xp):
        assert not self._closed
        self._check_state(state)
        assert type(state) in (_Wait,_Continuation)
        x,o=state.x,state.o
        assert len(x)==len(o) and not x&o and not d.won(x) and not d.won(o)
        assert type(xp) is int and xp in d.BOARD-x-o
        xx=x|{xp}
        assert not d.won(xx),"An X win precedes every O reply"
        if type(state) is _Wait:
            assert d.ROOT_REPLY.get(x)==state.forced_q
            assert o==d.BEFORE|{state.forced_q} and state.remaining==3
            role,q,index=d.route(x,state.forced_q,xp)
            self._public(self._children[role])
            virtual_q,child=self._children[role].reply(xx)
            assert virtual_q==state.forced_q
            virtual_o=d.MAIN_BEFORE if role=="main60" else d.BROAD_BEFORE
            assert virtual_o|{virtual_q}==o|{q}
        else:
            role=state.role
            assert state.child.owner is self._children[role]._owner
            assert state.child.x==x and state.child.o==o and state.child.remaining==state.remaining
            self._public(self._children[role])
            q,child=self._children[role].step(state.child,xp)
        if q is None:
            assert type(state) is _Continuation
            assert xx|o==d.BOARD and len(xx)==63 and len(o)==62
            if role=="main60":
                assert state.remaining==0 and type(child) is str and child=="DRAW"
            else:
                assert child.owner is self._children[role]._owner
                assert child.x==xx and child.o==o and child.remaining==0
                assert getattr(child,"result",getattr(child,"kind",None))=="DRAW"
            return None,self._issue(_Terminal(self._owner,role,child,xx,o,"DRAW"))
        assert type(q) is int and q in d.BOARD-xx-o
        result=self._adopt(role,child,xx,o|{q})
        assert result.child is child
        if state.remaining:
            assert result.remaining<state.remaining
        else:
            assert result.remaining==0
        return q,result

    def pin_check(self):
        assert not self._closed
        b.recheck(self._pins)
        for role,child in self._children.items():
            assert child.proof_inputs()==self._boundaries[role]

    def completed_receipt(self):
        assert not self._closed and self._receipt is not None,"Completed retiming receipt required"
        self.pin_check()
        return b.read(b.encoded(self._receipt))

    def proof_inputs(self):
        assert not self._closed and self._receipt is not None,"Completed retiming receipt required"
        self.pin_check()
        return b.merge(self._pins)

    def close(self):
        if self._closed:
            return
        self._closed=True
        failure=None
        for child in self._children.values():
            try:
                child.close()
            except BaseException as error:
                if failure is None:
                    failure=error
        self._children.clear()
        self._issued.clear()
        self._public_apis.clear()
        self._runtime=None
        if failure is not None:
            raise failure

def completed_receipt(root=None):
    family=Family(root)
    try:
        return family.completed_receipt()
    finally:
        family.close()

def proof_inputs(root=None):
    family=Family(root)
    try:
        return family.proof_inputs()
    finally:
        family.close()
