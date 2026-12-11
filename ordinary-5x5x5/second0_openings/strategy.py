"""Second-position continuation conditional on two completed third providers.

Public construction requires the completed source receipts and this package's
own complete composition receipt. Geometry hypotheses never create a Family.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
from copy import deepcopy
import gc
from importlib import import_module
from pathlib import Path
import sys
if __package__:
    from . import domains as d
else:
    import domains as d

HERE,ROOT,CASE,BOARD = d.HERE,d.ROOT,d.CASE,d.BOARD
sys.path[:0] = [str(CASE),str(CASE/"strategy_extensions")]
FORMAT = "SECOND0-TWO-POSITION-COMPOSITION-VERIFIED-V1"
SOURCES = {"broad":"broad_counter_openings.strategy","last4":"last4_controller.controller"}
CODE = ("__init__.py","domains.py","strategy.py","verify.py","README.md")

class MissingSourceContract(RuntimeError):
    pass

def checked_pins(pins):
    assert isinstance(pins,dict) and pins
    for name,pin in pins.items():
        path = (ROOT/name).resolve()
        assert path.is_relative_to(ROOT) and str(path.relative_to(ROOT)) == name
        assert d.meta(path) == pin, ("Changed proof input",name)
    return pins

def merge_pins(*parts):
    answer = {}
    for pins in parts:
        for name,pin in checked_pins(pins).items():
            assert name not in answer or answer[name] == pin
            answer[name] = pin
    return dict(sorted(answer.items()))

def code_inputs():
    paths = {HERE/name for name in CODE}
    for path in tuple(paths):
        for parent in path.parents:
            if parent == ROOT:
                break
            initializer = parent/"__init__.py"
            if initializer.is_file():
                paths.add(initializer)
    return {str(p.relative_to(ROOT)):d.meta(p) for p in sorted(paths)}

def source_modules():
    modules = {}
    for key,name in SOURCES.items():
        try:
            module = import_module(name)
        except ModuleNotFoundError as error:
            raise MissingSourceContract("Missing canonical third provider: "+name) from error
        assert Path(module.__file__).resolve() == CASE/(name.replace(".","/")+".py")
        modules[key] = module
    assert modules["broad"].O2 == d.O2 and modules["broad"].THIRDS == d.BROAD_THIRDS
    assert modules["last4"].O2 == d.O2 and modules["last4"].F == d.LAST4
    return modules

def source_inputs():
    modules = source_modules()
    parts = []
    for name,module in modules.items():
        path = module.HERE/"verified.json"
        if not path.is_file():
            raise MissingSourceContract("Missing complete third-provider receipt: "+str(path.relative_to(ROOT)))
        receipt = module.completed_receipt()
        if name == "broad":
            assert receipt["complete"] is True and receipt["complete_target_thirds"] == 120
            assert receipt["outside_route_third"] == sorted(d.LAST4)
        else:
            assert receipt["complete_third"] is True and receipt["root_x3"] == sorted(d.LAST4)
            assert receipt["before_o2"] == sorted(d.O2) and receipt["actual_O3"] == 3
        parts += [module.proof_inputs(),{str(path.relative_to(ROOT)):d.meta(path)}]
    return merge_pins(*parts)

def proof_inputs():
    return merge_pins(code_inputs(),source_inputs())

def completed_receipt():
    path = HERE/"verified.json"
    if not path.is_file():
        raise MissingSourceContract("The completed second-position composition receipt is missing.")
    report = d.read(path)
    assert report["format"] == FORMAT and report["complete_second_positions"] is True
    assert report["first_X"] == 1 and report["before_O1"] == [62]
    assert report["physical_second_positions"] == [[0,1],[1,4]]
    assert report["actual_O2_replies"] == [33,93]
    assert report["third_entry_bindings"] == 242 and report["fourth_interface_bindings"] == 28798
    assert report["all_third_sources_complete"] is True and report["unresolved"] == []
    assert report["complete_first_position_claimed"] is False and report["empty_board_claimed"] is False
    assert report["uniform_early_handoff_round_claimed"] is False
    assert report["proof_inputs"] == proof_inputs()
    return report

def wrap(source,inner,orientation):
    """Move only the outer coordinates; never rewrite an opaque inner policy."""
    assert source in SOURCES and isinstance(inner,dict)
    cx,co = d.cells(inner["x"]),d.cells(inner["o"])
    assert d.X2 <= cx and d.O2 <= co and not cx&co and not d.won(cx)
    if source == "broad":
        assert 4 in co
    else:
        assert d.LAST4 <= cx and 3 in co
    x,o = d.image(cx,orientation),d.image(co,orientation)
    q,kind = inner["reply"],inner["kind"]
    if kind == "DRAW":
        assert q is None and len(cx) == 63 and len(co) == 62 and cx|co == BOARD
        assert not d.won(co)
        return {"kind":"DRAW","reply":None,"x":sorted(x),"o":sorted(o)}
    assert type(q) is int and q in co and len(cx) == len(co)
    actual = d.MAPPINGS[orientation][q]
    assert (kind == "OWIN") == d.won(co)
    if kind == "OWIN":
        return {"kind":"OWIN","reply":actual,"x":sorted(x),"o":sorted(o)}
    return {"kind":"delegate","reply":actual,"x":sorted(x),"o":sorted(o),
            "orientation":orientation,"source":source,"inner":deepcopy(inner)}

class _Router:
    """Coordinate wrapper only. The supplied providers are explicit premises."""
    def __init__(self,provider_factory):
        assert callable(provider_factory)
        self.provider_factory = provider_factory
        self.current_name = None
        self.current_family = None

    def provider(self,name):
        assert name in SOURCES
        if name != self.current_name:
            # A play remains in one third provider. The exhaustive gate can
            # switch without retaining both large source families at once.
            self.current_family = None
            gc.collect()
            self.current_family = self.provider_factory(name)
            self.current_name = name
        return self.current_family

    def start(self,raw=(0,1)):
        x = d.cells(raw)
        assert x in d.ROOTS and not x&d.O1
        orientation = d.ROOTS.index(x)
        q = d.SECOND_REPLIES[orientation]
        assert q in BOARD-x-d.O1
        return {"kind":"second","reply":q,"x":sorted(x),"o":sorted(d.O1|{q}),
                "orientation":orientation}

    def advance(self,state,xp):
        state = deepcopy(state)
        x,o = d.cells(state["x"]),d.cells(state["o"])
        assert state["kind"] in ("second","delegate")
        assert len(x) == len(o) and not x&o and not d.won(x) and not d.won(o)
        assert type(xp) is int and xp in BOARD-x-o
        xx = x|{xp}
        assert not d.won(xx)
        orientation = state["orientation"]
        assert type(orientation) is int and orientation in (0,1)
        cp = d.INVERSES[orientation][xp]
        if state["kind"] == "second":
            assert state == self.start(x)
            canonical = d.preimage(xx,orientation)
            assert canonical in d.THIRDS and d.preimage(o,orientation) == d.O2
            source = "last4" if canonical == d.LAST4 else "broad"
            family = self.provider(source)
            child = family.start() if source == "last4" else family.start(canonical)
            assert d.cells(child["x"]) == canonical
            cq = child["reply"]
            assert type(cq) is int and cq in BOARD-canonical-d.O2
            assert d.cells(child["o"]) == d.O2|{cq}
        else:
            source,inner = state["source"],state["inner"]
            assert wrap(source,inner,orientation) == state
            child = self.provider(source).advance(deepcopy(inner),cp)
            assert d.cells(child["x"]) == d.preimage(xx,orientation)
            cq = child["reply"]
            old_o = d.cells(inner["o"])
            if cq is None:
                assert child["kind"] == "DRAW" and d.cells(child["o"]) == old_o
            else:
                assert type(cq) is int and cq in BOARD-d.cells(child["x"])-old_o
                assert d.cells(child["o"]) == old_o|{cq}
        result = wrap(source,child,orientation)
        assert d.cells(result["x"]) == xx
        q = result["reply"]
        if q is None:
            assert result["kind"] == "DRAW" and d.cells(result["o"]) == o and xx|o == BOARD
        else:
            assert type(q) is int and q in BOARD-xx-o and d.cells(result["o"]) == o|{q}
        return result

class _SourceBoundFamily(_Router):
    """Fresh composition gate only; both real third providers must be complete."""
    def __init__(self):
        self.inputs = proof_inputs()
        modules = source_modules()
        super().__init__(lambda name:modules[name].Family())
    def pin_check(self):
        assert self.inputs == proof_inputs()
    def proof_inputs(self):
        self.pin_check()
        return dict(self.inputs)

class Family(_SourceBoundFamily):
    def __init__(self):
        self.receipt = completed_receipt()
        super().__init__()
        assert self.receipt["proof_inputs"] == self.inputs
