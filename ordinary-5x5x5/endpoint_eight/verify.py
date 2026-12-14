"""Independently verify the endpoint core, early-four module, and scoped route."""
from pathlib import Path
import time
from verify_core import verify as verify_core
from verify_early import verify as verify_early
from verify_route import verify as verify_route

HERE = Path(__file__).resolve().parent

if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Assertions are required")
    start = time.monotonic()
    verify_core(HERE / "strategy.json.gz", HERE / "strategy.coverage.gz")
    verify_early(HERE / "early.json.gz")
    verify_route()
    print("Endpoint package verification seconds", round(time.monotonic() - start, 2), flush=True)
