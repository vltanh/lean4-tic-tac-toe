"""Translate normalized local defense certificates into Lean proof modules."""

import argparse
from collections import defaultdict, deque
import json
from pathlib import Path


MODULE = "TicTacToe.«3D».Normal.Six.Certificate"
DIRECTORY = Path(__file__).parent / "Certificate"
ROWS_PER_FILE = 112


def family_code(family):
    return "[" + ", ".join(f"{target:#x}" for target in family) + "]"


def part(layout, family):
    return f"⟨{layout}, {family_code(family)}⟩"


def proof_tuple(names):
    return "⟨" + ", ".join([*names, "True.intro"]) + "⟩" if names else "True.intro"


def local_row(family, entry, labels):
    name = f"defense{labels[tuple(family)]}"
    size = max(family).bit_length() if family else 0
    rendered = family_code(family)
    first = f"public theorem {name} : Defense {size} {rendered} :="
    verify = "(by decide +kernel)"
    if not entry:
        return [first, "  no_targets", ""]
    if isinstance(entry[0], int):
        p, q, child, layout = entry
        parts = [part([p, q], [3])]
        deps = ["split_pair"]
        if child:
            parts.append(part(layout, child))
            deps.append(f"defense{labels[tuple(child)]}")
        return [first,
                f"  from_parts {rendered} [{', '.join(parts)}] {proof_tuple(deps)} {verify}", ""]
    moves = [(p, q) for p, q, _, _ in entry]
    proof = []
    for p, q, child, layout in entry:
        parts = f"[{part(layout, child)}]" if child else "[]"
        deps = [f"defense{labels[tuple(child)]}"] if child else []
        proof.append(f"compose {rendered} {1 << p:#x} {1 << q:#x} {parts} {proof_tuple(deps)} {verify}")
    branches = ",\n     ".join([*proof, "True.intro"])
    return [first, f"  with_replies {rendered} {moves} {verify} {verify} {verify}",
            f"    ⟨{branches}⟩", ""]


def emit_local_certificate(rows, only):
    ordered = sorted(rows, key=lambda row: (max(row[0]).bit_length() if row[0] else 0, row[0]))
    labels = {tuple(family): i for i, (family, _) in enumerate(ordered)}
    grouped = defaultdict(list)
    for family, data in ordered:
        grouped[max(family).bit_length() if family else 0].append((family, data))

    previous = None
    for size, parents in grouped.items():
        requirement = (f"{MODULE}.Local.Cells{previous}" if previous is not None
                       else "TicTacToe.Common.LocalFamilies")
        previous = size
        if only is not None and size > only:
            continue
        files = []
        for offset in range(0, len(parents), ROWS_PER_FILE):
            file = f"Cells{size}Part{offset // ROWS_PER_FILE}"
            files.append(file)
            text = ["module", f"public import {requirement}", "", "namespace SixCube.Certificate",
                    "", "open TicTacToe.LocalFamilies", "", "set_option maxRecDepth 12000",
                    "set_option maxHeartbeats 0", ""]
            for family, data in parents[offset:offset + ROWS_PER_FILE]:
                text.extend(local_row(family, data, labels))
            text.append("end SixCube.Certificate")
            (DIRECTORY / "Local" / f"{file}.lean").write_text("\n".join(text) + "\n")
        body = ["module", ""] + [f"public import {MODULE}.Local.{file}" for file in files]
        (DIRECTORY / "Local" / f"Cells{size}.lean").write_text("\n".join(body) + "\n")
    return labels, max(grouped)


def emit_components(book, bindings, labels, maximum):
    folder = DIRECTORY / "Parts"
    folder.mkdir(exist_ok=True)
    files = []
    for offset in range(0, len(bindings), ROWS_PER_FILE):
        file = f"Part{offset // ROWS_PER_FILE}"
        files.append(file)
        header = [
            "module",
            f"public import {MODULE}.Local.Cells{maximum}",
            f"public import {MODULE}.Handoff", "", "@[expose] public section",
            "namespace SixCube.Certificate", "", "set_option maxRecDepth 12000",
            "set_option maxHeartbeats 0", "",
        ]
        for i in range(offset, min(offset + ROWS_PER_FILE, len(bindings))):
            ids, points = book["components"][i]
            family, layout = bindings[i]
            footprint = [points[p] for p in layout]
            line_ids = "[" + ", ".join(f"lineId {line}" for line in ids) + "]"
            header.extend([
                f"def component{i} : Component :=",
                f"  Component.checked ({part(footprint, family)})",
                f"    defense{labels[tuple(family)]} {line_ids} (by decide +kernel)",
                "",
            ])
        header.append("end SixCube.Certificate")
        (folder / f"{file}.lean").write_text("\n".join(header) + "\n")
    imports = ["module", ""] + [f"public import {MODULE}.Parts.{file}" for file in files]
    (DIRECTORY / "Parts.lean").write_text("\n".join(imports) + "\n")


