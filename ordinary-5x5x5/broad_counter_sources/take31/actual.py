"""Exhaustive actual setup/source binding, separate from certificate replay."""
if not __debug__:
    raise RuntimeError("Assertions are required.")
from collections import Counter
import hashlib
import json
import resource
import time
if __package__:
    from . import controller
else:
    import controller
s, d = controller.s, controller.d

def verify(sources):
    engine = controller._Engine(sources)
    counts = Counter()
    digest = hashlib.sha256()
    arrivals = bytearray(d.TOTAL)
    examples = {}
    started = last = time.monotonic()

    def remember(label, node):
        if node["kind"] == "handoff":
            examples.setdefault(label, node)

    def step(node, xp):
        x, o = s.cells(node["x"]), s.cells(node["o"])
        assert xp in s.BOARD-x-o
        answer = engine.advance(node, xp)
        xx, oo = s.cells(answer["x"]), s.cells(answer["o"])
        assert xx == x | {xp} and not s.v.won(xx)
        q = answer["reply"]
        if answer["kind"] == "DRAW":
            assert q is None and oo == o and xx | oo == s.BOARD
            assert not s.v.won(oo)
        else:
            assert type(q) is int and q in s.BOARD-xx-o and oo == o | {q}
            assert len(xx) == len(oo)
            assert s.v.won(oo) == (answer["kind"] == "OWIN")
        counts["actual_calls"] += 1
        counts["actual_O"+str(len(oo))] += 1
        digest.update(json.dumps([sorted(xx), sorted(oo), q, answer["kind"]],
                                 separators=(",", ":")).encode())
        return answer

    for x6 in d.initial_x6():
        root = engine.start(x6)
        assert root == {"kind": "seventh", "reply": 31,
                        "x": sorted(x6), "o": sorted(s.BEFORE)}
        assert 31 in s.BOARD-x6-d.O5 and s.BEFORE == d.O5 | {31}
        counts["initial_quiet_X6"] += 1
        for xp in sorted(s.BOARD-x6-s.BEFORE):
            node = step(root, xp)
            x = x6 | {xp}
            index = d.index_of(x)
            assert index not in d.EXCLUDED and len(node["o"]) == 7
            first = not arrivals[index]
            arrivals[index] += 1
            assert arrivals[index] <= 3
            counts["actual_X6_X7_histories"] += 1
            token = sources.tokens[index]
            if token:
                raw_o, axis, masks = sources.rows[token-1]
                q, = frozenset(raw_o)-s.BEFORE
                assert node["reply"] == q and node["o"] == raw_o
                if node["kind"] != "OWIN":
                    assert node["kind"] == "handoff" and node["certificate"] == [axis, masks]
                    remember("direct"+str(index % 2), node)
                if first:
                    counts["unique_direct_X7"] += 1
                continue
            record = sources.late[index]
            assert node["kind"] == "book" and node["reply"] == record["reply"]
            assert node["policy"] == {
                "mode": "book", "remaining": 1, "x": sorted(x),
                "o": sorted(s.BEFORE | {record["reply"]}), "node": record["node"]}
            if not first:
                continue
            counts["unique_book_X7"] += 1
            o7 = s.cells(node["o"])
            for x8 in sorted(s.BOARD-x-o7):
                child = step(node, x8)
                q8, certificate = record["node"]["book"][str(x8)]
                assert child["reply"] == q8 and child["x"] == sorted(x | {x8})
                assert child["o"] == sorted(o7 | {q8}) and len(child["o"]) == 8
                assert child["kind"] in ("handoff", "OWIN")
                if child["kind"] == "handoff":
                    assert child["certificate"] == certificate
                    remember("book"+str(index % 2), child)
                counts["actual_book_responses"] += 1
        if time.monotonic()-last >= 10:
            print(json.dumps({"phase": "actual", "initial_starts": counts["initial_quiet_X6"],
                              "calls": counts["actual_calls"],
                              "seconds": time.monotonic()-started}), flush=True)
            last = time.monotonic()

    assert counts["initial_quiet_X6"] == 6551
    assert counts["actual_X6_X7_histories"] == 740263
    assert Counter(arrivals) == {0: 1, 2: 449, 3: 246455}
    assert {i for i, n in enumerate(arrivals) if not n} == d.EXCLUDED
    assert counts["unique_direct_X7"] == sum(bool(token) for token in sources.tokens)
    assert counts["unique_book_X7"] == len(sources.late)
    assert counts["unique_direct_X7"]+counts["unique_book_X7"] == d.REQUIRED
    assert counts["actual_book_responses"] == 111*len(sources.late)
    assert counts["actual_calls"] == 740263+111*len(sources.late)
    finite_counts = dict(counts)
    finite_digest = digest.hexdigest()

    # The pure-defense theorem covers every future move. These complete
    # sample plays exercise the permanent-policy interface only.
    for label, initial in sorted(examples.items()):
        for selector in range(2):
            node = initial
            turns = 0
            while node["kind"] == "handoff":
                x, o = s.cells(node["x"]), s.cells(node["o"])
                empty = s.BOARD-x-o
                assert empty
                threats = {next(iter(line-o)) for line in d.LINES
                           if not line & x and len(line & o) == 4}
                choices = sorted(threats if threats else empty)
                xp = choices[0] if selector == 0 else choices[(sum(x)+3*sum(o)) % len(choices)]
                node = step(node, xp)
                counts["sample_permanent_replies"] += 1
                turns += 1
                assert turns <= 63
            assert node["kind"] in ("OWIN", "DRAW")
            counts["sample_complete_plays"] += 1
            counts["sample_terminal_"+node["kind"]] += 1

    sources.pin_check()
    assert resource.getrusage(resource.RUSAGE_SELF).ru_maxrss <= 240*1024
    return {
        "format": "BROAD-TAKE31-ACTUAL-VERIFIED-V1", "complete": True,
        "initial_quiet_X6": 6551, "actual_X6_X7_histories": 740263,
        "unique_X7_states": d.REQUIRED, "excluded_X_win_index": d.EXCLUDED_INDEX,
        "predecessor_multiplicities": {"2": 449, "3": 246455},
        "maximum_finite_handoff_round": 8, "finite_counts": finite_counts,
        "counts_including_sample_play": dict(counts),
        "arrivals_sha256": hashlib.sha256(arrivals).hexdigest(),
        "finite_binding_sha256": finite_digest,
        "complete_sample_binding_sha256": digest.hexdigest(),
        "all_pre_handoff_moves_executed": True,
        "all_future_play_histories_executed": False,
        "permanent_continuation_uses_pure_defense_theorem": True}
