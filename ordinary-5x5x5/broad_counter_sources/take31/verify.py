"""Fresh complete take31 proof gate; no discovery code or truth cache."""
if not __debug__:
    raise RuntimeError("Assertions are required.")
import argparse
import hashlib
import json
import os
from pathlib import Path
import resource
import subprocess
import sys
import tempfile
import time
sys.dont_write_bytecode = True
if __package__:
    from . import source as s, actual
else:
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import source as s
    import actual
d, v = s.d, s.v

def canonical(value):
    return (json.dumps(value, sort_keys=True, indent=2, allow_nan=False)+"\n").encode()

def runtime_state():
    from four_round import verify as four
    import threat_closure_replay as replay
    refs = (v.defender, four.defender, replay.defender, v.local_setup,
            s.proof.lift_response.defender, s.proof.response.defender,
            s.proof.lift_response.setup, s.proof.response.setup,
            v.cache, v.verified_nodes)
    return tuple(map(id, refs)), (v.nodes, v.terminals, v.max_round), resource.getrlimit(resource.RLIMIT_AS)

def native_check(sources, flags):
    with tempfile.TemporaryDirectory(prefix="take31-proof-") as name:
        folder = Path(name)
        normalized = folder/"source.txt"
        with normalized.open("w") as out:
            out.write(f"4 6 {len(sources.rows)}\n")
            out.write(" ".join(map(str, sorted(s.BASE)))+"\n")
            out.write(" ".join(map(str, sorted(s.BEFORE)))+"\n")
            for raw_o, axis, masks in sources.rows:
                q, = frozenset(raw_o)-s.BEFORE
                out.write(" ".join(map(str, [q, axis, *masks]))+"\n")
        late = folder/"late.txt"
        late.write_text(str(len(sources.late))+"\n"+
                        " ".join(map(str, sorted(sources.late)))+"\n")
        binary = folder/"check"
        subprocess.run(["g++", "-std=c++20", "-O3", "-DNDEBUG", "-I", str(s.CASE),
                        str(s.HERE/"source_check.cpp"), "-o", str(binary)],
                       check=True, timeout=180)
        output_flags = folder/"flags.bin"
        result = subprocess.run([str(binary), str(normalized), str(s.HERE/"source.coverage"),
                                 str(late), str(output_flags)], check=True,
                                capture_output=True, text=True, timeout=1800)
        report = json.loads(result.stdout, object_pairs_hook=v.unique_object)
        assert report["complete_direct_and_late_binding"] is True
        assert report["raw_positions"] == d.TOTAL
        assert report["nonwinning_positions"] == d.REQUIRED
        assert report["direct_positions"] == sum(bool(t) for t in sources.tokens)
        assert report["fresh_direct_matchings"] == report["direct_positions"]
        assert report["late_positions"] == len(sources.late)
        assert report["used_originals"] == len(sources.rows)
        assert output_flags.read_bytes() == flags
        return report

