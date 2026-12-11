"""Continue bounded quiet discovery from the exact original-only checkpoint."""
if not __debug__:
    raise RuntimeError("Assertions required")
from pathlib import Path
import argparse
import json
import os
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[2]
def run(ghost, passes):
    base = ROOT/"exploration/recovered_last4_quiet"
    folder = base/f"ghost{ghost}"
    journal = folder/"positive.jsonl"
    offset = journal.stat().st_size
    tag = os.environ.get("CI_RUN_ID", "local")
    latest = None
    for turn in range(passes):
        snapshot = f"ci{tag}_{turn:03d}"
        subprocess.run([sys.executable, "-B", "-u", str(base/"run_hall.py"),
                        "--ghost", str(ghost), "--snapshot", snapshot,
                        "--seconds", "170", "--queries", "120",
                        "--query-seconds", "1.5", "--reply-limit", "5",
                        "--alternates", "2", "--seed", str(9041000+1000*ghost+53*turn)],
                       cwd=ROOT, check=True)
        raw = journal.read_bytes()
        assert offset <= len(raw) and raw.endswith(b"\n")
        for line in raw[offset:].splitlines():
            record = json.loads(line)
            assert record["ghost"] == ghost and record["public_checked"] is True
            print("LAST4_QUIET_ORIGINAL "+line.decode(), flush=True)
        offset = len(raw)
        latest = folder/"snapshots"/snapshot
        report = json.loads((latest/"report.json").read_text())
        print("LAST4_QUIET_PROGRESS "+json.dumps(report, sort_keys=True), flush=True)
        if report["quiet_uncovered"] == 0:
            break
    result = {"ghost": ghost, "candidate_only": True, "complete_source": False,
              "latest": str(latest.relative_to(ROOT)), "report": report,
              "note": "All forced roots remain separate. Complete independent source replay is still required."}
    (folder/"ci_summary.json").write_text(json.dumps(result, sort_keys=True, indent=2)+"\n")
    print("LAST4_QUIET_FINAL "+json.dumps(result, sort_keys=True), flush=True)
if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--ghost", type=int, choices=(41,83), required=True)
    parser.add_argument("--passes", type=int, default=16)
    a = parser.parse_args()
    assert 1 <= a.passes <= 20
    run(a.ghost, a.passes)
