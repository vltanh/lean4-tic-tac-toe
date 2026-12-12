"""Independently verify a complete table of planar-support handoffs.

Python checks the schema and solves every local game. A freshly compiled
C++20 program enumerates the complete table. One matching per used support
reduces its crossing-line obligations to exact component Hall inequalities.
Neither phase imports or links any discovery code.
"""
from argparse import ArgumentParser
import gzip
import json
import math
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import time

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))
from three_round.verify import BOARD, cells, local_setup, won

HERE = Path(__file__).resolve().parent
REQUIRED = {"base_x", "base_o", "degree", "variables", "supports"}
OPTIONAL = {"covered", "total", "seconds"}


def require(condition, message):
    if not condition:
        raise ValueError(message)


def unique_object(pairs):
    result = dict(pairs)
    require(len(result) == len(pairs), "Duplicate JSON object key")
    return result


def reject_constant(value):
    raise ValueError(f"Non-finite JSON number: {value}")


def open_input(path, mode):
    return gzip.open(path, mode) if path.suffix == ".gz" else path.open(mode)


def sorted_cells(value, label):
    result = cells(value)
    require(value == sorted(result), f"{label} must be sorted")
    return frozenset(result)


def load_table(path):
    with open_input(path, "rt") as source:
        data = json.load(source, object_pairs_hook=unique_object,
                         parse_constant=reject_constant)
    require(isinstance(data, dict), "The JSON root must be an object")
    require(REQUIRED <= set(data) <= REQUIRED | OPTIONAL,
            "Unexpected or missing JSON fields")
    x = sorted_cells(data["base_x"], "base_x")
    o = sorted_cells(data["base_o"], "base_o")
    require(not x & o, "The fixed occupied sets overlap")
    require(not won(x) and not won(o), "The fixed position is already terminal")
    degree = data["degree"]
    require(type(degree) is int and 1 <= degree <= 4,
            "degree must be an integer from 1 through 4")
    require(len(x) + degree == len(o) + 1,
            "The position before O's reply must have one more X mark than O mark")
    variables = data["variables"]
    sorted_cells(variables, "variables")
    require(variables == sorted(BOARD - x - o),
            "variables must list every cell outside the fixed occupied sets")
    require(len(variables) >= degree, "Too few variable cells")
    total = math.comb(len(variables), degree)
    if "total" in data:
        require(type(data["total"]) is int and data["total"] == total,
                "Incorrect descriptive total")
    if "covered" in data:
        require(type(data["covered"]) is int and 0 <= data["covered"] <= total,
                "Invalid descriptive covered count")
    if "seconds" in data:
        value = data["seconds"]
        require(type(value) in (int, float) and math.isfinite(value) and value >= 0,
                "Invalid descriptive elapsed time")
    rows = data["supports"]
    require(isinstance(rows, list) and len(rows) < 0xffffffff,
            "supports must be a list with fewer than 0xffffffff rows")
    started = last_report = time.monotonic()
    for i, row in enumerate(rows):
        require(isinstance(row, list) and len(row) == 3,
                f"Support {i + 1}: expected [final_o, axis, masks]")
        final_o = sorted_cells(row[0], f"Support {i + 1} final_o")
        require(o < final_o and len(final_o) == len(o) + 1 and not final_o & x,
                f"Support {i + 1}: expected exactly one legal added O mark")
        axis, masks = row[1:]
        require(type(axis) is int and 0 <= axis <= 2,
                f"Support {i + 1}: invalid axis")
        require(isinstance(masks, list) and len(masks) == 5 and
                all(type(m) is int and 0 <= m < 1 << 25 for m in masks),
                f"Support {i + 1}: invalid local masks")
        local, _ = local_setup(final_o, axis, tuple(masks))
        require(not local & (x | final_o),
                f"Support {i + 1}: occupied local support cell")
        if time.monotonic() - last_report >= 10:
            print(f"Checked local games for {i + 1}/{len(rows)} supports.", flush=True)
            last_report = time.monotonic()
    print(f"Checked all local games: {len(rows)} supports; "
          f"{total:,} table positions ({time.monotonic() - started:.2f}s).", flush=True)
    return data, total