def opening_name(a, b):
    return f"opened_{a:x}_{b:x}"


def opening_statement(a, b):
    return (f"public theorem {opening_name(a, b)} :\n"
            f"    LocalBook (@Win 216 targets.toList) (marked {a:#x}) (marked {b:#x}) :=")


def emit_openings(book):
    ranks = defaultdict(list)
    seen = set()

    def flatten(a, b, tree):
        if (a, b) in seen:
            return
        seen.add((a, b))
        ranks[a.bit_count()].append((a, b, tree))
        if isinstance(tree, dict):
            for x, (q, child) in tree.items():
                flatten(a | 1 << int(x), b | 1 << q, child)

    for first, tree in book["roots"].items():
        flatten(1 << int(first), 1 << book["first_defender_move"], tree)
    folder = DIRECTORY / "Openings"
    folder.mkdir(exist_ok=True)
    for rank in sorted(ranks, reverse=True):
        states = sorted(ranks[rank], key=lambda row: row[:2])
        files = []
        requires = f"{MODULE}.Openings.Round{rank + 1}" if rank + 1 in ranks else f"{MODULE}.Parts"
        for offset in range(0, len(states), 32):
            file = f"Round{rank}Part{offset // 32}"
            files.append(file)
            text = ["module", f"public import {requires}", "", "namespace SixCube.Certificate",
                    "", "open TicTacToe.LocalFamilies", "", "set_option maxHeartbeats 0",
                    "set_option maxRecDepth 12000", ""]
            verify = "(by decide +kernel)"
            for a, b, tree in states[offset:offset + 32]:
                text.append(opening_statement(a, b))
                if isinstance(tree, list):
                    parts = ",\n     ".join(f"component{i}" for i in tree)
                    occupied = [i for i in range(216) if b >> i & 1]
                    text.extend([
                        f"  handoff {a:#x} {b:#x} {occupied}",
                        f"    [{parts}]",
                        f"    {' '.join([verify] * 5)}",
                        "",
                    ])
                else:
                    moves = [(int(p), q) for p, (q, _) in sorted(tree.items(), key=lambda kv: int(kv[0]))]
                    proofs = [
                        f"at_marks {verify} {verify} {opening_name(a | 1 << p, b | 1 << q)}"
                        for p, q in moves
                    ]
                    text.extend([
                        f"  with_moves targets.toList {a:#x} {b:#x} {moves}",
                        f"    {verify}",
                        "    ⟨" + ",\n     ".join([*proofs, "True.intro"]) + "⟩",
                        "",
                    ])
            text.append("end SixCube.Certificate")
            (folder / f"{file}.lean").write_text("\n".join(text) + "\n")
        imports = ["module", ""] + [f"public import {MODULE}.Openings.{file}" for file in files]
        (folder / f"Round{rank}.lean").write_text("\n".join(imports) + "\n")


