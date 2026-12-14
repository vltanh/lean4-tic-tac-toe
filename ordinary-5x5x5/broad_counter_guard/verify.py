"""Complete finite interfaces for the broad ordinary counter strategy.

Every concrete source has a separately completed, pinned receipt. This gate
checks all initial and exceptional actual bindings. Future dual play follows
the pinned generic LocalBook theorem, with equal-preview recursion and a
strictly decreasing finite-board rank; no early handoff round is claimed.
"""
if not __debug__:
    raise RuntimeError("Assertions are required.")

from collections import Counter
from functools import lru_cache
from itertools import combinations
from pathlib import Path
import argparse
import gc
import hashlib
import json
import os
import resource
import sys
import time

if __package__:
    from . import controller as c
else:
    import controller as c

HERE = Path(__file__).resolve().parent


def independent_lines():
    answer = set()
    for a in range(125):
        u = (a//25, a//5 % 5, a % 5)
        for b in range(a+1, 125):
            v = (b//25, b//5 % 5, b % 5)
            delta = tuple(t-s for s, t in zip(u, v))
            if all(d in (-4, 0, 4) for d in delta):
                answer.add(frozenset(sum((u[j]+t*delta[j]//4)*(25, 5, 1)[j]
                                            for j in range(3)) for t in range(5)))
    assert len(answer) == 109 and all(len(e) == 5 for e in answer)
    assert answer == set(c.LINES)
    return tuple(sorted(answer, key=lambda e: tuple(sorted(e))))


LS = independent_lines()
LB = tuple(sum(1 << p for p in e) for e in LS)


@lru_cache(maxsize=128)
def live_lines(ob):
    """Retain bounded independent line filters, not every visited O set."""
    return tuple(e for e in LB if not e & ob)


def classify(raw, before):
    xb = sum(1 << p for p in raw)
    ob = sum(1 << p for p in before)
    hs, tails, maximum = set(), [], 0
    for e in live_lines(ob):
        n = (e & xb).bit_count()
        maximum = max(maximum, n)
        if n == 5:
            return True, frozenset(), False, maximum
        if n == 4:
            hs.add((e & ~xb).bit_length()-1)
        elif n == 3:
            tails.append(e & ~xb)
    fork = any(a != b and a & b for i, a in enumerate(tails) for b in tails[:i])
    return False, frozenset(hs), fork, maximum


def safe(x, o):
    return not any(classify(x, o)[:3])


def encoded(value):
    return (json.dumps(value, sort_keys=True, separators=(",", ":"))+"\n").encode()


def rss():
    try:
        for line in Path("/proc/self/status").read_text().splitlines():
            if line.startswith("VmRSS:"):
                return int(line.split()[1])
    except OSError:
        pass
    return resource.getrusage(resource.RUSAGE_SELF).ru_maxrss


def progress(phase, **kw):
    def cache_info(function):
        method = getattr(function, "cache_info", None)
        if method is None:
            return None
        value = method()
        return {"hits": value.hits, "misses": value.misses,
                "maxsize": value.maxsize, "currsize": value.currsize}

    before_gc = rss()
    # Recursive augmenting-path closures form unreachable reference cycles.
    # Collect between batches so interpreter GC scheduling cannot retain them.
    collected = gc.collect()
    current = rss()
    exact = c.proof.v.defender
    diagnostics = {
        "rss_kib": current,
        "rss_before_gc_kib": before_gc,
        "garbage_collected": collected,
        "local_setup": cache_info(c.proof.v.local_setup),
        "response_setup": cache_info(c.proof.response.setup),
        "completed_games": cache_info(exact),
        "recursive_games": cache_info(getattr(exact, "recursive_solver", exact)),
    }
    # Diagnostics are log-only: no timings, RSS, or cache counts enter receipts.
    print(json.dumps({"phase": phase, **kw, "runtime": diagnostics},
                     sort_keys=True), file=sys.stderr, flush=True)
    assert current <= 240*1024, ("RSS target exceeded", current, diagnostics)


def small_domain():
    before = c.D | {104}
    shared = c.F | {41, 83}
    result = {shared | set(pair) for pair in combinations(sorted(c.BOARD-shared-before), 2)}
    assert len(result) == 6441
    groups = {"shared": 6441}
    for u, mate, expected in ((41, 83, 724), (83, 41, 712)):
        base, o = c.F | {u}, before | {mate}
        added = set()
        for triple in combinations(sorted(c.BOARD-base-o), 3):
            x = base | set(triple)
            win, hs, fork, _ = classify(x, o)
            if not win and (hs or fork):
                added.add(x)
        assert len(added) == expected and not result & added
        result.update(added)
        groups[str(u)] = len(added)
    assert len(result) == 7877 and all(c.small_member(x) for x in result)
    return sorted(result, key=lambda x: tuple(sorted(x))), groups


class Gate:
    def __init__(self, family, mode):
        self.family, self.mode = family, mode
        self.counts = Counter()
        self.digest = hashlib.sha256()
        self.missing = {}
        self.side_queue, self.side_seen, self.side_boards = [], set(), set()
        self.forced, self.dual_fixtures = [], {}
        self.continued = set()
        self.max_o = 0
        self.fifths = set()
        self.initial_duals = 0
        self.dual_modes = Counter()
        self.playout_results = []

    def record(self, label, value):
        if isinstance(value, dict) and value.get("kind") == "dual":
            self.dual_boundary(value, initial=(label == "entry"))
        self.digest.update(encoded([label, value]))

    def dual_boundary(self, node, *, initial=False):
        """The exact premises of the generic LocalBook theorem, at this board."""
        x, o = c.cells(node["x"]), c.cells(node["o"])
        a, b = node["endpoints"]
        assert len(x) == len(o) and not x & o
        assert not classify(x, o)[0] and not c.proof.v.won(o)
        assert a != b and {a, b} <= c.BOARD-x-o
        assert any({a, b} <= line <= o | {a, b} for line in LS)
        assert set(node["policies"]) == {str(a), str(b)}
        for u, mate in ((a, b), (b, a)):
            policy = node["policies"][str(u)]
            xx, oo = x | {u}, o | {mate}
            assert c.cells(policy["x"]) == xx and c.cells(policy["o"]) == oo
            assert not classify(xx, oo)[0]
            if policy["mode"] == "pure":
                assert policy["remaining"] == 0
                c.flat(policy["certificate"])
            else:
                assert policy["mode"] in ("book", "deferred") and policy["remaining"] == 1
                assert len(xx) == len(oo) == 7
                if policy["mode"] == "deferred":
                    source = self.family.primary[policy["provider"]]
                    assert policy["raw"] == source.policy(xx)
                    assert policy["raw"]["mode"] in ("projection", "published81")
                else:
                    book = policy["node"]
                    assert not book["unknown"] and c.cells(book["x"]) == xx
                    assert c.cells(book["o"]) == oo
                    assert set(c.proof.v.indexed_book(book["book"])) == c.BOARD-xx-oo
            if initial and {a, b} == {41, 83}:
                # Re-read the actual completed source selector, independently
                # of the assembled controller node. No new source game is run.
                assert safe(xx, oo)
                raw = self.family.primary[u].policy(xx)
                assert self.family._normal(raw, xx, oo, u) == policy
            if initial:
                origin = policy.get("raw", {}).get("mode", policy["mode"])
                self.dual_modes[f"{u}:{origin}"] += 1
        if initial:
            self.initial_duals += 1
        self.counts["dual_LocalBook_boundaries_checked"] += 1

    def fifth_entries(self):
        variables = sorted(c.BOARD-c.F-c.D)
        for pair in combinations(variables, 2):
            x = c.F | set(pair)
            if not safe(x, c.D):
                assert classify(x, c.D)[1] and not classify(x, c.D)[0]
                self.counts["excluded_initial_fifth_fours"] += 1
                continue
            node = self.family.start(x)
            assert node == {"kind": "sixth", "reply": 43,
                            "x": sorted(x), "o": sorted(c.D)}
            self.fifths.add(x)
            self.record("fifth_entry", node)
        assert len(self.fifths) == 6783
        assert self.counts["excluded_initial_fifth_fours"] == 3

    def missing_call(self, label, state, xp, error):
        request = error.request
        key = encoded(request)
        self.missing[key] = request
        self.counts["unresolved_calls"] += 1
        self.counts[label+"_missing"] += 1
        self.record(label, {"before": state, "x_move": xp, "unresolved": request})

    def call(self, label, state, xp):
        try:
            child = self.family.advance(state, xp)
        except c.MissingSourceContract as error:
            self.missing_call(label, state, xp, error)
            raise AssertionError("A required completed source is unavailable.") from error
        self.counts["actual_calls"] += 1
        self.counts[label] += 1
        self.max_o = max(self.max_o, len(child["o"]))
        self.record(label, child)
        return child

    def queue_side(self, node):
        assert node["kind"] == "one_sided"
        body = {k: v for k, v in node.items() if k != "reply"}
        key = encoded(body)
        self.side_boards.add((tuple(node["x"]), tuple(node["o"]),
                              node["unsafe"], node["primary"]))
        if key not in self.side_seen:
            self.side_seen.add(key)
            self.side_queue.append(node)

    def continuation(self, node):
        if node is None or node["kind"] in ("DRAW", "OWIN"):
            return
        if node["kind"] == "one_sided":
            self.queue_side(node)
            return
        if node["kind"] == "pending":
            x, o, force = c.cells(node["x"]), c.cells(node["o"]), node["forced_x"]
            assert not classify(x, o)[1]
            assert any(force in line and line <= o | {force} for line in LS)
            allowed = c.BOARD-x-o
            assert force in allowed
            child = self.call("forced_counter_arrival", node, force)
            assert child is not None and child["kind"] in ("policy", "OWIN", "DRAW")
            declines = sorted(allowed-{force})
            # The exact no-four test proves *every* declined X move is safe.
            self.counts["declinations_covered_by_no_four_and_real_line"] += len(declines)
            if declines:
                won = self.call("actual_declination_fixture", node, declines[0])
                assert won is not None and won["kind"] == "OWIN"
            self.continuation(child)
            return
        if node["kind"] == "policy":
            policy = node["policy"]
            signature = (policy["mode"], len(node["o"]))
            if signature in self.continued:
                return
            self.continued.add(signature)
            p = min(c.BOARD-c.cells(node["x"])-c.cells(node["o"]))
            child = self.call("continued_policy_fixture", node, p)
            assert child is not None and child["kind"] in ("policy", "OWIN", "DRAW")
            if policy["mode"] != "pure" and child["kind"] == "policy":
                assert child["policy"]["mode"] == "pure"

    def entries(self):
        variables = sorted(c.BOARD-c.F-c.D)
        raw = (c.F | set(t) for t in combinations(variables, 3))
        if self.mode == "smoke":
            selected = set()
            for i, x in enumerate(raw):
                if i >= 128:
                    break
                selected.add(x)
            selected.update({
                frozenset((0, 1, 26, 52, 78, 91)),
                frozenset((0, 1, 16, 66, 91, 116)),
                frozenset((0, 1, 79, 87, 91, 95)),
                frozenset((0, 1, 2, 16, 66, 91)),
                frozenset((0, 1, 26, 52, 91, 104)),
                c.COUNTER81_X,
            })
            for tail, h in ((26, 52), (52, 26), (61, 121), (121, 61)):
                xx = c.COUNTER81_X | {tail}
                for p in xx-c.F:
                    x = xx-{p}
                    if classify(x, c.D)[1] == {h}:
                        selected.add(x)
            # Exercise each actual primary-policy mode without fabricating a Family.
            for u, source in self.family.primary.items():
                seen = set()
                for i in range(240464):
                    module = self.family.modules[u]
                    if u == 41:
                        x7 = module.decode(41, i)
                    else:
                        x7 = module.d.decode(83, i)
                    x = x7-{u}
                    if x & c.R or not safe(x, c.D):
                        continue
                    if not safe(x7, c.D | (c.R-{u})):
                        continue
                    node = source.policy(x7)
                    signature = node["mode"]
                    if signature not in seen:
                        selected.add(x)
                        seen.add(signature)
                    wanted = {"pure", "projection"} if u == 41 else {"pure", "projection", "published81"}
                    # Published83 policy labels its underlying old extension only
                    # inside a 'published81' node; absence is not fabricated.
                    if wanted <= seen:
                        break
            raw = iter(sorted(selected, key=lambda x: tuple(sorted(x))))
        for x in raw:
            self.counts["raw_X6_examined"] += 1
            win, hs, fork, _ = classify(x, c.D)
            if win:
                self.counts["excluded_X6_wins"] += 1
                continue
            assert len(hs) <= 1 and (hs or not fork)
            predecessors = sum(x-{p} in self.fifths for p in x-c.F)
            assert predecessors in (2, 3), "No legal quiet fifth predecessor"
            self.counts[f"X6_with_{predecessors}_quiet_predecessors"] += 1
            self.counts["ordered_X5_X6_bindings"] += predecessors
            node = self.family.after_sixth(x)
            self.counts["X6_entries_bound"] += 1
            self.counts["entry_"+node["kind"]] += 1
            self.record("entry", node)
            if hs:
                h, = hs
                assert node["reply"] == h
                assert classify(x, c.D | {h})[3] <= 2
            elif x == c.COUNTER81_X:
                assert node["reply"] == 81 and node["kind"] == "dual"
            elif 104 in x:
                assert node["kind"] == "reply_source"
                name = "owns31" if 31 in x else "take31"
                assert node["contract"] == name
                contract = self.family.contracts[name]
                assert contract.base <= x and c.cells(node["o"]) == contract.before
                # Every next X7 is nonwinning, contains the source base, and
                # is disjoint from exactly its before-O6. The completed source
                # quantifies over every such X7, independently of its history.
                assert not classify(x, contract.before)[1]
                assert len(c.BOARD-x-contract.before) == 113
                self.counts[name+"_initial_domain_inclusions"] += 1
            elif x & {41, 83}:
                assert node["kind"] == "inner_interception" and node["reply"] == 104
                assert not classify(x, c.D | {104})[1]
                # After any legal X7, two owned endpoints enter small7877;
                # one owned endpoint enters small7877 exactly when its virtual
                # completion is unsafe, otherwise that completed pure source.
                self.counts["inner_interception_total_partition_roots"] += 1
            else:
                available = [u for u in (41, 83) if safe(x | {u}, c.D | (c.R-{u}))]
                assert available and node["reply"] == 104
                assert node["kind"] == ("dual" if len(available) == 2 else "one_sided")
            if node["kind"] == "forced":
                self.forced.append(node)
            elif node["kind"] == "one_sided":
                self.queue_side(node)
            elif node["kind"] == "dual":
                modes = tuple((node["policies"][str(u)]["mode"],
                               node["policies"][str(u)].get("provider"),
                               node["policies"][str(u)].get("raw", {}).get("mode"))
                              for u in node["endpoints"])
                self.dual_fixtures.setdefault(modes, node)
                if hs == {104}:
                    self.dual_fixtures["initial_h104"] = node
            if self.counts["raw_X6_examined"] % 16384 == 0:
                progress("entry_bindings", count=self.counts["raw_X6_examined"])
        if self.mode == "bindings":
            assert self.counts["raw_X6_examined"] == 260130
            assert self.counts["excluded_X6_wins"] == 1
            assert self.counts["X6_entries_bound"] == 260129
            assert len(self.forced) == 379
            assert self.initial_duals == 239387
            assert self.counts["X6_with_2_quiet_predecessors"] == 342
            assert self.counts["X6_with_3_quiet_predecessors"] == 259787
            assert self.counts["ordered_X5_X6_bindings"] == 6783*115 == 780045
            assert self.counts["take31_initial_domain_inclusions"] == 6551
            assert self.counts["owns31_initial_domain_inclusions"] == 112
            assert self.counts["inner_interception_total_partition_roots"] == 12984
        progress("entry_bindings_done", entries=self.counts["X6_entries_bound"])

    def first_blocks(self):
        for n, state in enumerate(self.forced, 1):
            x, o = c.cells(state["x"]), c.cells(state["o"])
            legal = sorted(c.BOARD-x-o)
            assert len(legal) == 113
            for p in legal:
                assert not classify(x | {p}, o)[0]
                child = self.call("first_block_binding", state, p)
                if child is not None:
                    self.continuation(child)
            if n % 32 == 0:
                progress("first_block_bindings", roots=n)
        if self.mode == "bindings":
            assert self.counts["first_block_binding"] + self.counts.get(
                "first_block_binding_missing", 0) == 379*113
        progress("first_block_bindings_done", roots=len(self.forced))

    def sides(self):
        i = 0
        while i < len(self.side_queue):
            state = self.side_queue[i]
            i += 1
            x, o = c.cells(state["x"]), c.cells(state["o"])
            u, v = state["unsafe"], state["primary"]
            assert len(state["blocks"]) <= 1 and {u, v} <= c.BOARD-x-o
            for p in sorted(c.BOARD-x-o):
                if state["initial_hole"] in (41, 83):
                    self.counts["h_in_R_X7_examined"] += 1
                xx = x | {p}
                win, hs, _, _ = classify(xx, o)
                assert not win and len(hs) <= 1 and v not in hs
                child = self.call("one_sided_binding", state, p)
                if child is None:
                    assert p == u, "An available primary callback failed closed unexpectedly."
                    continue
                if p == v:
                    assert child["reply"] == u and child["kind"] in ("policy", "OWIN")
                elif p == u:
                    assert child["kind"] in ("policy", "OWIN")
                elif hs and hs != {u}:
                    assert not state["blocks"]
                    assert child["reply"] == next(iter(hs))
                    assert child["kind"] in ("one_sided", "OWIN")
                else:
                    assert child["reply"] == u and child["kind"] in ("pending", "OWIN")
                if child["kind"] == "pending":
                    assert len(child["o"]) <= 8 and child["child"]["mode"] == "pure"
                elif child["kind"] == "policy":
                    assert len(child["o"]) <= 9
                    if child["policy"]["mode"] != "pure":
                        assert len(child["o"]) <= 7
                self.continuation(child)
            if i % 32 == 0:
                progress("one_sided_bindings", states=i, pending=len(self.side_queue)-i)
        if self.mode == "bindings":
            assert len(self.side_boards) == 769, "767 normal/postblock plus two h-in-R one-sided states"
        progress("one_sided_bindings_done", policy_states=len(self.side_queue),
                 actual_boards=len(self.side_boards))

    def all_small_entries(self):
        if self.mode == "smoke":
            roots = [c.F | {2, 5, 41, 83}]
            groups = {"smoke_only": 1}
        else:
            roots, groups = small_domain()
        for n, x7 in enumerate(roots, 1):
            for erased in sorted(x7-c.F):
                x6 = x7-{erased}
                if x6 & {41, 83} and safe(x6, c.D):
                    break
            else:
                raise AssertionError("Small root lacks a quiet actual predecessor.")
            node = self.family.after_sixth(x6)
            assert node["kind"] == "inner_interception" and node["reply"] == 104
            child = self.call("small_actual_entry", node, erased)
            if child is not None:
                assert child["kind"] in ("policy", "OWIN")
                self.continuation(child)
            self.counts["small_predecessor_bindings"] += 1
            if n % 1024 == 0:
                progress("small_entry_bindings", roots=n)
        return groups

    def duals(self):
        """Executable theorem-branch checks, not a Cartesian source replay."""
        self.dual_fixtures["counter81"] = self.family._counter81()
        for tag, state in list(self.dual_fixtures.items()):
            x, o = c.cells(state["x"]), c.cells(state["o"])
            a, b = state["endpoints"]
            for p in sorted(c.BOARD-x-o):
                if tag == "initial_h104":
                    self.counts["h_in_R_X7_examined"] += 1
                child = self.call("dual_first_arrival_fixture", state, p)
                assert child is not None
                if p in (a, b):
                    assert child["reply"] == (b if p == a else a)
                    assert child["kind"] in ("policy", "OWIN")
                    self.counts["dual_endpoint_adoptions_exercised"] += 1
                elif child["kind"] == "dual":
                    assert all(z["mode"] == "pure" and z["remaining"] == 0
                               for z in child["policies"].values())
                    assert c.cells(child["x"]) == x | {p}
                    assert len(child["o"]) == len(o)+1
                    assert len(c.BOARD-c.cells(child["x"])-c.cells(child["o"])) == len(c.BOARD-x-o)-2
                    self.counts["dual_equal_preview_recursions_exercised"] += 1
                    if not classify(x | {p}, o)[1]:
                        self.counts["dual_quiet_equal_previews_exercised"] += 1
                elif child["kind"] == "pending":
                    assert child["reply"] == b and child["forced_x"] == a
                    assert not classify(c.cells(child["x"]), c.cells(child["o"]))[1]
                    self.counts["dual_unequal_counter_branches_exercised"] += 1
                else:
                    assert child["kind"] == "OWIN"
                self.continuation(child)
        assert self.counts["dual_quiet_equal_previews_exercised"] > 0
        assert self.counts["dual_unequal_counter_branches_exercised"] > 0
        progress("dual_theorem_interfaces_done", classes=len(self.dual_fixtures))

    def complete_plays(self):
        """A few legal whole plays exercise late equality, local passes and draws."""
        unique = {}
        for state in self.dual_fixtures.values():
            unique.setdefault(encoded({k:v for k,v in state.items() if k != "reply"}), state)
        for number, start in enumerate(unique.values()):
            for order in range(3):
                state, moves = start, 0
                while state["kind"] not in ("DRAW", "OWIN"):
                    x, o = c.cells(state["x"]), c.cells(state["o"])
                    free = sorted(c.BOARD-x-o)
                    assert free and moves < 63
                    o_holes = classify(o, x)[1]
                    if state["kind"] == "pending":
                        xp = state["forced_x"]
                    elif o_holes:
                        xp = min(o_holes) if order != 1 else max(o_holes)
                    elif order == 0:
                        xp = free[0]
                    elif order == 1:
                        xp = free[-1]
                    else:
                        # Avoid an endpoint while there is no immediate O
                        # threat; pending counters above are always blocked.
                        avoid = set(state.get("endpoints", []))
                        choices = [p for p in free if p not in avoid] or free
                        xp = min(choices, key=lambda p: ((p*53+number*17+moves*29) % 127, p))
                    child = self.call("complete_play_response", state, xp)
                    assert child is not None
                    if child["kind"] != "DRAW":
                        assert len(child["x"])+len(child["o"]) == len(x)+len(o)+2
                    if child["kind"] == "dual":
                        assert len(c.BOARD-c.cells(child["x"])-c.cells(child["o"])) < len(free)
                    state = child
                    moves += 1
                self.playout_results.append({"fixture": number, "order": order,
                    "responses": moves, "outcome": state["kind"],
                    "x_marks": len(state["x"]), "o_marks": len(state["o"])})
        assert self.playout_results
        progress("complete_play_fixtures_done", plays=len(self.playout_results))

    def rejection_tests(self):
        for pair in ((31, 61), (31, 121), (61, 121)):
            try:
                self.family.start(c.F | set(pair))
            except AssertionError:
                self.counts["earlier_fifth_four_rejections"] += 1
            else:
                raise AssertionError("Earlier forced fifth silently accepted.")
        for name, x in (("small7877", c.F | {2, 5, 41, 83}),
                        ("take31", c.F | {2, 5, 104, 120})):
            if self.family.contracts[name].module_name is not None:
                continue
            try:
                self.family.reply(name, x)
            except c.MissingSourceContract:
                self.counts["absent_contract_rejections"] += 1
            else:
                raise AssertionError("An absent source contract was manufactured.")

    def draw_fixture(self):
        fixture = {"x":[1,2,4,6,8,13,18,22,25,31,33,35,38,39,41,42,44,45,48,50,52,54,56,58,59,60,65,67,68,69,71,73,74,76,78,79,80,82,84,86,87,90,91,92,93,98,103,104,106,107,111,112,114,115,116,117,119,120,121,122,123],"o":[3,5,7,9,10,11,12,14,15,16,17,19,20,21,23,26,27,28,29,30,32,34,36,37,40,43,46,47,49,51,53,55,57,61,62,63,64,66,70,72,75,77,81,83,85,88,89,94,95,96,97,99,101,102,105,108,109,110,113,118,124],"a":24,"b":100,"p":0}
        x, o = frozenset(fixture["x"]), frozenset(fixture["o"])
        a, b, p = fixture["a"], fixture["b"], fixture["p"]
        assert len(x) == len(o) == 61 and not x & o
        assert c.BOARD-x-o == {a, b, p}
        empty = [0, [0, 0, 0, 0, 0]]
        policies = {a: c.pure(x | {a}, o | {b}, empty),
                    b: c.pure(x | {b}, o | {a}, empty)}
        for node in policies.values():
            c.proof.v.check_cert(c.cells(node["x"]), c.cells(node["o"]), node["certificate"])
        state = self.family.counter(x, o, a, b, policies, None)
        child = self.call("full_board_pending", state, p)
        assert child["kind"] == "pending" and child["pending_reply"] is None
        end = self.call("full_board_draw", child, a)
        assert end["kind"] == "DRAW" and len(end["x"]) == 63 and len(end["o"]) == 62
        assert not c.proof.v.won(set(end["x"])) and not c.proof.v.won(set(end["o"]))

    def run(self):
        self.rejection_tests()
        self.fifth_entries()
        self.entries()
        self.first_blocks()
        self.sides()
        groups = self.all_small_entries()
        self.duals()
        assert self.counts["h_in_R_X7_examined"] == 339
        self.complete_plays()
        self.draw_fixture()
        assert not self.missing
        complete = self.mode == "bindings"
        return {
            "format": c.FORMAT,
            "mode": self.mode,
            "complete_guard": complete,
            "ordinary_nonloss": complete,
            "earlier_opening_claimed": False,
            "source_archives_replayed": False,
            "all_source_receipts_required_and_pinned": True,
            "provider_modules": self.family.provider_modules,
            "quiet_fifth_roots": len(self.fifths),
            "initial_dual_roots": self.initial_duals,
            "initial_dual_policy_modes": dict(sorted(self.dual_modes.items())),
            "counts": dict(sorted(self.counts.items())),
            "distinct_one_sided_actual_boards": len(self.side_boards),
            "distinct_one_sided_policy_states": len(self.side_seen),
            "small_domain_groups": groups,
            "unresolved_contract_requests": [],
            "all_executed_transitions_checked_on_actual_sets": True,
            "virtual_O_wins_accepted": False,
            "dual_dispatch": "equal_preview_reply_recursion",
            "generic_theorem": "FiveCube.CounterDefense.two_endpoint_nonloss_of_books",
            "theorem_premises": [
                "distinct actual free endpoints",
                "actual O line after adding both endpoints",
                "pure LocalBook at each exact exchanged virtual X/O board"],
            "source_to_LocalBook_bridge": {
                "pure": "Checked disjoint planar guards and crossing pairs give a permanent Maker-Breaker guard.",
                "book": "Every legal insertion has a legal actual reply and a checked pure child.",
                "projection_or_published81": "Pinned completed source covers every insertion and returns a checked pure child; no recursive projected seed.",
                "virtual_O_line_termination_allowed": False},
            "external_source_data_formalized_in_Lean": False,
            "generic_Lean_theorem_is_a_pinned_prior_premise": True,
            "dual_futures_discharged_by_LocalBook_theorem": complete,
            "full_cartesian_dual_callbacks_replayed": False,
            "uniform_early_handoff_round": None,
            "finite_board_rank": "125-|X|-|O|; every equal-preview round decreases it by two",
            "finite_board_limits": {"O_marks": 62, "final_X_marks": 63},
            "two_sided_runtime_fixture_classes": len(self.dual_fixtures),
            "complete_play_fixtures": self.playout_results,
            "declination_rule": "Exact no-four and actual O line prove every counted decline; actual API fixtures check dispatch.",
            "binding_sha256": self.digest.hexdigest(),
            "maximum_observed_O_marks": self.max_o,
        }


def main(args):
    started = time.monotonic()
    before_limit = resource.getrlimit(resource.RLIMIT_AS)
    v, response = c.proof.v, c.proof.response
    before = (v.defender, v.local_setup, v.cache, v.verified_nodes,
              v.nodes, v.terminals, v.max_round,
              response.defender, response.setup,
              c.proof.lift_response.defender, c.proof.lift_response.setup)
    with c.bounded_runtime():
        family = c.Family(ghost41_module=args.ghost41_module,
                          ghost83_module=args.ghost83_module,
                          owns31_module=args.owns31_module,
                          small_module=args.small_module, take31_module=args.take31_module,
                          _gate=True)
        # Explicitly supplied providers must be complete before any binding pass.
        for name in ("small7877", "take31"):
            contract = family.contracts[name]
            if contract.module_name is not None:
                contract.load(contract.base)
        family.inputs = family.proof_inputs()
        assert family.provider_modules == c.DEFAULT_PROVIDERS
        assert family.inputs == c.proof_inputs()
        pins = family.inputs
        report = Gate(family, args.mode).run()
        family.pin_check()
        assert family.proof_inputs() == family.inputs
        assert all(c.meta(c.ROOT/name) == pin for name, pin in pins.items())
    after = (v.defender, v.local_setup, v.cache, v.verified_nodes,
             v.nodes, v.terminals, v.max_round,
             response.defender, response.setup,
             c.proof.lift_response.defender, c.proof.lift_response.setup)
    assert after == before and resource.getrlimit(resource.RLIMIT_AS) == before_limit
    assert all(c.meta(c.ROOT/name) == pin for name, pin in pins.items())
    report["runtime_aliases_counters_and_address_limit_restored"] = True
    report["proof_inputs"] = pins
    raw = json.dumps(report, sort_keys=True, indent=2)+"\n"
    target = (args.report or HERE/("verified.json" if args.mode == "bindings" else "smoke.json")).resolve()
    assert target not in {(c.ROOT/name).resolve() for name in pins}, "Report would overwrite a proof input."
    if args.mode != "bindings":
        assert target != (HERE/"verified.json").resolve(), "A smoke report cannot replace the complete receipt."
    target.parent.mkdir(parents=True, exist_ok=True)
    temporary = target.with_name(target.name+".tmp")
    temporary.write_text(raw)
    os.replace(temporary, target)
    if target == (HERE/"verified.json").resolve():
        assert c.completed_receipt() == report
    progress("complete_binding_gate_finished", seconds=time.monotonic()-started,
             peak_rss_kib=resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
             complete_guard=report["complete_guard"], unresolved=0,
             report=str(target), sha256=hashlib.sha256(raw.encode()).hexdigest())


if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("--mode", choices=("smoke", "bindings"), default="bindings")
    p.add_argument("--report", type=Path)
    p.add_argument("--ghost41-module", default="broad_counter_sources.ghost41.extension.source")
    p.add_argument("--ghost83-module", default="broad_counter_sources.ghost83.extension.source")
    p.add_argument("--owns31-module", default="broad_counter_sources.owns31.source")
    p.add_argument("--small-module", default=c.DEFAULT_PROVIDERS["small7877"])
    p.add_argument("--take31-module", default=c.DEFAULT_PROVIDERS["take31"])
    main(p.parse_args())
