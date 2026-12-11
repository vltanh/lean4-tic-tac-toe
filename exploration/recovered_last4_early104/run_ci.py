"""Bounded native candidate work; only the separate full verifier proves a source."""
if not __debug__:
    raise RuntimeError("Assertions required")
from pathlib import Path
import argparse
import ast
import json
import os
import subprocess
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
def call(*args):
    subprocess.run([sys.executable, "-B", "-u", *map(str, args)], cwd=ROOT, check=True)
def latest(folder):
    record = json.loads((folder/"latest.json").read_text())
    return folder/record["snapshot"]
def run(ghost):
    for path in HERE.glob("*.py"):
        ast.parse(path.read_text(), filename=str(path))
    import domains as d
    import marking
    from common import engine
    marking.build()
    engine.build()
    subprocess.run([sys.executable, "-B", str(HERE/"domains.py")], cwd=ROOT, check=True)
    actual = json.loads(subprocess.check_output(
        ["node", "-e", 'const m=require("./exploration/recovered_last4_early104/early104_geometry.cjs");process.stdout.write(JSON.stringify(m.run()))'],
        cwd=ROOT, text=True))
    assert actual == json.loads((HERE/"early104_geometry.json").read_text())
    masks = ROOT/"exploration/recovered_opening_global/last4/h7_pilot/rich_masks001.json"
    tag = os.environ.get("CI_RUN_ID", "local")
    shared = ["--ghost", ghost, "--masks", masks, "--seconds", 170,
              "--query-seconds", 1.5, "--queries", 200, "--replies", 3,
              "--growth", 16, "--options", 768, "--local-calls", 300000,
              "--log-positives"]
    for turn in range(4):
        call(HERE/"fill.py", *shared, "--snapshot", f"ci{tag}_main{turn:02d}",
             "--seed", 1040000+100*ghost+37*turn)
    reserve_indices = (1056, 1152, 2436, 2461, 2509, 2533)
    for index in reserve_indices:
        call(HERE/"fill.py", *shared, "--reserve", index,
             "--snapshot", f"ci{tag}_reserve{index}",
             "--seed", 2040000+100*ghost+index)
    folder = HERE/f"ghost{ghost}"
    main = latest(folder/"main")
    coverage = json.loads((main/"coverage.json").read_text())
    reserves = {i: latest(folder/f"reserve{i}") for i in reserve_indices}
    missing = [i for i, token in enumerate(coverage) if not token]
    complete_reserves = {
        i: p for i, p in reserves.items()
        if all(json.loads((p/"coverage.json").read_text()))
    }
    report = {"candidate_only": True, "complete_source": False, "ghost": ghost,
              "main_covered": sum(bool(t) for t in coverage),
              "main_required": len(coverage), "missing_main": missing,
              "complete_reserves": sorted(complete_reserves)}
    if set(missing) <= set(complete_reserves):
        output = folder/"complete"
        args = [HERE/"finalize.py", "--ghost", ghost, "--main", main, "--output", output]
        for i, p in sorted(complete_reserves.items()):
            args += ["--reserve", f"{i}={p}"]
        call(*args)
        call(HERE/"verify.py", "--ghost", ghost, "--root", output,
             "--report", output/"verified.json")
        report["complete_source"] = True
        report["receipt"] = str((output/"verified.json").relative_to(ROOT))
        print("EARLY104_COMPLETE_SOURCE "+(output/"source.json").read_text().strip(), flush=True)
    (folder/"ci_summary.json").write_text(json.dumps(report, sort_keys=True, indent=2)+"\n")
    print("EARLY104_CI_SUMMARY "+json.dumps(report, sort_keys=True), flush=True)
if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--ghost", type=int, choices=(63,123), required=True)
    run(parser.parse_args().ghost)
