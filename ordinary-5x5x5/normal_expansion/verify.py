"""Rebuild both conditional families from original support masks, from scratch.

No coverage array, supplied crossing graph, or saved decision diagram is read.
Python checks the exact local games and reconstructs every crossing graph.  The
freshly compiled C++ checker reconstructs those graphs again and proves their
degree-four union by Hall inequalities and a canonical ZDD.
"""
from __future__ import annotations

import argparse
import gc
import gzip
import hashlib
from itertools import product
import json
from math import comb
from pathlib import Path
import resource
import subprocess
import sys
import tempfile
import time

if not __debug__:
    raise SystemExit("Run this verifier with Python assertions enabled.")

ROOT = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT.parent))
from three_round.verify import local_setup
from four_round.verify import LINES as IMPORTED_LINES, covers_twice, defender

BOARD = frozenset(range(125))
O7 = frozenset({0, 4, 31, 33, 62, 91, 124})
COUNTS = {121: 44054, 122: 39612}
MEMORY = 512 * 1024 * 1024
FORMAT = "five-cube-support-family-v1"


def unique_object(pairs):
    value = dict(pairs)
    assert len(value) == len(pairs), "Duplicate JSON object key"
    return value


def load_json(path):
    opener = gzip.open if path.suffix == ".gz" else open
    with opener(path, "rt", encoding="utf-8") as source:
        text = source.read(16 * 1024 * 1024 + 1)
    assert len(text) <= 16 * 1024 * 1024, "Unexpectedly large proof input"
    return json.loads(text, object_pairs_hook=unique_object)


def cells(value, count=None):
    assert isinstance(value, list)
    assert all(type(p) is int and p in BOARD for p in value)
    assert value == sorted(set(value))
    if count is not None:
        assert len(value) == count
    return frozenset(value)


def geometry():
    """Regenerate all length-five geometric lines, without an input line list."""
    lines = set()
    for direction in product((-1, 0, 1), repeat=3):
        if next((d for d in direction if d), 0) != 1:
            continue
        for start in product(range(5), repeat=3):
            if all(0 <= a + 4 * d < 5 for a, d in zip(start, direction)):
                line = frozenset(
                    25 * (start[0] + t * direction[0])
                    + 5 * (start[1] + t * direction[1])
                    + start[2] + t * direction[2]
                    for t in range(5))
                assert len(line) == 5 and line not in lines
                lines.add(line)
    assert len(lines) == 109
    assert lines == {frozenset(e) for e in IMPORTED_LINES}
    return tuple(sorted(lines, key=lambda e: tuple(sorted(e))))


