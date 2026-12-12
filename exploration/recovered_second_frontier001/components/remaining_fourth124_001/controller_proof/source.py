"""Actual fourth124 policy, using complete old policies and the early120 source."""
if not __debug__:
    raise RuntimeError("Assertions required")
from copy import deepcopy
import gc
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
FORMAT = "REMAINING-FOURTH124-ORDINARY-COMPLETE-V1"
EARLY_MODULE = "exploration.recovered_second_frontier001.components.remaining_fourth124_001.source_proof.source"
OLD_MODULES = {"initial":"initial0_prefix.strategy",
               "alternate":"alternate_corner_prefix.strategy","normal":"normal_six.strategy"}
OWN_FILES = ("__init__.py","domains.py","source.py","verify.py","README.md","legacy_premises.json")
LEGACY_AUTH = {"bytes":120456,"sha256":"b51fbd8c17ef22f1f0176707c761e5ceafafd896338523cb025f4dfa7d3b0be9"}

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
        value = dict(items)
        assert len(value)==len(items),"Duplicate JSON key"
        return value
    def bad(value):
        raise ValueError(value)
    with Path(path).open("rb") as stream:
        raw = stream.read((8<<20)+1)
    assert len(raw)<=8<<20
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)

def atomic(path,value):
    import os
    path = Path(path);path.parent.mkdir(parents=True,exist_ok=True)
    temp = path.with_name(path.name+".next");raw = d.encoded(value)
    assert not path.is_symlink() and not temp.is_symlink()
    with temp.open("wb") as stream:
        assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
    temp.replace(path)

def folder(root=None):
    path = (Path(root) if root is not None else HERE).resolve()
    assert path.is_relative_to(ROOT)
    return path

def merge(*maps):
    result = {}
    for mapping in maps:
        for name,pin in mapping.items():
            path = Path(name)
            assert not path.is_absolute() and ".." not in path.parts
            assert (ROOT/path).resolve().is_relative_to(ROOT)
            assert str((ROOT/path).relative_to(ROOT))==name
            assert set(pin)=={"bytes","sha256"}
            assert name not in result or result[name]==pin,name
            result[name] = dict(pin)
    return dict(sorted(result.items()))

def checked(pins):
    for name,pin in pins.items():
        assert meta(ROOT/name)==pin,("Changed input",name)
    return pins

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

def legacy_inputs():
    path = HERE/"legacy_premises.json"
    assert meta(path)==LEGACY_AUTH
    record = read(path)
    assert record["format"]=="OWNED124-LIFT-LEGACY-PREMISES-V1"
    assert record["complete_old_source_theorems_are_explicit_premises"] is True
    assert record["source_archives_replayed_here"] is False
    assert record["contracts"]["initial0_prefix"]==record["contracts"]["alternate_corner_prefix"]==6783
    assert len(record["proof_inputs"])==921
    pins = merge({str((CASE/name).relative_to(ROOT)):pin
                  for name,pin in record["proof_inputs"].items()})
    checked(pins)
    for name in ("initial0_prefix","alternate_corner_prefix"):
        module = importlib.import_module(name+".sources")
        manifest,hashes = module.checked_files()
        assert manifest["complete"] is True and manifest["initial_roots"]==6783
        assert manifest["maximum_round"]==10
        for key,digest in hashes.items():
            relative = key if name=="initial0_prefix" else name+"/"+key
            assert pins[str((CASE/relative).relative_to(ROOT))]["sha256"]==digest
    required = ("normal_six/domains.py","normal_six/strategy.py","normal_six/verify.py",
                "normal_seventh/strategy.py","normal_seventh/collisions.json.gz",
                "normal_universal/strategy.py","normal_universal/verify.py",
                "both_inner/manifest.json","both_inner/strategy.py","both_inner/verify.py")
    assert all(str((CASE/name).relative_to(ROOT)) in pins for name in required)
    return pins

def modules():
    early = importlib.import_module(EARLY_MODULE)
    old = {name:importlib.import_module(module) for name,module in OLD_MODULES.items()}
    assert early.ROOT==ROOT and early.d.Frame("early120").base==d.EARLY_BASE
    assert early.d.Frame("early120").before==d.EARLY_BEFORE
    assert old["normal"].d.C==d.NORMAL_BEFORE and old["normal"].d.A<=d.NORMAL_BASE
    assert old["initial"].d.K==old["alternate"].d.K==d.LEGACY_K
    assert set(map(frozenset,early.v.LINES))==set(d.LINES)
    assert all(module.v is early.v for module in old.values())
    return early,old

