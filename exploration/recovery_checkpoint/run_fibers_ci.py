"""Compile the recovered four-fiber worker and run bounded original-only passes."""
if not __debug__:
    raise RuntimeError("Assertions required")
from pathlib import Path
import argparse
import ast
import json
import os
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[2]
BASE = ROOT/"exploration/recovered_opening_global/last4/components_controller"
def run(frame):
    sys.path.insert(0, str(BASE))
    for path in BASE.glob("*.py"):
        ast.parse(path.read_text(), filename=str(path))
    import fiber_domains as domains
    import marking_extensions as marking
    from fiber_common import engine
    assert frame in domains.FRAMES
    engine.build()
    marking.build()
    subprocess.run([sys.executable, "-B", str(BASE/"fiber_domains.py")], cwd=ROOT, check=True)
    masks = ROOT/"exploration/recovered_opening_global/last4/h7_pilot/rich_masks001.json"
    tag = os.environ.get("CI_RUN_ID", "local")
    seed = 530000+10000*sorted(domains.FRAMES).index(frame)
    for turn in range(9):
        name = f"ci{tag}_{turn:02d}"
        subprocess.run([sys.executable, "-B", "-u", str(BASE/"fill_extensions.py"),
                        "--frame", frame, "--masks", str(masks),
                        "--snapshot", name, "--seconds", "20" if turn == 0 else "170",
                        "--queries", "2" if turn == 0 else "160",
                        "--query-seconds", "2", "--replies", "3", "--growth", "16",
                        "--options", "768", "--local-calls", "300000",
                        "--seed", str(seed+41*turn), "--log-positives"],
                       cwd=ROOT, check=True)
        folder = BASE/"extensions"/frame
        if not (folder/"latest.json").is_file():
            continue
        pointer = json.loads((folder/"latest.json").read_text())
        latest = folder/pointer["snapshot"]
        progress = json.loads((latest/"progress.json").read_text())
        print("FIBER_CI_PROGRESS "+json.dumps(progress, sort_keys=True), flush=True)
        if progress["covered"] == progress["required"]:
            break
    assert (folder/"latest.json").is_file(), "No complete candidate reconstruction was saved."
    report = {"candidate_only": True, "complete_source": False, "frame": frame,
              "latest": str(latest.relative_to(ROOT)), "progress": progress,
              "note": "Every source position and all ordered bindings still require the independent full gate."}
    (folder/"ci_summary.json").write_text(json.dumps(report, sort_keys=True, indent=2)+"\n")
    print("FIBER_CI_FINAL "+json.dumps(report, sort_keys=True), flush=True)
if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--frame", required=True)
    run(parser.parse_args().frame)
