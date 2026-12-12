"""Finite early104 H6 dispatcher with exact forced-reply exchanges.

Main and guard providers are explicit, separately completed premises. Their
payloads remain opaque; virtual O wins never terminate a pure source.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
from copy import deepcopy
from importlib import import_module
from pathlib import Path
import sys
if __package__:
    from . import domains as d
else:
    import domains as d
sys.path[:0] = [str(d.CASE),str(d.CASE/"strategy_extensions")]
from last4_fibers import fiber_runtime as runtime

HERE,ROOT,CASE,BOARD = d.HERE,d.ROOT,d.CASE,d.BOARD
FORMAT = "LAST4-EARLY104-H6-COMPOSITION-VERIFIED-V1"
MODULES = {"main":"last4_early104_main.source","guard":"last4_early104_guards.source"}


class MissingSourceContract(RuntimeError):
    pass


def folder(ghost):
    d.frame(ghost)
    return HERE/("ghost"+str(ghost))/"complete"


def resolved_root(ghost,root=None):
    expected = folder(ghost).resolve()
    result = expected if root is None else Path(root).resolve()
    assert result == expected, "The canonical receipt belongs to this exact frame path."
    return result


def checked_pins(pins):
    assert isinstance(pins,dict) and pins
    for name,pin in pins.items():
        path = (ROOT/name).resolve()
        assert path.is_relative_to(ROOT) and str(path.relative_to(ROOT)) == name
        assert d.meta(path) == pin, ("Changed proof input",name)
    return pins


def merge_pins(*parts):
    result = {}
    for pins in parts:
        for name,pin in checked_pins(pins).items():
            assert name not in result or result[name] == pin
            result[name] = pin
    return dict(sorted(result.items()))


def code_inputs():
    paths = [HERE/n for n in ("__init__.py","domains.py","source.py","verify.py","README.md")]
    paths += [CASE/"last4_fibers"/n for n in ("__init__.py","fiber_runtime.py","fiber_domains.py")]
    paths += [CASE/"early81_guard/proof.py"]
    paths += [CASE/n for n in runtime.proof.SHARED]
    for path in tuple(paths):
        for parent in path.parents:
            if parent == ROOT:
                break
            initializer = parent/"__init__.py"
            if initializer.is_file():
                paths.append(initializer)
    return {str(p.relative_to(ROOT)):d.meta(p) for p in sorted(set(paths))}


def provider_modules():
    result = {}
    for name,path in MODULES.items():
        try:
            module = import_module(path)
        except ModuleNotFoundError as error:
            raise MissingSourceContract("Missing completed provider: "+path) from error
        assert Path(module.__file__).resolve() == CASE/(path.replace(".","/")+".py")
        result[name] = module
    return result


def depths(main_receipt,guard_receipt):
    a = main_receipt["max_reply_remaining"]
    b = guard_receipt["max_reply_remaining"]
    c = guard_receipt["max_own100_h8_remaining"]
    assert all(type(v) is int and 0 <= v <= 7 for v in (a,b,c))
    normal,forced = a+1,max(a,c)+1
    h6 = max(normal,forced,b)+1
    assert h6 <= 8
    return {"main_reply":a,"guard_reply":b,"guard_own100_h8_reply":c,
            "H7_main":normal,"H7_forced":forced,"H6":h6}


def provider_metadata(ghost):
    modules = provider_modules()
    receipts = {name:module.completed_receipt(ghost) for name,module in modules.items()}
    levels = depths(receipts["main"],receipts["guard"])
    pins = merge_pins(*(module.proof_inputs(ghost) for module in modules.values()))
    return modules,receipts,levels,pins


def proof_inputs(root=None):
    """Exact own-code and provider pins; own composition receipt is excluded.

    The enclosing controller passes HERE/ghost{g}/complete. With no root, the
    function returns the union for both ghosts and still requires both sources.
    """
    if root is None:
        ghosts = (63,123)
    else:
        root = Path(root).resolve()
        ghosts = tuple(g for g in (63,123) if root == folder(g).resolve())
        assert len(ghosts) == 1
    return merge_pins(code_inputs(),*(provider_metadata(g)[3] for g in ghosts))


def completed_receipt(ghost,root=None):
    root = resolved_root(ghost,root)
    path = root/"verified.json"
    if not path.is_file():
        raise MissingSourceContract("The completed early104 composition receipt is missing.")
    report = d.read(path)
    assert report["format"] == FORMAT and report["ghost"] == ghost
    assert report["complete_source"] is True and report["complete_third"] is False
    assert report["H6_roots"] == 114 and report["H7_states"] == 6441
    assert report["ordered_H6_H7_bindings"] == 12882
    assert report["ordered_H7_H8_bindings"] == 714951
    assert report["provider_contracts_complete"] is True
    assert report["source_archives_replayed"] is False
    assert report["all_provider_payloads_preserved"] is True
    assert report["virtual_OWIN_never_accepted"] is True
    assert report["unresolved"] == []
    _,_,levels,_ = provider_metadata(ghost)
    assert report["depths"] == levels
    assert report["max_start_remaining"] == levels["H6"]
    assert report["max_reply_remaining"] == levels["H6"]-1
    assert report["proof_inputs"] == proof_inputs(root)
    return report


def shape(policy):
    assert isinstance(policy,dict) and policy["mode"] in ("pure","book","dispatch","DRAW")
    x,o = d.cells(policy["x"]),d.cells(policy["o"])
    assert policy["x"] == sorted(x) and policy["o"] == sorted(o)
    assert not x&o and not d.won(x)
    remaining = policy["remaining"]
    assert type(remaining) is int and 0 <= remaining <= 8
    if policy["mode"] == "DRAW":
        assert remaining == 0 and x|o == BOARD and len(x) == 63 and len(o) == 62
    else:
        assert len(x) == len(o)
        assert (remaining == 0) == (policy["mode"] == "pure")
    return x,o


class _SourceBoundFamily:
    """The composition verifier may use this; both providers still fail closed."""
    def __init__(self,ghost):
        self.ghost,self.root = ghost,resolved_root(ghost)
        self.frame = d.frame(ghost)
        self.base,self.before = self.frame.base,self.frame.before
        modules,receipts,self.depths,provider_pins = provider_metadata(ghost)
        self.main = modules["main"].Family(ghost)
        self.guard = modules["guard"].GuardFamily(ghost)
        assert self.main.receipt == receipts["main"] and self.guard.receipt == receipts["guard"]
        self.inputs = merge_pins(code_inputs(),provider_pins)
        assert merge_pins(self.main.proof_inputs(),self.guard.proof_inputs()) == provider_pins
        self.pin_check()

    def pin_check(self):
        assert self.inputs == proof_inputs(self.root)
        for provider in (self.main,self.guard):
            if hasattr(provider,"pin_check"):
                provider.pin_check()

    def proof_inputs(self):
        self.pin_check()
        return dict(self.inputs)

    def _dispatch(self,phase,x,o,remaining,**extra):
        policy = {"mode":"dispatch","remaining":remaining,"ghost":self.ghost,
                  "phase":phase,"provider":"router","x":sorted(x),"o":sorted(o),**extra}
        shape(policy)
        return policy

    def _bind(self,provider,payload):
        assert provider in ("main","guard")
        shape(payload)
        return {"mode":payload["mode"],"remaining":payload["remaining"],
                "x":deepcopy(payload["x"]),"o":deepcopy(payload["o"]),
                "ghost":self.ghost,"phase":"provider","provider":provider,
                "payload":deepcopy(payload)}

    def start(self,x6):
        x = self.frame.h6(x6)
        return self._dispatch("H6",x,self.before,self.depths["H6"])

    def reply(self,x7):
        x = self.frame.h7(x7)
        holes = d.holes(x,self.before)
        assert len(holes) <= 1
        if holes:
            h, = holes
            assert h in d.FORCED_HOLES and h not in (91,100)
            assert not x&{91,100}
            q = h
            child = self._dispatch("forced_swap",x,self.before|{h},
                                   self.depths["H7_forced"],hole=h)
        elif 100 in x:
            q,payload = self.guard.reply(x)
            assert q == (31 if 91 in x else 91)
            assert payload["remaining"] <= self.depths["guard_reply"]
            child = self._bind("guard",payload)
        else:
            q = 100
            child = self._dispatch("main_wait",x,self.before|{100},self.depths["H7_main"])
        assert q in BOARD-x-self.before
        assert shape(child) == (x,self.before|{q})
        return q,child

    def step(self,policy,xp):
        parent = deepcopy(policy)
        x,o = shape(parent)
        assert parent["ghost"] == self.ghost and parent["mode"] != "DRAW"
        assert type(xp) is int and xp in BOARD-x-o
        xx = x|{xp}
        assert not d.won(xx)
        phase = parent["phase"]
        if phase == "H6":
            assert parent == self.start(x)
            q,child = self.reply(xx)
        elif phase == "main_wait":
            assert parent == self._dispatch("main_wait",x,self.before|{100},self.depths["H7_main"])
            assert len(x) == 7 and 100 not in x and not d.holes(x,self.before)
            index = self.frame.main_index(xx)
            assert index not in d.MAIN_WINS
            q,payload = self.main.reply(xx)
            assert payload["remaining"] <= self.depths["main_reply"]
            child = self._bind("main",payload)
        elif phase == "forced_swap":
            h = parent["hole"]
            assert type(h) is int and h in d.FORCED_HOLES
            assert parent == self._dispatch("forced_swap",x,self.before|{h},self.depths["H7_forced"],hole=h)
            assert len(x) == 7 and d.holes(x,self.before) == {h}
            if xp != 100:
                assert 100 not in xx
                assert self.frame.main_index(xx) not in d.MAIN_WINS
                assert d.holes(xx,self.frame.main_before) == {h}
                source_q,payload = self.main.reply(xx)
                assert source_q == h and payload["remaining"] <= self.depths["main_reply"]
                q,child = 100,self._bind("main",payload)
            else:
                assert 91 not in xx
                self.frame.own_index(xx)
                assert d.holes(xx,self.frame.own_before) == {h}
                source_q,payload = self.guard.reply_own100_h8(xx)
                assert source_q == h and payload["remaining"] <= self.depths["guard_own100_h8_reply"]
                q,child = 91,self._bind("guard",payload)
        else:
            assert phase == "provider" and parent["provider"] in ("main","guard")
            provider = parent["provider"]
            assert parent == self._bind(provider,parent["payload"])
            source = self.main if provider == "main" else self.guard
            q,payload = source.step(deepcopy(parent["payload"]),xp)
            child = self._bind(provider,payload)
        cx,co = shape(child)
        assert cx == xx
        if q is None:
            assert child["mode"] == "DRAW" and co == o and xx|o == BOARD
        else:
            assert type(q) is int and q in BOARD-xx-o and co == o|{q}
            assert child["mode"] != "DRAW"
            if parent["remaining"]:
                assert child["remaining"] < parent["remaining"]
            else:
                assert child["mode"] == "pure" and child["remaining"] == 0
        return q,child


class Family(_SourceBoundFamily):
    def __init__(self,ghost):
        self.receipt = completed_receipt(ghost)
        self.receipt_pin = d.meta(folder(ghost)/"verified.json")
        super().__init__(ghost)
        assert self.receipt["proof_inputs"] == self.inputs

    def pin_check(self):
        super().pin_check()
        assert d.meta(folder(self.ghost)/"verified.json") == self.receipt_pin

    def proof_inputs(self):
        self.pin_check()
        result = dict(self.inputs)
        path = folder(self.ghost)/"verified.json"
        result[str(path.relative_to(ROOT))] = self.receipt_pin
        return dict(sorted(result.items()))
