"""Compile the Lean replay from generate_certificate.py."""

import argparse
from concurrent.futures import FIRST_COMPLETED, ThreadPoolExecutor, wait
import heapq
import json
import os
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory


def build(directory, jobs):
    layers = json.loads((directory / "layers.json").read_text())
    dependencies = {name: set(imports) for _, name, imports in layers}
    widths = {name: width for width, name, _ in layers}
    library = subprocess.check_output(["lake", "env", "printenv", "LEAN_PATH"], text=True).strip()
    prefix = subprocess.check_output(["lean", "--print-prefix"], text=True).strip()
    env = {**os.environ, "LEAN_PATH": os.pathsep.join([str(directory.parent), library])}

    def compile_module(name):
        source = directory / f"{name}.lean"
        with TemporaryDirectory(dir=directory.parent) as staging:
            target = Path(staging) / f"{name}.olean"
            subprocess.run([str(Path(prefix) / "bin/lean"), "-j1", "-DElab.async=false",
                            f"--root={directory.parent}",
                            "-o", target, source], env=env, check=True)
            for artifact in Path(staging).iterdir():
                if artifact != target:
                    artifact.replace(directory / artifact.name)
            target.replace(directory / target.name)

    dependents = {name: [] for name in dependencies}
    pending = {}
    for name, imports in dependencies.items():
        remaining = [dep for dep in imports if not (directory / f"{dep}.olean").exists()]
        if not (directory / f"{name}.olean").exists():
            pending[name] = len(remaining)
            for dep in remaining:
                dependents[dep].append(name)

    ready = [(-widths[name], name) for name, count in pending.items() if count == 0]
    heapq.heapify(ready)
    completed = 0
    with ThreadPoolExecutor(max_workers=jobs) as pool:
        running = {}
        while ready or running:
            while ready and len(running) < jobs:
                _, name = heapq.heappop(ready)
                running[pool.submit(compile_module, name)] = name
            finished, _ = wait(running, return_when=FIRST_COMPLETED)
            for result in finished:
                name = running.pop(result)
                result.result()
                completed += 1
                if completed % 50 == 0:
                    print(f"Checked {completed} of {len(pending)} pending replay modules.", flush=True)
                for dependent in dependents[name]:
                    pending[dependent] -= 1
                    if pending[dependent] == 0:
                        heapq.heappush(ready, (-widths[dependent], dependent))
    if completed != len(pending):
        raise ValueError("The replay manifest has a dependency cycle.")
    compile_module("Solution")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("directory", type=Path)
    parser.add_argument("--jobs", type=int, default=8)
    args = parser.parse_args()
    build(args.directory.resolve(), args.jobs)
