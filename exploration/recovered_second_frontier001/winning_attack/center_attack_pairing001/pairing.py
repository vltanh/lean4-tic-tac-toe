#!/usr/bin/env python3
"""Exact residual pairing certificates. A failed match has no game-value meaning."""
if not __debug__:
    raise RuntimeError("Assertions required")
from itertools import product

SIZE = 125
FULL = (1 << SIZE) - 1

def make_lines():
    found = set()
    for d in product((-1, 0, 1), repeat=3):
        if next((v for v in d if v), 0) != 1:
            continue
        for a in product(range(5), repeat=3):
            if all(0 <= a[j] + 4*d[j] < 5 for j in range(3)):
                found.add(tuple(25*(a[0]+k*d[0])+5*(a[1]+k*d[1])+a[2]+k*d[2]
                                for k in range(5)))
    result = tuple(sorted(found))
    assert len(result) == 109 and all(len(set(line)) == 5 for line in result)
    assert all(len(set(a) & set(b)) <= 1
               for i, a in enumerate(result) for b in result[:i])
    return result

LINES = make_lines()
LINE_MASKS = tuple(sum(1 << p for p in line) for line in LINES)

def cells(n):
    while n:
        low = n & -n
        yield low.bit_length() - 1
        n ^= low

def board(value):
    assert type(value) is str
    mask = int(value, 16)
    assert 0 <= mask <= FULL and hex(mask) == value
    return set(cells(mask))

def check_certificate(value):
    """Set-based checker; it never calls the matching generator."""
    assert isinstance(value, dict)
    assert set(value) == {"format", "x", "o", "pairs"}
    assert value["format"] == "CENTER-X-ACTUAL-PAIRING-NONLOSS-V1"
    x, o = board(value["x"]), board(value["o"])
    assert len(x) == len(o) and not x & o
    assert all(not set(line) <= x and not set(line) <= o for line in LINES)
    live = {i for i, line in enumerate(LINES) if not set(line) & o}
    pairs = value["pairs"]
    assert isinstance(pairs, list) and len(pairs) == len(live)
    seen, used = set(), set()
    for row in pairs:
        assert isinstance(row, list) and len(row) == 3
        i, a, b = row
        assert all(type(p) is int for p in row)
        assert i in live and i not in seen and 0 <= a < b < SIZE
        assert a in LINES[i] and b in LINES[i]
        assert not {a,b} & (x | o | used)
        used.update((a,b))
        seen.add(i)
    assert seen == live
    return {"status": "CERTIFIED_O_NONLOSS", "live_lines": len(live),
            "free_cells": SIZE - len(x) - len(o), "pair_count": len(pairs),
            "actual_equal_turn_board": True, "no_opening_value_claim": True}

def find_certificate(x, o):
    assert type(x) is int and type(o) is int
    assert 0 <= x <= FULL and 0 <= o <= FULL and not x & o
    assert x.bit_count() == o.bit_count()
    assert not any(x & line == line or o & line == line for line in LINE_MASKS)
    free = FULL ^ (x | o)
    live = [(i, line & free) for i,line in enumerate(LINE_MASKS) if not line & o]
    out = {"live_lines": len(live), "free_cells": free.bit_count(), "edge_visits": 0}
    if 2*len(live) > out["free_cells"]:
        return {**out, "status": "NO_PAIRING_CERTIFICATE", "reason": "density"}
    if any(mask.bit_count() < 2 for _,mask in live):
        return {**out, "status": "NO_PAIRING_CERTIFICATE", "reason": "short_line"}
    live.sort(key=lambda row: (row[1].bit_count(), row[0]))
    adjacency = [tuple(cells(mask)) for _,mask in live for _ in range(2)]
    owner, seen = [-1]*SIZE, [0]*SIZE
    edges = 0
    def augment(slot, stamp):
        nonlocal edges
        for p in adjacency[slot]:
            edges += 1
            if seen[p] == stamp:
                continue
            seen[p] = stamp
            if owner[p] < 0 or augment(owner[p], stamp):
                owner[p] = slot
                return True
        return False
    for slot in range(len(adjacency)):
        if not augment(slot, slot+1):
            return {**out, "edge_visits": edges,
                    "status": "NO_PAIRING_CERTIFICATE", "reason": "matching"}
    pairs = [[i] for i,_ in live]
    for p, slot in enumerate(owner):
        if slot >= 0:
            pairs[slot//2].append(p)
    certificate = {"format": "CENTER-X-ACTUAL-PAIRING-NONLOSS-V1",
                   "x": hex(x), "o": hex(o), "pairs": sorted(pairs)}
    # The caller must independently check and durably record this proposal.
    return {**out, "edge_visits": edges, "status": "PAIRING_PROPOSAL",
            "certificate": certificate}

def selftest():
    fixtures = [
      ([63,68,69,89,92,94,97,98,99,123],
       [0,8,24,29,31,43,62,93,95,100]),
      ([62,4,12,17,19,21,44,49,66,69,73,79],
       [0,16,24,33,37,46,54,61,67,83,94,100]),
      ([62,12,17,19,44,49,52,69,73,84,97,98],
       [7,0,24,33,37,46,54,61,67,83,94,100])]
    witnesses = []
    for xx,oo in fixtures:
        found = find_certificate(sum(1<<p for p in xx), sum(1<<p for p in oo))
        assert found["status"] == "PAIRING_PROPOSAL"
        cert = found["certificate"]
        check_certificate(cert)
        witnesses.append(cert)
    import copy
    original = witnesses[1]
    bad = []
    item = copy.deepcopy(original); item["pairs"].pop(); bad.append(item)
    item = copy.deepcopy(original); item["pairs"][1] = item["pairs"][0]; bad.append(item)
    item = copy.deepcopy(original); item["pairs"][0][2] = item["pairs"][0][1]; bad.append(item)
    item = copy.deepcopy(original); item["pairs"][0][1] = 62; bad.append(item)
    item = copy.deepcopy(original); item["x"] = hex(int(item["x"],16) | (1<<item["pairs"][0][1])); bad.append(item)
    rejected = 0
    for value in bad:
        try:
            check_certificate(value)
        except (AssertionError, ValueError, TypeError):
            rejected += 1
        else:
            raise AssertionError("Pairing mutation accepted")
    for q in (0,1,2,7,12):
        result = find_certificate(1<<62,1<<q)
        assert result["status"] == "NO_PAIRING_CERTIFICATE" and result["reason"] == "density"
    return {"exact_lines": 109, "pairing_fixtures": 3, "negative_mutations": rejected,
            "initial_orbits_density_rejected": 5, "whole_opening_claimed": False}