def write_normalized(data, path):
    """Only original cells, masks and the axis cross the language boundary."""
    with path.open("w", encoding="ascii") as target:
        target.write("FIVECUBE-BULK-V1\n")
        target.write(" ".join(map(str, (data["degree"], len(data["base_x"]),
                                       len(data["base_o"]), len(data["variables"]),
                                       len(data["supports"])))) + "\n")
        for key in ("base_x", "base_o", "variables"):
            target.write(" ".join(map(str, data[key])) + "\n")
        for final_o, axis, masks in data["supports"]:
            target.write(" ".join(map(str, (len(final_o), *final_o, axis, *masks))) + "\n")


def copy_coverage(source, destination, total):
    expected, copied = total * 4, 0
    with open_input(source, "rb") as incoming, destination.open("wb") as outgoing:
        while chunk := incoming.read(1 << 20):
            copied += len(chunk)
            require(copied <= expected, "Coverage file is too long")
            outgoing.write(chunk)
    require(copied == expected,
            f"Coverage size is {copied} bytes; expected {expected}")


def inferred_coverage(path):
    name = str(path)
    if name.endswith(".gz"):
        name = name[:-3]
    require(name.endswith(".json"), "Specify the coverage path explicitly")
    plain = Path(name[:-5] + ".coverage")
    if plain.is_file():
        return plain
    compressed = Path(str(plain) + ".gz")
    require(compressed.is_file(), f"No coverage file found for {path}")
    return compressed


def verify_many(tables, compiler="c++", *, fresh_matchings=False, audit_hall=False):
    """Check several (JSON, coverage-or-None) pairs with one fresh compiler run."""
    require(__debug__, "Run Python with assertions enabled")
    require(not (fresh_matchings and audit_hall), "Choose only one matching audit mode")
    require(shutil.which(compiler) is not None, f"C++ compiler not found: {compiler}")
    with tempfile.TemporaryDirectory(prefix="fivecube-bulk-check-") as temporary:
        directory = Path(temporary)
        normalized, coverage = directory / "table.txt", directory / "coverage.bin"
        executable = directory / "check"
        subprocess.run([compiler, "-O3", "-std=c++20", str(HERE / "check.cpp"),
                        "-o", str(executable)], check=True)
        for json_path, coverage_path in tables:
            json_path = Path(json_path)
            coverage_path = (Path(coverage_path) if coverage_path is not None
                             else inferred_coverage(json_path))
            data, total = load_table(json_path)
            write_normalized(data, normalized)
            copy_coverage(coverage_path, coverage, total)
            mode = (["--fresh-matchings"] if fresh_matchings else
                    ["--audit-hall"] if audit_hall else [])
            subprocess.run([str(executable), str(normalized), str(coverage), *mode], check=True)


def verify(json_path, coverage_path=None, compiler="c++", *,
           fresh_matchings=False, audit_hall=False):
    verify_many([(json_path, coverage_path)], compiler,
                fresh_matchings=fresh_matchings, audit_hall=audit_hall)


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("table", type=Path, help="Table JSON, optionally gzip compressed")
    parser.add_argument("coverage", type=Path, nargs="?",
                        help="Little-endian uint32 coverage, optionally gzip compressed")
    parser.add_argument("--compiler", default="c++", help="C++20 compiler executable")
    modes = parser.add_mutually_exclusive_group()
    modes.add_argument("--fresh-matchings", action="store_true",
                       help="use the original fresh matching for every position")
    modes.add_argument("--audit-hall", action="store_true",
                       help="compare Hall and fresh matching on every position")
    args = parser.parse_args()
    verify(args.table, args.coverage, args.compiler,
           fresh_matchings=args.fresh_matchings, audit_hall=args.audit_hall)


if __name__ == "__main__":
    try:
        main()
    except (AssertionError, ValueError, OSError, subprocess.CalledProcessError) as error:
        raise SystemExit(f"Verification failed: {error}") from error
