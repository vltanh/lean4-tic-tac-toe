"""Bounded, disjoint discovery shards for the compressed early104 H8 domains.

Only freshly admitted original rows are exported. Coverage and all reports are
candidate-only; no result from this driver is a completed source contract.
"""
if not __debug__:
    raise RuntimeError("Assertions required.")
import argparse
import hashlib
import json
import os
from pathlib import Path
import signal
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[2]
BASE = ROOT/"exploration/recovered_early104_h8"
SEEDS = (
    ("main63/snapshots/fill001/table.json",
     "1d6c611a82d31d56072f9a5d49b340592d1e006ca929725eda67a70a83dd09e7"),
    ("main123/snapshots/fill001/table.json",
     "5df01100d14e268b318a804e0741745e4d9c0f38206d7eb98e664d31e4676064"),
)


def emit_journal(path, offset, ghost):
    raw = path.read_bytes() if path.is_file() else b""
    if raw and not raw.endswith(b"\n"):
        raw = raw[:raw.rfind(b"\n")+1]
    assert 0 <= offset <= len(raw)
    for line in raw[offset:].splitlines():
        record = json.loads(line)
        assert record["ghost"] == ghost
        assert record["candidate_only"] is True and record["public_checked"] is True
        print("EARLY104_MAIN_ORIGINAL "+line.decode(), flush=True)
    return len(raw)


def bounded(command):
    process = subprocess.Popen(command, cwd=ROOT, start_new_session=True)
    try:
        code = process.wait(timeout=190)
    except subprocess.TimeoutExpired:
        # Stop this driver's own process group, including the native finder.
        try:
            os.killpg(process.pid, signal.SIGTERM)
        except ProcessLookupError:
            pass
        try:
            process.wait(timeout=5)
        except subprocess.TimeoutExpired:
            os.killpg(process.pid, signal.SIGKILL)
            process.wait(timeout=5)
        return True
    if code:
        raise subprocess.CalledProcessError(code, command)
    return False


def run(ghost, shard, passes):
    destination = BASE/"ciwork"/f"ghost{ghost}_shard{shard}"
    assert not destination.exists(), "Each CI shard starts in its own fresh directory."
    for name, expected in SEEDS:
        assert hashlib.sha256((BASE/name).read_bytes()).hexdigest() == expected
    catalog_path = BASE/f"catalog{ghost}.json"
    if not catalog_path.exists():
        subprocess.run([sys.executable, "-B", str(BASE/"prepare.py"),
                        "--ghost", str(ghost)], cwd=ROOT, check=True, timeout=60)
    catalog = json.loads(catalog_path.read_text())
    assert catalog["ghost"] == ghost and catalog["candidate_only"] is True
    assert catalog["complete_source"] is False
    for name, pin in catalog["source_pins"].items():
        data = (ROOT/name).read_bytes()
        assert pin == {"bytes":len(data),"sha256":hashlib.sha256(data).hexdigest()}
    destination.mkdir(parents=True)
    journal = destination/"positive.jsonl"
    offset, outer_timeouts, last_report = 0, 0, None
    tag = os.environ.get("CI_RUN_ID", "local")
    for turn in range(passes):
        snapshot = f"ci{tag}_{turn:03d}"
        command = [sys.executable, "-B", "-u", str(BASE/"run_v3.py"),
                   "--ghost", str(ghost), "--destination", str(destination.relative_to(ROOT)),
                   "--snapshot", snapshot, "--skip-catalog", "--seconds", "170",
                   "--queries", "160", "--growth", "0", "--per-query", "5",
                   "--options", "128", "--alternatives", "2",
                   "--seed", str(92630000+1000*ghost+100*shard+137*turn)]
        for name, _ in SEEDS:
            command += ["--import-source", str((BASE/name).relative_to(ROOT))]
        timed_out = bounded(command)
        outer_timeouts += timed_out
        offset = emit_journal(journal, offset, ghost)
        report_path = destination/"snapshots"/snapshot/"report.json"
        if report_path.is_file():
            report = json.loads(report_path.read_text())
            assert report["ghost"] == ghost
            assert report["candidate_only"] is True and report["complete_source"] is False
            last_report = dict(report)
            last_report["unknown_count"] = len(last_report.pop("unknowns", []))
            print("EARLY104_MAIN_PROGRESS "+json.dumps(last_report, sort_keys=True), flush=True)
            if report["uncovered"] == 0:
                break
        elif not timed_out:
            raise RuntimeError("A completed candidate worker did not write its report.")
        if timed_out:
            print("EARLY104_MAIN_OUTER_TIMEOUT "+json.dumps(
                {"ghost":ghost,"shard":shard,"snapshot":snapshot,
                 "candidate_only":True,"complete_source":False}), flush=True)
    summary = {"ghost":ghost,"shard":shard,"candidate_only":True,"complete_source":False,
               "last_report":last_report,"outer_timeouts":outer_timeouts,
               "journal_bytes":offset,"journal_complete_line_sha256":hashlib.sha256(
                   journal.read_bytes()[:offset] if journal.is_file() else b"").hexdigest(),
               "required":234134,"excluded_real_X_wins":2,
               "fresh_complete_source_gate_required":True}
    (destination/"ci_summary.json").write_text(json.dumps(summary, sort_keys=True, indent=2)+"\n")
    print("EARLY104_MAIN_FINAL "+json.dumps(summary, sort_keys=True), flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--ghost", type=int, choices=(63,123), required=True)
    parser.add_argument("--shard", type=int, choices=(0,1), required=True)
    parser.add_argument("--passes", type=int, default=8)
    args = parser.parse_args()
    assert 1 <= args.passes <= 12
    run(args.ghost, args.shard, args.passes)
