"""Complete broad-counter strategy from separately completed pure source books.

The dual dispatcher follows CounterDefenseGeneral: equal preview replies
recurse, while unequal replies establish a real endpoint counter. Concrete
source archives remain explicit checked premises; no early handoff bound
or earlier-opening theorem is asserted by this module.
"""
if not __debug__:
    raise RuntimeError("Assertions are required.")

from contextlib import contextmanager
from copy import deepcopy
from functools import lru_cache
from importlib import import_module
from pathlib import Path
import hashlib
import json
import re
import sys

ROOT = next(p for p in Path(__file__).resolve().parents
            if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE = ROOT/"ordinary-5x5x5"
HERE = Path(__file__).resolve().parent
FORMAT = "BROAD-COUNTER-GUARD-VERIFIED-V1"
DEFAULT_PROVIDERS = {
    "ghost41": "broad_counter_sources.ghost41.extension.source",
    "ghost83": "broad_counter_sources.ghost83.extension.source",
    "owns31": "broad_counter_sources.owns31.source",
    "small7877": "broad_counter_sources.small7877.combined_contract",
    "take31": "broad_counter_sources.take31.source",
}
LEAN_INPUTS = (
    "ordinary-5x5x5/FiveCube/CounterDefenseGeneral.lean",
    "ordinary-5x5x5/FiveCube/CounterDefense.lean",
    "ordinary-5x5x5/FiveCube/LocalDefense.lean",
    "ordinary-5x5x5/FiveCube/Board.lean",
    "TicTacToe/Common/GuardEmbedding.lean",
    "TicTacToe/Common/Positional.lean",
)
sys.path[:0] = [str(ROOT), str(CASE), str(CASE/"strategy_extensions")]
from early81_guard import proof

BOARD = frozenset(range(125))
F = frozenset((0, 1, 91))
D = frozenset((4, 20, 33, 43, 62))
R = frozenset((41, 83, 104))
LINES = tuple(map(frozenset, proof.lines()))
BITS = tuple(sum(1 << p for p in line) for line in LINES)
assert len(LINES) == 109
COUNTER81_X = frozenset((0, 1, 31, 78, 91, 104))
COUNTER81_CERTS = {
    24: [0, [489920, 19946525, 20742777, 14464149, 6239170]],
    100: [0, [932800, 24271889, 28410744, 30995732, 30790606]],
}


class MissingSourceContract(RuntimeError):
    def __init__(self, name, x, before, reason="Complete source not supplied"):
        self.request = {"contract": name, "x": sorted(x), "before_o": sorted(before),
                        "reason": reason}
        super().__init__(json.dumps(self.request, sort_keys=True))


def cells(values):
    return frozenset(proof.v.cells(list(values)))


def bits(x):
    return sum(1 << p for p in x)


@lru_cache(maxsize=128)
def live_lines(o):
    return tuple(line for line in BITS if not line & o)


def classify(x, o):
    xm = bits(x)
    tails, hs = [], set()
    for line in live_lines(bits(o)):
        n = (line & xm).bit_count()
        if n == 5:
            return True, frozenset(), False
        if n == 4:
            hs.add((line & ~xm).bit_length()-1)
        elif n == 3:
            tails.append(line & ~xm)
    fork = any(a != b and a & b for i, a in enumerate(tails) for b in tails[:i])
    return False, frozenset(hs), fork


def safe(x, o):
    return not any(classify(x, o))


def small_member(raw):
    x = cells(raw)
    if len(x) != 7 or not F <= x or x & (D | {104}) or proof.v.won(x):
        return False
    if {41, 83} <= x:
        return True
    for u, mate in ((41, 83), (83, 41)):
        if u in x and mate not in x and not safe(x, D | {104, mate}):
            return True
    return False


def flat(cert):
    assert isinstance(cert, list) and len(cert) == 2
    axis, masks = cert
    assert type(axis) is int and axis in range(3)
    assert isinstance(masks, list) and len(masks) == 5
    assert all(type(h) is int and 0 <= h < 1 << 25 for h in masks)


def pure(x, o, cert):
    flat(cert)
    return {"mode": "pure", "x": sorted(x), "o": sorted(o),
            "certificate": deepcopy(cert), "remaining": 0}


def meta(path):
    raw = path.read_bytes()
    return {"bytes": len(raw), "sha256": hashlib.sha256(raw).hexdigest()}


def add_pins(result, module):
    for name, pin in module.proof_inputs().items():
        assert name not in result or result[name] == pin
        result[name] = pin
    receipt = module.HERE/"verified.json"
    result[str(receipt.relative_to(ROOT))] = meta(receipt)


@contextmanager
def bounded_runtime():
    """Identical exact recurrence; only memo retention and setup caches differ."""
    from four_round import verify as four
    import threat_closure_replay as replay

    v, lift, response = proof.v, proof.lift_response, proof.response

    def aliases():
        return (v.defender, v.local_setup, four.defender, replay.defender,
                lift.defender, response.defender, lift.setup, response.setup)

    before = aliases()
    try:
        with proof.response_runtime():
            saved = aliases()
            original_local = getattr(v.local_setup, "__wrapped__", v.local_setup)
            original_setup = getattr(lift.setup, "__wrapped__", lift.setup)

            @lru_cache(maxsize=32768)
            def recursive(edges):
                if not edges:
                    return True
                if any(e.bit_count() < 2 for e in edges):
                    return False
                active = 0
                for e in edges:
                    active |= e
                for x in four.points(active):
                    short = [e & ~x for e in edges]
                    threats = {e for e in short if e.bit_count() == 1}
                    if len(threats) > 1:
                        return False
                    replies = threats if threats else four.points(active & ~x)
                    if not any(recursive(tuple(sorted({e for e in short if not e & y})))
                               for y in replies):
                        return False
                return True

            @lru_cache(maxsize=8192)
            def exact(edges):
                return recursive(edges)

            exact.recursive_solver = recursive
            local = lru_cache(maxsize=512)(original_local)
            setup = lru_cache(maxsize=256)(original_setup)
            v.defender = four.defender = replay.defender = exact
            lift.defender = response.defender = exact
            v.local_setup = local
            lift.setup = response.setup = setup
            try:
                yield
            finally:
                setup.cache_clear()
                local.cache_clear()
                exact.cache_clear()
                recursive.cache_clear()
                (v.defender, v.local_setup, four.defender, replay.defender,
                 lift.defender, response.defender, lift.setup, response.setup) = saved
                assert aliases() == saved
    finally:
        assert aliases() == before


class ReplyContract:
    """A complete legal-reply source. Its receipt is checked before any use."""
    def __init__(self, name, module_name, base, before):
        self.name, self.module_name = name, module_name
        self.base, self.before = base, before
        self.module = self.family = None

    def load(self, x):
        if self.family is not None:
            return
        if self.module_name is None:
            raise MissingSourceContract(self.name, x, self.before)
        module = import_module(self.module_name)
        if not hasattr(module, "completed_receipt"):
            raise MissingSourceContract(self.name, x, self.before,
                                        "Provider has no completed_receipt interface")
        report = module.completed_receipt()
        assert report["complete"] is True
        assert report["proof_inputs"] == module.proof_inputs()
        assert report["maximum_source_round"] <= 8
        assert report.get("candidate_only", False) is False
        assert report.get("virtual_OWIN_accepted", False) is False
        assert frozenset(module.BASE) == self.base
        assert frozenset(module.BEFORE) == self.before
        self.family, self.module = module.Family(), module

    def reply(self, raw):
        x = cells(raw)
        assert len(x) == 7 and self.base <= x and not x & self.before
        assert not proof.v.won(x)
        if self.name == "small7877":
            assert small_member(x)
        self.load(x)
        q, node = self.family.reply(x)
        assert type(q) is int and q in BOARD-x-self.before
        hs = classify(x, self.before)[1]
        if hs:
            assert hs == {q}, "A pure continuation must block the current four."
        assert cells(node["x"]) == x and cells(node["o"]) == self.before | {q}
        return q, deepcopy(node)


class Family:
    """The default constructor requires the exact completed composition receipt."""
    def __init__(self, *,
                 ghost41_module="broad_counter_sources.ghost41.extension.source",
                 ghost83_module="broad_counter_sources.ghost83.extension.source",
                 owns31_module="broad_counter_sources.owns31.source",
                 small_module="broad_counter_sources.small7877.combined_contract",
                 take31_module="broad_counter_sources.take31.source", _gate=False):
        self.provider_modules = {"ghost41": ghost41_module, "ghost83": ghost83_module,
            "owns31": owns31_module, "small7877": small_module, "take31": take31_module}
        assert all(isinstance(name, str) and name for name in self.provider_modules.values())
        self.modules = {41: import_module(ghost41_module),
                        83: import_module(ghost83_module)}
        # These default constructors require their exact completed source receipts.
        self.primary = {u: module.Family() for u, module in self.modules.items()}
        self.contracts = {
            "small7877": ReplyContract("small7877", small_module, F, D | {104}),
            "take31": ReplyContract("take31", take31_module, F | {104}, D | {31}),
            "owns31": ReplyContract("owns31", owns31_module, F | {31, 104}, D | {78}),
        }
        self.contracts["owns31"].load(F | {2, 5, 31, 104})
        for name in ("small7877", "take31"):
            self.contracts[name].load(self.contracts[name].base)
        self.inputs = self.proof_inputs()
        self._counter81_checked = False
        if not _gate:
            assert self.provider_modules == DEFAULT_PROVIDERS
            self.receipt = completed_receipt()
            assert self.receipt["proof_inputs"] == self.inputs

    def proof_inputs(self):
        pins = code_inputs()
        for module in self.modules.values():
            add_pins(pins, module)
        for contract in self.contracts.values():
            if contract.module is not None:
                add_pins(pins, contract.module)
        return dict(sorted(pins.items()))

    def pin_check(self):
        for name, pin in self.inputs.items():
            assert meta(ROOT/name) == pin, ("Changed source", name)

    def _normal(self, raw, x, o, provider=None):
        assert cells(raw["x"]) == x and cells(raw["o"]) == o
        assert len(x) == len(o) and not x & o and not proof.v.won(x)
        if raw["mode"] == "pure":
            return pure(x, o, raw["certificate"])
        if raw["mode"] == "book":
            node = deepcopy(raw["node"])
            assert set(node) == {"x", "o", "book", "unknown"} and node["unknown"] == []
            assert cells(node["x"]) == x and cells(node["o"]) == o
            entries = proof.v.indexed_book(node["book"])
            assert set(entries) == BOARD-x-o and len(entries) == 111
            for p, entry in entries.items():
                assert isinstance(entry, list) and len(entry) == 2
                q, cert = entry
                assert type(q) is int and q in BOARD-x-o-{p}
                flat(cert)
            return {"mode": "book", "x": sorted(x), "o": sorted(o),
                    "node": node, "remaining": 1}
        assert provider in (41, 83)
        assert raw["mode"] in ("projection", "published81")
        assert raw.get("remaining", 1) == 1 and len(x) == 7
        return {"mode": "deferred", "x": sorted(x), "o": sorted(o),
                "provider": provider, "raw": deepcopy(raw), "remaining": 1}

    def ghost(self, u, raw):
        x = cells(raw)
        assert u in (41, 83) and len(x) == 7 and F | {u} <= x
        o = D | (R-{u})
        assert not x & o and safe(x, o)
        return self._normal(self.primary[u].policy(x), x, o, u)

    def reply(self, name, x):
        already_loaded = self.contracts[name].module is not None
        q, raw = self.contracts[name].reply(x)
        # A new completed contract extends the pin set only once.
        if not already_loaded:
            for path, pin in self.proof_inputs().items():
                assert path not in self.inputs or self.inputs[path] == pin
                self.inputs[path] = pin
        return q, self._normal(raw, cells(x), self.contracts[name].before | {q})

    def step(self, policy, xp):
        """One pure shadow response. A virtual O win never terminates this API."""
        policy = deepcopy(policy)
        x, o = cells(policy["x"]), cells(policy["o"])
        assert len(x) == len(o) and not x & o and not proof.v.won(x)
        assert type(xp) is int and xp in BOARD-x-o
        xx = x | {xp}
        assert not proof.v.won(xx)
        mode = policy["mode"]
        if mode == "pure":
            assert policy["remaining"] == 0
            q, cert = proof.response.defensive_response(xx, o, xp, policy["certificate"])
            if q is None:
                assert cert == "DRAW" and xx | o == BOARD and len(xx) == 63 and len(o) == 62
                return None, {"mode": "DRAW", "x": sorted(xx), "o": sorted(o), "remaining": 0}
            child = pure(xx, o | {q}, cert)
        elif mode == "book":
            assert policy["remaining"] == 1
            node = policy["node"]
            assert cells(node["x"]) == x and cells(node["o"]) == o and not node["unknown"]
            entries = proof.v.indexed_book(node["book"])
            assert set(entries) == BOARD-x-o
            q, cert = entries[xp]
            child = pure(xx, o | {q}, cert)
            proof.v.check_cert(xx, o | {q}, cert)
        else:
            assert mode == "deferred" and policy["remaining"] == 1
            u = policy["provider"]
            assert policy["raw"] == self.primary[u].policy(x)
            q, raw = self.primary[u].step(policy["raw"], xp)
            assert raw["mode"] == "pure", "A deferred source must become pure in one response."
            child = self._normal(raw, xx, o | {q})
        assert type(q) is int and q in BOARD-xx-o
        assert child["mode"] == "pure"
        assert cells(child["x"]) == xx and cells(child["o"]) == o | {q}
        return q, child

    def adopt(self, q, policy):
        x, o = cells(policy["x"]), cells(policy["o"])
        assert len(x) == len(o) and not x & o and not proof.v.won(x)
        if policy["mode"] == "pure":
            proof.v.check_cert(x, o, policy["certificate"])
        if proof.v.won(o):
            return {"kind": "OWIN", "reply": q, "x": sorted(x), "o": sorted(o)}
        assert policy["mode"] in ("pure", "book", "deferred")
        return {"kind": "policy", "reply": q, "x": sorted(x), "o": sorted(o),
                "policy": deepcopy(policy)}

    def counter(self, x, o, a, b, policies, q):
        assert a != b and {a, b} <= BOARD-x-o
        assert any({a, b} <= line <= o | {a, b} for line in LINES)
        for u, mate in ((a, b), (b, a)):
            assert cells(policies[u]["x"]) == x | {u}
            assert cells(policies[u]["o"]) == o | {mate}
        if proof.v.won(o):
            return {"kind": "OWIN", "reply": q, "x": sorted(x), "o": sorted(o)}
        return {"kind": "dual", "reply": q, "x": sorted(x), "o": sorted(o),
                "endpoints": [a, b],
                "policies": {str(u): deepcopy(policies[u]) for u in (a, b)}}

    def one_sided(self, x, o, unsafe, primary, policy, q, *, blocks=(), fallback="small7877",
                  initial_hole=None):
        assert unsafe != primary and {unsafe, primary} <= BOARD-x-o
        assert any({unsafe, primary} <= line <= o | {unsafe, primary} for line in LINES)
        assert cells(policy["x"]) == x | {primary} and cells(policy["o"]) == o | {unsafe}
        assert len(blocks) <= 1 and policy["mode"] in ("pure", "deferred")
        assert fallback in ("small7877", "take31")
        if fallback == "take31":
            assert unsafe == 104 and initial_hole in (41, 83) and not blocks
        if proof.v.won(o):
            return {"kind": "OWIN", "reply": q, "x": sorted(x), "o": sorted(o)}
        return {"kind": "one_sided", "reply": q, "x": sorted(x), "o": sorted(o),
                "unsafe": unsafe, "primary": primary, "policy": deepcopy(policy),
                "blocks": list(blocks), "fallback": fallback, "initial_hole": initial_hole}

    def pending(self, xx, o, unsafe, primary, q, child):
        oo = o | {unsafe}
        assert unsafe in BOARD-xx-o and primary in BOARD-xx-oo
        assert not classify(xx, oo)[1] and not proof.v.won(xx)
        assert any(primary in line and line <= oo | {primary} for line in LINES)
        assert cells(child["x"]) == xx | {primary}
        expected_o = oo if q is None else oo | {q}
        assert cells(child["o"]) == expected_o
        assert child["mode"] == ("DRAW" if q is None else "pure")
        if proof.v.won(oo):
            return {"kind": "OWIN", "reply": unsafe, "x": sorted(xx), "o": sorted(oo)}
        return {"kind": "pending", "reply": unsafe, "x": sorted(xx), "o": sorted(oo),
                "forced_x": primary, "pending_reply": q, "child": deepcopy(child)}

    def start(self, raw):
        """Play O5=43 from the quiet five-X subdomain against D-{43}."""
        x = cells(raw)
        assert len(x) == 5 and F <= x and not x & D
        assert safe(x, D), "Earlier current-four/fork fifths require their own entry."
        return {"kind": "sixth", "reply": 43, "x": sorted(x), "o": sorted(D)}

    def _counter81(self):
        o = D | {81}
        policies = {u: pure(COUNTER81_X | {u}, o | {mate}, cert)
                    for (u, mate), cert in zip(((24, 100), (100, 24)),
                                               (COUNTER81_CERTS[24], COUNTER81_CERTS[100]))}
        if not self._counter81_checked:
            for node in policies.values():
                proof.v.check_cert(cells(node["x"]), cells(node["o"]), node["certificate"])
            self._counter81_checked = True
        return self.counter(COUNTER81_X, o, 24, 100, policies, 81)

    def after_sixth(self, raw):
        x = cells(raw)
        assert len(x) == 6 and F <= x and not x & D and not proof.v.won(x)
        win, hs, fork = classify(x, D)
        assert not win and len(hs) <= 1
        if not hs:
            assert not fork
        if hs:
            h, = hs
            if h == 104:
                policies = {u: self.ghost(u, x | {u}) for u in (41, 83)}
                out = self.counter(x, D | {h}, 41, 83, policies, h)
            elif h in (41, 83):
                v, = {41, 83}-{h}
                out = self.one_sided(x, D | {h}, 104, v, self.ghost(v, x | {v}), h,
                                     fallback="take31", initial_hole=h)
            else:
                out = {"kind": "forced", "reply": h, "x": sorted(x),
                       "o": sorted(D | {h}), "hole": h}
        elif x == COUNTER81_X:
            out = self._counter81()
        elif 104 in x:
            name, q = ("owns31", 78) if 31 in x else ("take31", 31)
            assert q in BOARD-x-D
            out = {"kind": "reply_source", "reply": q, "x": sorted(x),
                   "o": sorted(D | {q}), "contract": name,
                   "required_contracts": [name]}
        elif x & {41, 83}:
            out = {"kind": "inner_interception", "reply": 104,
                   "x": sorted(x), "o": sorted(D | {104}),
                   "required_contracts": ["small7877"]}
        else:
            policies = {u: self.ghost(u, x | {u}) for u in (41, 83)
                        if safe(x | {u}, D | (R-{u}))}
            assert policies, "The finite geometry excludes two unsafe primaries."
            if len(policies) == 2:
                out = self.counter(x, D | {104}, 41, 83, policies, 104)
            else:
                v, = policies
                u, = {41, 83}-{v}
                out = self.one_sided(x, D | {104}, u, v, policies[v], 104)
        self._transition(x, D, out)
        return out

    def _small_interception(self, state, xx):
        o = cells(state["o"])
        blocks = state["blocks"]
        if not blocks:
            assert o == D | {104}
            q, child = self.reply("small7877", xx)
            return self.adopt(q, child)
        h, = blocks
        assert o == D | {104, h} and len(xx) == 8
        for erased in sorted(xx-F):
            y = xx-{erased}
            if not small_member(y) or classify(y, D | {104})[1] != {h}:
                continue
            forced, parent = self.reply("small7877", y)
            assert forced == h and cells(parent["o"]) == o
            q, child = self.step(parent, erased)
            assert child["mode"] == "pure" and cells(child["x"]) == xx
            return self.adopt(q, child)
        raise AssertionError("No exact one-block small-source retiming.")

    def _postblock(self, state, xp):
        x, o = cells(state["x"]), cells(state["o"])
        h = state["hole"]
        assert h not in R and o == D | {h} and classify(x, D)[1] == {h}
        xx = x | {xp}
        if 104 in xx:
            if h == 31:
                name, setup = "take31", 31
            elif 31 not in xx:
                name, setup = "take31", 31
            elif h == 78 or 78 not in xx:
                name, setup = "owns31", 78
            else:
                assert COUNTER81_X <= xx and len(xx-COUNTER81_X) == 1
                tail, = xx-COUNTER81_X
                assert {tail, h} in ({26, 52}, {61, 121})
                child = self.advance(self._counter81(), tail)
                assert child["reply"] == h and cells(child["x"]) == xx
                assert cells(child["o"]) == o | {81}
                child["reply"] = 81
                return child
            q, child = self.reply(name, xx)
            if h == setup:
                assert self.contracts[name].before == o
                return self.adopt(q, child)
            assert q == h and cells(child["o"]) == o | {setup}
            return self.adopt(setup, child)
        if xx & {41, 83}:
            q, child = self.reply("small7877", xx)
            assert q == h and cells(child["o"]) == o | {104}
            return self.adopt(104, child)
        policies = {}
        for u in (41, 83):
            target, before = xx | {u}, D | (R-{u})
            win, target_holes, _ = classify(target, before)
            if win or target_holes != {h}:
                continue
            for erased in sorted(x-F):
                y = target-{erased}
                if not safe(y, before):
                    continue
                q, child = self.step(self.ghost(u, y), erased)
                assert q == h and child["mode"] == "pure"
                assert cells(child["x"]) == target and cells(child["o"]) == before | {h}
                policies[u] = child
                break
        assert policies, "No primary deletion binding."
        if len(policies) == 2:
            return self.counter(xx, o | {104}, 41, 83, policies, 104)
        v, = policies
        u, = {41, 83}-{v}
        return self.one_sided(xx, o | {104}, u, v, policies[v], 104, blocks=(h,))

    def _advance(self, state, xp):
        x, o = cells(state["x"]), cells(state["o"])
        xx, kind = x | {xp}, state["kind"]
        if kind == "sixth":
            assert o == D and state == self.start(x)
            return self.after_sixth(xx)
        if kind == "policy":
            q, child = self.step(state["policy"], xp)
            if q is None:
                assert child["mode"] == "DRAW"
                return {"kind": "DRAW", "reply": None, "x": sorted(xx), "o": sorted(o)}
            return self.adopt(q, child)
        if kind == "reply_source":
            name = state["contract"]
            assert o == self.contracts[name].before
            q, child = self.reply(name, xx)
            return self.adopt(q, child)
        if kind == "inner_interception":
            assert o == D | {104} and x & {41, 83}
            if small_member(xx):
                q, child = self.reply("small7877", xx)
                return self.adopt(q, child)
            u, = xx & {41, 83}
            mate, = {41, 83}-{u}
            return self.adopt(mate, self.ghost(u, xx))
        if kind == "forced":
            return self._postblock(state, xp)
        if kind == "pending":
            forced, q = state["forced_x"], state["pending_reply"]
            assert forced in BOARD-x-o
            if xp != forced:
                assert forced in BOARD-xx-o and proof.v.won(o | {forced})
                return {"kind": "OWIN", "reply": forced, "x": sorted(xx),
                        "o": sorted(o | {forced})}
            child = state["child"]
            assert cells(child["x"]) == xx
            if q is None:
                assert child["mode"] == "DRAW" and cells(child["o"]) == o
                assert xx | o == BOARD and len(xx) == 63 and len(o) == 62
                return {"kind": "DRAW", "reply": None, "x": sorted(xx), "o": sorted(o)}
            assert q in BOARD-xx-o and cells(child["o"]) == o | {q}
            return self.adopt(q, child)
        if kind == "dual":
            a, b = state["endpoints"]
            policies = {int(u): p for u, p in state["policies"].items()}
            for u, mate in ((a, b), (b, a)):
                assert cells(policies[u]["x"]) == x | {u}
                assert cells(policies[u]["o"]) == o | {mate}
            if xp in (a, b):
                mate = b if xp == a else a
                return self.adopt(mate, policies[xp])
            qa, ca = self.step(policies[a], xp)
            qb, cb = self.step(policies[b], xp)
            # Exact algorithm in CounterDefenseGeneral.two_endpoint_nonloss_of_books.
            # None is possible only when both virtual boards are full.
            if qa is None or qb is None:
                assert qa is qb is None and ca["mode"] == cb["mode"] == "DRAW"
                assert xx | {a} | o | {b} == BOARD
                return self.pending(xx, o, b, a, None, ca)
            assert ca["mode"] == cb["mode"] == "pure"
            if qa == qb:
                assert qa in BOARD-xx-o-{a, b}
                child = self.counter(xx, o | {qa}, a, b, {a: ca, b: cb}, qa)
                assert len(BOARD-cells(child["x"])-cells(child["o"])) == len(BOARD-x-o)-2
                return child
            # Unequal valid preview replies exclude every immediate next X win.
            # pending() independently checks the concrete no-four/real-line boundary.
            return self.pending(xx, o, b, a, qa, ca)
        assert kind == "one_sided"
        u, v, policy = state["unsafe"], state["primary"], state["policy"]
        assert {u, v} <= BOARD-x-o
        assert cells(policy["x"]) == x | {v} and cells(policy["o"]) == o | {u}
        if xp == v:
            return self.adopt(u, policy)
        if xp == u:
            if state["fallback"] == "small7877":
                return self._small_interception(state, xx)
            assert state["fallback"] == "take31" and u == 104 and not state["blocks"]
            h = state["initial_hole"]
            assert o == D | {h} and classify(xx, D | {31})[1] == {h}
            q, child = self.reply("take31", xx)
            assert q == h and cells(child["o"]) == o | {31}
            return self.adopt(31, child)
        hs = classify(xx, o)[1]
        assert len(hs) <= 1 and v not in hs
        q, child = self.step(policy, xp)
        if hs and hs != {u}:
            h, = hs
            assert state["fallback"] == "small7877" and len(state["blocks"]) == 0
            assert q == h and child["mode"] == "pure"
            return self.one_sided(xx, o | {h}, u, v, child, h, blocks=(h,))
        return self.pending(xx, o, u, v, q, child)

    @staticmethod
    def _transition(xx, before, result):
        assert cells(result["x"]) == xx and not proof.v.won(xx)
        q = result["reply"]
        if q is None:
            assert result["kind"] == "DRAW" and cells(result["o"]) == before
            assert xx | before == BOARD and len(xx) == 63 and len(before) == 62
        else:
            assert type(q) is int and q in BOARD-xx-before
            assert cells(result["o"]) == before | {q}
            assert len(xx) == len(before)+1
            if result["kind"] == "OWIN":
                assert proof.v.won(before | {q})
            else:
                assert not proof.v.won(before | {q})

    def advance(self, state, xp):
        state = deepcopy(state)
        x, o = cells(state["x"]), cells(state["o"])
        assert state["kind"] not in ("OWIN", "DRAW")
        assert len(x) == len(o) and not x & o
        assert not proof.v.won(x) and not proof.v.won(o)
        assert type(xp) is int and xp in BOARD-x-o
        xx = x | {xp}
        assert not proof.v.won(xx), "X wins before any O reply."
        result = self._advance(state, xp)
        self._transition(xx, o, result)
        return result


def start(x5, family):
    return family.start(x5)


def advance(state, xp, family):
    return family.advance(state, xp)


def code_inputs():
    paths = [HERE/name for name in ("__init__.py", "controller.py", "verify.py")]
    # Pin the workspace theorem and its complete workspace import closure.
    # Lean/Std themselves are the already-published kernel/toolchain premise.
    pending = [ROOT/name for name in LEAN_INPUTS]
    seen = set()
    while pending:
        path = pending.pop()
        if path in seen:
            continue
        assert path.is_file(), path
        seen.add(path)
        for module in re.findall(r"^import\s+(\S+)\s*$", path.read_text(), re.M):
            rel = Path(*module.split(".")).with_suffix(".lean")
            candidates = (CASE/rel, ROOT/rel)
            found = next((p for p in candidates if p.is_file()), None)
            if found is not None:
                pending.append(found)
    paths += sorted(seen)
    paths += [CASE/"lean-toolchain"]
    return {str(p.relative_to(ROOT)): meta(p) for p in sorted(set(paths))}


def proof_inputs():
    """Pin all executable composition inputs and exact completed source receipts."""
    pins = code_inputs()
    for name, path in DEFAULT_PROVIDERS.items():
        module = import_module(path)
        if name in ("ghost41", "ghost83"):
            report = module.read(module.HERE/"verified.json")
            assert report["complete"] is True and report["maximum_source_round"] == 8
            assert report["proof_inputs"] == module.proof_inputs()
        else:
            report = module.completed_receipt()
            assert report["complete"] is True and report["maximum_source_round"] <= 8
            assert report["proof_inputs"] == module.proof_inputs()
            assert report.get("candidate_only", False) is False
            assert report.get("virtual_OWIN_accepted", False) is False
        add_pins(pins, module)
    return dict(sorted(pins.items()))


def completed_receipt():
    path = HERE/"verified.json"
    if not path.is_file():
        raise RuntimeError("Run the complete broad-counter composition gate first.")
    report = proof.read(path)
    assert report["format"] == FORMAT and report["mode"] == "bindings"
    assert report["complete_guard"] is True and report["ordinary_nonloss"] is True
    assert report["quiet_fifth_roots"] == 6783
    assert report["counts"]["X6_entries_bound"] == 260129
    assert report["initial_dual_roots"] == 239387
    assert report["unresolved_contract_requests"] == []
    assert report["provider_modules"] == DEFAULT_PROVIDERS
    assert report["dual_dispatch"] == "equal_preview_reply_recursion"
    assert report["uniform_early_handoff_round"] is None
    assert report["proof_inputs"] == proof_inputs()
    return report
