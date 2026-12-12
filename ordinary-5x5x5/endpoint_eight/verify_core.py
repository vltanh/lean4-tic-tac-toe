"""Independent replay of materialized endpoint continuations.

The default requires all 246905 predecessors. --allow-partial explicitly
checks a partial research artifact, retaining an exact list of unresolved
predecessors. No closure bitset, search library, or discovery script is loaded.
"""
import argparse
import array
import gzip
import json
import math
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import time

HERE = Path(__file__).resolve().parent
PUBLIC = next(path for path in (HERE.parent, HERE.parent / "ordinary-5x5x5",
                               HERE.parents[1] / "ordinary-5x5x5")
              if (path / "three_round/verify.py").is_file())
sys.path.insert(0, str(PUBLIC))
from three_round.verify import BOARD, local_setup, won
from bulk_verify.verify import require, unique_object, reject_constant, sorted_cells


def certificate(x, o, cert):
    if cert == "OWIN":
        require(won(o), "False O-win leaf")
        return None
    require(isinstance(cert, list) and len(cert) == 2, "Malformed handoff certificate")
    axis, masks = cert
    require(type(axis) is int and 0 <= axis < 3, "Invalid axis")
    require(isinstance(masks, list) and len(masks) == 5 and
            all(type(m) is int and 0 <= m < 1 << 25 for m in masks), "Invalid local masks")
    local, _ = local_setup(frozenset(o), axis, tuple(masks))
    require(not local & (x | o), "Occupied local support cell")
    return [axis, *masks]


