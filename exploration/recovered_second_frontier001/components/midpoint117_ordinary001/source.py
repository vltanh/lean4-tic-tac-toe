"""Ordinary midpoint-fourth adapter with opaque completed continuations."""
if not __debug__:
    raise RuntimeError("Assertions required")
from copy import deepcopy
import hashlib
import importlib
import json
from pathlib import Path
import sys

if __package__:
    from . import domains as d
else:
    import domains as d

HERE,ROOT,CASE,BOARD = d.HERE,d.ROOT,d.CASE,d.BOARD
BASE,BEFORE,AFTER = d.BASE,d.BEFORE,d.AFTER
sys.path[:0] = [str(ROOT),str(CASE),str(CASE/"strategy_extensions")]
FORMAT = "MIDPOINT117-ORDINARY-FOURTH-COMPLETE-V1"
MIDPOINT_MODULES = {
    "canonical":"shared_early33_midpoint.source",
    "research":"exploration.recovered_second_frontier001.root_midpoint_source001.source_proof.source",
}
COLLISION_MODULE = "exploration.recovered_second_frontier001.winning_attack.shared_early33_001.midpoint_collision.source_proof.source"
LITERAL_MODULE = "exploration.recovered_second_frontier001.root_earlier_fours001.literal123.controller_proof.source"
OWN_FILES = ("__init__.py","domains.py","source.py","verify.py","README.md",
             "geometry_reference.js","geometry_reference.json")


class MissingComposition(RuntimeError):
    pass


def meta(path):
    h,size = hashlib.sha256(),0
    with Path(path).open("rb") as stream:
        for block in iter(lambda:stream.read(1<<20),b""):
            h.update(block);size += len(block)
    return {"bytes":size,"sha256":h.hexdigest()}


def read(path):
    def unique(items):
        result = dict(items)
        assert len(result)==len(items),"Duplicate JSON key"
        return result
    def bad(value):
        raise ValueError(value)
    with Path(path).open("rb") as stream:
        raw = stream.read((8<<20)+1)
    assert len(raw)<=8<<20
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)


def atomic(path,value):
    path = Path(path);path.parent.mkdir(parents=True,exist_ok=True)
    raw = d.encoded(value);temp = path.with_name(path.name+".next")
    assert not path.is_symlink() and not temp.is_symlink()
    with temp.open("wb") as stream:
        assert stream.write(raw)==len(raw)
        stream.flush()
        import os
        os.fsync(stream.fileno())
    temp.replace(path)


def folder(root=None):
    path = (Path(root) if root is not None else HERE).resolve()
    assert path.is_relative_to(ROOT)
    return path


def configuration(provider="canonical",root=None):
    assert provider in MIDPOINT_MODULES
    if provider=="canonical":
        assert root is None,"Canonical mode uses its completed default contract"
        return {"provider":"canonical","root":None}
    assert root is not None,"Research mode requires an explicit completed source root"
    path = Path(root)
    path = (path if path.is_absolute() else ROOT/path).resolve()
    assert path.is_relative_to(ROOT) and path.is_dir()
    return {"provider":"research","root":str(path.relative_to(ROOT))}


def checked_config(value):
    assert isinstance(value,dict) and set(value)=={"provider","root"}
    result = configuration(value["provider"],value["root"])
    assert result==value
    return result


def modules(config):
    config = checked_config(config)
    result = {
        "midpoint":importlib.import_module(MIDPOINT_MODULES[config["provider"]]),
        "collision":importlib.import_module(COLLISION_MODULE),
        "literal":importlib.import_module(LITERAL_MODULE),
    }
    p,c,l = result["midpoint"],result["collision"],result["literal"]
    assert p.ROOT==c.ROOT==l.ROOT==ROOT
    assert p.BASE==d.FRAMES["midpoint"][0] and p.BEFORE==d.FRAMES["midpoint"][1]
    assert c.BASE==d.FRAMES["collision"][0] and c.BEFORE==d.FRAMES["collision"][1]
    assert l.BASE==d.LITERAL and l.BEFORE==AFTER
    assert set(map(frozenset,p.v.LINES))==set(d.LINES)
    assert p.runtime is c.runtime is l.runtime
    return result


def source_root(config):
    return ROOT/config["root"] if config["root"] is not None else None


def merge(*maps):
    result = {}
    for mapping in maps:
        for name,pin in mapping.items():
            path = Path(name)
            assert not path.is_absolute() and ".." not in path.parts
            assert (ROOT/path).resolve().is_relative_to(ROOT)
            assert set(pin)=={"bytes","sha256"}
            assert name not in result or result[name]==pin
            result[name] = dict(pin)
    return dict(sorted(result.items()))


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


