"""Build, axiom-audit and exactly regenerate the counter81 Lean proofs."""
if not __debug__:
    raise RuntimeError("Assertions required")

import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys
from tempfile import TemporaryDirectory
import time

HERE = Path(__file__).resolve().parent
CASE = HERE.parents[1]
ROOT = CASE.parent


def meta(path):
    data = path.read_bytes()
    return {"bytes": len(data), "sha256": hashlib.sha256(data).hexdigest()}


def dependencies():
    pending = ["FiveCube.Counter81Collision.Audit"]
    found = set()
    while pending:
        module = pending.pop()
        root = CASE if module.startswith("FiveCube.") else ROOT
        path = root / (module.replace(".", "/") + ".lean")
        if path in found or not path.is_file():
            continue  # Lean's standard library belongs to the pinned toolchain.
        found.add(path)
        pending.extend(re.findall(r"^import\s+([A-Za-z0-9_.]+)\s*$", path.read_text(), re.MULTILINE))
    generated = json.loads((HERE / "generated.json").read_text())
    found.update(ROOT / name for name in generated["inputs"])
    found.update((HERE / "generate.py", HERE / "generated.json", Path(__file__)))
    found.update(CASE / name for name in (
        "endpoint0_120/proof.py", "three_round/verify.py", "three_round/lift_response.py",
        "four_round/verify.py"))
    return sorted(found)


def snapshot(paths):
    return {str(path.relative_to(ROOT)): meta(path) for path in paths}


def command(args, *, cwd=CASE, env=None):
    return subprocess.run(args, cwd=cwd, env=env, check=True, text=True,
                          stdout=subprocess.PIPE, stderr=subprocess.STDOUT).stdout


def main():
    started = time.monotonic()
    paths = dependencies()
    before = snapshot(paths)
    env = dict(os.environ, LEAN_NUM_THREADS="1")
    version = command(["lean", "--version"], env=env).strip()
    assert "version 4.36.0" in version, version
    build = command(["lake", "build", "FiveCube.Counter81Collision.Audit"], env=env)
    audit = command(["lake", "env", "lean", "FiveCube/Counter81Collision/Audit.lean"], env=env)
    match = re.search(r"Audited (\d+) counter81 declarations", audit)
    assert match and int(match.group(1)) > 0
    with TemporaryDirectory(prefix=".counter81_regenerated_", dir=HERE) as temporary:
        regeneration = command([sys.executable, "-B", str(HERE / "generate.py"),
                                "--output", temporary], cwd=ROOT, env=env)
        regenerate = Path(temporary)
        names = {p.name for p in HERE.glob("*.lean")} | {"generated.json"}
        assert names == {p.name for p in regenerate.iterdir()}
        for name in sorted(names):
            assert (HERE / name).read_bytes() == (regenerate / name).read_bytes(), name
    after = snapshot(paths)
    assert before == after, "Proof inputs changed during verification"
    data = json.loads((HERE / "generated.json").read_text())
    report = {
        "format": "COUNTER81-COLLISION-LEAN-VERIFIED-V1",
        "lean_kernel_checked": True,
        "complete_exact_helper": True,
        "complete_earlier_family": False,
        "lean_version": version,
        "build_target": "FiveCube.Counter81Collision.Audit",
        "axiom_audit": {"declarations": int(match.group(1)),
                        "allowed": ["propext", "Classical.choice", "Quot.sound"],
                        "unexpected": []},
        "regeneration_byte_identical": True,
        "native_decide_used": False,
        "ordinary_nonloss_for_every_fuel": True,
        "bounded_handoff_formalized": False,
        "initial_x6": [0, 1, 31, 78, 91, 104],
        "before_o5": [4, 20, 33, 43, 62],
        "reply6": 81,
        "retimed_entries": data["retimed_entries"],
        "counts": {key: data[key] for key in (
            "source_positions", "original_planar_games", "local_defense_lemmas",
            "largest_local_support", "counter_boards", "forced_transitions", "endpoint_books")},
        "theorems": ["FiveCube.Counter81Collision." + name for name in (
            "endpoint0_24", "endpoint0_100", "nonloss_after_O6", "nonloss_before_O6",
            "retimed_26_nonloss", "retimed_52_nonloss", "retimed_61_nonloss", "retimed_121_nonloss")],
        "proof_inputs": before,
    }
    raw = json.dumps(report, indent=2, sort_keys=True) + "\n"
    target = HERE / "verified.json"
    if target.exists():
        assert target.read_text() == raw, "Completed receipt changed"
    else:
        temporary = target.with_suffix(".next.json")
        temporary.write_text(raw)
        temporary.replace(target)
    print(json.dumps({"complete": True, "verified": meta(target),
                      "seconds": time.monotonic()-started,
                      "audited_declarations": int(match.group(1)),
                      "build_output": build.strip(),
                      "regeneration_output": regeneration.strip()}, sort_keys=True), flush=True)


if __name__ == "__main__":
    main()
