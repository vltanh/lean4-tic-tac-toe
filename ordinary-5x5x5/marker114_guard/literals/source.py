"""Exact finite pure-or-one-response sources, with a fail-closed receipt."""
if not __debug__:
    raise RuntimeError("Assertions required")

from copy import deepcopy
import hashlib
import json

if __package__:
    from .domains import HERE, ROOT, CASE, BOARD, F, D, SELECTED_O, SMALL_O, OWNS_X, OWNS_O, proof
    from .domains import selected104, small, owns31
else:
    from domains import HERE, ROOT, CASE, BOARD, F, D, SELECTED_O, SMALL_O, OWNS_X, OWNS_O, proof
    from domains import selected104, small, owns31


def meta(path):
    raw = path.read_bytes()
    return {"bytes": len(raw), "sha256": hashlib.sha256(raw).hexdigest()}


def read(path):
    raw = path.read_bytes()
    assert len(raw) <= 8 << 20
    def reject(_):
        raise ValueError("Nonfinite JSON is not a proof input")
    return json.loads(raw, object_pairs_hook=proof.v.unique_object, parse_constant=reject)


def proof_inputs():
    paths = [HERE/name for name in ("__init__.py", "domains.py", "source.py", "verify.py", "source.json")]
    paths += [CASE/"early81_guard/proof.py"]
    paths += [CASE/name for name in proof.SHARED]
    return {str(path.relative_to(ROOT)): meta(path) for path in sorted(set(paths))}


def cells(value):
    assert isinstance(value, list) and all(type(p) is int and p in BOARD for p in value)
    assert value == sorted(set(value))
    return frozenset(value)


def flat(value):
    assert isinstance(value, list) and len(value) == 2
    axis, masks = value
    assert type(axis) is int and axis in range(3)
    assert isinstance(masks, list) and len(masks) == 5
    assert all(type(mask) is int and 0 <= mask < 1 << 25 for mask in masks)


def policy_shape(policy, expected_x, expected_o):
    assert isinstance(policy, dict)
    x, o = cells(policy["x"]), cells(policy["o"])
    assert (x, o) == (expected_x, expected_o)
    assert len(x) == len(o) == 7 and not x & o and not proof.v.won(x)
    if policy["mode"] == "pure":
        assert set(policy) == {"mode", "x", "o", "certificate"}
        flat(policy["certificate"])
        return
    assert policy["mode"] == "book"
    assert set(policy) == {"mode", "x", "o", "node"}
    node = policy["node"]
    assert isinstance(node, dict) and set(node) == {"x", "o", "book", "unknown"}
    assert node["x"] == policy["x"] and node["o"] == policy["o"] and node["unknown"] == []
    entries = proof.v.indexed_book(node["book"])
    assert set(entries) == BOARD-x-o and len(entries) == 111
    for xp, entry in entries.items():
        assert isinstance(entry, list) and len(entry) == 2
        q, cert = entry
        assert type(q) is int and q in BOARD-x-o-{xp}
        assert not proof.v.won(x | {xp})
        flat(cert)


def load():
    data = read(HERE/"source.json")
    assert isinstance(data, dict) and set(data) == {"format", "selected104", "small", "owns31"}
    assert data["format"] == "MARKER114-FINITE-SOURCES-V1"
    selected_domain, small_domain = set(selected104()), small()
    own_domain = {OWNS_X | {p} for p in owns31()}
    result = {"selected104": {}, "small": {}, "owns31": {}}
    for policy in data["selected104"]:
        x = cells(policy["x"])
        assert x in selected_domain and x not in result["selected104"]
        policy_shape(policy, x, SELECTED_O)
        result["selected104"][x] = policy
    assert set(result["selected104"]) == selected_domain
    lines = proof.lines()
    for group, domain, before in (("small", set(small_domain), SMALL_O), ("owns31", own_domain, OWNS_O)):
        assert isinstance(data[group], list)
        for row in data[group]:
            assert isinstance(row, dict) and set(row) == {"x", "before", "reply", "kind", "policy"}
            x, oo = cells(row["x"]), cells(row["before"])
            assert x in domain and x not in result[group] and oo == before
            assert len(x) == 7 and len(before) == 6 and not x & before and not proof.v.won(x)
            assert row["kind"] == (small_domain[x] if group == "small" else "owns31")
            q = row["reply"]
            assert type(q) is int and q in BOARD-x-before
            hs = proof.holes(x, before, lines)
            assert len(hs) <= 1 and (not hs or hs == {q})
            policy_shape(row["policy"], x, before | {q})
            result[group][x] = row
        assert set(result[group]) == domain
    assert tuple(map(len, (result["selected104"], result["small"], result["owns31"]))) == (6, 125, 113)
    return data, result


class Family:
    """Initial pure defense by O7, or a complete flat pure response by O8."""
    def __init__(self):
        report = read(HERE/"verified.json")
        assert report["format"] == "MARKER114-FINITE-SOURCES-VERIFIED-V1"
        assert report["complete"] is True and report["source_entries"] == 244
        assert report["domain_counts"] == {"selected104": 6, "small": 125, "owns31": 113}
        assert report["fresh_local_games"] is True and report["pure_terminal_certificates_only"] is True
        assert report["maximum_initial_handoff_round"] <= 8
        assert report["proof_inputs"] == proof_inputs()
        self.data, self.rows = load()

    def selected104(self, x7):
        x7 = frozenset(x7)
        assert x7 in self.rows["selected104"]
        return deepcopy(self.rows["selected104"][x7])

    def small_reply(self, x7):
        x7 = frozenset(x7)
        assert x7 in self.rows["small"]
        row = self.rows["small"][x7]
        return row["reply"], deepcopy(row["policy"])

    def owns31_reply(self, x7):
        x7 = frozenset(x7)
        assert x7 in self.rows["owns31"]
        row = self.rows["owns31"][x7]
        return row["reply"], deepcopy(row["policy"])