def orientations():
    mapped = []
    for axis in range(3):
        row = []
        for p in range(125):
            xyz = (p // 25, p // 5 % 5, p % 5)
            q = [xyz[i] for i in range(3) if i != axis] + [xyz[axis]]
            row.append(25 * q[0] + 5 * q[1] + q[2])
        assert set(row) == BOARD
        mapped.append(row)
    return mapped


def winning_quads(x, o, lines):
    # A live line has at most one fixed X mark.  Thus four further marks win
    # exactly when they are the other four cells of one such line.
    assert not any(e <= x or e <= o for e in lines)
    assert all(e & o or len(e & x) <= 1 for e in lines)
    result = sorted(tuple(sorted(e - x)) for e in lines
                    if not e & o and len(e & x) == 1)
    assert len(result) == len(set(result)) == 12
    assert all(set(q) <= BOARD - x - o for q in result)
    return [list(q) for q in result]


def reconstruct(x, o, axis, masks, lines, mapped):
    local = frozenset(p for p in BOARD
                      if masks[mapped[p] % 5] >> (mapped[p] // 5) & 1)
    assert not local & (x | o)
    cross = tuple(e for e in lines if not e & o
                  and len({mapped[p] % 5 for p in e}) > 1)
    domain = BOARD - x - o - local
    assert covers_twice(cross, domain), "No base crossing matching"
    edges = [e & domain for e in cross]
    assert all(len(e) >= 2 for e in edges)
    while any(len(e) == 2 for e in edges):
        index = next(i for i, e in enumerate(edges) if len(e) == 2)
        pair = edges.pop(index)
        assert pair <= domain
        domain -= pair
        edges = [e - pair for e in edges]
        assert all(len(e) >= 2 for e in edges)
    assert all(3 <= len(e) <= 5 and e <= domain for e in edges)
    assert len(edges) <= 20
    return local, cross, domain, edges


def prepare(variant, metadata, filename, lines, oriented):
    path = ROOT / f"pair_1_{variant}.json.gz"
    assert set(metadata) == {"variant", "file", "sha256", "supports"}
    assert type(metadata["variant"]) is int and metadata["variant"] == variant
    assert metadata["file"] == path.name
    assert type(metadata["supports"]) is int and metadata["supports"] == COUNTS[variant]
    assert hashlib.sha256(path.read_bytes()).hexdigest() == metadata["sha256"]
    data = load_json(path)
    assert isinstance(data, dict)
    assert set(data) == {"format", "base_x", "base_o", "supports"}
    assert data["format"] == FORMAT
    x = cells(data["base_x"], 4)
    o7 = cells(data["base_o"], 7)
    assert x == {1, 93, 120, variant} and o7 == O7 and not x & o7
    variables = sorted(BOARD - x - o7)
    assert len(variables) == 114 and comb(len(variables), 4) == 6672876
    wins = winning_quads(x, o7, lines)
    rows = data["supports"]
    assert isinstance(rows, list) and len(rows) == COUNTS[variant]
    started = time.monotonic()
    max_edges = 0
    with filename.open("w", encoding="ascii") as output:
        print("NORMAL_EXPANSION_V1", variant, len(rows), file=output)
        for i, row in enumerate(rows, 1):
            assert isinstance(row, list) and len(row) == 3
            occupied, axis, masks = row
            o = cells(occupied, 8)
            assert o7 <= o and len(o - o7) == 1 and not o & x
            assert not any(e <= o for e in lines)
            reply = next(iter(o - o7))
            assert type(axis) is int and axis in range(3)
            assert isinstance(masks, list) and len(masks) == 5
            assert all(type(m) is int and 0 <= m < 1 << 25 for m in masks)
            # The imported exact minimax checks every local planar game.  Its
            # resource allocation is compared with separately regenerated geometry.
            checked_local, checked_cross = local_setup(o, axis, tuple(masks))
            local, cross, domain, edges = reconstruct(
                x, o, axis, masks, lines, oriented[axis])
            assert checked_local == local
            assert {frozenset(e) for e in checked_cross} == set(cross)
            max_edges = max(max_edges, len(edges))
            # Only original support fields cross the process boundary.  C++
            # regenerates the graph and domain, with no supplied graph witness.
            print(reply, axis, *masks, file=output)
            if i % 256 == 0:
                local_setup.cache_clear()
                defender.cache_clear()
                gc.collect()
            if i % 2000 == 0:
                print(f"pair1,{variant}: exact local games and graphs {i}/{len(rows)}; "
                      f"{time.monotonic() - started:.1f} seconds", flush=True)
    local_setup.cache_clear()
    defender.cache_clear()
    print(f"pair1,{variant}: all {len(rows)} local allocations checked; "
          f"at most {max_edges} residual crossing edges", flush=True)
    return wins, time.monotonic() - started


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--family", type=int, choices=tuple(COUNTS),
                        help="Check one family; the default checks both.")
    parser.add_argument("--report", type=Path,
                        help="Write the freshly checked counts and exact complements.")
    args = parser.parse_args()
    # Resource exhaustion is a rejected verification, never a partial success.
    resource.setrlimit(resource.RLIMIT_AS, (MEMORY, MEMORY))
    manifest = load_json(ROOT / "manifest.json")
    assert isinstance(manifest, dict) and set(manifest) == {"format", "families"}
    assert manifest["format"] == "five-cube-normal-expansion-v1"
    entries = manifest["families"]
    assert isinstance(entries, list) and len(entries) == 2
    assert all(isinstance(e, dict) for e in entries)
    assert [e.get("variant") for e in entries] == [121, 122]
    by_variant = {e["variant"]: e for e in entries}
    lines, oriented = geometry(), orientations()
    variants = [args.family] if args.family else list(COUNTS)
    reports = []
    with tempfile.TemporaryDirectory(prefix="five-cube-normal-expansion-") as temp:
        directory = Path(temp)
        binary = directory / "hall_zdd"
        subprocess.run(["g++", "-std=c++20", "-O2", str(ROOT / "hall_zdd.cpp"),
                        "-o", str(binary)], check=True)
        for variant in variants:
            stream = directory / f"pair_{variant}.input"
            report_path = directory / f"pair_{variant}.report.json"
            wins, seconds = prepare(variant, by_variant[variant], stream, lines, oriented)
            gc.collect()
            subprocess.run([str(binary), str(stream), str(report_path)], check=True)
            report = load_json(report_path)
            assert set(report) == {"variant", "supports", "degree", "covered", "domain",
                                   "peak_nodes", "max_rss_kib", "seconds", "complement"}
            assert report["variant"] == variant and report["supports"] == COUNTS[variant]
            assert report["degree"] == 4 and report["domain"] == 6672876
            assert report["covered"] == 6672864 and report["complement"] == wins
            assert report["peak_nodes"] <= 2000000
            assert report["max_rss_kib"] <= 512 * 1024
            report["python_seconds"] = seconds
            reports.append(report)
    result = {"format": "five-cube-normal-expansion-verification-v1", "families": reports}
    if args.report:
        args.report.write_text(json.dumps(result, indent=2) + "\n")
    print("VERIFIED fresh normal-expansion coverage for", len(reports),
          "families; 6,672,864 legal nonwinning X positions per family.", flush=True)


if __name__ == "__main__":
    main()