def source_inputs(config):
    ms = modules(config)
    return merge(code_inputs(),ms["midpoint"].proof_inputs(source_root(config)),
                 ms["collision"].proof_inputs(),ms["literal"].proof_inputs())


def completed_receipt(root=None):
    path = folder(root)/"verified.json"
    if not path.is_file():
        raise MissingComposition("The complete midpoint117 ordinary receipt is missing")
    report = read(path)
    config = checked_config(report["midpoint"])
    assert report["format"]==FORMAT and report["complete_ordinary_fourth"] is True
    assert report["X4"]==sorted(BASE) and report["before_O3"]==sorted(BEFORE)
    assert report["actual_O4"]==124 and report["fifth_roots"]==117
    assert report["sixth_histories"]==13455 and report["seventh_histories"]==1520415
    assert report["nonliteral_pending_states"]==6670
    assert report["nonliteral_actual_H7_callbacks"]==753710
    assert report["canonical_source_roots"]=={"midpoint":246905,"collision":113}
    assert report["literal_sixth_callbacks"]==115 and report["literal_seventh_callbacks"]==12995
    assert report["all_source_contracts_complete"] is True
    assert report["all_ordered_interfaces_bound"] is True
    assert report["opaque_child_payloads_preserved"] is True
    assert report["actual_only_OWIN"] is True and report["full_board_DRAW_only"] is True
    assert report["runtime_restored"] is True and report["loaded_repository_inputs_bound"] is True
    assert report["source_archives_replayed_here"] is False
    assert report["complete_third_claimed"] is False and report["complete_second_claimed"] is False
    assert report["first_class_claimed"] is False and report["empty_board_claimed"] is False
    assert report["concrete_Lean_instance_claimed"] is False
    assert report["partial_third_inventory"]==read(HERE/"geometry_reference.json")["third_candidate"]
    assert report["default_requires_own_and_child_receipts"] is True
    fixtures = report["ordinary_fullplays"]
    assert isinstance(fixtures,list) and len(fixtures)>=6
    assert all(item["terminal"] in ("DRAW","OWIN") for item in fixtures)
    assert report["actual_full_board_DRAW_boundary_checked"] is True
    assert report["proof_inputs"]==source_inputs(config)
    return report


def proof_inputs(root=None):
    root = folder(root)
    report = completed_receipt(root)
    return merge(report["proof_inputs"],{str((root/"verified.json").relative_to(ROOT)):meta(root/"verified.json")})


def terminal(kind,q,x,o):
    x,o = d.cells(x),d.cells(o)
    assert not x&o and not d.won(x)
    if kind=="OWIN":
        assert type(q) is int and q in o and len(x)==len(o) and d.won(o)
    else:
        assert kind=="DRAW" and q is None and x|o==BOARD
        assert len(x)==63 and len(o)==62 and not d.won(o)
    return {"kind":kind,"reply":q,"x":sorted(x),"o":sorted(o)}


def waiting(kind,q,x,o,**extra):
    x,o = d.cells(x),d.cells(o)
    assert len(x)==len(o) and not x&o and not d.won(x)
    assert type(q) is int and q in o
    if d.won(o):
        return terminal("OWIN",q,x,o)
    return {"kind":kind,"reply":q,"x":sorted(x),"o":sorted(o),**extra}


