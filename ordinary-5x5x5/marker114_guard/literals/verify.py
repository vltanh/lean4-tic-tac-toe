"""Fresh finite-source replay; no discovery code or prior source receipt."""
if not __debug__:
    raise RuntimeError("Assertions required")

from collections import Counter
import json
import resource
import time

if __package__:
    from . import source as s
else:
    import source as s


def verify():
    started = time.monotonic()
    inputs = s.proof_inputs()
    data, rows = s.load()
    v, p = s.proof.v, s.proof
    before = (v.defender, v.cache, v.verified_nodes, v.nodes, v.terminals, v.max_round,
              resource.getrlimit(resource.RLIMIT_AS))
    counts, allocations = Counter(), set()
    maximum = 7
    with p.source_runtime():
        def check(x, o, cert):
            assert len(x) == len(o) and not x & o and not v.won(x)
            s.flat(cert)  # Explicitly reject ordinary OWIN leaves in shadows.
            v.check_cert(x, o, cert)
            counts["fresh_actual_matchings"] += 1
            allocations.add((tuple(sorted(o)), cert[0], tuple(cert[1])))

        for group in ("selected104", "small", "owns31"):
            for x, row in rows[group].items():
                policy = row if group == "selected104" else row["policy"]
                o = frozenset(policy["o"])
                if policy["mode"] == "pure":
                    check(x, o, policy["certificate"])
                    counts["direct_pure_entries"] += 1
                else:
                    maximum = 8
                    counts["one_response_books"] += 1
                    entries = v.indexed_book(policy["node"]["book"])
                    assert len(entries) == 111 and set(entries) == s.BOARD-x-o
                    for xp, (q, cert) in entries.items():
                        xx = x | {xp}
                        hs = p.holes(xx, o, p.lines())
                        assert len(hs) <= 1 and (not hs or hs == {q})
                        check(xx, o | {q}, cert)
                        counts["actual_book_replies"] += 1
                counts["source_entries"] += 1
            print(json.dumps({"group": group, "source_entries": counts["source_entries"],
                              "fresh_actual_matchings": counts["fresh_actual_matchings"],
                              "seconds": time.monotonic()-started}), flush=True)
    after = (v.defender, v.cache, v.verified_nodes, v.nodes, v.terminals, v.max_round,
             resource.getrlimit(resource.RLIMIT_AS))
    assert all(before[i] is after[i] for i in range(3)) and before[3:] == after[3:]
    assert counts["source_entries"] == 244
    assert counts["direct_pure_entries"] + counts["one_response_books"] == 244
    assert counts["actual_book_replies"] == 111*counts["one_response_books"]
    assert counts["fresh_actual_matchings"] == counts["direct_pure_entries"] + counts["actual_book_replies"]
    # Exercise all exact public lookups before publishing the completed receipt.
    family = object.__new__(s.Family)
    family.data, family.rows = data, rows
    bindings = 0
    for x, policy in rows["selected104"].items():
        assert family.selected104(x) == policy
        bindings += 1
    for name, method in (("small", family.small_reply), ("owns31", family.owns31_reply)):
        for x, row in rows[name].items():
            assert method(x) == (row["reply"], row["policy"])
            bindings += 1
    assert bindings == 244 and s.proof_inputs() == inputs
    report = {"format": "MARKER114-FINITE-SOURCES-VERIFIED-V1", "complete": True,
              "domain_counts": {"selected104": 6, "small": 125, "owns31": 113},
              **dict(counts), "original_allocations": len(allocations),
              "fresh_local_games": True, "pure_terminal_certificates_only": True,
              "maximum_initial_handoff_round": maximum, "actual_adapter_bindings": bindings,
              "prior_source_theorem_used": False, "discovery_imported": False,
              "no_earlier_controller_claim": True, "verifier_state_and_AS_restored": True,
              "proof_inputs": inputs}
    target = s.HERE/"verified.json"
    raw = json.dumps(report, sort_keys=True, indent=2)+"\n"
    if target.exists():
        assert target.read_text() == raw
    else:
        temporary = target.with_suffix(".next.json")
        temporary.write_text(raw); temporary.replace(target)
    s.Family()
    print(json.dumps({"complete": True, "source_entries": 244,
                      "fresh_actual_matchings": counts["fresh_actual_matchings"],
                      "seconds": time.monotonic()-started,
                      "peak_rss_kib": resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
                      "verified": s.meta(target)}), flush=True)
    return report


if __name__ == "__main__":
    verify()