def source_inputs():
    early,_ = modules()
    return checked(merge(code_inputs(),legacy_inputs(),early.proof_inputs()))

def completed_receipt(root=None):
    path = folder(root)/"verified.json"
    if not path.is_file():
        raise MissingComposition("The complete ordinary fourth124 receipt is missing")
    record = read(path)
    assert record["format"]==FORMAT and record["complete_ordinary_fourth"] is True
    assert record["X4"]==sorted(BASE) and record["before_O3"]==sorted(BEFORE)
    assert record["actual_O4"]==93 and record["fifth_roots"]==117
    assert record["sixth_histories"]==13455 and record["seventh_histories"]==1520415
    assert record["physical_setup_X6"]==6670
    assert record["actual_setup_H7_callbacks"]==753710
    assert record["actual_legacy_H7_callbacks"]==25990
    assert record["canonical_H7_roots"]=={"normal":246905,"early120":6441}
    assert record["all_ordered_interfaces_bound"] is True
    assert record["all_source_contracts_complete"] is True
    assert record["legacy_complete_source_theorems_are_explicit_premises"] is True
    assert record["source_archives_replayed_here"] is False
    assert record["opaque_child_payloads_preserved"] is True
    assert record["actual_only_OWIN"] is True and record["full_board_DRAW_only"] is True
    assert record["runtime_restored"] is True and record["loaded_repository_inputs_bound"] is True
    assert record["default_requires_own_and_child_receipts"] is True
    assert record["complete_third_claimed"] is False and record["complete_second_claimed"] is False
    assert record["first_class_claimed"] is False and record["empty_board_claimed"] is False
    assert record["concrete_Lean_instance_claimed"] is False
    fixtures = record["ordinary_fullplays"]
    assert isinstance(fixtures,list) and len(fixtures)>=8
    assert all(row["terminal"] in ("DRAW","OWIN") for row in fixtures)
    assert any(row["terminal"]=="DRAW" for row in fixtures)
    assert record["actual_full_board_DRAW_boundary_checked"] is True
    assert record["geometry"]==d.EXPECTED_GEOMETRY
    assert record["proof_inputs"]==source_inputs()
    return record

