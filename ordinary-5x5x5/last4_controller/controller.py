"""Exact ordinary continuation for X3={0,1,4}, O2={33,62}.

Default Family construction requires all completed source contracts and this
package's complete actual composition receipt.  The internal router is also
used by the explicitly conditional geometry check; it never supplies a source
proof.  Two-completion states follow CounterDefenseGeneral, without an early
handoff-round claim.
"""
if not __debug__:
    raise RuntimeError("Assertions required.")
from collections import Counter as Counts
from copy import deepcopy
import hashlib
from importlib import import_module
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE = ROOT/"ordinary-5x5x5"
sys.path[:0] = [str(CASE),str(CASE/"strategy_extensions")]
if __package__:
    from . import counter as c
    from . import geometry as g
    from . import fiber_runtime as runtime
else:
    import counter as c
    import geometry as g
    import fiber_runtime as runtime
proof = runtime.proof
BOARD,F,O2,O3,O4,D = g.BOARD,g.F,g.O2,g.O3,g.O4,g.D
PAIR,SECOND,BOTH,EARLY,CORNER = g.PAIR,g.SECOND,g.BOTH,g.EARLY,g.CORNER
FORMAT = "LAST4-THIRD-CONTROLLER-VERIFIED-V1"
FIBERS = ("both_primary_63","both_primary_123","early93_43","early93_81")
SOURCES = {
    "primary":"last4_sources.source",
    "early104":"last4_early104.source",
    "fibers":"last4_fibers.fiber_source",
    "literals":"last4_literals.source",
}
CODE = ("controller.py","controller_verify.py","controller_geometry.py","counter.py","geometry.py",
        "fiber_runtime.py","fiber_domains.py","controller_endpoint_premise.json")
WAIT = frozenset(("one_primary5","both_primary5","one_early1045","corner5","one_fiber6"))

class MissingSourceContract(RuntimeError):
    pass

def cells(raw):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p) is int and p in BOARD for p in raw)
    result = frozenset(raw)
    assert len(result) == len(raw)
    return result

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def read(path):
    path = Path(path)
    assert path.stat().st_size <= 8<<20
    def bad(value):
        raise ValueError("Nonfinite JSON")
    return json.loads(path.read_text(),object_pairs_hook=proof.v.unique_object,parse_constant=bad)

def meta(path):
    path = Path(path)
    h = hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda:stream.read(1<<20),b""):
            h.update(block)
    return {"bytes":path.stat().st_size,"sha256":h.hexdigest()}

def checked_pins(pins):
    assert isinstance(pins,dict) and pins
    for name,pin in pins.items():
        path = (ROOT/name).resolve()
        assert path.is_relative_to(ROOT) and str(path.relative_to(ROOT)) == name
        assert meta(path) == pin, ("Changed proof input",name)
    return pins

def merge_pins(*parts):
    answer = {}
    for pins in parts:
        for name,pin in checked_pins(pins).items():
            if name in answer:
                assert answer[name] == pin
            answer[name] = pin
    return dict(sorted(answer.items()))

def modules():
    result = {}
    for key,name in SOURCES.items():
        try:
            module = import_module(name)
        except ModuleNotFoundError as error:
            raise MissingSourceContract("Missing completed source module: "+name) from error
        assert Path(module.__file__).resolve() == CASE/(name.replace(".","/")+".py")
        result[key] = module
    return result

def endpoint_inputs():
    """The earlier completed endpoint theorem is an explicit pinned premise."""
    data = read(HERE/"controller_endpoint_premise.json")
    assert data["format"] == "LAST4-ENDPOINT0-COMPLETED-PREMISE-V1"
    assert data["completed_source_premise"] is True
    assert data["x4"] == [0,1,4,120] and data["source_o3"] == [33,62,91]
    assert data["source_O4"] == 3 and data["actual_O4"] == 91
    pins = checked_pins(data["proof_inputs"])
    record = read(CASE/"endpoint0_120/receipt.json")
    assert record["complete"] is True and record["empty_board_complete"] is False
    assert record["x4"] == data["x4"] and record["o3"] == data["source_o3"]
    assert record["first_reply"] == 3 and record["maximum_round"] == 9
    # This historical record is informational; the exact theorem/code/data
    # premise is stated explicitly and fixed by the literal pins above.
    assert record["informational_only"] is True
    return pins

