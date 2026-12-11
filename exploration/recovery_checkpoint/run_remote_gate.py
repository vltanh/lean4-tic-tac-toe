"""Run one frozen source gate; a timeout or error never becomes a proof."""
from pathlib import Path
import argparse
import base64
import hashlib
import json
import os
import subprocess
import sys
import time

ROOT = Path(__file__).resolve().parents[2]
OUTPUT = ROOT / "exploration/recovery_checkpoint/remote_results"

def run(command, log):
    with log.open("w") as stream:
        process = subprocess.Popen(command, cwd=ROOT, stdout=subprocess.PIPE,
                                   stderr=subprocess.STDOUT, text=True, bufsize=1)
        assert process.stdout is not None
        for line in process.stdout:
            print(line, end="", flush=True)
            stream.write(line)
            stream.flush()
        result = process.wait()
    if result:
        raise subprocess.CalledProcessError(result, command)

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("source", choices=("ghost41", "ghost83"))
    args = parser.parse_args()
    assert __debug__ and sys.flags.optimize == 0
    OUTPUT.mkdir(parents=True, exist_ok=True)
    folder = ROOT / "exploration/recovered_broad" / args.source / "extension"
    started = time.monotonic()
    status = {"source": args.source, "complete": False, "empty_board_claimed": False,
              "archive_sha256": "e54c8186d37371892f706bbca44e8132180e17d6e4ed999fa3b73e953b334a06",
              "github_commit": os.environ.get("GITHUB_SHA"),
              "github_run_id": os.environ.get("GITHUB_RUN_ID")}
    try:
        if args.source == "ghost83":
            core_report = OUTPUT / "ghost83_core_verified.json"
            run([sys.executable, "-B", "-u", str(folder / "verify_core.py"),
                 "--report", str(core_report)], OUTPUT / "ghost83_core.log")
            assert core_report.read_bytes() == (folder / "core_verified.json").read_bytes()
            status["pure_core_freshly_replayed"] = True
        run([sys.executable, "-B", "-u", str(folder / "verify.py")],
            OUTPUT / (args.source + ".log"))
        receipt = (folder / "verified.json").read_bytes()
        report = json.loads(receipt)
        assert report["complete"] is True and report["maximum_source_round"] == 8
        for name, pin in report["proof_inputs"].items():
            raw = (ROOT / name).read_bytes()
            assert {"bytes": len(raw), "sha256": hashlib.sha256(raw).hexdigest()} == pin
        target = OUTPUT / (args.source + "_verified.json")
        target.write_bytes(receipt)
        status.update(complete=True, receipt_bytes=len(receipt),
                      receipt_sha256=hashlib.sha256(receipt).hexdigest(),
                      source_positions=report.get("source_positions", report.get("safe_roots")))
        print("RECOVERY_RECEIPT_B64 " + base64.b64encode(receipt).decode(), flush=True)
    finally:
        status["seconds"] = time.monotonic() - started
        (OUTPUT / (args.source + "_status.json")).write_text(
            json.dumps(status, sort_keys=True, indent=2) + "\n")
        print("RECOVERY_STATUS " + json.dumps(status, sort_keys=True), flush=True)

if __name__ == "__main__":
    main()
