"""Actual O6=31 controller for the complete quiet X6 start domain."""
if not __debug__:
    raise RuntimeError("Assertions are required.")
if __package__:
    from . import source as s
else:
    from pathlib import Path
    import sys
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import source as s
d = s.d

def valid_start(x):
    assert len(x) == 6 and s.BASE <= x and not x & d.O5
    assert 31 not in x and x-s.BASE <= frozenset(d.VARIABLES)
    assert d.status(x, d.O5)["kind"] == "quiet"
    return True

def adopt(reply, policy):
    """Classify only an actual O line; a virtual source line is never an exit."""
    x, o = s.cells(policy["x"]), s.cells(policy["o"])
    assert len(x) == len(o) and not x & o and not s.v.won(x)
    assert type(reply) is int and reply in o
    if s.v.won(o):
        return {"kind": "OWIN", "reply": reply, "x": sorted(x), "o": sorted(o)}
    if policy["mode"] == "pure":
        assert policy["remaining"] == 0
        s.flat(policy["certificate"])
        return {"kind": "handoff", "reply": reply, "x": sorted(x), "o": sorted(o),
                "certificate": policy["certificate"]}
    assert policy["mode"] == "book" and policy["remaining"] == 1
    return {"kind": "book", "reply": reply, "x": sorted(x), "o": sorted(o),
            "policy": policy}

class _Engine:
    def __init__(self, sources):
        self.sources = sources
        self._valid_starts = set()

    def start(self, raw_x6):
        x = s.cells(raw_x6)
        if x not in self._valid_starts:
            assert valid_start(x)
            self._valid_starts.add(x)
        assert 31 in s.BOARD-x-d.O5
        return {"kind": "seventh", "reply": 31,
                "x": sorted(x), "o": sorted(s.BEFORE)}

    def advance(self, node, xp):
        x, o = s.cells(node["x"]), s.cells(node["o"])
        assert len(x) == len(o) and not x & o
        assert not s.v.won(x) and not s.v.won(o)
        assert type(xp) is int and xp in s.BOARD-x-o
        xx = x | {xp}
        assert not s.v.won(xx)
        if node["kind"] == "seventh":
            assert node == self.start(x)
            reply, policy = self.sources.reply(xx)
        elif node["kind"] == "book":
            policy = node["policy"]
            assert policy["x"] == sorted(x) and policy["o"] == sorted(o)
            reply, policy = self.sources.step(policy, xp)
        else:
            assert node["kind"] == "handoff"
            policy = s.pure_policy(x, o, node["certificate"])
            reply, policy = s.pure_step(policy, xp)
        assert policy["x"] == sorted(xx)
        if reply is None:
            assert policy["mode"] == "DRAW" and xx | o == s.BOARD
            assert policy["o"] == sorted(o) and not s.v.won(o)
            return {"kind": "DRAW", "reply": None,
                    "x": sorted(xx), "o": sorted(o)}
        assert type(reply) is int and reply in s.BOARD-xx-o
        assert policy["o"] == sorted(o | {reply})
        return adopt(reply, policy)

class Family(_Engine):
    def __init__(self):
        super().__init__(s.Family())