def source_inputs():
    m = modules()
    parts = [endpoint_inputs()]
    for ghost in (41,83):
        m["primary"].completed_receipt(ghost)
        root = m["primary"].folder(ghost)
        parts += [m["primary"].proof_inputs(ghost),
                  {str((root/"verified.json").relative_to(ROOT)):meta(root/"verified.json")}]
    for ghost in (63,123):
        root = m["early104"].HERE/f"ghost{ghost}"/"complete"
        m["early104"].completed_receipt(ghost,root)
        parts += [m["early104"].proof_inputs(root),
                  {str((root/"verified.json").relative_to(ROOT)):meta(root/"verified.json")}]
    for frame in FIBERS:
        root = m["fibers"].folder(frame)
        m["fibers"].completed_receipt(frame,root)
        parts += [m["fibers"].proof_inputs(frame,root),
                  {str((root/"verified.json").relative_to(ROOT)):meta(root/"verified.json")}]
    m["literals"].completed_receipt()
    root = m["literals"].HERE
    parts += [m["literals"].proof_inputs(),
              {str((root/"verified.json").relative_to(ROOT)):meta(root/"verified.json")}]
    return merge_pins(*parts)

def proof_inputs():
    paths = [HERE/name for name in CODE]
    paths += [CASE/"FiveCube/CounterDefenseGeneral.lean",
              CASE/"FiveCube/CounterDefense.lean",CASE/"early81_guard/proof.py"]
    paths += [CASE/name for name in proof.SHARED]
    for path in tuple(paths):
        for parent in path.parents:
            if parent == ROOT:
                break
            initializer = parent/"__init__.py"
            if initializer.is_file():
                paths.append(initializer)
    own = {str(p.relative_to(ROOT)):meta(p) for p in sorted(set(paths))}
    return merge_pins(own,source_inputs())

def completed_receipt():
    path = HERE/"verified.json"
    if not path.is_file():
        raise MissingSourceContract("The complete last4 actual-controller receipt is missing.")
    report = read(path)
    assert report["format"] == FORMAT and report["complete_third"] is True
    assert report["root_x3"] == sorted(F) and report["before_o2"] == sorted(O2)
    assert report["actual_O3"] == 3
    assert report["physical_X4"] == 119 and report["physical_X4_X5"] == 13923
    assert report["all_source_contracts_complete"] is True
    assert report["unresolved"] == []
    assert report["early_handoff_round_claimed"] is False
    assert report["lean_checked_concrete_sources"] is False
    assert report["proof_inputs"] == proof_inputs()
    return report

def node(kind,x,o,q,**extra):
    x,o = cells(x),cells(o)
    assert len(x) == len(o) and not x&o and not proof.v.won(x)
    assert type(q) is int and q in o
    if proof.v.won(o):
        return {"kind":"OWIN","reply":q,"x":sorted(x),"o":sorted(o)}
    return {"kind":kind,"reply":q,"x":sorted(x),"o":sorted(o),**extra}

def view(inner,flip):
    assert type(flip) is bool
    x,o = g.image(cells(inner["x"]),flip),g.image(cells(inner["o"]),flip)
    q = inner["reply"]
    actual_q = None if q is None else (g.xy(q) if flip else q)
    if inner["kind"] in ("OWIN","DRAW"):
        return {"kind":inner["kind"],"reply":actual_q,"x":sorted(x),"o":sorted(o)}
    return {"kind":"mapped","reply":actual_q,"x":sorted(x),"o":sorted(o),
            "flip":flip,"phase":inner["kind"],"inner":deepcopy(inner)}

def unwrap(state):
    assert state["kind"] == "mapped" and type(state["flip"]) is bool
    inner = state["inner"]
    assert view(inner,state["flip"]) == state
    return inner,state["flip"]

