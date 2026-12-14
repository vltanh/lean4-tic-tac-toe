"""Fresh direct-core proof and every unique actual one-response callback.

The direct core is replayed independently. Every pending seven-X root has
all111 legal next moves. Histories ending at the same eight-X occupied set
share a deterministic selector depending only on that set; one actual
callback per such set is freshly replayed, and every ordering is bound.
"""
if not __debug__:
    raise RuntimeError("Assertions required")

from array import array
import json
from pathlib import Path
import resource
import struct
import subprocess
import sys
import tempfile
import time

if __package__:
    from . import source as s
else:
    import source as s


def globals_snapshot():
    v = s.proof.v
    runtime = sys.modules[s.proof.bounded_runtime.__module__]
    return (v.defender, runtime.four.defender, runtime.replay.defender,
        s.proof.lift_response.defender, s.proof.response.defender,
        s.proof.lift_response.setup, s.proof.response.setup,
        v.local_setup, v.cache, v.verified_nodes,
        v.nodes, v.terminals, v.max_round, resource.getrlimit(resource.RLIMIT_AS))


def restored(before):
    after = globals_snapshot()
    assert all(before[i] is after[i] for i in range(10))
    assert before[10:] == after[10:]


def normalized(data):
    rows = [f"4 7 {len(data['pure_supports'])}", " ".join(map(str, sorted(s.BASE))),
            " ".join(map(str, sorted(s.O7)))]
    rows += [" ".join(map(str, [axis, *masks])) for axis, masks in data["pure_supports"]]
    return "\n".join(rows)+"\n"


