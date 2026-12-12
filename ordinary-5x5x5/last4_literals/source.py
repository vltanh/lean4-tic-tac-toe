"""Pure source policies for exactly five named last4 literal entries.

Default construction requires the completed fresh public gate. A virtual O
line never terminates a pure policy; only a full board can return None.
"""
if not __debug__:
    raise RuntimeError("Assertions are required.")
from copy import deepcopy
from pathlib import Path
if __package__:
    from . import domains as d
    from . import runtime
else:
    import domains as d
    import runtime

proof = runtime.proof
HERE, ROOT, CASE = d.HERE, d.ROOT, d.CASE
FORMAT = "LAST4-FIVE-LITERALS-VERIFIED-V1"
CODE = ("__init__.py", "domains.py", "runtime.py", "source.py", "verify.py")
DATA = ("book_A.json", "book_B.json", "book_C.json", "literal_pairs.json")

def flat(certificate):
    return (isinstance(certificate, list) and len(certificate) == 2
            and type(certificate[0]) is int and certificate[0] in range(3)
            and isinstance(certificate[1], list) and len(certificate[1]) == 5
            and all(type(m) is int and 0 <= m < 1 << 25 for m in certificate[1]))

def proof_inputs():
    manifest = d.read(HERE/"manifest.json")
    assert set(manifest) == {"format", "files", "source_origins"}
    assert manifest["format"] == "LAST4-FIVE-LITERALS-INPUT-MANIFEST-V1"
    expected = set(CODE) | {"data/"+name for name in DATA}
    assert set(manifest["files"]) == expected
    paths = [HERE/"manifest.json"]
    for name, pin in manifest["files"].items():
        path = HERE/name
        assert d.meta(path) == pin, ("Changed literal proof input", name)
        paths.append(path)
    paths += [CASE/"early81_guard/proof.py"]+[CASE/name for name in proof.SHARED]
    for path in tuple(paths):
        for parent in path.parents:
            if parent == ROOT:
                break
            initializer = parent/"__init__.py"
            if initializer.is_file():
                paths.append(initializer)
    return {str(path.relative_to(ROOT)): d.meta(path) for path in sorted(set(paths))}

def completed_receipt():
    path = HERE/"verified.json"
    if not path.is_file():
        raise RuntimeError("Run the complete five-literal source verifier first.")
    report = d.read(path)
    assert report["format"] == FORMAT and report["complete_source"] is True
    assert report["complete_last4_prefix"] is False
    assert report["literal_names"] == list(d.NAMES) and report["literal_entries"] == 5
    assert report["H6_books"] == 3 and report["H7_direct"] == 2
    assert report["flat_terminal_positions"] == 341
    assert report["actual_book_step_bindings"] == 339
    assert report["maximum_source_handoff_round"] == 7
    assert report["all_terminal_certificates_flat_pure"] is True
    assert report["fresh_public_source_replay"] is True
    assert report["virtual_OWIN_accepted"] is False
    assert report["full_board_draw_fixtures"] == 10
    assert report["runtime_restored"] is True
    assert report["proof_inputs"] == proof_inputs()
    return report

class _RawFamily:
    """Strict original-data interface used internally by the fresh verifier."""
    def __init__(self):
        self.inputs = proof_inputs()
        self.books = {}
        for name in d.BOOK_NAMES:
            item = d.ENTRIES[name]
            x, before = d.cells(item["x"]), d.cells(item["before"])
            o = before | {item["reply"]}
            node = d.read(HERE/"data"/item["file"])
            assert set(node) == {"x", "o", "book", "unknown"}
            assert node["x"] == sorted(x) and node["o"] == sorted(o)
            assert node["unknown"] == []
            indexed = proof.v.indexed_book(node["book"])
            children = d.BOARD-x-o
            assert set(indexed) == children and len(children) == 113
            for xp, entry in indexed.items():
                assert isinstance(entry, list) and len(entry) == 2
                q, cert = entry
                assert type(q) is int and q in children-{xp}
                assert flat(cert)
            self.books[name] = node
        payload = d.read(HERE/"data/literal_pairs.json")
        assert set(payload) == {"format", "earlier_opening_claimed", "positions"}
        assert payload["format"] == "LAST4-TWO-H7-LITERAL-CERTIFICATES-V1"
        assert payload["earlier_opening_claimed"] is False
        assert isinstance(payload["positions"], list) and len(payload["positions"]) == 2
        self.pairs = {}
        for row in payload["positions"]:
            assert set(row) == {"name", "x", "before", "reply", "certificate"}
            name = row["name"]
            assert name in d.PURE_NAMES and name not in self.pairs
            expected = d.ENTRIES[name]
            for key in ("x", "before", "reply"):
                assert row[key] == expected[key]
            assert flat(row["certificate"])
            self.pairs[name] = row
        assert set(self.pairs) == set(d.PURE_NAMES)

    def pin_check(self):
        assert self.inputs == proof_inputs()

    def start(self, name):
        if name not in d.ENTRIES:
            raise ValueError("Unknown literal entry")
        item = d.ENTRIES[name]
        x, before = d.cells(item["x"]), d.cells(item["before"])
        q = item["reply"]; o = before | {q}
        assert q in d.BOARD-x-before and not proof.v.won(x)
        base = {"literal": name, "reply": q, "x": sorted(x), "o": sorted(o)}
        if item["kind"] == "book":
            return {**base, "mode": "book", "remaining": 1,
                    "node": deepcopy(self.books[name])}
        return {**base, "mode": "pure", "remaining": 0,
                "certificate": deepcopy(self.pairs[name]["certificate"])}

    def step(self, policy, xp):
        policy = deepcopy(policy)
        name = policy["literal"]
        assert name in d.ENTRIES
        x, o = d.cells(policy["x"]), d.cells(policy["o"])
        assert len(x) == len(o) and not x & o and not proof.v.won(x)
        assert type(xp) is int and xp in d.BOARD-x-o
        xx = x | {xp}
        assert not proof.v.won(xx)
        if policy["mode"] == "book":
            assert name in d.BOOK_NAMES and policy == self.start(name)
            q, cert = deepcopy(policy["node"]["book"][str(xp)])
            assert type(q) is int and q in d.BOARD-xx-o
            proof.v.check_cert(set(xx), set(o | {q}), cert)
        else:
            assert policy["mode"] == "pure" and policy["remaining"] == 0
            assert flat(policy["certificate"])
            q, cert = proof.response.defensive_response(xx, o, xp, policy["certificate"])
            if q is None:
                assert cert == "DRAW" and xx | o == d.BOARD and len(xx) == 63 and len(o) == 62
                return None, {"literal": name, "mode": "DRAW", "remaining": 0,
                              "reply": None, "x": sorted(xx), "o": sorted(o)}
        assert type(q) is int and q in d.BOARD-xx-o and flat(cert)
        proof.v.check_cert(set(xx), set(o | {q}), cert)
        return q, {"literal": name, "mode": "pure", "remaining": 0,
                   "reply": q, "x": sorted(xx), "o": sorted(o | {q}),
                   "certificate": cert}

class Family(_RawFamily):
    def __init__(self):
        self.receipt = completed_receipt()
        super().__init__()
        assert self.receipt["proof_inputs"] == self.inputs

    def proof_inputs(self):
        pins = proof_inputs()
        path = HERE/"verified.json"
        pins[str(path.relative_to(ROOT))] = d.meta(path)
        return dict(sorted(pins.items()))
