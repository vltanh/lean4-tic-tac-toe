"""Reconstruct a complete degree-four handoff family from support rows only."""
from argparse import ArgumentParser
from math import comb
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT.parent))
from bulk_verify.verify import load_table, require, write_normalized
from four_round.verify import LINES


def verify(table_path, compiler="c++", expected=None):
    require(__debug__, "Run Python with assertions enabled")
    require(shutil.which(compiler) is not None, "A C++20 compiler is required")
    data, total = load_table(Path(table_path))
    x, o = set(data["base_x"]), set(data["base_o"])
    require(data["degree"] == 4 and len(x) == 4 and len(o) == 7,
            "This checker requires four fixed X marks and seven fixed O marks")
    require(total == comb(114, 4) == 6672876, "Unexpected position count")
    require(all(set(e) & o or len(set(e) & x) <= 1 for e in LINES),
            "The fixed X marks must be independent on live lines")
    wins = {frozenset(e) - x for e in LINES if not set(e) & o and len(set(e) - x) == 4}
    nonwinning = total - len(wins)
    if "covered" in data:
        require(data["covered"] == nonwinning, "Incorrect advertised coverage")
    if expected is not None:
        require(set(expected) == {"base_x", "base_o", "supports", "nonwinning", "winning_exclusions"},
                "Unexpected scope fields")
        actual = {"base_x": data["base_x"], "base_o": data["base_o"],
                  "supports": len(data["supports"]), "nonwinning": nonwinning,
                  "winning_exclusions": len(wins)}
        require(actual == expected, "The input does not match the promised family")
    with tempfile.TemporaryDirectory(prefix="five-cube-support-union-") as temporary:
        directory = Path(temporary)
        source, binary = directory / "table.input", directory / "check"
        write_normalized(data, source)
        subprocess.run([compiler, "-std=c++20", "-O3", str(ROOT / "check.cpp"),
                        "-o", str(binary)], check=True)
        subprocess.run([str(binary), str(source)], check=True)
    print("VERIFIED complete support-only family:", nonwinning,
          "nonwinning positions;", len(wins), "geometric X-win exclusions.", flush=True)
    return {"nonwinning": nonwinning, "winning_exclusions": len(wins),
            "total": total, "supports": len(data["supports"])}


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("table", type=Path, help="Original support JSON, optionally gzip compressed")
    parser.add_argument("--compiler", default="c++")
    args = parser.parse_args()
    verify(args.table, compiler=args.compiler)


if __name__ == "__main__":
    main()
