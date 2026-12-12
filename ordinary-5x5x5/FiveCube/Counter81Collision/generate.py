"""Render kernel-checkable proofs for the published counter81 collision.

Python chooses finite proof terms.  Lean checks every local reply, component
embedding, geometric line, ordinary counter step, and forced transition.
No saved minimax truth or native decision procedure is a proof premise.
"""
if not __debug__:
    raise RuntimeError("Assertions required")

import argparse
from functools import lru_cache
import hashlib
import importlib.util
import itertools
import json
from pathlib import Path
import resource
import subprocess
import sys
import time

import pynauty

HERE = Path(__file__).resolve().parent
CASE = HERE.parents[1]
ROOT = CASE.parent
sys.path[:0] = [str(CASE), str(CASE / "strategy_extensions")]
from endpoint0_120.proof import bounded_runtime
from three_round import verify as v
from three_round.lift_response import matching_pairs

MODULE = "FiveCube.Counter81Collision"
C = frozenset((0, 1, 31, 78, 91, 104))
D = frozenset((4, 20, 33, 43, 62))
ENDS = (24, 100)
BOARD = frozenset(range(125))


def points(mask):
    return tuple(p for p in range(mask.bit_length()) if mask >> p & 1)


def mask(cells):
    return sum(1 << p for p in cells)


@lru_cache(maxsize=10000)
def canonical(family):
    if not family:
        return (), ()
    n = max(family).bit_length()
    adjacency = {p: [] for p in range(n + len(family))}
    for i, edge in enumerate(family, n):
        for p in points(edge):
            adjacency[p].append(i)
            adjacency[i].append(p)
    graph = pynauty.Graph(n + len(family), adjacency_dict=adjacency,
                         vertex_coloring=[set(range(n)), set(range(n, n + len(family)))])
    order = tuple(pynauty.canon_label(graph)[:n])
    assert sorted(order) == list(range(n))
    rank = {p: i for i, p in enumerate(order)}
    result = tuple(sorted(sum(1 << rank[p] for p in points(edge)) for edge in family))
    return result, order


def normalize(edges):
    small = []
    for edge in sorted(set(edges), key=lambda e: (e.bit_count(), e)):
        if not any(t & edge == t for t in small):
            small.append(edge)
    active = 0
    for edge in small:
        active |= edge
    layout = points(active)
    compressed = tuple(sorted(sum(1 << i for i, p in enumerate(layout) if e >> p & 1)
                              for e in small))
    result, order = canonical(compressed)
    return result, tuple(layout[i] for i in order)


def pairing(family):
    if 2 * len(family) > max(family).bit_length():
        return None
    slots = [points(edge) for edge in family for _ in range(2)]
    owner = {}

    def place(slot, seen):
        for p in slots[slot]:
            if p in seen:
                continue
            seen.add(p)
            if p not in owner or place(owner[p], seen):
                owner[p] = slot
                return True
        return False

    if not all(place(slot, set()) for slot in range(len(slots))):
        return None
    inverse = {slot: p for p, slot in owner.items()}
    return [sorted((inverse[2*i], inverse[2*i+1])) for i in range(len(family))]


def fresh_lines():
    lines = set()
    for direction in itertools.product((-1, 0, 1), repeat=3):
        if next((c for c in direction if c), 0) != 1:
            continue
        for start in itertools.product(range(5), repeat=3):
            if all(0 <= p + 4*d < 5 for p, d in zip(start, direction)):
                lines.add(frozenset(25*(start[0] + t*direction[0]) +
                                    5*(start[1] + t*direction[1]) +
                                    start[2] + t*direction[2] for t in range(5)))
    assert len(lines) == 109 and lines == set(map(frozenset, v.LINES))
    return tuple(sorted(lines, key=lambda l: tuple(sorted(l))))


def meta(path):
    data = path.read_bytes()
    return {"bytes": len(data), "sha256": hashlib.sha256(data).hexdigest()}