def verify(artifact_path, coverage_path, allow_partial=False):
    require(__debug__, "Python assertions must be enabled")
    start = time.monotonic()
    with gzip.open(artifact_path, "rt") as source:
        data = json.load(source, object_pairs_hook=unique_object, parse_constant=reject_constant)
    require(isinstance(data, dict) and set(data) == {
        "format", "base_x", "base_o", "variables", "degree", "direct", "late", "unknown"},
        "Unexpected artifact fields")
    require(data["format"] == "fivecube-endpoint-eight-v1", "Unknown artifact format")
    bx = sorted_cells(data["base_x"], "base_x")
    bo = sorted_cells(data["base_o"], "base_o")
    require(bx == {1, 4, 57, 93} and bo == {0, 31, 33, 62, 91, 124}, "Incorrect endpoint root")
    require(type(data["degree"]) is int and data["degree"] == 3, "Incorrect degree")
    variables = data["variables"]
    sorted_cells(variables, "variables")
    require(variables == sorted(BOARD - bx - bo), "Incomplete variable universe")
    total = math.comb(len(variables), 3)
    require(total == 246905, "Incorrect total")
    coverage_path = Path(coverage_path)
    if coverage_path.suffix == ".gz":
        with gzip.open(coverage_path, "rb") as source:
            raw = source.read()
    else:
        raw = coverage_path.read_bytes()
    require(len(raw) == 4 * total, "Incorrect root coverage length")
    tokens = [int.from_bytes(raw[i:i+4], "little") for i in range(0, len(raw), 4)]
    ranks = {p: i for i, p in enumerate(variables)}
    holes = set()
    require(isinstance(data["unknown"], list), "Malformed unknown list")
    for triple in data["unknown"]:
        ss = sorted_cells(triple, "unresolved triple")
        require(len(ss) == 3 and ss <= set(variables), "Invalid unresolved triple")
        code = sum(math.comb(ranks[p], k) for k, p in enumerate(triple, 1))
        require(code not in holes, "Duplicate unresolved predecessor")
        holes.add(code)
    require(holes == {i for i, token in enumerate(tokens) if not token}, "Unresolved-domain metadata mismatch")
    require(allow_partial or not holes, "Incomplete strategy; use --allow-partial only for research replay")
    require(isinstance(data["direct"], list) and isinstance(data["late"], list), "Malformed proof tables")
    require(len(data["direct"]) < 0x80000000 and len(data["late"]) < 0x80000000, "Too many proof rows")
    with tempfile.TemporaryDirectory(prefix="endpoint-independent-") as temporary:
        directory = Path(temporary)
        normalized = directory / "strategy.txt"
        with normalized.open("w") as target:
            def write(values):
                target.write(" ".join(map(str, values)) + "\n")
            target.write("FIVECUBE-ENDPOINT-V1\n")
            write([4, 6, len(variables), len(data["direct"]), len(data["late"])])
            write(sorted(bx));write(sorted(bo));write(variables)
            for row in data["direct"]:
                require(isinstance(row, list) and len(row) == 2, "Malformed direct row")
                q, cert = row
                require(type(q) is int and q in BOARD - bx - bo, "Illegal direct O7 reply")
                checked = certificate(bx, bo | {q}, cert)
                require(checked is not None, "Direct rows require ordinary handoffs")
                write([q, *checked])
            leaf_count = 0
            for i, node in enumerate(data["late"]):
                require(isinstance(node, dict) and set(node) == {"x", "o", "book"}, "Malformed late node")
                x = sorted_cells(node["x"], "late x")
                o = sorted_cells(node["o"], "late o")
                require(len(x) == len(o) == 7 and bx <= x and bo < o and not x & o,
                        "Invalid late-node position")
                require(not won(x) and not won(o), "Terminal late-node root")
                book = node["book"]
                require(isinstance(book, dict) and all(isinstance(k, str) and k.isdecimal() and
                        str(int(k)) == k for k in book), "Invalid book keys")
                require(set(map(int, book)) == BOARD - x - o, "Incomplete legal X8 domain")
                write([len(x), *sorted(x)]);write([len(o), *sorted(o)]);write([len(book)])
                for b in sorted(map(int, book)):
                    row = book[str(b)]
                    require(isinstance(row, list) and len(row) == 2, "Malformed O8 response")
                    p, cert = row
                    xx = x | {b}
                    require(not won(xx), "X wins at X8 before O's reply")
                    require(type(p) is int and p in BOARD - xx - o, "Illegal O8 reply")
                    checked = certificate(xx, o | {p}, cert)
                    write([b, p, 1] if checked is None else [b, p, 0, *checked])
                    leaf_count += 1
                if (i + 1) % 100 == 0:
                    print("Independent local games:", i + 1, "late nodes,", leaf_count,
                          "leaves; seconds", round(time.monotonic() - start, 2), flush=True)
        executable = directory / "check"
        native_coverage = directory / "coverage.bin"
        native_coverage.write_bytes(raw)
        compiler = shutil.which("g++") or shutil.which("c++")
        require(compiler is not None, "A C++20 compiler is required")
        check_source = HERE / ("check.cpp" if (HERE / "check.cpp").is_file() else "endpoint_check.cpp")
        subprocess.run([compiler, "-O3", "-std=c++20", str(check_source),
                        "-o", str(executable)], check=True)
        command = [str(executable), str(normalized), str(native_coverage)]
        if allow_partial:
            command.append("--allow-partial")
        subprocess.run(command, check=True)
    print("Independent endpoint replay seconds", round(time.monotonic() - start, 2), flush=True)


if __name__ == "__main__":
    p = argparse.ArgumentParser()
    artifact = HERE / ("strategy.json.gz" if (HERE / "strategy.json.gz").is_file() else "endpoint_materialized.json.gz")
    coverage = HERE / ("strategy.coverage.gz" if (HERE / "strategy.coverage.gz").is_file() else "endpoint_materialized.coverage")
    p.add_argument("artifact", type=Path, nargs="?", default=artifact)
    p.add_argument("coverage", type=Path, nargs="?", default=coverage)
    p.add_argument("--allow-partial", action="store_true")
    args = p.parse_args()
    verify(args.artifact, args.coverage, args.allow_partial)
