"""Opaque pure primitives and the isolated collision-provider boundary.

A future finite collision must be supplied by a separately completed source
adapter with this interface. An unresolved search result is never a provider.
"""
if not __debug__:raise RuntimeError("Assertions required")
if __package__:
    from . import common as b
else:
    import common as b
d=b.d

class Pure:
    kind="pure"
    max_remaining=0
    def __init__(self,api):
        self._api=api;self._closed=False
    def policy(self,x,o,cert):
        assert not self._closed
        x,o=d.cells(x),d.cells(o)
        assert len(x)==len(o) and not x&o and not d.won(x)
        self._api.flat(cert)
        value=self._api.pure_policy(x,o,cert)
        assert self.boards(value)==(x,o) and self.remaining(value)==0
        return value
    def step(self,value,xp):
        assert not self._closed
        assert value["mode"]=="pure"
        return self._api.pure_step(value,xp)
    def boards(self,value):
        assert not self._closed and isinstance(value,dict)
        x,o=d.cells(value["x"]),d.cells(value["o"])
        assert not x&o and not d.won(x)
        if value["mode"]=="pure":
            assert set(value)=={"mode","remaining","x","o","certificate"}
            assert len(x)==len(o);self._api.flat(value["certificate"])
        else:
            assert value["mode"]=="DRAW" and set(value)=={"mode","remaining","x","o"}
            assert len(x)==63 and len(o)==62 and x|o==d.BOARD
        assert value["x"]==sorted(x) and value["o"]==sorted(o)
        return x,o
    def remaining(self,value):
        assert not self._closed and type(value["remaining"]) is int and value["remaining"]==0
        return 0
    def proof_inputs(self):
        assert not self._closed
        # Primitive code and this local source data are in the caller's own pins.
        return {}
    def close(self):self._closed=True

class Provider(Pure):
    """Current backend: a freshly gated pure certificate for the one collision."""
    def __init__(self,api,data):
        super().__init__(api)
        assert data["collision"]=={"kind":"pure","target":"collision"}
        record=data["targets"]["collision"]
        self._x=d.BASE|d.ENDPOINTS;assert record["x"]==sorted(self._x)
        self._q=record["reply"]
        oo,axis,masks=data["supports"][record["token"]-1]
        self._o=d.cells(oo);self._cert=[axis,list(masks)]
        assert self._q in d.BOARD-self._x-d.AFTER and self._o==d.AFTER|{self._q}
    def reply(self,x7):
        assert not self._closed and d.cells(x7)==self._x
        return self._q,self.policy(self._x,self._o,self._cert)
