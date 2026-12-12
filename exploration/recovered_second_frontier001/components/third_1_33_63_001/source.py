"""Receipt-bound ordinary third from two complete fourth continuations."""
if not __debug__:
    raise RuntimeError("Assertions required")
from copy import deepcopy
import importlib
from pathlib import Path
import sys
if __package__:
    from . import domains as d
else:
    import domains as d

HERE,ROOT,CASE,BOARD = d.HERE,d.ROOT,d.CASE,d.BOARD
BASE,BEFORE,AFTER = d.BASE,d.BEFORE,d.AFTER
sys.path[:0] = [str(ROOT),str(CASE),str(CASE/"strategy_extensions")]
FORMAT = "THIRD-1-33-63-ORDINARY-COMPLETE-V1"
MODULES = {
    "remaining":"exploration.recovered_second_frontier001.components.remaining_fourth124_001.controller_proof.source",
    "midpoint":"exploration.recovered_second_frontier001.components.midpoint117_ordinary001.source",
}
OWN_FILES = ("__init__.py","domains.py","source.py","verify.py","README.md")

class MissingComposition(RuntimeError):
    pass

def modules():
    result = {name:importlib.import_module(module) for name,module in MODULES.items()}
    a,b = result["remaining"],result["midpoint"]
    assert a.ROOT==b.ROOT==ROOT
    assert a.BASE==d.OTHER_BASE and a.BEFORE==AFTER and a.AFTER==d.OTHER_BEFORE
    assert b.BASE==d.MID_BASE and b.BEFORE==AFTER and b.AFTER==d.MID_BEFORE
    assert set(a.d.LINES)==set(b.d.LINES)==set(d.LINES)
    return result

def utilities():
    return modules()["remaining"]

def meta(path):
    return utilities().meta(path)

def read(path):
    return utilities().read(path)

def atomic(path,value):
    return utilities().atomic(path,value)

def merge(*maps):
    return utilities().merge(*maps)

def checked(pins):
    return utilities().checked(pins)

def folder(root=None):
    path = (Path(root) if root is not None else HERE).resolve()
    assert path.is_relative_to(ROOT)
    return path

def code_inputs():
    paths = {HERE/name for name in OWN_FILES}
    for path in tuple(paths):
        for parent in path.parents:
            if parent==ROOT:
                break
            initializer = parent/"__init__.py"
            if initializer.is_file():
                paths.add(initializer)
    return {str(path.relative_to(ROOT)):meta(path) for path in sorted(paths)}

def source_inputs():
    ms = modules()
    return checked(merge(code_inputs(),*(module.proof_inputs() for module in ms.values())))

def completed_receipt(root=None):
    path = folder(root)/"verified.json"
    if not path.is_file():
        raise MissingComposition("The complete ordinary third receipt is missing")
    report = read(path)
    assert report["format"]==FORMAT and report["complete_ordinary_third"] is True
    assert report["X3"]==sorted(BASE) and report["before_O2"]==sorted(BEFORE)
    assert report["actual_O3"]==0 and report["fourth_roots"]==119
    assert report["fifth_histories"]==13923 and report["actual_O5_wins"]==13572
    assert report["midpoint_fifth_bindings"]==234 and report["remaining_fifth_bindings"]==117
    assert report["midpoint_fifth_targets"]==117 and report["midpoint_fifth_multiplicity"]==2
    assert report["all_child_ordinary_contracts_complete"] is True
    assert report["all_ordered_interfaces_bound"] is True
    assert report["opaque_child_payloads_preserved"] is True
    assert report["actual_only_OWIN"] is True and report["full_board_DRAW_only"] is True
    assert report["default_requires_own_and_child_receipts"] is True
    assert report["runtime_restored"] is True and report["loaded_repository_inputs_bound"] is True
    assert report["source_archives_replayed_here"] is False
    assert report["complete_second_claimed"] is False and report["first_class_claimed"] is False
    assert report["empty_board_claimed"] is False and report["concrete_Lean_instance_claimed"] is False
    assert report["geometry"]==d.EXPECTED
    fixtures = report["ordinary_fullplays"]
    assert isinstance(fixtures,list) and len(fixtures)>=8
    assert all(row["terminal"] in ("OWIN","DRAW") for row in fixtures)
    assert any(row["terminal"]=="DRAW" for row in fixtures)
    assert any(row["terminal"]=="OWIN" for row in fixtures)
    assert report["proof_inputs"]==source_inputs()
    return report

def proof_inputs(root=None):
    root = folder(root);report = completed_receipt(root)
    return merge(report["proof_inputs"],{str((root/"verified.json").relative_to(ROOT)):meta(root/"verified.json")})

