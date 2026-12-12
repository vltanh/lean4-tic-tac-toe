#!/usr/bin/env python3
"""Fresh-lease midpoint extension with recoverable original-only reconstruction."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
from contextlib import contextmanager
import fcntl
import hashlib
import json
from pathlib import Path
import signal
import sys
import time
import boundary as b
import geometry as g

class BudgetStop(Exception):
    pass

class RequestedStop(Exception):
    pass

@contextmanager
def protected():
    signals = {signal.SIGALRM, signal.SIGTERM, signal.SIGINT}
    old = signal.pthread_sigmask(signal.SIG_BLOCK, signals)
    try:
        yield
    finally:
        signal.pthread_sigmask(signal.SIG_SETMASK, old)

@contextmanager
def deadline(seconds):
    assert 0 < seconds <= 1800
    old_handler = signal.getsignal(signal.SIGALRM)
    old_timer = signal.getitimer(signal.ITIMER_REAL)
    assert old_timer == (0.0, 0.0)
    def stop(*_):
        raise BudgetStop()
    signal.signal(signal.SIGALRM, stop)
    signal.setitimer(signal.ITIMER_REAL, seconds)
    try:
        yield
    finally:
        signal.setitimer(signal.ITIMER_REAL, 0)
        signal.signal(signal.SIGALRM, old_handler)

def append(path, record):
    raw = b.encoded(record)
    with protected():
        with Path(path).open("ab", buffering=0) as stream:
            assert stream.write(raw) == len(raw)
            import os
            os.fsync(stream.fileno())

def initial_catalog():
    entries = {}
    for index, root in g.ROOTS.items():
        x, o = g.cells(root["x7"]), g.BEFORE | {root["reply"]}
        entries[str(index)] = {"reply": root["reply"], "node":
            {"x": sorted(x), "o": sorted(o), "book": {},
             "unknown": sorted(g.BOARD-x-o)}}
    return {"format": "SHARED33-MIDPOINT-FORCED-CANDIDATES-V1",
            "candidate_only": True, "complete_source": False,
            "base_x": sorted(g.BASE), "before_o6": sorted(g.BEFORE),
            "target_indices": list(g.ROOTS), "direct": {}, "entries": entries}

def seed_records(seed):
    """Check the exact imported shape; these candidates still require actual replay."""
    assert set(seed) == {"format", "candidate_only", "complete_source", "base_x",
                         "before_o6", "target_indices", "direct", "entries",
                         "complete_candidate"}
    assert seed["format"] == "SHARED33-MIDPOINT-FORCED-CANDIDATES-V1"
    assert seed["candidate_only"] is True and seed["complete_source"] is False
    assert type(seed["complete_candidate"]) is bool
    assert seed["base_x"] == sorted(g.BASE) and seed["before_o6"] == sorted(g.BEFORE)
    assert seed["target_indices"] == list(g.ROOTS)
    direct, entries = seed["direct"], seed["entries"]
    assert isinstance(direct, dict) and isinstance(entries, dict)
    expected = {str(i) for i in g.ROOTS}
    assert not set(direct) & set(entries) and set(direct) | set(entries) == expected
    assert len(direct) == b.AUTH["seed"]["direct_H7_roots"]
    assert len(entries) == b.AUTH["seed"]["finite_H7_roots"]
    records = []
    leaves, missing, complete = 0, 0, 0
    for index, root in g.ROOTS.items():
        key = str(index)
        x7, h = g.cells(root["x7"]), root["reply"]
        o7 = g.BEFORE | {h}
        assert g.holes(x7, g.BEFORE) == {h}
        if key in direct:
            value = direct[key]
            assert isinstance(value, list) and len(value) == 2 and value[0] == h
            b.flat(value[1])
            records.append(("direct_H7", index, None, h, value[1], x7, o7))
            continue
        entry = entries[key]
        assert set(entry) == {"reply", "node"} and entry["reply"] == h
        node = entry["node"]
        assert set(node) == {"x", "o", "book", "unknown"}
        assert node["x"] == sorted(x7) and node["o"] == sorted(o7)
        assert isinstance(node["book"], dict) and isinstance(node["unknown"], list)
        legal = g.BOARD-x7-o7
        present = {int(p) for p in node["book"]}
        assert len(legal) == 111 and present <= legal
        assert set(node["book"]) == {str(p) for p in present}
        assert node["unknown"] == sorted(legal-present)
        leaves += len(present)
        missing += len(node["unknown"])
        complete += not node["unknown"]
        for xp in sorted(present):
            value = node["book"][str(xp)]
            assert isinstance(value, list) and len(value) == 2
            q8, cert = value
            x8 = x7 | {xp}
            assert type(q8) is int and q8 in g.BOARD-x8-o7
            assert g.quiet(x8, o7)
            b.flat(cert)
            records.append(("flat_H8", index, xp, q8, cert, x8, o7 | {q8}))
    assert (leaves, missing, complete) == (
        b.AUTH["seed"]["stored_flat_H8_leaves"], b.AUTH["seed"]["unknown_H8_bindings"],
        b.AUTH["seed"]["complete_finite_H7_roots"])
    assert seed["complete_candidate"] == (len(direct)+complete == 56)
    return records

def run(args):
    output = Path(args.output).resolve()
    assert output.is_relative_to(b.HERE/"runs") and output != b.HERE/"runs"
    output.mkdir(parents=True, exist_ok=True)
    lock = (output/"writer.lock").open("a+b")
    fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
    prepared = b.read(b.HERE/"prepared.json")
    assert prepared["format"] == "SHARED33-MIDPOINT-FINITE-PREPARED-V1"
    assert prepared["candidate_only"] is True and prepared["complete_source"] is False
    assert prepared["geometry"] == g.geometry()
    b.check_pins(prepared["inputs"], loaded=False)
    assert b.meta(b.HERE/"originals.json") == b.AUTH["normalized_originals"]
    assert b.meta(b.HERE/"domain.json") == {k: b.AUTH["inputs"]["domain.json"][k]
                                           for k in ("bytes", "sha256")}
    for name, pin in b.AUTH["private_copies"].items():
        assert b.meta(b.HERE/"candidate"/name) == pin
    raw_pool = b.read(b.HERE/"originals.json")
    assert raw_pool["format"] == "SHARED33-MIDPOINT-ORIGINAL-HINTS-V1"
    assert raw_pool["candidate_only"] is True and raw_pool["complete_source"] is False
    assert raw_pool["historical_public_checked_flags_adopted_as_proof"] is False
    assert raw_pool["saved_selectors_or_attempt_history_imported"] is False
    rows = raw_pool["supports"]
    assert len(rows) == b.AUTH["positive_original_records"] == 12353
    assert b.AUTH["candidate_reconstruction_order"] == "reverse_input_original_order"
    assert b.meta(b.HERE/"seed_candidate.json") == {k: b.AUTH["inputs"]["seed_candidate.json"][k]
                                                   for k in ("bytes", "sha256")}
    seed = b.read(b.HERE/"seed_candidate.json")
    inputs = dict(prepared["inputs"])
    inputs.update(b.pins((Path(__file__), b.HERE/"prepared.json")))
    inputs = dict(sorted(inputs.items()))
    b.check_pins(inputs)
    lease = {"format": "SHARED33-MIDPOINT-FINITE-INPUTS-V1",
             "candidate_only": True, "complete_source": False,
             "inputs": inputs, "target_indices": list(g.ROOTS),
             "original_only_reconstruction": True,
             "saved_selectors_imported": False, "native_H7_or_H8_queries": 0,
             "old_lease_imported": False,
             "reconstruction_order": b.AUTH["candidate_reconstruction_order"],
             "seed_candidate": b.meta(b.HERE/"seed_candidate.json")}
    lease_bytes = b.encoded(lease)
    lease_sha = hashlib.sha256(lease_bytes).hexdigest()
    b.exact_write(output/"inputs.json", lease_bytes)

    # All private/public Python and native source bytes were authenticated before import.
    sys.path.insert(0, str(b.HERE/"candidate"))
    import marking as m
    assert m.d.BASE == g.BASE and m.d.BEFORE == g.BEFORE
    assert m.d.TOTAL == 246905 and set(m.d.LINES) == set(g.LINES)
    runtime, v, response = b.public()
    b.check_pins(inputs)
    before = runtime.state()
    started = time.monotonic()
    catalog = initial_catalog()
    journal = output/"positive.jsonl"
    stats = {"original_rows": len(rows), "retained_candidate_rows": 0,
             "fresh_candidate_coverage": None, "direct_checks": 0,
             "shadow_checks": 0, "response_checks": 0, "actual_leaf_checks": 0,
             "replayed_records": 0, "new_records": 0, "rejected_shadow_proposals": 0,
             "rejected_direct_proposals": 0, "fresh_seed_records": 0,
             "seed_revalidation_finished": False}
    status, failure = "running", None

    def actual_check(x, o, certificate):
        b.flat(certificate)
        assert len(x) == len(o) and not x & o and not g.won(x)
        v.check_cert(set(x), set(o), certificate)

    def install(record, *, replay=False):
        assert record["format"] == "SHARED33-MIDPOINT-ACTUAL-POSITIVE-V1"
        assert record["input_lease_sha256"] == lease_sha
        assert record["candidate_only"] is True and record["fresh_public_checked"] is True
        index = record["index"]
        assert type(index) is int and index in g.ROOTS
        root = g.ROOTS[index]
        x7, h = g.cells(root["x7"]), root["reply"]
        o7 = g.BEFORE | {h}
        cert = record["certificate"]
        b.flat(cert)
        key = str(index)
        if record["kind"] == "direct_H7":
            assert record["x"] == sorted(x7) and record["o"] == sorted(o7)
            assert record["reply"] == h and g.holes(x7, g.BEFORE) == {h}
            if replay:
                actual_check(x7, o7, cert)
                stats["direct_checks"] += 1
            value = [h, cert]
            assert key not in catalog["direct"] or catalog["direct"][key] == value
            catalog["direct"][key] = value
            catalog["entries"].pop(key, None)
        else:
            assert record["kind"] == "flat_H8"
            xp, q8 = record["xp"], record["reply"]
            assert type(xp) is int and xp in g.BOARD-x7-o7
            x8 = x7 | {xp}
            assert type(q8) is int and q8 in g.BOARD-x8-o7
            assert record["x"] == sorted(x8) and record["o"] == sorted(o7 | {q8})
            holes = g.holes(x8, o7)
            assert not holes or holes == {q8}
            if replay:
                actual_check(x8, o7 | {q8}, cert)
                stats["actual_leaf_checks"] += 1
            assert key not in catalog["direct"]
            node = catalog["entries"][key]["node"]
            value = [q8, cert]
            old = node["book"].get(str(xp))
            assert old is None or old == value
            node["book"][str(xp)] = value
            node["unknown"] = sorted((g.BOARD-x7-o7)-{int(p) for p in node["book"]})

    def admit(kind, index, reply, certificate, x, o, origin, xp=None):
        record = {"format": "SHARED33-MIDPOINT-ACTUAL-POSITIVE-V1",
                  "input_lease_sha256": lease_sha, "candidate_only": True,
                  "fresh_public_checked": True, "kind": kind, "index": index,
                  "reply": reply, "certificate": certificate,
                  "x": sorted(x), "o": sorted(o), "origin": origin}
        if xp is not None:
            record["xp"] = xp
        # The caller has just performed actual_check. Persistence precedes installation.
        with protected():
            append(journal, record)
            install(record)
            stats["new_records"] += 1

    def save():
        unknown = []
        finite_complete = []
        leaves = 0
        for key, entry in catalog["entries"].items():
            root = g.ROOTS[int(key)]
            x7, o7 = g.cells(root["x7"]), g.BEFORE | {root["reply"]}
            node = entry["node"]
            assert node["x"] == sorted(x7) and node["o"] == sorted(o7)
            legal = g.BOARD-x7-o7
            present = {int(p) for p in node["book"]}
            assert present <= legal
            assert node["unknown"] == sorted(legal-present)
            leaves += len(present)
            if not node["unknown"]:
                assert len(present) == 111
                finite_complete.append(int(key))
            for xp in node["unknown"]:
                unknown.append({"index": int(key), "xp": xp,
                                "x8": sorted(x7 | {xp}), "before_o7": sorted(o7)})
        complete = len(catalog["direct"])+len(finite_complete)
        assert complete <= 56
        catalog["complete_candidate"] = complete == 56
        report = {"format": "SHARED33-MIDPOINT-FINITE-REPORT-V1",
                  "candidate_only": True, "complete_source": False,
                  "status": status, "failure": failure, "input_lease_sha256": lease_sha,
                  "target_roots": 56, "complete_candidate_roots": complete,
                  "direct_H7_roots": len(catalog["direct"]),
                  "complete_finite_H7_roots": len(finite_complete),
                  "finite_root_indices": sorted(finite_complete),
                  "stored_flat_H8_leaves": leaves, "unknown_H8_bindings": len(unknown),
                  "maximum_stored_policy_depth": 1 if leaves else 0,
                  "elapsed_seconds": round(time.monotonic()-started, 6),
                  "statistics": dict(stats), "native_H7_or_H8_queries": 0,
                  "original_candidate_validity_adopted": False,
                  "reconstruction_order": b.AUTH["candidate_reconstruction_order"],
                  "seed_candidate": b.meta(b.HERE/"seed_candidate.json"),
                  "old_lease_or_selectors_imported": False,
                  "quiet_tail": b.meta(output/"quiet_tail.json") if (output/"quiet_tail.json").is_file() else None,
                  "reconstruction_manifest": b.meta(output/"reconstruction_manifest.json")
                      if (output/"reconstruction_manifest.json").is_file() else None,
                  "every_saved_actual_certificate_checked_in_this_process": True}
        with protected():
            b.atomic(output/"candidate.json", catalog)
            b.atomic(output/"missing.json", unknown)
            b.atomic(output/"report.json", report)
        return report

    old_signals = {s: signal.getsignal(s) for s in (signal.SIGTERM, signal.SIGINT)}
    def requested(*_):
        raise RequestedStop()
    for sig in old_signals:
        signal.signal(sig, requested)
    try:
        with runtime.bounded_runtime():
            # Compilation and independent native/Python geometry precede the bounded pass.
            with m.Coverage() as coverage:
                assert tuple(coverage.flags.count(i) for i in range(4)) == (246849, 0, 56, 0)
                assert {i for i, flag in enumerate(coverage.flags) if flag == 2} == set(g.ROOTS)
                with deadline(args.seconds):
                    # Only original order changes; no saved selector or validity is adopted.
                    supports = coverage.reconstruct(reversed(rows), fresh=False)
                    assert coverage.next_token == len(supports)+1
                    stats["retained_candidate_rows"] = len(supports)
                    values, covered = coverage.copy()
                    assert coverage.statistics["probes"] == len(rows)
                    quiet_indices = [i for i, (token, flag) in enumerate(zip(values, coverage.flags))
                                     if not token and flag == 0]
                    four_indices = [i for i, (token, flag) in enumerate(zip(values, coverage.flags))
                                    if not token and flag == 2]
                    assert len(quiet_indices) <= b.AUTH["expected_maximum_quiet_gaps"] == 15
                    assert set(four_indices) <= set(g.ROOTS)
                    assert covered+len(quiet_indices)+len(four_indices) == 246905
                    coverage_raw = m.little_endian(values)
                    classification_raw = bytes(coverage.flags)
                    assert len(coverage_raw) == 4*246905
                    assert len(classification_raw) == 246905
                    table = {
                        "format": "SHARED33-MIDPOINT-RECONSTRUCTED-CANDIDATES-V1",
                        "candidate_only": True, "complete_source": False,
                        "input_lease_sha256": lease_sha,
                        "normalized_originals": b.AUTH["normalized_originals"],
                        "frame": m.d.frame(),
                        "original_rows": len(rows), "retained_rows": len(supports),
                        "covered_candidates": covered,
                        "reconstruction_order": b.AUTH["candidate_reconstruction_order"],
                        "fresh_original_only_reconstruction": True,
                        "saved_selectors_imported": False,
                        "selector_encoding": "uint32-little-endian",
                        "selector_tokens": "zero_uncovered_one_based_support_index",
                        "every_original_local_game_replayed": False,
                        "all_actual_certificate_matches_replayed": False,
                        "source_validity_adopted": False,
                        "supports": supports}
                    archive = {
                        "reconstruction_table.json": b.encoded(table),
                        "reconstruction.coverage": coverage_raw,
                        "reconstruction.classification": classification_raw}
                    reconstruction = {
                        "format": "SHARED33-MIDPOINT-RECONSTRUCTION-MANIFEST-V1",
                        "candidate_only": True, "complete_source": False,
                        "input_lease_sha256": lease_sha,
                        "normalized_originals": b.AUTH["normalized_originals"],
                        "files": {name: b.meta_bytes(raw) for name, raw in archive.items()},
                        "raw_H7_positions": 246905,
                        "covered_candidates": covered,
                        "quiet_gap_count": len(quiet_indices),
                        "four_gap_count": len(four_indices),
                        "retained_originals": len(supports),
                        "fresh_original_only_reconstruction": True,
                        "full_source_gate_still_required": True,
                        "selectors_adopted_as_proof": False}
                    with protected():
                        # Identical-lease resumes must reconstruct identical bytes.
                        for name, raw in archive.items():
                            b.exact_write(output/name, raw)
                        b.exact_write(output/"reconstruction_manifest.json", b.encoded(reconstruction))
                    del archive, coverage_raw, classification_raw, table
                    quiet_tasks = []
                    for index in quiet_indices:
                        x7 = m.d.decode(index)
                        assert g.index_of(x7) == index and g.quiet(x7, g.BEFORE)
                        quiet_tasks.append({"index": index, "x7": sorted(x7),
                                            "before_o6": sorted(g.BEFORE), "kind": "quiet"})
                    quiet_tail = {
                        "format": "SHARED33-MIDPOINT-QUIET-TAIL-CANDIDATES-V1",
                        "candidate_only": True, "complete_source": False,
                        "input_lease_sha256": lease_sha,
                        "normalized_originals": b.AUTH["normalized_originals"],
                        "original_rows": len(rows), "retained_rows": len(supports),
                        "raw_H7_positions": 246905, "covered_candidates": covered,
                        "fresh_original_only_reconstruction": True,
                        "saved_selectors_imported": False,
                        "reconstruction_order": b.AUTH["candidate_reconstruction_order"],
                        "reconstruction_manifest": b.meta(output/"reconstruction_manifest.json"),
                        "quiet_gap_count": len(quiet_indices), "quiet_gap_indices": quiet_indices,
                        "tasks": quiet_tasks, "uncovered_four_indices": four_indices,
                        "quiet_tasks_disjoint_from_all_56_forcing_parents": True,
                        "source_validity_adopted": False}
                    with protected():
                        b.atomic(output/"quiet_tail.json", quiet_tail)
                        print("MIDPOINT56_FRESH_QUIET_TAIL "+b.encoded(quiet_tail).decode().rstrip("\n"),
                              flush=True)
                    del values
                    stats["fresh_candidate_coverage"] = covered
                    stats["fresh_quiet_gaps"] = len(quiet_indices)
                    stats["fresh_four_gaps"] = len(four_indices)
                    print(b.encoded({"phase": "fresh_original_reconstruction",
                        "candidate_only": True, "original_rows": len(rows),
                        "retained_rows": len(supports), "covered": covered,
                        "reconstruction_order": b.AUTH["candidate_reconstruction_order"]}).decode(), flush=True)
                    # A stopped journal is accepted only under its identical input lease.
                    # Every installed resumed actual certificate is freshly checked again.
                    if journal.exists():
                        raw = journal.read_bytes()
                        assert not raw or raw.endswith(b"\n"), "Incomplete journal: retain raw and use a fresh output."
                        for line in raw.splitlines():
                            install(b.parse(line), replay=True)
                            stats["replayed_records"] += 1
                    # The old catalog has no authority to install a certificate. Every
                    # used leaf is checked on its actual board and gets this new lease.
                    for kind, index, xp, reply, cert, x, o in seed_records(seed):
                        key = str(index)
                        if key in catalog["direct"]:
                            if kind == "direct_H7":
                                assert catalog["direct"][key] == [reply, cert]
                            continue
                        if kind == "flat_H8":
                            previous = catalog["entries"][key]["node"]["book"].get(str(xp))
                            if previous is not None:
                                assert previous == [reply, cert]
                                continue
                        actual_check(x, o, cert)
                        stats["direct_checks" if kind == "direct_H7" else "actual_leaf_checks"] += 1
                        admit(kind, index, reply, cert, x, o,
                              {"kind": "fresh_revalidated_seed",
                               "seed_sha256": b.AUTH["inputs"]["seed_candidate.json"]["sha256"]},
                              xp=xp)
                        stats["fresh_seed_records"] += 1
                    stats["seed_revalidation_finished"] = True
                    save()
                    for index, root in g.ROOTS.items():
                        key = str(index)
                        x7, h = g.cells(root["x7"]), root["reply"]
                        o7 = g.BEFORE | {h}
                        if key in catalog["direct"]:
                            continue
                        node = catalog["entries"][key]["node"]
                        if not node["unknown"]:
                            continue
                        token = coverage.get(index)
                        if token:
                            row = supports[token-1]
                            source_o = g.cells(row[0])
                            accepted = False
                            if source_o == o7:
                                try:
                                    actual_check(x7, o7, row[1:])
                                    accepted = True
                                except AssertionError:
                                    pass
                            if accepted:
                                stats["direct_checks"] += 1
                                admit("direct_H7", index, h, row[1:], x7, o7,
                                      {"kind": "fresh_direct_lookup", "token": token})
                                save()
                                continue
                            stats["rejected_direct_proposals"] += 1
                        for xp in tuple(node["unknown"]):
                            x8 = x7 | {xp}
                            assert g.quiet(x8, o7)
                            # Erasing the newly added mark only returns this unresolved parent.
                            # Each other erased mark preserves the required four fixed X cells.
                            for erased in sorted(x7-g.BASE):
                                shadow = x8-{erased}
                                shadow_index = g.index_of(shadow)
                                token = coverage.get(shadow_index)
                                if not token:
                                    continue
                                row = supports[token-1]
                                source_o = g.cells(row[0])
                                q, = source_o-g.BEFORE
                                if q in x8:
                                    continue
                                assert len(source_o) == 7 and g.BEFORE < source_o
                                try:
                                    actual_check(shadow, source_o, row[1:])
                                except AssertionError:
                                    stats["rejected_shadow_proposals"] += 1
                                    continue
                                stats["shadow_checks"] += 1
                                virtual_reply, child = response.defensive_response(
                                    x8, source_o, erased, row[1:])
                                stats["response_checks"] += 1
                                b.flat(child)
                                assert type(virtual_reply) is int
                                if q == h:
                                    q8 = virtual_reply
                                else:
                                    assert g.holes(x8, source_o) == {h}
                                    assert virtual_reply == h
                                    q8 = q
                                assert q8 in g.BOARD-x8-o7
                                final_o = o7 | {q8}
                                assert final_o == source_o | {virtual_reply}
                                actual_check(x8, final_o, child)
                                stats["actual_leaf_checks"] += 1
                                admit("flat_H8", index, q8, child, x8, final_o,
                                      {"kind": "fresh_deletion_exchange",
                                       "erased_x": erased, "shadow_index": shadow_index,
                                       "shadow_reply": q, "virtual_reply": virtual_reply,
                                       "token": token}, xp=xp)
                                break
                        runtime.collect_and_check()
                        report = save()
                        print(b.encoded({"phase": "parent", "index": index,
                            "complete_candidate_roots": report["complete_candidate_roots"],
                            "unknown_H8_bindings": report["unknown_H8_bindings"],
                            "complete_source": False}).decode(), flush=True)
                    status = "materialization_finished"
    except BudgetStop:
        status = "budget_exhausted"
    except RequestedStop:
        status = "termination_requested"
    except BaseException as error:
        status, failure = "failed", {"type": type(error).__name__, "message": str(error)}
        raise
    finally:
        with protected():
            for sig, handler in old_signals.items():
                signal.signal(sig, handler)
            assert runtime.state() == before
            b.check_pins(inputs)
            report = save()
            print(b.encoded({"phase": "stopped", **report}).decode(), flush=True)
        fcntl.flock(lock, fcntl.LOCK_UN)
        lock.close()
    return report

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--output", required=True)
    parser.add_argument("--seconds", type=float, default=900)
    args = parser.parse_args()
    assert 0 < args.seconds <= 1800
    run(args)

if __name__ == "__main__":
    main()
