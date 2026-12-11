"""Continue bounded quiet discovery from the exact original-only checkpoint."""
if not __debug__:
    raise RuntimeError("Assertions required")
from pathlib import Path
import argparse
import json
import hashlib
import os
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[2]
def run(ghost, passes):
    base = ROOT/"exploration/recovered_last4_quiet"
    folder = base/f"ghost{ghost}"
    journal = folder/"positive.jsonl"
    imports = {41:{"path":"exploration/recovery_checkpoint/quiet_native001_ghost41.jsonl","sha256":"f4897ef60d6d511aeda0892fa62133fe96d7ec1014715a98e323999b8e38c21f","records":1403},83:{"path":"exploration/recovery_checkpoint/quiet_native001_ghost83.jsonl","sha256":"45756428e61870498ea3747bc900734c7869c79683803f967a49e8679373df48","records":1669}}
    saved = imports[ghost]
    extra = (ROOT/saved["path"]).read_bytes()
    assert hashlib.sha256(extra).hexdigest() == saved["sha256"] and extra.endswith(b"\n")
    records = [json.loads(line) for line in extra.splitlines()]
    assert len(records) == saved["records"]
    for row in records:
        assert row["ghost"] == ghost and row["public_checked"] is True and row["candidate_only"] is True
    old = journal.read_bytes()
    assert old.endswith(b"\n")
    # The untrusted appended suffix is replayed by run_hall before reuse.
    journal.write_bytes(old+extra)
    offset = journal.stat().st_size
    tag = os.environ.get("CI_RUN_ID", "local")
    latest = None
    for turn in range(passes):
        snapshot = f"ci{tag}_{turn:03d}"
        subprocess.run([sys.executable, "-B", "-u", str(base/"run_hall.py"),
                        "--ghost", str(ghost), "--snapshot", snapshot,
                        "--seconds", "170", "--queries", "480",
                        "--query-seconds", "1.5", "--reply-limit", "5",
                        "--alternates", "2", "--seed", str(19041000+1000*ghost+97*turn)],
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
    parser.add_argument("--passes", type=int, default=32)
    a = parser.parse_args()
    assert 1 <= a.passes <= 40
    run(a.ghost, a.passes)
