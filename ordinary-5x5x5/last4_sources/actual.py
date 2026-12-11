"""Bind every actual H6/H7 history and every H8 book response."""
if not __debug__:
    raise RuntimeError("Assertions required.")
from collections import Counter
import gc
import hashlib
import json
import time
if __package__:
    from . import source as s
else:
    import source as s

def verify(family):
    f = family.frame
    counts,examples = Counter(),{}
    arrivals = bytearray(s.d.TOTAL)
    digest = hashlib.sha256()
    last = time.monotonic()

    def step(policy,xp,record=True):
        x,o = s.cells(policy["x"]),s.cells(policy["o"])
        q,child = family.step(policy,xp)
        xx,oo = s.cells(child["x"]),s.cells(child["o"])
        assert xx == x | {xp} and not xx & oo and not s.v.won(set(xx))
        if q is None:
            assert child["mode"] == "DRAW" and oo == o and xx | oo == s.BOARD
            assert len(xx) == 63 and len(oo) == 62
        else:
            assert type(q) is int and q in s.BOARD-xx-o
            assert oo == o | {q} and len(xx) == len(oo)
        if record:
            counts["actual_calls"] += 1
            digest.update(json.dumps([policy["x"],policy["o"],xp,q,child],
                                      sort_keys=True,separators=(",",":")).encode())
        return q,child

    for x6 in f.initial_x6():
        root = family.start(x6)
        assert root == {"mode":"dispatch","remaining":2,"ghost":f.ghost,
                        "x":sorted(x6),"o":sorted(f.before)}
        counts["initial_quiet_X6"] += 1
        for xp in sorted(s.BOARD-x6-f.before):
            q,node = step(root,xp)
            x = x6 | {xp}
            index = f.index_of(x)
            first = not arrivals[index]
            arrivals[index] += 1
            assert arrivals[index] <= 3
            counts["actual_X6_X7_histories"] += 1
            assert q == next(iter(s.cells(node["o"])-f.before))
            token = family.tokens[index]
            if token:
                raw_o,axis,masks = family.rows[token-1]
                assert node == s.pure_policy(x,raw_o,[axis,masks])
                if first:
                    counts["unique_direct_X7"] += 1
                    examples.setdefault("direct"+str(index%2),node)
            else:
                record = family.late[index]
                assert node == {"mode":"book","remaining":1,"ghost":f.ghost,
                                "x":sorted(x),"o":sorted(f.before | {record["reply"]}),
                                "node":record["node"]}
                if first:
                    counts["unique_book_X7"] += 1
                    for x8 in sorted(s.BOARD-x-s.cells(node["o"])):
                        q8,child = step(node,x8)
                        expected_q,cert = record["node"]["book"][str(x8)]
                        assert q8 == expected_q
                        assert child == s.pure_policy(x | {x8},s.cells(node["o"]) | {q8},cert)
                        counts["actual_book_responses"] += 1
                        examples.setdefault("book"+str(index%2),child)
        if time.monotonic()-last >= 15:
            gc.collect()
            print(json.dumps({"phase":"actual_bindings","ghost":f.ghost,
                              "starts":counts["initial_quiet_X6"],
                              "calls":counts["actual_calls"]}),flush=True)
            last = time.monotonic()
    assert counts["initial_quiet_X6"] == 6555
    assert counts["actual_X6_X7_histories"] == 740715
    assert Counter(arrivals) == {3:s.d.TOTAL}
    assert counts["unique_direct_X7"] == s.d.QUIET
    assert counts["unique_book_X7"] == s.d.FORCED
    assert counts["actual_book_responses"] == 6216
    assert counts["actual_calls"] == 746931
    finite_counts,finite_digest = dict(counts),digest.hexdigest()
    for _,initial in sorted(examples.items()):
        for selector in range(2):
            policy = initial
            while policy["mode"] != "DRAW":
                x,o = s.cells(policy["x"]),s.cells(policy["o"])
                legal = sorted(s.BOARD-x-o)
                xp = legal[0] if selector == 0 else legal[(sum(x)+3*sum(o))%len(legal)]
                _,policy = step(policy,xp,False)
                counts["sample_pure_replies"] += 1
            counts["sample_full_board_plays"] += 1
    family.pin_check()
    return {"format":"LAST4-PRIMARY-ACTUAL-VERIFIED-V1","complete":True,
            "ghost":f.ghost,"initial_quiet_X6":6555,"actual_X6_X7_histories":740715,
            "unique_X7_states":s.d.TOTAL,"predecessors_per_X7":3,
            "finite_counts":finite_counts,"sample_counts":dict(counts),
            "arrivals_sha256":hashlib.sha256(arrivals).hexdigest(),
            "finite_binding_sha256":finite_digest,
            "all_pre_handoff_moves_executed":True,
            "all_future_histories_executed":False,
            "permanent_continuation_uses_pure_defense_theorem":True,
            "virtual_O_wins_do_not_terminate_source":True}
