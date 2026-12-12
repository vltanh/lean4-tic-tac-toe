#!/usr/bin/env python3
"""Select one frozen bounded profile, then exec the unchanged repair driver."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import hashlib
import json
import os
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents
            if (p / "ordinary-5x5x5/FiveCube/Board.lean").is_file())

def checked(path, pin):
    assert not path.is_symlink() and path.resolve().is_relative_to(ROOT)
    raw = path.read_bytes()
    assert len(raw) == pin["bytes"]
    assert hashlib.sha256(raw).hexdigest() == pin["sha256"]
    return raw

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--manifest-sha256", required=True)
    parser.add_argument("--profile", type=int, required=True)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    raw = (HERE / "proposal_manifest.json").read_bytes()
    assert hashlib.sha256(raw).hexdigest() == args.manifest_sha256
    proposal = json.loads(raw)
    assert proposal["format"] == "SHARED91-SHADOW17-LAUNCH-PROPOSAL-V1"
    assert set(proposal["files"]) == {"restore.py", "profile.py", "config.json", "README.md"}
    for name, pin in proposal["files"].items():
        checked(HERE / name, pin)
    config = json.loads((HERE / "config.json").read_bytes())
    assert config["candidate_only"] is True and config["complete_source"] is False
    old = ROOT / config["old_package"]
    for name, pin in config["old_code_pins"].items():
        checked(ROOT / name, pin)
    assert 0 <= args.profile < len(config["profiles"]) == 6
    output = args.output.resolve()
    assert output.is_relative_to(old / "runs") and output != old / "runs"
    assert output.is_dir() and not output.is_symlink()
    preflight = output / "preflight.json"
    assert preflight.is_file()
    latest = output / "latest.json"
    if latest.is_file():
        value = json.loads(latest.read_bytes())
        snapshot = (ROOT / value["snapshot"]).resolve()
        assert snapshot.is_relative_to(output / "snapshots")
        report = json.loads(checked(snapshot / "report.json", value["report"]))
        assert report["candidate_only"] is True and report["complete_source"] is False
        if report["unknown_children"] == 0:
            assert report["distinct_unknown_actual_boards"] == 0
            assert len(report["complete_indices"]) == len(report["selected_indices"]) == 64
            print(json.dumps({"phase": "skip_closed_candidate_tail",
                              "profile": args.profile, "candidate_only": True,
                              "complete_source": False}), flush=True)
            return
    profile, limits = config["profiles"][args.profile], config["per_round"]
    command = [
        "timeout", "--signal=TERM", "--kill-after=20s", "850s",
        sys.executable, "-B", "-u", str(old / "driver.py"), "run",
        "--source-report", str(ROOT / config["source_report"]), "--limit", "64",
        "--preflight", str(preflight), "--output", str(output),
        "--seconds", str(limits["search_seconds"]),
        "--reconstruct-seconds", str(limits["reconstruct_seconds"]),
        "--queries", str(limits["max_queries"]),
        "--per-query", str(profile["seconds"]), "--growth", str(profile["growth"]),
        "--options", str(profile["options"]), "--local-calls", str(limits["local_calls"]),
        "--nodes", str(limits["nodes"]), "--seed", str(profile["seed"]),
        "--axes", *map(str, profile["axes"]),
        "--preferred", *map(str, config["preferred"])]
    environment = dict(os.environ)
    environment.pop("PYTHONOPTIMIZE", None)
    environment.pop("PYTHONPATH", None)
    environment["PYTHONNOUSERSITE"] = "1"
    environment["PYTHONDONTWRITEBYTECODE"] = "1"
    environment["PYTHONHASHSEED"] = "0"
    print(json.dumps({"phase": "shadow17_profile", "profile": args.profile,
                      "parameters": profile, "limits": limits,
                      "candidate_only": True, "complete_source": False}), flush=True)
    # No supervisor child is retained. GNU timeout owns the driver/compiler group.
    os.execvpe(command[0], command, environment)

if __name__ == "__main__":
    main()