def proof_inputs(root=None):
    root = folder(root);record = completed_receipt(root)
    return merge(record["proof_inputs"],{str((root/"verified.json").relative_to(ROOT)):meta(root/"verified.json")})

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
    """Gate constructor only; the new pure source and old premises must be complete."""
    def __init__(self):
        self.inputs = source_inputs()
        self.early_module,self.old_modules = modules()
        self.early = self.early_module.Family()
        self.runtime,self.v = self.early_module.runtime,self.early_module.v
        self.active,self.old_family = None,None
        self.pin_check()

    def _drop_old(self):
        if self.old_family is not None:
            close = getattr(self.old_family,"close",None)
            if close is not None:
                close()
        self.old_family,self.active = None,None
        gc.collect()

    def old_provider(self,name):
        assert name in OLD_MODULES
        if self.active!=name:
            self._drop_old()
            self.old_family = self.old_modules[name].Family()
            self.active = name
        return self.old_family

    def pin_check(self):
        self.early.pin_check()
        checked(self.inputs)

    def proof_inputs(self):
        self.pin_check()
        return deepcopy(self.inputs)

    def close(self):
        self._drop_old()
        close = getattr(self.early,"close",None)
        if close is not None:
            close()
        self.pin_check()

    def start(self,x4=BASE,before_o3=BEFORE):
        x,o = d.cells(x4,4),d.cells(before_o3,3)
        assert x==BASE and o==BEFORE and 93 in BOARD-x-o
        return 93,waiting("await_fifth",93,x,AFTER)

    def _adopt_old(self,name,q,policy,x,o):
        assert name in OLD_MODULES
        x,o = d.cells(x),d.cells(o)
        assert policy["x"]==sorted(d.image(x,"M12"))
        assert policy["o"]==sorted(d.image(o,"M12"))
        mode = policy["mode"]
        if q is None:
            assert mode=="DRAW"
            return terminal("DRAW",None,x,o)
        assert type(q) is int and q in o and mode!="DRAW"
        if mode=="OWIN":
            assert d.won(o)
        if d.won(o):
            return terminal("OWIN",q,x,o)
        if mode=="handoff":
            self.v.check_cert(set(policy["x"]),set(policy["o"]),policy["certificate"])
        else:
            assert len(o)<10,"Every old setup must hand off by O10"
        return waiting("old",q,x,o,provider=name,policy=deepcopy(policy))

    def _adopt_early(self,motion,q,policy,x,o):
        assert motion in ("identity","XY")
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
        return waiting("early120",q,x,o,motion=motion,policy=deepcopy(policy))

    def start_fifth(self,x5,before_o4=AFTER):
        x,o = d.cells(x5,5),d.cells(before_o4,4)
        assert o==AFTER
        route = d.fifth(x)
        if route=="setup":
            return 4,waiting("await_sixth",4,x,d.O5)
        cx = d.image(x,"M12")
        assert cx==d.LEGACY_STARTS[route]
        cq,policy = self.old_modules[route].start(cx)
        assert type(cq) is int
        q = d.M12[cq]
        return q,self._adopt_old(route,q,policy,x,o|{q})

    def _pending(self,x6):
        x = d.cells(x6,6)
        q,name,motion = d.sixth(x)
        o = d.O5|{q}
        assert d.FRAMES[name][0]<=d.image(x,motion)
        assert d.image(o,motion)==d.FRAMES[name][1]
        return q,waiting("await_seventh",q,x,o,provider=name,motion=motion)

    def _old_step(self,name,policy,xp):
        x,o = d.cells(policy["x"]),d.cells(policy["o"])
        if policy["mode"]=="handoff":
            q,certificate = self.early_module.response.defensive_response(
                x|{xp},o,xp,policy["certificate"])
            if q is None:
                assert certificate=="DRAW" and x|o|{xp}==BOARD
                return None,{"mode":"DRAW","x":sorted(x|{xp}),"o":sorted(o)}
            return q,{"mode":"handoff","x":sorted(x|{xp}),"o":sorted(o|{q}),
                      "certificate":certificate}
        assert policy["mode"] not in ("OWIN","DRAW") and len(o)<10
        return self.old_modules[name].advance(policy,xp,self.old_provider(name))

    def step(self,state,xp):
        state = deepcopy(state)
        x,o = d.cells(state["x"]),d.cells(state["o"])
        assert len(x)==len(o) and not x&o and not d.won(x) and not d.won(o)
        assert state["kind"] not in ("OWIN","DRAW")
        assert type(xp) is int and xp in BOARD-x-o
        xx = x|{xp};assert not d.won(xx)
        kind = state["kind"]
        if kind=="await_fifth":
            assert state==self.start()[1]
            q,child = self.start_fifth(xx,o)
        elif kind=="await_sixth":
            assert set(state)=={"kind","reply","x","o"}
            assert len(x)==5 and d.fifth(x)=="setup" and o==d.O5 and state["reply"]==4
            q,child = self._pending(xx)
        elif kind=="await_seventh":
            assert set(state)=={"kind","reply","x","o","provider","motion"}
            assert state==self._pending(x)[1]
            name,motion = state["provider"],state["motion"]
            cx = d.image(xx,motion)
            if name=="normal":
                cq,policy = self.old_modules["normal"].start(cx,self.old_provider("normal"))
                q = d.M12[cq]
                child = self._adopt_old("normal",q,policy,xx,o|{q})
            else:
                assert name=="early120"
                cq,policy = self.early.reply(cx)
                q = d.MOTIONS[motion][cq]
                child = self._adopt_early(motion,q,policy,xx,o|{q})
        elif kind=="old":
            assert set(state)=={"kind","reply","x","o","provider","policy"}
            name,policy = state["provider"],state["policy"]
            assert name in OLD_MODULES
            assert policy["x"]==sorted(d.image(x,"M12"))
            assert policy["o"]==sorted(d.image(o,"M12"))
            cq,next_policy = self._old_step(name,policy,d.M12[xp])
            q = None if cq is None else d.M12[cq]
            child = self._adopt_old(name,q,next_policy,xx,o if q is None else o|{q})
        elif kind=="early120":
            assert set(state)=={"kind","reply","x","o","motion","policy"}
            motion,policy = state["motion"],state["policy"]
            assert motion in ("identity","XY") and policy["mode"] in ("pure","book")
            assert policy["x"]==sorted(d.image(x,motion)) and policy["o"]==sorted(d.image(o,motion))
            cq,next_policy = self.early.step(policy,d.MOTIONS[motion][xp])
            q = None if cq is None else d.MOTIONS[motion][cq]
            child = self._adopt_early(motion,q,next_policy,xx,o if q is None else o|{q})
            if policy["remaining"]:
                assert next_policy["remaining"]<policy["remaining"]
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
