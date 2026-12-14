"""Completed early104 own100 and owned91 finite pure guard provider.

Depths are computed from complete finite trees. Virtual O wins never terminate
these sources; only a full-board pure continuation may return DRAW. Default
construction requires both fresh pair and guard receipts.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
from copy import deepcopy
if __package__:
    from . import pair_source as pair
else:
    import pair_source as pair
d,runtime,proof = pair.d,pair.runtime,pair.proof
HERE = d.HERE
FORMAT = "LAST4-EARLY104-FINITE-GUARD-VERIFIED-V1"


def folder(ghost):
    assert type(ghost) is int and ghost in (63,123)
    return HERE/("ghost"+str(ghost))


def frame_name(ghost):
    folder(ghost)
    return "own100_"+str(ghost)


def owned_catalog(ghost):
    path = folder(ghost)/"owned91.json"
    assert path.stat().st_size <= 16<<20
    node = d.read(path)
    x,o,_ = d.owned91(ghost)
    catalog = pair.NodeCatalog()
    depth = catalog.register(node,x,o)
    pair.validate_tree_counts(catalog.node_counts,catalog.terminal_counts,7,1)
    return node,catalog,depth


def input_pins(ghost):
    root = folder(ghost)
    pins = pair.proof_inputs(frame_name(ghost),root/"own100")
    paths = [HERE/name for name in ("source.py","verify.py","domains.py","runtime.py")]
    paths += [root/"owned91.json",root/"own100/verified.json"]
    for path in tuple(paths):
        for parent in path.parents:
            if parent == d.ROOT:
                break
            init = parent/"__init__.py"
            if init.is_file():
                paths.append(init)
    for path in sorted(set(paths)):
        pins[str(path.relative_to(d.ROOT))] = d.meta(path)
    return dict(sorted(pins.items()))


def completed_receipt(ghost):
    path = folder(ghost)/"verified.json"
    if not path.is_file():
        raise RuntimeError("The completed early104 guard receipt is missing.")
    report = d.read(path)
    assert report["format"] == FORMAT and report["ghost"] == ghost
    assert report["complete_guard_source"] is True
    assert report["complete_early104_source"] is False and report["complete_third"] is False
    assert report["own100_H7_parents"] == 113 and report["own100_H8_pair_states"] == 6216
    _,catalog,single_depth = owned_catalog(ghost)
    assert report["owned91_finite_nodes_by_round"] == pair.count_map(catalog.node_counts)
    assert report["owned91_pure_terminals_by_round"] == pair.count_map(catalog.terminal_counts)
    assert report["ordered_initial_H7_H8_bindings"] == 12543
    assert report["virtual_OWIN_never_accepted"] is True
    assert report["all_final_terminals_flat_pure"] is True
    child = pair.completed_receipt(frame_name(ghost),folder(ghost)/"own100")
    pair_depth = child["source_response_depth"]
    expected = max(pair_depth,single_depth)
    assert report["max_reply_remaining"] == expected
    assert report["max_own100_h8_remaining"] == pair_depth-1
    assert report["maximum_source_handoff_round"] == 7+expected
    ordered = pair.parsed_counts(report["ordered_finite_bindings_by_round"],9)
    expected_ordered = pair.parsed_counts(child["ordered_finite_bindings_by_round"],9)
    for r,n in catalog.node_counts.items():
        if r >= 8:
            expected_ordered[r+1] = expected_ordered.get(r+1,0)+(125-2*r)*n
    assert ordered == expected_ordered
    assert report["proof_inputs"] == input_pins(ghost)
    return report


def proof_inputs(ghost=None):
    """Transitive checked source pins, including the completed guard receipt."""
    ghosts = (63,123) if ghost is None else (ghost,)
    out = {}
    for g in ghosts:
        completed_receipt(g)
        pins = input_pins(g)
        path = folder(g)/"verified.json"
        pins[str(path.relative_to(d.ROOT))] = d.meta(path)
        for name,pin in pins.items():
            assert name not in out or out[name] == pin
            out[name] = pin
    return dict(sorted(out.items()))


class _BoundPairGuard:
    """Fresh wrapper gate only; the pair source needs its complete receipt."""
    def __init__(self,ghost):
        self.ghost = ghost
        self.base,self.before = d.original(ghost)
        self.pair = pair.Family(frame_name(ghost),folder(ghost)/"own100")
        self.single_x,self.single_o,self.single_children = d.owned91(ghost)
        self.book,self.single_catalog,self.single_depth = owned_catalog(ghost)

    def _bind(self,origin,payload):
        assert origin in ("own100","owned91")
        assert payload["mode"] in ("pure","book","dispatch","DRAW")
        remaining = payload["remaining"]
        assert type(remaining) is int and remaining >= 0
        x,o = pair.cells(payload["x"]),pair.cells(payload["o"])
        assert not x&o
        if payload["mode"] == "DRAW":
            assert remaining == 0 and x|o == d.BOARD and len(x) == 63 and len(o) == 62
        else:
            assert len(x) == len(o) and not proof.v.won(x)
            assert remaining <= 62-len(x)
            assert (remaining == 0) == (payload["mode"] == "pure")
        return {"mode":payload["mode"],"remaining":remaining,
                "x":sorted(x),"o":sorted(o),"ghost":self.ghost,
                "guard_origin":origin,"payload":deepcopy(payload)}

    def _single(self):
        return self.single_catalog.policy(self.book)

    def reply(self,x7):
        x = pair.cells(x7)
        assert len(x) == 7 and self.base|{100} <= x and not x&self.before
        if 91 in x:
            assert x == self.single_x
            q,policy = 31,self._bind("owned91",self._single())
        else:
            q,policy = 91,self._bind("own100",self.pair.start(x))
        assert q in d.BOARD-x-self.before
        assert pair.cells(policy["x"]) == x and pair.cells(policy["o"]) == self.before|{q}
        return q,policy

    def reply_own100_h8(self,x8):
        x = pair.cells(x8)
        q,child = self.pair.reply(x)
        assert q in d.BOARD-x-self.pair.before
        assert pair.cells(child["x"]) == x and pair.cells(child["o"]) == self.pair.before|{q}
        return q,self._bind("own100",child)

    def step(self,policy,xp):
        assert policy["ghost"] == self.ghost and policy["guard_origin"] in ("own100","owned91")
        origin,payload = policy["guard_origin"],policy["payload"]
        assert policy == self._bind(origin,payload)
        x,o = pair.cells(payload["x"]),pair.cells(payload["o"])
        assert type(xp) is int and xp in d.BOARD-x-o
        assert len(x) == len(o) and not proof.v.won(x|{xp})
        if origin == "own100" or payload["mode"] == "pure":
            q,child = self.pair.step(deepcopy(payload),xp)
        else:
            assert origin == "owned91" and payload["mode"] == "book"
            self.single_catalog.accept(payload)
            q,entry = deepcopy(payload["node"]["book"][str(xp)])
            assert q in d.BOARD-x-o-{xp}
            xx,oo = x|{xp},o|{q}
            if pair.flat(entry):
                proof.v.check_cert(set(xx),set(oo),entry)
                child = {"mode":"pure","remaining":0,"x":sorted(xx),"o":sorted(oo),"certificate":entry}
            else:
                child = self.single_catalog.policy(entry)
                assert child["x"] == sorted(xx) and child["o"] == sorted(oo)
        if q is None:
            assert child["mode"] == "DRAW" and pair.cells(child["x"])|pair.cells(child["o"]) == d.BOARD
        else:
            assert type(q) is int and q in d.BOARD-x-o-{xp}
            assert pair.cells(child["x"]) == x|{xp} and pair.cells(child["o"]) == o|{q}
            assert child["remaining"] < payload["remaining"] or payload["remaining"] == child["remaining"] == 0
        return q,self._bind(origin,child)


class GuardFamily(_BoundPairGuard):
    def __init__(self,ghost):
        self.receipt = completed_receipt(ghost)
        super().__init__(ghost)
        self._pins = self.proof_inputs()
        self.pin_check()

    def proof_inputs(self):
        return proof_inputs(self.ghost)

    def pin_check(self):
        assert self._pins == self.proof_inputs()
        assert self.receipt["proof_inputs"] == input_pins(self.ghost)