class _Router:
    """Internal route evaluator. Source completeness is the caller's premise.

    Only _SourceBoundFamily supplies the public completed providers. The
    separate geometry program may use declared hypotheses and must never emit
    a complete strategy receipt.
    """
    def __init__(self,providers,endpoint):
        expected = {"primary41","primary83","early10463","early104123","literals"}
        expected |= set(FIBERS)
        assert set(providers) == expected
        self.providers,self.endpoint = providers,endpoint
        self.counter = c.Counter(self._step)
        self.calls = Counts()
        self.entries = {name:set() for name in providers}

    def bind(self,origin,policy):
        assert origin in self.providers
        x,o = c.policy_shape(policy)
        assert policy["mode"] in ("pure","book","dispatch","DRAW")
        return {"mode":policy["mode"],"remaining":policy["remaining"],
                "x":sorted(x),"o":sorted(o),"origin":origin,"payload":deepcopy(policy)}

    def entry(self,origin,x):
        self.calls["entry_"+origin] += 1
        self.entries[origin].add(tuple(sorted(cells(x))))
        return self.bind(origin,self.providers[origin].start(cells(x)))

    def _step(self,policy,xp):
        assert policy["origin"] in self.providers
        payload = policy["payload"]
        assert (policy["mode"],policy["remaining"],policy["x"],policy["o"]) == (
            payload["mode"],payload["remaining"],payload["x"],payload["o"])
        self.calls["source_step_"+policy["origin"]] += 1
        q,child = self.providers[policy["origin"]].step(deepcopy(payload),xp)
        return q,self.bind(policy["origin"],child)

    def literal(self,name,x,before):
        self.calls["literal_"+name] += 1
        self.entries["literals"].add(name)
        policy = self.providers["literals"].start(name)
        q = policy["reply"]
        assert type(q) is int and q in BOARD-cells(x)-cells(before)
        assert c.policy_shape(policy) == (cells(x),cells(before)|{q})
        return self.counter.adopt(q,self.bind("literals",policy))

    def _dual(self,x,o,a,b,left,right,q):
        return self.counter.dual(x,o,a,b,self.entry(left,cells(x)|{a}),
                                 self.entry(right,cells(x)|{b}),q)

    def start(self):
        self.calls["actual_O3"] += 1
        return node("after_third",F,O3,3)

    def _fourth(self,x4):
        x4 = cells(x4)
        assert len(x4) == 4 and F < x4 and not x4&O3
        p, = x4-F
        if p == 120:
            self.calls["endpoint0_start"] += 1
            old = self.endpoint.start()
            assert old["reply"] == 3
            assert cells(old["x"]) == x4 and cells(old["o"]) == O3|{91}
            # Keep the old node untouched: its API compares it with start().
            return view(node("endpoint0",x4,O3|{91},91,source=deepcopy(old)),False)
        flip = p in (20,104)
        cx = g.image(x4,flip)
        assert F < cx and not cx&{20,104,120} and not cx&O4
        return view(node("after_four",cx,O4,20),flip)

    def _fifth(self,x5):
        x5 = cells(x5)
        assert len(x5) == 5 and F < x5 and not x5&O4
        assert not proof.v.won(x5) and not c.holes(x5,O4)
        if 104 in x5:
            assert x5 != EARLY|{120}, "This canonical fifth is unreachable."
            if 93 in x5:
                assert x5 == CORNER
                return node("corner5",x5,O4|{24},24)
            oo = O4|{93}
            owned = x5&SECOND
            if owned:
                assert len(owned) == 1
                ghost, = owned
                return node("one_early1045",x5,oo,93,ghost=ghost)
            return self._dual(x5,oo,63,123,"early10463","early104123",93)
        owned = x5&PAIR
        if not owned:
            return self._dual(x5,D,41,83,"primary41","primary83",104)
        if owned == PAIR:
            assert x5 == BOTH
            return node("both_primary5",x5,D,104)
        ghost, = owned
        return node("one_primary5",x5,D,104,ghost=ghost)

    def _both_after_sixth(self,x6):
        x6 = cells(x6)
        assert len(x6) == 6 and BOTH < x6 and not x6&D
        if 93 in x6:
            return self.literal("both_primary_early93",x6,D)
        oo = D|{93}
        owned = x6&SECOND
        if owned:
            assert len(owned) == 1
            ghost, = owned
            return node("one_fiber6",x6,oo,93,ghost=ghost,pair=[63,123],
                        frame="both_primary_"+str(ghost),
                        collision="both_primary_both_secondary")
        return self._dual(x6,oo,63,123,"both_primary_63","both_primary_123",93)

    def _corner_after_sixth(self,x6):
        x6 = cells(x6)
        before = O4|{24}
        assert len(x6) == 6 and CORNER < x6 and not x6&before
        if 100 in x6:
            return self.literal("early93_early100",x6,before)
        oo = before|{100}
        owned = x6&{43,81}
        if owned:
            assert len(owned) == 1
            ghost, = owned
            return node("one_fiber6",x6,oo,100,ghost=ghost,pair=[43,81],
                        frame="early93_"+str(ghost),collision="early93_both_secondary")
        return self._dual(x6,oo,43,81,"early93_43","early93_81",100)

    def _advance_inner(self,state,xp):
        x,o = cells(state["x"]),cells(state["o"])
        assert len(x) == len(o) and not x&o and not proof.v.won(x) and not proof.v.won(o)
        assert type(xp) is int and xp in BOARD-x-o
        xx,kind = x|{xp},state["kind"]
        assert not proof.v.won(xx)
        if kind in ("dual","pending","policy"):
            return self.counter.advance(state,xp)
        if kind == "endpoint0":
            assert cells(state["source"]["x"]) == x and cells(state["source"]["o"]) == o
            self.calls["endpoint0_advance"] += 1
            result = self.endpoint.advance(deepcopy(state["source"]),xp)
            assert cells(result["x"]) == xx
            q = result["reply"]
            if q is None:
                assert result["kind"] == "DRAW" and cells(result["o"]) == o and xx|o == BOARD
                return {"kind":"DRAW","reply":None,"x":sorted(xx),"o":sorted(o)}
            assert q in BOARD-xx-o and cells(result["o"]) == o|{q}
            if result["kind"] == "OWIN":
                assert proof.v.won(o|{q})
                return {"kind":"OWIN","reply":q,"x":sorted(xx),"o":sorted(o|{q})}
            return node("endpoint0",xx,o|{q},q,source=deepcopy(result))
        if kind == "after_four":
            assert F < x and len(x) == 4 and o == O4 and not x&{104,120}
            return self._fifth(xx)
        if kind == "both_primary5":
            assert x == BOTH and o == D
            return self._both_after_sixth(xx)
        if kind == "one_primary5":
            ghost = state["ghost"]; mate, = PAIR-{ghost}
            assert len(x) == 5 and F < x and x&PAIR == {ghost} and o == D
            if xp == mate:
                return self._both_after_sixth(xx)
            return self.counter.adopt(mate,self.entry("primary"+str(ghost),xx))
        if kind == "one_early1045":
            ghost = state["ghost"]; mate, = SECOND-{ghost}
            assert x == EARLY|{ghost} and o == O4|{93}
            if xp == mate:
                return self.literal("early104_both_secondary",xx,o)
            return self.counter.adopt(mate,self.entry("early104"+str(ghost),xx))
        if kind == "corner5":
            assert x == CORNER and o == O4|{24}
            return self._corner_after_sixth(xx)
        assert kind == "one_fiber6"
        ghost = state["ghost"]; pair = cells(state["pair"]); mate, = pair-{ghost}
        assert len(x) == 6 and x&pair == {ghost}
        if xp == mate:
            return self.literal(state["collision"],xx,o)
        return self.counter.adopt(mate,self.entry(state["frame"],xx))

    def advance(self,state,xp):
        state = deepcopy(state)
        x,o = cells(state["x"]),cells(state["o"])
        assert state["kind"] not in ("OWIN","DRAW")
        assert len(x) == len(o) and not x&o and not proof.v.won(x) and not proof.v.won(o)
        assert type(xp) is int and xp in BOARD-x-o
        xx = x|{xp}
        assert not proof.v.won(xx)
        self.calls["actual_advance"] += 1
        if state["kind"] == "after_third":
            assert state == node("after_third",F,O3,3)
            result = self._fourth(xx)
        else:
            inner,flip = unwrap(state)
            result = view(self._advance_inner(inner,g.xy(xp) if flip else xp),flip)
        assert cells(result["x"]) == xx
        q = result["reply"]
        if q is None:
            assert result["kind"] == "DRAW" and cells(result["o"]) == o and xx|o == BOARD
        else:
            assert type(q) is int and q in BOARD-xx-o and cells(result["o"]) == o|{q}
            assert (result["kind"] == "OWIN") == proof.v.won(o|{q})
        return result

class _Endpoint:
    def __init__(self):
        endpoint_inputs()
        self.module = import_module("endpoint0_120.strategy")
        assert Path(self.module.__file__).resolve() == CASE/"endpoint0_120/strategy.py"
        self.family = None
    def start(self):
        return self.module.start()
    def advance(self,state,xp):
        # The pinned endpoint's after_four branch computes its setup reply
        # without reading a provider. Load its archives at the first use.
        if self.family is None and state["kind"] != "after_four":
            self.family = self.module.Family()
        return self.module.advance(state,xp,self.family)

class _SourceBoundFamily(_Router):
    """Fresh composition gate only; every source constructor still fails closed."""
    def __init__(self):
        self.inputs = proof_inputs()
        m = modules()
        providers = {"primary"+str(g):m["primary"].Family(g) for g in (41,83)}
        providers.update({"early104"+str(g):m["early104"].Family(g) for g in (63,123)})
        providers.update({f:m["fibers"].Family(f) for f in FIBERS})
        providers["literals"] = m["literals"].Family()
        super().__init__(providers,_Endpoint())
        self.pin_check()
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