class _SourceBoundFamily:
    """Gate-only constructor: every child must already have a full receipt."""
    def __init__(self,config):
        self.config = checked_config(config)
        self.modules = modules(self.config)
        self.providers = {
            "midpoint":self.modules["midpoint"].Family(source_root(self.config)),
            "collision":self.modules["collision"].Family(),
            "literal":self.modules["literal"].Family(),
        }
        self.runtime = self.modules["midpoint"].runtime
        self.v = self.modules["midpoint"].v
        self.depths = {name:self.providers[name].max_reply_remaining for name in d.FRAMES}
        assert all(type(n) is int and 0<=n<=55 for n in self.depths.values())
        self.inputs = merge(code_inputs(),*(p.proof_inputs() for p in self.providers.values()))
        assert self.inputs==source_inputs(self.config)
        self.pin_check()

    def pin_check(self):
        for provider in self.providers.values():
            provider.pin_check()
        assert all(meta(ROOT/name)==pin for name,pin in self.inputs.items())

    def proof_inputs(self):
        self.pin_check()
        return dict(self.inputs)

    def close(self):
        for provider in self.providers.values():
            close = getattr(provider,"close",None)
            if close is not None:
                close()
        self.pin_check()

    def start(self,x4=BASE,before_o3=BEFORE):
        x,o = d.cells(x4,4),d.cells(before_o3,3)
        assert x==BASE and o==BEFORE and 124 in BOARD-x-o
        return 124,waiting("await_fifth",124,x,AFTER)

    def start_fifth(self,x5,before_o4=AFTER):
        x,o = d.cells(x5,5),d.cells(before_o4,4)
        assert o==AFTER
        q = d.fifth(x)
        if x==d.LITERAL:
            actual,policy = self.providers["literal"].start(x,o)
            assert actual==q==123
            child = self._adopt_literal(q,policy,x,o|{q})
        else:
            assert q==3
            child = waiting("await_sixth",q,x,d.O5)
        return q,child

    def _pending(self,x):
        x = d.cells(x,6)
        q,name,k = d.sixth(x)
        o = d.O5|{q}
        motion = d.XY if k else d.IDENTITY
        base,before,_ = d.FRAMES[name]
        assert base<=d.image(x,motion) and d.image(o,motion)==before
        return q,waiting("await_seventh",q,x,o,frame=name,motion=k)

    def _adopt_source(self,name,k,q,policy,x,o):
        assert name in d.FRAMES and type(k) is int and k in (0,1)
        assert name=="midpoint" or k==0
        motion = d.XY if k else d.IDENTITY
        x,o = d.cells(x),d.cells(o)
        assert policy["x"]==sorted(d.image(x,motion))
        assert policy["o"]==sorted(d.image(o,motion))
        mode,remaining = policy["mode"],policy["remaining"]
        assert type(remaining) is int
        if q is None:
            assert mode=="DRAW" and remaining==0
            return terminal("DRAW",None,x,o)
        assert mode in ("pure","book") and 0<=remaining<=62-len(o)
        assert (remaining==0)==(mode=="pure")
        if d.won(o):
            return terminal("OWIN",q,x,o)
        return waiting("source",q,x,o,frame=name,motion=k,policy=deepcopy(policy))

    def _adopt_literal(self,q,policy,x,o):
        x,o = d.cells(x),d.cells(o)
        assert policy["x"]==sorted(x) and policy["o"]==sorted(o) and policy["reply"]==q
        if policy["kind"] in ("OWIN","DRAW"):
            return terminal(policy["kind"],q,x,o)
        assert q is not None and not d.won(o)
        return waiting("literal",q,x,o,policy=deepcopy(policy))

    def step(self,state,xp):
        state = deepcopy(state)
        x,o = d.cells(state["x"]),d.cells(state["o"])
        assert len(x)==len(o) and not x&o and not d.won(x) and not d.won(o)
        assert state["kind"] not in ("OWIN","DRAW")
        assert type(xp) is int and xp in BOARD-x-o
        xx = x|{xp}
        assert not d.won(xx)
        kind = state["kind"]
        if kind=="await_fifth":
            assert state==self.start()[1]
            q,child = self.start_fifth(xx,o)
        elif kind=="await_sixth":
            assert set(state)=={"kind","reply","x","o"}
            assert len(x)==5 and d.fifth(x)==3 and o==d.O5 and state["reply"]==3
            q,child = self._pending(xx)
        elif kind=="await_seventh":
            assert set(state)=={"kind","reply","x","o","frame","motion"}
            expected_q,expected = self._pending(x)
            assert state==expected and expected_q==state["reply"]
            name,k = state["frame"],state["motion"]
            motion = d.XY if k else d.IDENTITY
            cq,policy = self.providers[name].reply(d.image(xx,motion))
            assert type(cq) is int
            q = motion[cq]
            child = self._adopt_source(name,k,q,policy,xx,o|{q})
        elif kind=="source":
            assert set(state)=={"kind","reply","x","o","frame","motion","policy"}
            name,k,policy = state["frame"],state["motion"],state["policy"]
            motion = d.XY if k else d.IDENTITY
            assert name in d.FRAMES and type(k) is int and k in (0,1)
            assert policy["x"]==sorted(d.image(x,motion)) and policy["o"]==sorted(d.image(o,motion))
            assert policy["mode"] in ("pure","book")
            cq,next_policy = self.providers[name].step(policy,motion[xp])
            q = None if cq is None else motion[cq]
            child = self._adopt_source(name,k,q,next_policy,xx,o if q is None else o|{q})
            if policy["remaining"]:
                assert next_policy["remaining"]<policy["remaining"]
        elif kind=="literal":
            assert set(state)=={"kind","reply","x","o","policy"}
            policy = state["policy"]
            assert policy["x"]==sorted(x) and policy["o"]==sorted(o) and policy["reply"]==state["reply"]
            q,next_policy = self.providers["literal"].step(policy,xp)
            child = self._adopt_literal(q,next_policy,xx,o if q is None else o|{q})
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
        super().__init__(self.receipt["midpoint"])
        self.inputs = merge(self.inputs,{str((self.root/"verified.json").relative_to(ROOT)):meta(self.root/"verified.json")})
        self.pin_check()