def generate(output):
    begun = time.monotonic()
    output.mkdir(parents=True, exist_ok=True)
    assert not any(output.glob("*.lean")), "Use a fresh output directory for regeneration"
    source_path = CASE / "counter81_collision/strategy.js"
    source = json.loads(subprocess.check_output(
        ["node", "-e", "process.stdout.write(JSON.stringify(require(process.argv[1]).sourceData))",
         str(source_path)], text=True))
    assert [entry["ghost"] for entry in source] == list(ENDS)
    renderer_path = ROOT / "TicTacToe/3D/Normal/Six/generate_lean_certificate.py"
    spec = importlib.util.spec_from_file_location("counter81_local_renderer", renderer_path)
    renderer = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(renderer)
    lines = fresh_lines()

    def won(x):
        return any(line <= x for line in lines)

    def holes(x, o):
        return {next(iter(line-x)) for line in lines if not line & o and len(line & x) == 4}

    boards = [(C, D | {81})]
    index = {boards[0]: 0}
    transitions, quiet = {}, {}
    for i, (x, o) in enumerate(boards):
        forced, selected = [], []
        assert not x & o and len(x) == len(o) and not won(x) and not won(o)
        assert not set(ENDS) & (x | o)
        for p in sorted(BOARD-x-o):
            assert not won(x | {p})
            hs = holes(x | {p}, o)
            if p in ENDS or not hs:
                selected.append(p)
                assert all(not won(x | {p, q}) for q in BOARD-x-o-{p})
            else:
                assert len(hs) == 1
                h, = hs
                assert h not in ENDS and h not in x | o | {p}
                child = (x | {p}, o | {h})
                if child not in index:
                    index[child] = len(boards)
                    boards.append(child)
                forced.append((p, h, index[child]))
        transitions[i], quiet[i] = forced, selected
        assert len(set(selected)-set(ENDS)) == 107
        assert max(len(x)-6, 0) <= 2
    assert len(boards) == 9 and sum(map(len, transitions.values())) == 12
    assert sum(len(vv)-2 for vv in quiet.values()) == 963

    rows, originals, bindings = {}, {}, {}
    with bounded_runtime() as defend:
        def visit(family):
            if family in rows:
                return
            assert len(rows) < 30000 and defend(family)
            if not family:
                rows[family] = []
                return
            pairs = pairing(family)
            if pairs is not None:
                rows[family] = {"pairs": pairs}
                return
            n = max(family).bit_length()
            assert all(e.bit_count() >= 2 for e in family)
            for edge in family:
                if edge.bit_count() != 2:
                    continue
                p, q = points(edge)
                child, layout = normalize(e & ~edge for e in family if e & edge != edge)
                if defend(child):
                    visit(child)
                    rows[family] = [p, q, list(child), list(layout)]
                    return
            replies = []
            for p in range(n):
                short = [e & ~(1 << p) for e in family]
                threats = {e for e in short if e.bit_count() == 1}
                assert len(threats) <= 1
                candidates = points(next(iter(threats))) if threats else tuple(q for q in range(n) if q != p)
                for q in candidates:
                    child, layout = normalize(e for e in short if not e >> q & 1)
                    if defend(child):
                        visit(child)
                        replies.append([p, q, list(child), list(layout)])
                        break
                else:
                    raise AssertionError(("missing local reply", family, p))
            rows[family] = replies

        for entry in source:
            g = entry["ghost"]
            mate, = set(ENDS)-{g}
            x, o = frozenset(entry["x"]), frozenset(entry["o"])
            assert x == C | {g} and o == D | {81, mate}
            cert = entry["certificate"]
            v.check_cert(set(x), set(o), cert)
            axis, masks = cert
            support, crossing = v.local_setup(o, axis, tuple(masks))
            assert not support & (x | o | {26, 52, 61, 121})
            mapped = v.ORIENTED[axis]
            planar = [[] for _ in range(5)]
            for line in lines:
                if line & o:
                    continue
                layers = {mapped[p] % 5 for p in line}
                if len(layers) == 1:
                    planar[next(iter(layers))].append(line & support)
            components = []
            for edges in planar:
                physical = sorted(set().union(*edges) if edges else set())
                rank = {p: j for j, p in enumerate(physical)}
                family, layout = normalize(sum(1 << rank[p] for p in edge) for edge in edges)
                visit(family)
                components.append((family, [physical[j] for j in layout]))
            pairs = matching_pairs(crossing, BOARD-x-o-support)
            assert {frozenset((26, 52)), frozenset((61, 121))} <= set(map(frozenset, pairs))
            originals[g] = (components, pairs)
            for i, (bx, bo) in enumerate(boards):
                xx, oo = bx | {g}, bo | {mate}
                bound = list(components)
                bound.extend(((3,), list(pair)) for pair in pairs if not set(pair) & (xx | oo))
                occupied, targets = set(), []
                for family, layout in bound:
                    assert len(layout) == len(set(layout)) and not set(layout) & (xx | oo | occupied)
                    occupied.update(layout)
                    targets.extend(frozenset(layout[j] for j in points(edge)) for edge in family)
                assert all(any(target <= line for target in targets) for line in lines if not line & oo)
                bindings[i, g] = bound
                v.check_cert(set(xx), set(oo), cert)

    ordered = sorted(rows, key=lambda f: (max(f).bit_length() if f else 0, f))
    labels = {family: i for i, family in enumerate(ordered)}

    def header(imports):
        return [*["import " + name for name in imports], "", "namespace " + MODULE, "",
                "open TicTacToe.LocalFamilies", "", "set_option maxRecDepth 12000",
                "set_option maxHeartbeats 0", ""]

    def save(name, content):
        (output/(name + ".lean")).write_text("\n".join([*content, "", "end " + MODULE, ""]))

    for offset in range(0, len(ordered), 112):
        chunk = offset//112
        predecessor = MODULE + ".Local" + str(chunk-1) if chunk else "FiveCube.BitboardDefense"
        content = header([predecessor])
        for family in ordered[offset:offset+112]:
            if isinstance(rows[family], dict):
                pairs = rows[family]["pairs"]
                rendered = renderer.family_code(family)
                parts = ", ".join(renderer.part(pair, [3]) for pair in pairs)
                proof = renderer.proof_tuple(["split_pair"]*len(pairs))
                content += [f"theorem defense{labels[family]} : Defense {max(family).bit_length()} {rendered} :=",
                            f"  from_parts {rendered} [{parts}] {proof} (by decide +kernel)", ""]
            else:
                content += [line.replace("public theorem", "theorem")
                            for line in renderer.local_row(family, rows[family], labels)]
        save("Local" + str(chunk), content)
    last_local = MODULE + ".Local" + str((len(ordered)-1)//112)

    content = header(["FiveCube.ForcedCounter"])
    content += [f"def initialX : Nat := {mask(C):#x}", f"def initialO : Nat := {mask(D):#x}",
                "def setup : Fin 125 := 81", ""]
    for i, (x, o) in enumerate(boards):
        content += [f"def x{i} : Nat := {mask(x):#x}", f"def o{i} : Nat := {mask(o):#x}",
                    f"def variants{i} : Nat := {mask(quiet[i]):#x}", "",
                    f"theorem quiet_safe{i} : TicTacToe.Ordinary.noWinAcross",
                    f"    (TicTacToe.Bitboard.lineMasks 5 3) o{i} x{i} variants{i} = true := by",
                    "  decide +kernel", "",
                    f"theorem arrivals{i} : ∀ p : Fin 125,",
                    f"    TicTacToe.Bitboard.vacant x{i} o{i} p = true →",
                    f"      variants{i}.testBit p.val = true ∨ " +
                    " ∨ ".join([f"p = {p}" for p, _, _ in transitions[i]] + ["False"]) + " := by",
                    "  decide +kernel", "",
                    f"def counterO{i} : Nat := TicTacToe.Bitboard.put",
                    f"  (TicTacToe.Bitboard.put o{i} (24 : Fin 125)) (100 : Fin 125)", "",
                    f"theorem counter_wins{i} : HasLine (BitboardDefense.marks counterO{i}) := by",
                    f"  apply (CounterDefense.common_iff counterO{i}).mp",
                    "  apply (TicTacToe.Bitboard.hasLine_iff ..).mp", "  decide +kernel", ""]
        for g in ENDS:
            mate, = set(ENDS)-{g}
            content += [f"def sourceX{i}_{g} : Nat := TicTacToe.Bitboard.put x{i} ({g} : Fin 125)",
                        f"def sourceO{i}_{g} : Nat := TicTacToe.Bitboard.put o{i} ({mate} : Fin 125)", ""]
    save("Positions", content)

    content = header([last_local, MODULE + ".Positions"])
    for i in range(len(boards)):
        for g in ENDS:
            bound = bindings[i, g]
            parts = [renderer.part(layout, family) for family, layout in bound]
            proofs = ["split_pair" if family == (3,) else f"defense{labels[family]}" for family, _ in bound]
            content += [f"def parts{i}_{g} : List (Part 125) :=", "  [" + ",\n   ".join(parts) + "]", "",
                        f"theorem parts{i}_{g}_defended : PartsProofs parts{i}_{g} :=",
                        "  " + renderer.proof_tuple(proofs), "",
                        f"theorem endpoint{i}_{g} : SixCube.LocalBook HasLine",
                        f"    (BitboardDefense.marks sourceX{i}_{g}) (BitboardDefense.marks sourceO{i}_{g}) :=",
                        f"  BitboardDefense.parts_book sourceX{i}_{g} sourceO{i}_{g}",
                        f"    parts{i}_{g} parts{i}_{g}_defended (by decide +kernel)", ""]
    save("Sources", content)

    content = header([MODULE + ".Sources"])
    for i in reversed(range(len(boards))):
        content += [f"theorem board{i}_nonloss (fuel : Nat) :",
                    f"    ¬XWins fuel true (BitboardDefense.marks x{i}) (BitboardDefense.marks o{i}) := by",
                    "  apply ForcedCounter.two_endpoint_nonloss fuel _ _ (cellOf 24) (cellOf 100)",
                    f"    (fun p => variants{i}.testBit (idOf p).val = true)",
                    "  · decide +kernel",
                    f"  · exact (CounterDefense.vacant_cell x{i} o{i} (cellOf 24)).mp (by decide +kernel)",
                    f"  · exact (CounterDefense.vacant_cell x{i} o{i} (cellOf 100)).mp (by decide +kernel)",
                    f"  · intro p q _ selected legal",
                    f"    exact ForcedCounter.across_safe_at x{i} o{i} variants{i} quiet_safe{i} p q selected legal",
                    f"  · simpa only [counterO{i}, BitboardDefense.marks_put] using counter_wins{i}",
                    f"  · simpa only [sourceX{i}_24, sourceO{i}_24, BitboardDefense.marks_put] using endpoint{i}_24",
                    f"  · simpa only [sourceX{i}_100, sourceO{i}_100, BitboardDefense.marks_put] using endpoint{i}_100",
                    "  · intro p legal notQuiet n",
                    f"    have alternatives := arrivals{i} (idOf p) ((CounterDefense.vacant_cell x{i} o{i} p).mpr legal)",
                    "    rcases alternatives with selected | " + " | ".join([f"move{p}" for p, _, _ in transitions[i]] + ["impossible"]),
                    "    · exact (notQuiet selected).elim"]
        for p, h, j in transitions[i]:
            content += [f"    · have peq : p = cellOf ({p} : Fin 125) := by",
                        f"        simpa only [cell_id] using congrArg cellOf move{p}",
                        "      subst p",
                        f"      have nextX : put (BitboardDefense.marks x{i}) (cellOf ({p} : Fin 125)) =",
                        f"          BitboardDefense.marks x{j} := by",
                        "        rw [← BitboardDefense.marks_put]", "        rfl",
                        f"      have nextO : put (BitboardDefense.marks o{i}) (cellOf ({h} : Fin 125)) =",
                        f"          BitboardDefense.marks o{j} := by",
                        "        rw [← BitboardDefense.marks_put]", "        rfl",
                        "      rw [nextX]",
                        f"      apply CounterDefense.reply_nonloss n _ _ (cellOf ({h} : Fin 125))",
                        f"      · exact board{j}_nonloss 0",
                        f"      · exact (CounterDefense.vacant_cell x{j} o{i} (cellOf ({h} : Fin 125))).mp (by decide +kernel)",
                        "      · intro m", "        rw [nextO]", f"        exact board{j}_nonloss m"]
        content += ["    · exact impossible.elim", ""]
    content += ["/-- The actual equal-turn board after playing O6=81. -/",
                "theorem nonloss_after_O6 (fuel : Nat) :",
                "    ¬XWins fuel true (BitboardDefense.marks initialX)",
                "      (BitboardDefense.marks (TicTacToe.Bitboard.put initialO setup)) :=",
                "  board0_nonloss fuel", "",
                "/-- The exact six-X/five-O entry has the legal nonlosing reply 81. -/",
                "theorem nonloss_before_O6 (fuel : Nat) :",
                "    ¬XWins fuel false (BitboardDefense.marks initialX) (BitboardDefense.marks initialO) := by",
                "  apply CounterDefense.reply_nonloss fuel _ _ (cellOf setup)",
                "  · exact nonloss_after_O6 0",
                "  · exact (CounterDefense.vacant_cell initialX initialO (cellOf setup)).mp (by decide +kernel)",
                "  · intro n",
                "    simpa only [BitboardDefense.marks_put] using nonloss_after_O6 n", ""]
    retimed = []
    for p, h, j in transitions[0]:
        before = D | {h}
        retimed.append({"x7": sorted(boards[j][0]), "o6": sorted(before), "reply7": 81, "board": j})
        content += [f"def retimedO{p} : Nat := {mask(before):#x}", "",
                    f"/-- Reverse the forced {h}/81 order at the exact X7 entry. -/",
                    f"theorem retimed_{p}_nonloss (fuel : Nat) :",
                    f"    ¬XWins fuel false (BitboardDefense.marks x{j}) (BitboardDefense.marks retimedO{p}) := by",
                    "  apply CounterDefense.reply_nonloss fuel _ _ (cellOf setup)",
                    f"  · exact board{j}_nonloss 0",
                    f"  · exact (CounterDefense.vacant_cell x{j} retimedO{p} (cellOf setup)).mp (by decide +kernel)",
                    "  · intro n",
                    f"    have same : put (BitboardDefense.marks retimedO{p}) (cellOf setup) =",
                    f"        BitboardDefense.marks o{j} := by",
                    "      rw [← BitboardDefense.marks_put]", "      rfl",
                    "    rw [same]", f"    exact board{j}_nonloss n", ""]
    save("Strategy", content)

    audit = '''import Lean.Elab.Command
import FiveCube.Counter81Collision.Strategy

open Lean Elab Command

private meta def relevant (name : Name) : Bool :=
  [`FiveCube.ForcedCounter, `FiveCube.Counter81Collision].any (·.isPrefixOf name)

run_cmd do
  let env ← getEnv
  let allowed := [``propext, ``Classical.choice, ``Quot.sound]
  let mut checked : Nat := 0
  let mut failures := #[]
  for name in env.header.moduleNames, data in env.header.moduleData do
    if relevant name then
      for decl in data.constNames do
        checked := checked + 1
        let axioms ← liftCoreM <| collectAxioms decl
        let unexpected := axioms.filter (!allowed.contains ·)
        unless unexpected.isEmpty do
          failures := failures.push (decl, unexpected)
  if checked == 0 then
    throwError "No counter81 declarations were audited"
  unless failures.isEmpty do
    throwError m!"Nonstandard axiom dependencies: {failures}"
  logInfo m!"Audited {checked} counter81 declarations"
'''
    (output/"Audit.lean").write_text(audit)
    inputs = [source_path, CASE/"counter81_collision/verified.json", renderer_path,
              Path(__file__), CASE/"FiveCube/ForcedCounter.lean"]
    report = {"format": "COUNTER81-COLLISION-LEAN-GENERATED-V1", "lean_build_required": True,
              "source_positions": 2, "original_planar_games": 10,
              "local_defense_lemmas": len(rows), "largest_local_support": max(map(lambda f: max(f).bit_length() if f else 0, rows)),
              "counter_boards": len(boards), "forced_transitions": sum(map(len, transitions.values())),
              "endpoint_books": len(bindings), "quiet_first_moves": sum(len(q)-2 for q in quiet.values()),
              "boards": [{"x": sorted(x), "o": sorted(o), "quiet": quiet[i],
                          "forced": transitions[i]} for i, (x, o) in enumerate(boards)],
              "retimed_entries": retimed,
              "source": source,
              "inputs": {str(path.relative_to(ROOT)): meta(path) for path in inputs},
              "outputs": {path.name: meta(path) for path in sorted(output.glob("*.lean"))}}
    (output/"generated.json").write_text(json.dumps(report, indent=2, sort_keys=True) + "\n")
    print(json.dumps({"local_defense_lemmas": len(rows), "lean_files": len(report["outputs"]),
                      "largest_local_support": report["largest_local_support"],
                      "seconds": time.monotonic()-begun,
                      "peak_rss_kib": resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}), flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--output", type=Path, default=HERE)
    args = parser.parse_args()
    generate(args.output.resolve())
