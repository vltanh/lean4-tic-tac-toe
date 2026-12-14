"""Default: fresh proof of the exact endpoint-zero ordinary continuation."""
if not __debug__:
    raise RuntimeError("Assertions are required.")

from argparse import ArgumentParser
import json
from pathlib import Path
import resource
import sys
from time import monotonic

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
from endpoint0_120 import proof, normal_verify, setup_verify, source_verify
from endpoint0_120.data import Data


def current_rss():
    status = Path("/proc/self/status")
    if status.exists():
        for line in status.read_text().splitlines():
            if line.startswith("VmRSS:"):
                return int(line.split()[1])
    return resource.getrusage(resource.RUSAGE_SELF).ru_maxrss


def memory_check():
    assert current_rss() <= 240 * 1024, "The proof replay exceeded the soft RSS limit."


def input_paths(data):
    paths = list(HERE.glob("*.py")) + [HERE / "manifest.json"]
    paths += [data.path(name) for name in data.manifest["files"]]
    dependencies = ("three_round/verify.py", "four_round/verify.py", "bulk_verify/verify.py",
                    "bulk_verify/check.cpp", "matching_reduction/hall_components.hpp",
                    "strategy_extensions/threat_closure_replay.py",
                    "strategy_extensions/threat_closure_geometry.py")
    paths += [CASE / name for name in dependencies]
    return sorted(set(paths))


def verify(geometry_only=False):
    begun = monotonic()
    previous_limit = resource.getrlimit(resource.RLIMIT_AS)
    previous = (proof.v.defender, proof.four.defender, proof.replay.defender,
                proof.v.cache, proof.v.verified_nodes, proof.v.nodes, proof.v.terminals, proof.v.max_round)
    if geometry_only:
        main_counts, fours = normal_verify.geometric_domain()
        basis = setup_verify.moves()
        setup_counts = setup_verify.geometry()
        report = {"complete": False, "geometry_only": True, "source_binding_checked": False,
                  "adapter_checked": False, "x4": [0, 1, 4, 120], "o3": [33, 62, 91],
                  "main_nonwinning_positions": 246904, "main_current_fours": len(fours),
                  "main_classes": dict(main_counts), "setup_classes": dict(setup_counts),
                  "setup_histories": 13455, "support_basis_checks": basis,
                  "seconds": round(monotonic() - begun, 3)}
        print("VERIFIED GEOMETRY ONLY; ORIGINAL SOURCES NOT REPLAYED", json.dumps(report), flush=True)
        return report
    with proof.bounded_runtime():
        data = Data()
        memory_check()
        paths = input_paths(data)

        def snapshot():
            return {str(path.relative_to(proof.ROOT)): proof.meta(path) for path in paths}

        pinned = snapshot()
        sources = source_verify.verify_sources(data)
        memory_check()
        normal = normal_verify.replay(data)
        memory_check()
        physical = setup_verify.replay(data, normal, sources_replayed=True)
        memory_check()
        assert snapshot() == pinned, "A proof input changed during the default replay."
    assert resource.getrlimit(resource.RLIMIT_AS) == previous_limit
    assert (proof.v.defender, proof.four.defender, proof.replay.defender,
            proof.v.cache, proof.v.verified_nodes, proof.v.nodes, proof.v.terminals, proof.v.max_round) == previous
    report = {"complete": True, "geometry_only": False, "empty_board_complete": False,
              "scope": "Ordinary continuation from X4={0,1,4,120}, O3={33,62,91}",
              "x4": [0, 1, 4, 120], "o3": [33, 62, 91], "first_reply": 3,
              "maximum_round": 9, "fresh_source_replay": sources,
              "main_binding": normal, "physical_binding": physical,
              "files": pinned, "seconds": round(monotonic() - begun, 3),
              "peak_rss_kib": resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    print("VERIFIED COMPLETE ENDPOINT-ZERO ORDINARY CONTINUATION", json.dumps(report), flush=True)
    return report


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--geometry-only", action="store_true",
                        help="check only the finite geometry; no source or strategy completeness claim")
    parser.add_argument("--report", type=Path, help="optional JSON report destination")
    args = parser.parse_args()
    report = verify(args.geometry_only)
    if args.report is not None:
        args.report.parent.mkdir(parents=True, exist_ok=True)
        args.report.write_text(json.dumps(report, indent=2) + "\n")


if __name__ == "__main__":
    main()