def verify():
    started = time.monotonic()
    inputs = s.proof_inputs()
    data, core, later, flags, geometry = s.load()
    family = object.__new__(s.Family)
    family._install(data, core, later, flags, geometry)
    first = {}
    for index, token in enumerate(core):
        if token and token not in first:
            first[token] = index
    assert set(first) == set(range(1, len(data["pure_supports"])+1))
    v = s.proof.v
    last = time.monotonic()
    before = globals_snapshot()
    with s.bounded_runtime():
        for done, (token, index) in enumerate(first.items(), 1):
            x = s.decode(s.GHOST, index)
            assert not flags[index] and not v.won(x)
            assert s.parent_index(x) == index
            v.check_cert(x, s.O7, data["pure_supports"][token-1])
            if time.monotonic()-last >= 10:
                print(json.dumps({"phase": "fresh_core_originals", "checked": done,
                    "required": len(first), "seconds": time.monotonic()-started}), flush=True)
                last = time.monotonic()
        for pos, quartet in enumerate(data["hard_quartet_indices"]):
            x = s.decode_quartet(quartet)
            assert s.quartet_index(x) == quartet and not v.won(x)
            q, axis, masks = data["h8_supports"][later[pos]-1]
            assert q in s.BOARD-x-s.O7
            v.check_cert(x, s.O7 | {q}, [axis, masks])
    restored(before)
    print(json.dumps({"phase": "all_originals_replayed", "pure_originals": len(first),
        "literal_H8_positions": len(later), "seconds": time.monotonic()-started}), flush=True)

    with tempfile.TemporaryDirectory(prefix="broad41-mixed-") as temporary:
        directory = Path(temporary)
        checker = directory/"check"
        subprocess.run(["g++", "-std=c++20", "-O3", "-DNDEBUG", str(s.HERE/"core_check.cpp"),
                        "-o", str(checker)], check=True)
        text_input, hard_input, choice_path = (directory/name for name in ("input.txt", "hard.txt", "choices.bin"))
        text_input.write_text(normalized(data))
        hard_input.write_text(str(len(data["hard_quartet_indices"]))+"\n"+
                              "\n".join(map(str, data["hard_quartet_indices"]))+"\n")
        result = subprocess.run([str(checker), str(text_input), str(s.HERE/"core.coverage"),
                                 str(hard_input), str(choice_path)], check=True, text=True,
                                stdout=subprocess.PIPE, stderr=subprocess.PIPE)
        native = json.loads(result.stdout)
        assert native["direct_core_complete"] is True and native["binding_geometry_complete"] is True
        assert native["safe_positions"] == s.REQUIRED and native["used_originals"] == len(first)
        assert native["excluded"] == [[i, reason] for i, reason in enumerate(flags) if reason]
        assert native["extension_roots"] == len(data["extension_indices"])
        assert native["fresh_actual_matchings"] == sum(bool(t) for t in core)
        assert native["direct_pure_positions"]+native["extension_roots"] == s.REQUIRED
        assert native["no_projected_seed_used"] is True
        required_callbacks = native["unique_X8_callbacks"]
        assert choice_path.stat().st_size == 12*required_callbacks
        print(json.dumps({"phase": "native_core_and_geometry_passed",
            "fresh_core_matchings": native["fresh_actual_matchings"],
            "unique_actual_callbacks": required_callbacks,
            "ordered_bindings": native["ordered_X8_bindings"],
            "seconds": time.monotonic()-started}), flush=True)

        seen = bytearray(s.QUARTETS)
        arrivals = array("I", [0])*s.TOTAL
        actual_callbacks = projected = literals = ordered = 0
        used_hard = set()
        # Raw records are streamed; no table of hundreds of thousands of
        # Python tuples or saved local-game answers is loaded.
        before = globals_snapshot()
        with s.bounded_runtime(), choice_path.open("rb") as choices:
            for _ in range(required_callbacks):
                raw = choices.read(12)
                assert len(raw) == 12
                quartet, native_seed, representative = struct.unpack("<III", raw)
                assert 0 <= quartet < s.QUARTETS and not seen[quartet]
                seen[quartet] = 1
                xx = s.decode_quartet(quartet)
                assert s.quartet_index(xx) == quartet and not v.won(xx)
                predecessors = []
                for removed in xx-s.BASE:
                    parent_x = xx-{removed}
                    index = s.parent_index(parent_x)
                    if not flags[index] and not core[index]:
                        policy = family.policy(parent_x)
                        assert policy == {"mode": "projection", "x": sorted(parent_x), "o": sorted(s.O7)}
                        arrivals[index] += 1
                        predecessors.append((index, removed, parent_x))
                assert predecessors and representative == min(p[0] for p in predecessors)
                ordered += len(predecessors)
                kind, seed, removed, token = family.selection(xx)
                if kind == "core":
                    assert seed == native_seed and core[seed] == token and not flags[seed]
                    assert s.decode(s.GHOST, seed) == xx-{removed}
                    projected += 1
                else:
                    assert native_seed == 0xffffffff and seed == quartet
                    assert quartet in family.hard
                    used_hard.add(quartet)
                    literals += 1
                _, xp, x = next(row for row in predecessors if row[0] == representative)
                reply, terminal = family.step(family.policy(x), xp)
                assert type(reply) is int and reply in s.BOARD-xx-s.O7
                assert terminal["mode"] == "pure"
                assert terminal["x"] == sorted(xx) and terminal["o"] == sorted(s.O7 | {reply})
                assert isinstance(terminal["certificate"], list)
                s.certificate(*terminal["certificate"])
                # step has freshly checked this actual terminal via the
                # public pure response, or directly for a literal H8 leaf.
                # The same selector and final sets apply to every listed
                # predecessor; no original X move is added twice.
                assert all(xx == parent_x | {added} and added in s.BOARD-parent_x-s.O7
                           for _, added, parent_x in predecessors)
                actual_callbacks += 1
                if time.monotonic()-last >= 10:
                    print(json.dumps({"phase": "fresh_unique_callbacks", "checked": actual_callbacks,
                        "required": required_callbacks, "ordered_bindings": ordered,
                        "seconds": time.monotonic()-started,
                        "peak_rss_kib": resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}), flush=True)
                    last = time.monotonic()
            assert choices.read(1) == b""
        restored(before)
        assert actual_callbacks == required_callbacks
        assert projected == native["projected_unique_quartets"]
        assert literals == native["literal_unique_quartets"] == len(later)
        assert used_hard == set(data["hard_quartet_indices"])
        assert ordered == native["ordered_X8_bindings"] == 111*len(data["extension_indices"])
        assert all(arrivals[i] == (111 if not flags[i] and not core[i] else 0) for i in range(s.TOTAL))

    accepted = rejected = pure_bindings = projection_bindings = 0
    for index, token in enumerate(core):
        x = s.decode(s.GHOST, index)
        assert s.parent_index(x) == index
        if flags[index]:
            try:
                family.policy(x)
            except ValueError:
                rejected += 1
            else:
                raise AssertionError("Excluded state accepted")
        else:
            policy = family.policy(x)
            assert policy["x"] == sorted(x) and policy["o"] == sorted(s.O7)
            accepted += 1
            if token:
                assert policy["mode"] == "pure" and policy["certificate"] == data["pure_supports"][token-1]
                pure_bindings += 1
            else:
                assert policy["mode"] == "projection"
                projection_bindings += 1
    assert accepted == s.REQUIRED and rejected == 726
    assert pure_bindings == native["direct_pure_positions"]
    assert projection_bindings == native["extension_roots"]
    assert s.proof_inputs() == inputs
    report = {"format": "BROAD41-MIXED-VERIFIED-V1", "complete": True,
        "scope": "Equal-turn X7/O7 with fixed X={0,1,41,91}; exact wins/fours/forks excluded",
        "source_positions": s.REQUIRED, "raw_positions": s.TOTAL,
        "exclusion_counts": {k: value for k, value in geometry["counts"].items() if k != "safe"},
        "direct_pure_positions": pure_bindings, "one_response_positions": projection_bindings,
        "original_pure_allocations": len(first), "original_H8_allocations": len(data["h8_supports"]),
        "all_core_originals_freshly_replayed": True, "all_H8_originals_freshly_replayed": True,
        "fresh_direct_core_matchings": native["fresh_actual_matchings"],
        "unique_actual_X8_callbacks": actual_callbacks, "projected_callbacks": projected,
        "literal_H8_callbacks": literals, "ordered_actual_X8_bindings": ordered,
        "all_unique_quartet_callbacks_freshly_replayed": True,
        "every_extension_parent_has_all_111_children": True,
        "selector_depends_only_on_actual_X8_and_fixed_O7": True,
        "no_projected_source_used_as_seed": True, "pure_terminal_certificates_only": True,
        "maximum_source_round": 8, "prior_source_theorem_used": False,
        "discovery_imported": False, "no_earlier_controller_claim": True,
        "actual_policy_bindings": accepted, "excluded_policy_rejections": rejected,
        "native_replay": native, "verifier_state_and_AS_restored": True, "proof_inputs": inputs}
    path = s.HERE/"verified.json"
    raw = json.dumps(report, sort_keys=True, indent=2)+"\n"
    if path.exists():
        assert path.read_text() == raw
    else:
        temporary = path.with_name("verified.next.json")
        temporary.write_text(raw)
        temporary.replace(path)
    s.Family()
    print(json.dumps({"complete": True, "source_positions": s.REQUIRED,
        "unique_actual_X8_callbacks": actual_callbacks, "maximum_source_round": 8,
        "seconds": time.monotonic()-started,
        "peak_rss_kib": resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
        "verified": s.meta(path)}), flush=True)
    return report


if __name__ == "__main__":
    verify()
