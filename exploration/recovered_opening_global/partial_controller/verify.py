"""Fresh bindings for the partial broad controller.

This is not a source-archive replay or whole-guard certificate. Every missing
small/take31 call is retained as an unresolved contract request, never accepted.
"""
if not __debug__:
    raise RuntimeError("Assertions are required.")

from collections import Counter
from itertools import combinations
from pathlib import Path
import argparse
import hashlib
import json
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
LIVE = {}


def classify(raw, before):
    xb = sum(1 << p for p in raw)
    ob = sum(1 << p for p in before)
    if ob not in LIVE:
        LIVE[ob] = tuple(e for e in LB if not e & ob)
    hs, tails, maximum = set(), [], 0
    for e in LIVE[ob]:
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
    assert rss() <= 240*1024, ("RSS target exceeded", rss())
    print(json.dumps({"phase": phase, **kw}, sort_keys=True), file=sys.stderr, flush=True)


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

    def record(self, label, value):
        self.digest.update(encoded([label, value]))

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
            return None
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
            assert any(safe(x-{p}, c.D) for p in x-c.F), "No legal quiet fifth predecessor"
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
                assert node["contract"] == ("owns31" if 31 in x else "take31")
            elif x & {41, 83}:
                assert node["kind"] == "inner_interception" and node["reply"] == 104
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
        self.dual_fixtures["counter81"] = self.family._counter81()
        for tag, state in list(self.dual_fixtures.items()):
            x, o = c.cells(state["x"]), c.cells(state["o"])
            for p in sorted(c.BOARD-x-o):
                if tag == "initial_h104":
                    self.counts["h_in_R_X7_examined"] += 1
                child = self.call("dual_first_arrival_fixture", state, p)
                assert child is not None
                if child["kind"] == "dual":
                    # Every common block consumes the two finite responses.
                    assert all(z["mode"] == "pure" for z in child["policies"].values())
                    self.counts["dual_common_blocks_exercised"] += 1
                self.continuation(child)
        # Enumerate the published collision's finite common-block closure,
        # without assuming a live-incidence-two condition.
        queue = [self.family._counter81()]
        seen, boards = set(), set()
        while queue:
            state = queue.pop(0)
            key = encoded({k: v for k, v in state.items() if k != "reply"})
            if key in seen:
                continue
            seen.add(key)
            x, o = c.cells(state["x"]), c.cells(state["o"])
            boards.add((tuple(sorted(x)), tuple(sorted(o))))
            assert len(o) <= 8
            for p in sorted(c.BOARD-x-o):
                if p in state["endpoints"]:
                    child = self.call("counter81_endpoint_adoption", state, p)
                    assert child is not None and child["kind"] == "policy"
                    self.continuation(child)
                elif classify(x | {p}, o)[1]:
                    child = self.call("counter81_common_block", state, p)
                    assert child is not None and child["kind"] == "dual"
                    queue.append(child)
                else:
                    child = self.call("counter81_quiet_arrival", state, p)
                    assert child is not None and child["kind"] == "pending"
                    self.continuation(child)
        assert len(boards) == 9
        self.counts["counter81_actual_block_boards"] = len(boards)
        self.counts["counter81_policy_block_states"] = len(seen)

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
        self.entries()
        self.first_blocks()
        self.sides()
        groups = self.all_small_entries()
        self.duals()
        assert self.counts["h_in_R_X7_examined"] == 339
        self.draw_fixture()
        return {
            "format": "BROAD-PARTIAL-CONTROLLER-BINDINGS-V1",
            "mode": self.mode,
            "complete_guard": False,
            "earlier_opening_claimed": False,
            "source_archives_replayed": False,
            "completed_source_interfaces_used": ["broad41", "broad83", "owns31"],
            "optional_reply_contracts": {
                name: (contract.module_name if contract.module is not None else None)
                for name, contract in self.family.contracts.items()
                if name in ("small7877", "take31")},
            "counts": dict(sorted(self.counts.items())),
            "distinct_one_sided_actual_boards": len(self.side_boards),
            "distinct_one_sided_policy_states": len(self.side_seen),
            "small_domain_groups": groups,
            "unresolved_contract_requests": [self.missing[k] for k in sorted(self.missing)],
            "all_executed_transitions_checked_on_actual_sets": True,
            "unavailable_calls_counted_as_success": False,
            "virtual_O_wins_accepted": False,
            "new_one_sided_round_bound_is_conditional_O9": True,
            "uniform_two_sided_handoff_bound_claimed": False,
            "two_sided_full_X7_domain_replayed": False,
            "two_sided_runtime_fixture_classes": len(self.dual_fixtures),
            "declination_rule": "Exact no-four and real-line proof for every counted choice; one actual API fixture per counter.",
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
                          small_module=args.small_module, take31_module=args.take31_module)
        # Explicitly supplied providers must be complete before any binding pass.
        for name in ("small7877", "take31"):
            contract = family.contracts[name]
            if contract.module_name is not None:
                contract.load(contract.base)
        family.inputs = family.proof_inputs()
        pins = family.inputs | {str(Path(__file__).resolve().relative_to(c.ROOT)): c.meta(Path(__file__))}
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
    if args.report:
        target = args.report.resolve()
        assert target not in {(c.ROOT/name).resolve() for name in pins}, "Report would overwrite a proof input."
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_text(raw)
    else:
        sys.stdout.write(raw)
    progress("partial_binding_gate_finished", seconds=time.monotonic()-started,
             peak_rss_kib=resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
             complete_guard=False, unresolved=len(report["unresolved_contract_requests"]))


if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("--mode", choices=("smoke", "bindings"), default="bindings")
    p.add_argument("--report", type=Path)
    p.add_argument("--ghost41-module", default="broad_counter_sources.ghost41.extension.source")
    p.add_argument("--ghost83-module", default="broad_counter_sources.ghost83.extension.source")
    p.add_argument("--owns31-module", default="broad_counter_sources.owns31.source")
    p.add_argument("--small-module")
    p.add_argument("--take31-module")
    main(p.parse_args())