def run():
    started = time.monotonic()
    before_runtime = runtime_state()
    with s.bounded_runtime():
        sources = s._SourceFamily()
        pins = sources.inputs
        assert set(d.LINES) == set(map(frozenset, v.LINES))
        flags = d.classify()
        witnesses = {}
        for index, token in enumerate(sources.tokens):
            if token:
                assert flags[index] != 1
                witnesses.setdefault(token, index)
            else:
                assert index in d.EXCLUDED or index in sources.late
        assert set(witnesses) == set(range(1, len(sources.rows)+1))
        witness_digest = hashlib.sha256()
        terminal_digest = hashlib.sha256()
        terminals = 0
        last = time.monotonic()
        for token, row in enumerate(sources.rows, 1):
            x = d.decode(witnesses[token])
            raw_o, axis, masks = row
            o = frozenset(raw_o)
            q, = o-s.BEFORE
            assert q in s.BOARD-x-s.BEFORE and not v.won(x)
            holes = d.status(x)["holes"]
            assert not holes or holes == [q]
            v.check_cert(set(x), set(o), [axis, masks])
            witness_digest.update(json.dumps([token, witnesses[token], row],
                                             separators=(",", ":")).encode())
            if time.monotonic()-last >= 10:
                print(json.dumps({"phase": "fresh_original_games", "originals": token,
                                  "total": len(sources.rows),
                                  "seconds": time.monotonic()-started}), flush=True)
                last = time.monotonic()
        native = native_check(sources, flags)
        print(json.dumps({"phase": "every_direct_matching_passed", **native}), flush=True)
        for parent_index, record in sorted(sources.late.items()):
            x = d.decode(parent_index)
            q7 = record["reply"]
            o = s.BEFORE | {q7}
            book = s.validate_late(parent_index, record)
            assert flags[parent_index] != 1 and not v.won(x) and not v.won(o)
            q, policy = sources.reply(x)
            assert q == q7 and policy["node"] == record["node"]
            for xp, (yp, certificate) in sorted(book.items()):
                xx, oo = x | {xp}, o | {yp}
                assert len(xx) == len(oo) == 8 and not xx & oo
                assert not v.won(xx) and yp in s.BOARD-xx-o
                s.flat(certificate)
                v.check_cert(set(xx), set(oo), certificate)
                actual_q, child = sources.step(policy, xp)
                assert actual_q == yp and child == s.pure_policy(xx, oo, certificate)
                terminals += 1
                terminal_digest.update(json.dumps(
                    [parent_index, xp, yp, certificate], separators=(",", ":")).encode())
            if time.monotonic()-last >= 10:
                print(json.dumps({"phase": "fresh_actual_H8_leaves", "terminals": terminals,
                                  "seconds": time.monotonic()-started}), flush=True)
                last = time.monotonic()
        assert terminals == 111*len(sources.late)
        actual_report = actual.verify(sources)
        sources.pin_check()
    assert runtime_state() == before_runtime
    assert s.proof_inputs() == pins
    assert resource.getrusage(resource.RUSAGE_SELF).ru_maxrss <= 240*1024
    report = {
        "format": s.VERIFIED, "complete": True,
        "source_positions": d.REQUIRED, "raw_positions": d.TOTAL,
        "direct_source_positions": native["direct_positions"],
        "complete_H8_books": len(sources.late), "fresh_H8_terminals": terminals,
        "retained_originals": len(sources.rows),
        "excluded_X_win_index": d.EXCLUDED_INDEX,
        "excluded_X_win": sorted(d.decode(d.EXCLUDED_INDEX)),
        "maximum_source_round": 8,
        "fresh_all_original_local_games": True,
        "fresh_every_direct_matching": True,
        "fresh_every_book_terminal": True,
        "complete_actual_controller_gate": True,
        "initial_quiet_X6": actual_report["initial_quiet_X6"],
        "actual_X6_X7_histories": actual_report["actual_X6_X7_histories"],
        "original_witness_sha256": witness_digest.hexdigest(),
        "actual_H8_terminal_sha256": terminal_digest.hexdigest(),
        "classification_sha256": hashlib.sha256(flags).hexdigest(),
        "native": native, "actual": actual_report,
        "saved_matching_or_minimax_answers_used": False,
        "discovery_modules_imported": False,
        "prior_source_receipt_used": False,
        "lean_kernel_checked": False,
        "runtime_aliases_counters_and_AS_restored": True,
        "proof_inputs": pins}
    metrics = {"seconds": time.monotonic()-started,
               "peak_rss_kib": resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    return report, metrics

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--report", type=Path,
                        help="Write a fresh receipt here instead of installing verified.json.")
    args = parser.parse_args()
    target = (args.report if args.report is not None else s.HERE/"verified.json").resolve()
    before = s.proof_inputs()
    assert target not in {(s.ROOT/name).resolve() for name in before}, "Do not overwrite a proof input."
    report, metrics = run()
    assert report["proof_inputs"] == before
    encoded = canonical(report)
    target.parent.mkdir(parents=True, exist_ok=True)
    if target.exists():
        assert target.read_bytes() == encoded, "Existing receipt differs; leave it unchanged."
    else:
        with tempfile.NamedTemporaryFile(dir=target.parent, prefix=".take31-receipt-",
                                         delete=False) as stream:
            temporary = Path(stream.name)
            stream.write(encoded)
            stream.flush()
            os.fsync(stream.fileno())
        try:
            try:
                os.link(temporary, target)
            except FileExistsError:
                assert target.read_bytes() == encoded
        finally:
            temporary.unlink(missing_ok=True)
    if target == (s.HERE/"verified.json").resolve():
        family = s.Family()
        family.pin_check()
    print(json.dumps({"complete": True, "receipt": str(target),
                      "receipt_sha256": hashlib.sha256(encoded).hexdigest(),
                      "source_positions": d.REQUIRED, **metrics}, sort_keys=True), flush=True)

if __name__ == "__main__":
    main()
