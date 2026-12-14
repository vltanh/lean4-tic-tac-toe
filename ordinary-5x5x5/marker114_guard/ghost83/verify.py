"""Fresh, complete local-game and actual-matching replay; no discovery imports."""
if not __debug__:
    raise RuntimeError("Assertions required")

from collections import Counter
import json
import resource
import time

from source import HERE, BASE, O7, VARIABLES, PAIRS, EXCLUDED, proof, proof_inputs, load, meta, Family


def verify():
    started = time.monotonic()
    inputs = proof_inputs()
    table, coverage = load()
    lines = proof.lines()
    excluded, reasons = set(), Counter()
    for i, pair in enumerate(PAIRS):
        x = BASE | set(pair)
        assert len(x) == len(O7) == 7 and not x & O7 and not proof.v.won(O7)
        reason = "X_win" if proof.v.won(x) else "current_four" if proof.holes(x, O7, lines) else "quiet_fork" if proof.fork(x, O7, lines) else None
        if reason:
            excluded.add(i); reasons[reason] += 1
    assert excluded == set(EXCLUDED) and reasons == {"current_four": 6}
    v = proof.v
    before = (v.defender, v.nodes, v.terminals, v.max_round, v.cache, v.verified_nodes,
              resource.getrlimit(resource.RLIMIT_AS))
    used = set()
    calls = 0
    last = time.monotonic()
    with proof.source_runtime():
        for i, pair in enumerate(PAIRS):
            if i in excluded:
                assert coverage[i] == 0
                continue
            token = coverage[i]
            assert 1 <= token <= len(table["supports"])
            x = BASE | set(pair)
            # Every call reruns actual crossing matching. Only completed local
            # games are cached inside this fresh run.
            v.check_cert(x, O7, table["supports"][token-1])
            used.add(token); calls += 1
            if time.monotonic()-last >= 10:
                print(json.dumps({"fresh_positions": calls, "required": 6322,
                                  "used_originals": len(used), "seconds": time.monotonic()-started}), flush=True)
                last = time.monotonic()
    after = (v.defender, v.nodes, v.terminals, v.max_round, v.cache, v.verified_nodes,
             resource.getrlimit(resource.RLIMIT_AS))
    assert before[0] is after[0] and before[1:4] == after[1:4]
    assert before[4] is after[4] and before[5] is after[5] and before[6] == after[6]
    assert calls == 6322 and used == set(range(1, len(table["supports"])+1))
    assert proof_inputs() == inputs
    # Exercise the same lookup method before committing a completed receipt.
    # Default user construction remains fail-closed until that receipt exists.
    family = object.__new__(Family)
    family.table, family.coverage = table, coverage
    family.rank = {p: i for i, p in enumerate(VARIABLES)}
    for i, pair in enumerate(PAIRS):
        x = BASE | set(pair)
        if i in excluded:
            try:
                family.lookup(x)
            except ValueError:
                pass
            else:
                raise AssertionError("Excluded source position accepted")
        else:
            assert family.lookup(x) == table["supports"][coverage[i]-1]
    report = {"format": "RECOVERED-GHOST83-FIBER114-VERIFIED-V1", "complete": True,
              "scope": "Equal-turn X7/O7 containing {0,1,83,91,114}, excluding exactly six current-four states",
              "source_positions": calls, "raw_positions": 6328, "exact_exclusions": dict(reasons),
              "original_allocations": len(used), "fresh_actual_matchings": calls,
              "fresh_local_games": True, "prior_source_theorem_used": False,
              "maximum_source_round": 7, "pure_certificates_only": True,
              "actual_adapter_bindings": 6322, "excluded_adapter_rejections": 6,
              "no_earlier_controller_claim": True, "verifier_state_and_AS_restored": True,
              "proof_inputs": inputs}
    target = HERE / "verified.json"
    raw = json.dumps(report, sort_keys=True, indent=2) + "\n"
    if target.exists():
        assert target.read_text() == raw
    else:
        temporary = target.with_suffix(".next.json")
        temporary.write_text(raw); temporary.replace(target)
    Family()
    print(json.dumps({"complete": True, "positions": calls, "original_allocations": len(used),
                      "seconds": time.monotonic()-started,
                      "peak_rss_kib": resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
                      "verified": meta(target)}), flush=True)
    return report


if __name__ == "__main__":
    verify()
