"""Completed early104 own100 and owned91 guard provider.

Both interfaces return finite pure LocalBooks. An O line in a virtual shadow
does not terminate a source. The default provider requires the complete pair
and wrapper receipts; it never treats discovery selectors as a proof.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
from copy import deepcopy
from pathlib import Path
if __package__:
    from . import pair_source as pair
else:
    import pair_source as pair
d,runtime,proof=pair.d,pair.runtime,pair.proof
HERE=d.HERE
FORMAT="LAST4-EARLY104-OWN100-GUARD-VERIFIED-V1"

def folder(ghost):
    assert type(ghost)is int and ghost in(63,123)
    return HERE/("ghost"+str(ghost))

def frame_name(ghost):
    folder(ghost)
    return "own100_"+str(ghost)

def input_pins(ghost):
    root=folder(ghost)
    pins=pair.proof_inputs(frame_name(ghost),root/"own100")
    paths=[HERE/name for name in("source.py","verify.py","domains.py","runtime.py")]
    paths += [root/"owned91.json",root/"own100/verified.json"]
    for path in tuple(paths):
        for parent in path.parents:
            if parent==d.ROOT:break
            init=parent/"__init__.py"
            if init.is_file():paths.append(init)
    for path in sorted(set(paths)):
        pins[str(path.relative_to(d.ROOT))]=d.meta(path)
    return dict(sorted(pins.items()))

def completed_receipt(ghost):
    path=folder(ghost)/"verified.json"
    if not path.is_file():
        raise RuntimeError("The completed early104 guard receipt is missing.")
    report=d.read(path)
    assert report["format"]==FORMAT and report["ghost"]==ghost
    assert report["complete_guard_source"]is True
    assert report["complete_early104_source"]is False and report["complete_third"]is False
    assert report["own100_H7_parents"]==113
    assert report["own100_H8_pair_states"]==6216
    assert report["owned91_flat_H8_children"]==111
    assert report["ordered_initial_H7_H8_bindings"]==12543
    assert report["virtual_OWIN_never_accepted"]is True
    assert report["all_final_terminals_flat_pure"]is True
    child=pair.completed_receipt(frame_name(ghost),folder(ghost)/"own100")
    expected=2 if child["complete_H9_books"]else 1
    assert report["max_reply_remaining"]==expected
    assert report["max_own100_h8_remaining"]==expected-1
    assert report["proof_inputs"]==input_pins(ghost)
    return report

def proof_inputs(ghost=None):
    """Transitive checked source pins, including the completed guard receipt."""
    ghosts=(63,123) if ghost is None else (ghost,)
    out={}
    for g in ghosts:
        completed_receipt(g)
        pins=input_pins(g)
        path=folder(g)/"verified.json"
        pins[str(path.relative_to(d.ROOT))]=d.meta(path)
        for name,pin in pins.items():
            assert name not in out or out[name]==pin
            out[name]=pin
    return dict(sorted(out.items()))

class _BoundPairGuard:
    """Fresh wrapper gate only; the pair source still needs its complete receipt."""
    def __init__(self,ghost):
        self.ghost=ghost
        self.base,self.before=d.original(ghost)
        self.pair=pair.Family(frame_name(ghost),folder(ghost)/"own100")
        self.single_x,self.single_o,self.single_children=d.owned91(ghost)
        self.book=d.read(folder(ghost)/"owned91.json")
        assert set(self.book)=={"x","o","book","unknown"}
        assert self.book["x"]==sorted(self.single_x)
        assert self.book["o"]==sorted(self.single_o) and self.book["unknown"]==[]
        entries=pair.indexed(self.book["book"])
        assert set(entries)==set(self.single_children) and len(entries)==111
        for xp,row in entries.items():
            assert isinstance(row,list)and len(row)==2
            q,cert=row
            assert type(q)is int and q in d.BOARD-self.single_x-self.single_o-{xp}
            assert pair.flat(cert)
            assert not proof.v.won(self.single_x|{xp})

    def _bind(self,origin,payload):
        assert origin in("own100","owned91")
        assert payload["mode"]in("pure","book","dispatch","DRAW")
        assert type(payload["remaining"])is int and 0<=payload["remaining"]<=2
        x,o=pair.cells(payload["x"]),pair.cells(payload["o"])
        assert not x&o
        if payload["mode"]=="DRAW":
            assert payload["remaining"]==0 and x|o==d.BOARD and len(x)==len(o)+1
        else:
            assert len(x)==len(o) and not proof.v.won(x)
        return {"mode":payload["mode"],"remaining":payload["remaining"],
                "x":sorted(x),"o":sorted(o),"ghost":self.ghost,
                "guard_origin":origin,"payload":deepcopy(payload)}

    def _single(self):
        return {"mode":"book","remaining":1,"x":sorted(self.single_x),
                "o":sorted(self.single_o),"node":deepcopy(self.book)}

    def reply(self,x7):
        x=pair.cells(x7)
        assert len(x)==7 and self.base|{100}<=x and not x&self.before
        if 91 in x:
            assert x==self.single_x
            q,policy=31,self._bind("owned91",self._single())
        else:
            q,policy=91,self._bind("own100",self.pair.start(x))
        assert q in d.BOARD-x-self.before
        assert pair.cells(policy["x"])==x and pair.cells(policy["o"])==self.before|{q}
        return q,policy

    def reply_own100_h8(self,x8):
        x=pair.cells(x8)
        q,child=self.pair.reply(x)
        assert q in d.BOARD-x-self.pair.before
        assert pair.cells(child["x"])==x and pair.cells(child["o"])==self.pair.before|{q}
        return q,self._bind("own100",child)

    def step(self,policy,xp):
        assert policy["ghost"]==self.ghost and policy["guard_origin"]in("own100","owned91")
        origin,payload=policy["guard_origin"],policy["payload"]
        assert policy==self._bind(origin,payload)
        x,o=pair.cells(payload["x"]),pair.cells(payload["o"])
        assert type(xp)is int and xp in d.BOARD-x-o
        assert len(x)==len(o) and not proof.v.won(x|{xp})
        if origin=="own100" or payload["mode"]=="pure":
            # Pure continuation uses the universal defensive response, even
            # when this policy originated in the separate owned91 book.
            q,child=self.pair.step(deepcopy(payload),xp)
        else:
            assert origin=="owned91" and payload==self._single()
            q,cert=deepcopy(self.book["book"][str(xp)])
            assert q in d.BOARD-x-o-{xp} and pair.flat(cert)
            xx,oo=x|{xp},o|{q}
            proof.v.check_cert(set(xx),set(oo),cert)
            child={"mode":"pure","remaining":0,"x":sorted(xx),"o":sorted(oo),"certificate":cert}
        if q is None:
            assert child["mode"]=="DRAW" and pair.cells(child["x"])|pair.cells(child["o"])==d.BOARD
        else:
            assert type(q)is int and q in d.BOARD-x-o-{xp}
            assert pair.cells(child["x"])==x|{xp} and pair.cells(child["o"])==o|{q}
            assert child["remaining"]<payload["remaining"] or payload["remaining"]==child["remaining"]==0
        return q,self._bind(origin,child)

class GuardFamily(_BoundPairGuard):
    def __init__(self,ghost):
        self.receipt=completed_receipt(ghost)
        super().__init__(ghost)
        self._pins=self.proof_inputs()
        self.pin_check()

    def proof_inputs(self):
        pins=proof_inputs(self.ghost)
        path=folder(self.ghost)/"verified.json"
        pins[str(path.relative_to(d.ROOT))]=d.meta(path)
        return dict(sorted(pins.items()))

    def pin_check(self):
        assert self._pins==self.proof_inputs()
        assert self.receipt["proof_inputs"]==input_pins(self.ghost)
