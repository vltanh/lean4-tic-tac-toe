"""Replay the small logical-extension checks, without bulk coverage inputs.

Success proves only the explicitly scoped statements in README.md. In
particular, this is not a verifier for a complete empty-board strategy.
"""

from pathlib import Path
import subprocess
import sys


HERE = Path(__file__).resolve().parent
CHECKS = (
    "forcing_clean.py",
    "forcing_anticipation.py",
    "forcing_rays.py",
    "forcing_q3.py",
    "center_gadgets.py",
    "center_gateflow.py",
    "center_corner_gateflow.py",
    "transfer_base_stars.py",
    "transfer_forced57_complete.py",
)


def main():
    if not __debug__:
        raise SystemExit("Run this verifier with Python assertions enabled.")
    for filename in CHECKS:
        result = subprocess.run(
            [sys.executable, "-B", str(HERE / filename)],
            text=True, capture_output=True,
        )
        if result.returncode:
            print(result.stdout, end="")
            print(result.stderr, end="", file=sys.stderr)
            raise SystemExit(f"FAILED {filename}: exit {result.returncode}")
        print(f"PASS {filename}", flush=True)
    print("VERIFIED scoped logical extensions; empty-board outcome remains unresolved.")


if __name__ == "__main__":
    main()