def terminal(kind,q,x,o):
    x,o = d.cells(x),d.cells(o)
    assert not x&o and not d.won(x)
    if kind=="OWIN":
        assert type(q) is int and q in o and len(x)==len(o) and d.won(o)
    else:
        assert kind=="DRAW" and q is None and len(x)==63 and len(o)==62
        assert x|o==BOARD and not d.won(o)
    return {"kind":kind,"reply":q,"x":sorted(x),"o":sorted(o)}

def waiting(kind,q,x,o,**extra):
    x,o = d.cells(x),d.cells(o)
    assert len(x)==len(o) and not x&o and not d.won(x) and not d.won(o)
    assert type(q) is int and q in o
    return {"kind":kind,"reply":q,"x":sorted(x),"o":sorted(o),**extra}

class _SourceBoundFamily:
    """Gate only: both ordinary child contracts must already be complete."""
    def __init__(self):
        self.modules = modules()
        self.inputs = source_inputs()
        self.providers = {name:module.Family() for name,module in self.modules.items()}
        self.runtime = self.providers["remaining"].runtime
        assert self.providers["midpoint"].runtime is self.runtime
        self.pin_check()

    def pin_check(self):
        for provider in self.providers.values():
            provider.pin_check()
        checked(self.inputs)

    def proof_inputs(self):
        self.pin_check()
        return deepcopy(self.inputs)

    def close(self):
        for provider in self.providers.values():
            provider.close()
        self.pin_check()

    def start(self,x3=BASE,before_o2=BEFORE):
        x,o = d.cells(x3,3),d.cells(before_o2,2)
        assert x==BASE and o==BEFORE and 0 in BOARD-x-o
        return 0,waiting("await_fourth",0,x,AFTER)

    def _adopt(self,name,q,policy,x,o):
        assert name in MODULES
        x,o = d.cells(x),d.cells(o)
        assert policy["x"]==sorted(x) and policy["o"]==sorted(o) and policy["reply"]==q
        if policy["kind"] in ("OWIN","DRAW"):
            return terminal(policy["kind"],q,x,o)
        assert q is not None and not d.won(o)
        return waiting("child",q,x,o,provider=name,policy=deepcopy(policy))

    def start_fourth(self,x4,before_o3=AFTER):
        x,o = d.cells(x4,4),d.cells(before_o3,3)
        assert o==AFTER
        q = d.fourth(x)
        if x==d.OTHER_BASE:
            cq,policy = self.providers["remaining"].start(x,o)
            assert cq==q==93
            return q,self._adopt("remaining",q,policy,x,o|{q})
        assert q==124
        return q,waiting("await_fifth",q,x,d.MID_BEFORE)

    def step(self,state,xp):
        state = deepcopy(state)
        x,o = d.cells(state["x"]),d.cells(state["o"])
        assert len(x)==len(o) and not x&o and not d.won(x) and not d.won(o)
        assert state["kind"] not in ("OWIN","DRAW")
        assert type(xp) is int and xp in BOARD-x-o
        xx = x|{xp};assert not d.won(xx)
        if state["kind"]=="await_fourth":
            assert state==self.start()[1]
            q,child = self.start_fourth(xx,o)
        elif state["kind"]=="await_fifth":
            assert set(state)=={"kind","reply","x","o"}
            assert len(x)==4 and state==self.start_fourth(x,AFTER)[1]
            if 93 not in xx:
                assert 93 in BOARD-xx-o and d.won(o|{93})
                q,child = 93,terminal("OWIN",93,xx,o|{93})
            else:
                assert d.MID_BASE<xx and o==d.MID_BEFORE
                q,policy = self.providers["midpoint"].start_fifth(xx,o)
                child = self._adopt("midpoint",q,policy,xx,o|{q})
        elif state["kind"]=="child":
            assert set(state)=={"kind","reply","x","o","provider","policy"}
            name,policy = state["provider"],state["policy"]
            assert name in MODULES
            assert policy["x"]==sorted(x) and policy["o"]==sorted(o) and policy["reply"]==state["reply"]
            q,next_policy = self.providers[name].step(policy,xp)
            child = self._adopt(name,q,next_policy,xx,o if q is None else o|{q})
        else:
            raise AssertionError("Unknown ordinary state")
        assert child["x"]==sorted(xx) and child["reply"]==q
        if q is None:
            assert child==terminal("DRAW",None,xx,o)
        else:
            assert type(q) is int and q in BOARD-xx-o and child["o"]==sorted(o|{q})
            assert (child["kind"]=="OWIN")==d.won(o|{q})
            if child["kind"]!="OWIN":
                hs = d.holes(xx,o)
                assert len(hs)<=1 and (not hs or hs=={q})
        return q,child

class Family(_SourceBoundFamily):
    def __init__(self,root=None):
        self.root = folder(root)
        self.receipt = completed_receipt(self.root)
        super().__init__()
        self.inputs = merge(self.inputs,{str((self.root/"verified.json").relative_to(ROOT)):meta(self.root/"verified.json")})
        self.pin_check()