def emit_first_moves(book):
    def coords(i):
        return i // 36, i // 6 % 6, i % 6

    def cell(x, y, z):
        return 36 * x + 6 * y + z

    def table(move):
        return tuple(cell(*move(*coords(i))) for i in range(216))

    def between(x, a, b):
        edge = min(x, 5 - x)
        edge = b if edge == a else a if edge == b else edge
        return 5 - edge if x >= 3 else edge

    def exchange(a, b):
        return table(lambda x, y, z: tuple(between(p, a, b) for p in (x, y, z)))

    identity = tuple(range(216))
    generators = {
        "swapXY": table(lambda x, y, z: (y, x, z)),
        "swapYZ": table(lambda x, y, z: (x, z, y)),
        "flipX": table(lambda x, y, z: (5 - x, y, z)),
        "swapReversal01": exchange(0, 1),
        "swapReversal12": exchange(1, 2),
    }
    codes = {identity: "sym0"}
    definitions = [
        "module", f"public import {MODULE}.Geometry", "", "@[expose] public section",
        "namespace SixCube.Certificate", "", "open TicTacToe.Ordinary (Permutation Symmetry image)", "",
        "def lookup (table : Nat) (p : Point) : Point :=",
        "  Fin.ofNat 216 ((table >>> (8 * p.val)) &&& 255)", "",
        "theorem preserve_table (P : Permutation 216)",
        "    (checked : targets.toList.all (fun m => targets.toList.contains (image P.forward m)) = true) :",
        "    TicTacToe.Ordinary.Preserves 6 3 P := by",
        "  intro m known",
        "  apply (target_geometry.mem_iff).mp",
        "  simpa using List.all_eq_true.mp checked m ((target_geometry.mem_iff).mpr known)", "",
        "def involution (table : Nat) (inv : ∀ p, lookup table (lookup table p) = p)",
        "    (checked : targets.toList.all (fun m => targets.toList.contains (image (lookup table) m)) = true) :",
        "    Symmetry 6 3 :=",
        "  ⟨⟨lookup table, lookup table, inv, inv⟩, preserve_table _ checked, preserve_table _ checked⟩", "",
        "set_option maxRecDepth 16000", "set_option maxHeartbeats 0", "",
    ]
    for label, perm in {"sym0": identity, **generators}.items():
        packed = sum(p << (8 * i) for i, p in enumerate(perm))
        definitions.extend([
            f"def {label} : Symmetry 6 3 :=",
            f"  involution {packed:#x} (by decide +kernel) (by decide +kernel)", "",
        ])
    queue = deque([identity])
    roots = [int(first) for first in book["roots"]]
    cases = {}
    while queue and len(cases) < 216:
        perm = queue.popleft()
        for p in roots:
            cases.setdefault(perm[p], (p, perm[book["first_defender_move"]], codes[perm]))
        for label, generator in generators.items():
            next_perm = tuple(generator[q] for q in perm)
            if next_perm in codes:
                continue
            key = f"sym{len(codes)}"
            codes[next_perm] = key
            queue.append(next_perm)
            definitions.append(f"def {key} : Symmetry 6 3 := {label}.compose {codes[perm]}")
    assert len(cases) == 216
    definitions.extend(["", "end SixCube.Certificate"])
    (DIRECTORY / "Symmetries.lean").write_text("\n".join(definitions) + "\n")

    verify = "(by decide +kernel)"
    moves = [(p, cases[p][1]) for p in sorted(cases)]
    first_b = book["first_defender_move"]
    proofs = [
        f"transform_opening {sym} (p := {first}) (q := {first_b}) (x := {x}) (o := {o}) "
        f"{verify} {verify} {opening_name(1 << first, 1 << first_b)}"
        for x, (first, o, sym) in sorted(cases.items())
    ]
    text = [
        "module", f"public import {MODULE}.Openings.Round1", f"public import {MODULE}.Symmetries",
        f"public import {MODULE}.Board", "", "namespace SixCube.Certificate", "",
        "open TicTacToe.Bitboard (bit)",
        "open TicTacToe.LocalFamilies", "",
        "private theorem transform_opening (P : TicTacToe.Ordinary.Symmetry 6 3) {p q x o : Point}",
        "    (first : P.forward p = x) (reply : P.forward q = o)",
        "    (h : LocalBook (@Win 216 targets.toList) (marked (bit p)) (marked (bit q))) :",
        "    LocalBook (@Win 216 targets.toList) (marked (bit x)) (marked (bit o)) := by",
        "  have cover : ∀ t ∈ targets.toList, TicTacToe.Ordinary.image P.backward t ∈ targets.toList := by",
        "    intro t ht",
        "    exact (target_geometry.mem_iff).mpr (P.back_preserves t ((target_geometry.mem_iff).mp ht))",
        "  have book := transport_after_opening P.toPermutation cover",
        "    (by simpa only [marked_one] using h)",
        "  simpa only [marked_one, first, reply] using book", "",
        "set_option maxHeartbeats 0 in", "set_option maxRecDepth 16000 in",
        "public theorem full_defense : Defense 216 targets.toList :=",
        f"  with_replies targets.toList {moves} {verify} {verify} {verify}",
        "    ⟨" + ",\n     ".join([*proofs, "True.intro"]) + "⟩", "",
        "end SixCube.Certificate",
    ]
    (DIRECTORY / "First.lean").write_text("\n".join(text) + "\n")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("local_graph", type=Path)
    parser.add_argument("--max-cells", type=int)
    parser.add_argument("--strategy", type=Path)
    parser.add_argument("--bindings", type=Path)
    args = parser.parse_args()
    with args.local_graph.open() as f:
        labels, maximum = emit_local_certificate(json.load(f), args.max_cells)
    if args.strategy:
        if not args.bindings:
            parser.error("--strategy requires --bindings")
        with args.strategy.open() as f, args.bindings.open() as parts:
            book = json.load(f)
            emit_components(book, json.load(parts), labels, maximum)
            emit_openings(book)
            emit_first_moves(book)
