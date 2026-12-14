"""Generate Lean proofs for every response in the published h24 guard.

Python chooses proof terms; Lean checks every local reply, disjoint support,
line inclusion, and complete board response table without a native oracle.
"""
if not __debug__:
    raise RuntimeError('Assertions required')

from pathlib import Path
from functools import lru_cache
import argparse
import hashlib
import importlib.util
import json
import resource
import sys
import time
import pynauty

ROOT = next(p for p in Path(__file__).resolve().parents
            if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE = ROOT/'ordinary-5x5x5'
sys.path[:0] = [str(CASE), str(CASE/'strategy_extensions')]
from normal_fifth_guards.h24 import strategy as source
from endpoint0_120.proof import bounded_runtime

MODULE = 'FiveCube.H24Guard'


def points(mask):
    return tuple(p for p in range(mask.bit_length()) if mask >> p & 1)


def mask(points):
    return sum(1 << p for p in points)


@lru_cache(maxsize=10000)
def canonical(family):
    if not family:
        return (), ()
    n = max(family).bit_length()
    adjacency = {p: [] for p in range(n+len(family))}
    for i, edge in enumerate(family, n):
        for p in points(edge):
            adjacency[p].append(i)
            adjacency[i].append(p)
    graph = pynauty.Graph(n+len(family), adjacency_dict=adjacency,
                         vertex_coloring=[set(range(n)), set(range(n, n+len(family)))])
    order = tuple(pynauty.canon_label(graph)[:n])
    assert sorted(order) == list(range(n))
    rank = {p: i for i, p in enumerate(order)}
    result = tuple(sorted(sum(1 << rank[p] for p in points(edge)) for edge in family))
    return result, order


def normalize(edges):
    small = []
    for e in sorted(set(edges), key=lambda e: (e.bit_count(), e)):
        if not any(t & e == t for t in small):
            small.append(e)
    active = 0
    for e in small:
        active |= e
    layout = points(active)
    compressed = tuple(sorted(sum(1 << i for i, p in enumerate(layout) if e >> p & 1)
                              for e in small))
    result, order = canonical(compressed)
    return result, tuple(layout[i] for i in order)


def pairing(family):
    """Return an explicit disjoint pair for every target when Hall permits."""
    if 2*len(family) > max(family).bit_length():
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


def generate(output):
    begun = time.monotonic()
    assert not output.exists() or not any(output.iterdir())
    output.mkdir(parents=True, exist_ok=True)
    renderer_path = ROOT/'TicTacToe/3D/Normal/Six/generate_lean_certificate.py'
    spec = importlib.util.spec_from_file_location('six_local_renderer', renderer_path)
    renderer = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(renderer)
    rows, leaves = {}, []
    with bounded_runtime() as defend:
        family = source.Family()

        def visit(family):
            if family in rows:
                return
            assert len(rows) < 30000 and defend(family)
            if not family:
                rows[family] = []
                return
            pairs = pairing(family)
            if pairs is not None:
                rows[family] = {'pairs': pairs}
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
                    raise AssertionError(('missing local reply', family, p))
            rows[family] = replies

        for u in sorted(source.PAIR):
            mate, = source.PAIR-{u}
            x7, o7 = source.BASE|{u}, source.O6|{mate}
            for xp in sorted(source.BOARD-x7-o7):
                actual = family.terminal(u,x7|{xp},o7)
                assert actual['kind'] == 'permanent'
                bindings = []
                for component in actual['components']:
                    support = sorted({p for edge in component for p in edge})
                    rank = {p: i for i, p in enumerate(support)}
                    raw = [sum(1 << rank[p] for p in edge) for edge in component]
                    family0, layout = normalize(raw)
                    visit(family0)
                    bindings.append((family0, [support[i] for i in layout]))
                leaves.append((u,xp,actual['reply'],bindings))
        assert len(leaves) == 222
    ordered = sorted(rows, key=lambda f: (max(f).bit_length() if f else 0, f))
    labels = {f: i for i, f in enumerate(ordered)}

    def header(imports):
        return [*['import '+m for m in imports], '', 'namespace '+MODULE, '',
                'open TicTacToe.LocalFamilies', '',
                'set_option maxRecDepth 12000', 'set_option maxHeartbeats 0', '']

    def save(name, lines):
        (output/(name+'.lean')).write_text('\n'.join([*lines, '', 'end '+MODULE, '']))

    for offset in range(0, len(ordered), 112):
        index = offset//112
        predecessor = MODULE+'.Local'+str(index-1) if index else 'FiveCube.BitboardDefense'
        lines = header([predecessor])
        for f in ordered[offset:offset+112]:
            if isinstance(rows[f], dict):
                pairs = rows[f]['pairs']
                rendered = renderer.family_code(f)
                parts = ', '.join(renderer.part(pair, [3]) for pair in pairs)
                proof = renderer.proof_tuple(['split_pair']*len(pairs))
                lines += [f'theorem defense{labels[f]} : Defense {max(f).bit_length()} {rendered} :=',
                          f'  from_parts {rendered} [{parts}] {proof} (by decide +kernel)', '']
            else:
                lines.extend(line.replace('public theorem', 'theorem')
                             for line in renderer.local_row(f, rows[f], labels))
        save('Local'+str(index), lines)
    last_local = MODULE+'.Local'+str((len(ordered)-1)//112)
    definitions = header(['FiveCube.CounterDefense'])
    definitions += [f'def x6 : Nat := {mask(source.BASE):#x}',
                    f'def o5 : Nat := {mask(source.BEFORE):#x}',
                    'def reply6 : Fin 125 := 100',
                    'def o6 : Nat := TicTacToe.Bitboard.put o5 reply6', '',
                    f'def variants : Nat := {mask(source.BOARD-source.BASE-source.O6):#x}',
                    'theorem counter_safe : TicTacToe.Ordinary.noWinAcross',
                    '    (TicTacToe.Bitboard.lineMasks 5 3) o6 x6 variants = true := by',
                    '  decide +kernel', '',
                    'theorem variants_cover : ∀ p : Fin 125,',
                    '    TicTacToe.Bitboard.vacant x6 o6 p = true → variants.testBit p.val = true := by',
                    '  decide +kernel', '',
                    'def counter_o : Nat := TicTacToe.Bitboard.put',
                    '  (TicTacToe.Bitboard.put o6 (43 : Fin 125)) (81 : Fin 125)', '',
                    'theorem counter_wins : HasLine (BitboardDefense.marks counter_o) := by',
                    '  apply (CounterDefense.common_iff counter_o).mp',
                    '  apply (TicTacToe.Bitboard.hasLine_iff ..).mp',
                    '  decide +kernel', '']
    for u in sorted(source.PAIR):
        mate,=source.PAIR-{u}
        definitions += [f'def x7_{u} : Nat := TicTacToe.Bitboard.put x6 ({u} : Fin 125)',
                        f'def o7_{u} : Nat := TicTacToe.Bitboard.put o6 ({mate} : Fin 125)', '',
                        f'def moves{u} : List (Fin 125 × Fin 125) :=',
                        '  '+str([(p,q) for uu,p,q,_ in leaves if uu==u]), '',
                        f'theorem moves_checked{u} : checksMoves BitboardDefense.targets x7_{u} o7_{u} moves{u} = true := by',
                        '  decide +kernel', '']
    save('Positions', definitions)
    leaf_modules = []
    for offset in range(0, len(leaves), 16):
        name = 'Leaves'+str(offset//16)
        leaf_modules.append(MODULE+'.'+name)
        predecessor = leaf_modules[-2] if len(leaf_modules) > 1 else last_local
        lines = header([predecessor, MODULE+'.Positions'])
        for i, (u, xp, q, bindings) in enumerate(leaves[offset:offset+16], offset):
            parts = [renderer.part(layout, f) for f, layout in bindings]
            proofs = [f'defense{labels[f]}' for f, _ in bindings]
            a = f'(TicTacToe.Bitboard.put x7_{u} ({xp} : Fin 125))'
            b = f'(TicTacToe.Bitboard.put o7_{u} ({q} : Fin 125))'
            lines += [f'def parts{i} : List (Part 125) :=',
                      '  ['+',\n   '.join(parts)+']', '',
                      f'theorem parts{i}_defended : PartsProofs parts{i} :=',
                      '  '+renderer.proof_tuple(proofs), '',
                      f'theorem response{i} : SixCube.LocalBook (@Win 125 BitboardDefense.targets)',
                      f'    (marked {a}) (marked {b}) :=',
                      f'  compose BitboardDefense.targets {a} {b} parts{i} parts{i}_defended (by decide +kernel)', '']
        save(name, lines)
    lines = header([leaf_modules[-1]])
    for u in sorted(source.PAIR):
        lines += [f'theorem all_responses{u} : MoveProofs BitboardDefense.targets x7_{u} o7_{u} moves{u} :=',
                  '  '+renderer.proof_tuple(['response'+str(i) for i,(uu,_,_,_) in enumerate(leaves) if uu==u]), '',
                  f'theorem numeric_book{u} : SixCube.LocalBook (@Win 125 BitboardDefense.targets)',
                  f'    (marked x7_{u}) (marked o7_{u}) :=',
                  f'  with_moves BitboardDefense.targets x7_{u} o7_{u} moves{u} moves_checked{u} all_responses{u}', '',
                  f'theorem complete_book{u} : SixCube.LocalBook HasLine',
                  f'    (BitboardDefense.marks x7_{u}) (BitboardDefense.marks o7_{u}) :=',
                  f'  BitboardDefense.book x7_{u} o7_{u} numeric_book{u}', '']
    lines += ['theorem nonloss_after_O6 (fuel : Nat) :',
              '    ¬XWins fuel true (BitboardDefense.marks x6) (BitboardDefense.marks o6) := by',
              '  apply CounterDefense.two_endpoint_nonloss fuel _ _ (cellOf 43) (cellOf 81)',
              '  · decide +kernel',
              '  · exact (CounterDefense.vacant_cell x6 o6 (cellOf 43)).mp (by decide +kernel)',
              '  · exact (CounterDefense.vacant_cell x6 o6 (cellOf 81)).mp (by decide +kernel)',
              '  · exact CounterDefense.across_safe x6 o6 variants counter_safe variants_cover',
              '  · simpa only [counter_o, BitboardDefense.marks_put] using counter_wins',
              '  · simpa only [x7_43, o7_43, BitboardDefense.marks_put] using complete_book43',
              '  · simpa only [x7_81, o7_81, BitboardDefense.marks_put] using complete_book81', '',
              'theorem nonloss_before_O6 (fuel : Nat) :',
              '    ¬XWins fuel false (BitboardDefense.marks x6) (BitboardDefense.marks o5) := by',
              '  apply CounterDefense.reply_nonloss fuel _ _ (cellOf reply6)',
              '  · exact nonloss_after_O6 0',
              '  · exact (CounterDefense.vacant_cell x6 o5 (cellOf reply6)).mp (by decide +kernel)',
              '  · intro n',
              '    simpa only [o6, BitboardDefense.marks_put] using nonloss_after_O6 n', '',
              f'def xy_x6 : Nat := {mask(source.XY[p] for p in source.BASE):#x}',
              f'def xy_o5 : Nat := {mask(source.XY[p] for p in source.BEFORE):#x}', '',
              'theorem xy_x6_eq : Gen.swapXY.pull (BitboardDefense.marks x6) = BitboardDefense.marks xy_x6 := by',
              '  have h : ∀ p : Fin 125, x6.testBit (idOf (Gen.swapXY.act (cellOf p))).val = xy_x6.testBit p.val := by',
              '    decide +kernel',
              '  funext u',
              '  simpa [Gen.pull, BitboardDefense.marks, liftMarks, TicTacToe.LocalFamilies.marked] using',
              '    congrArg (fun b : Bool => b = true) (h (idOf u))', '',
              'theorem xy_o5_eq : Gen.swapXY.pull (BitboardDefense.marks o5) = BitboardDefense.marks xy_o5 := by',
              '  have h : ∀ p : Fin 125, o5.testBit (idOf (Gen.swapXY.act (cellOf p))).val = xy_o5.testBit p.val := by',
              '    decide +kernel', '  funext u',
              '  simpa [Gen.pull, BitboardDefense.marks, liftMarks, TicTacToe.LocalFamilies.marked] using',
              '    congrArg (fun b : Bool => b = true) (h (idOf u))', '',
              'theorem xy_nonloss_before_O6 (fuel : Nat) :',
              '    ¬XWins fuel false (BitboardDefense.marks xy_x6) (BitboardDefense.marks xy_o5) := by',
              '  intro win', '  apply nonloss_before_O6 fuel',
              '  apply (Gen.game_iff .swapXY fuel false (BitboardDefense.marks x6) (BitboardDefense.marks o5)).mp',
              '  simpa only [xy_x6_eq, xy_o5_eq] using win']
    save('Strategy', lines)
    files = {p.name: {'bytes': p.stat().st_size,
             'sha256': hashlib.sha256(p.read_bytes()).hexdigest()} for p in sorted(output.glob('*.lean'))}
    report = {'format': 'five-cube-h24-lean-generation-v1', 'source_positions': 222,
              'physical_guards': 2, 'local_proofs': len(rows),
              'maximum_local_cells': max(max(f).bit_length() if f else 0 for f in rows),
              'component_uses': sum(len(b) for _, _, _, b in leaves),
              'files': files, 'total_bytes': sum(v['bytes'] for v in files.values()),
              'source_books_sha256': {f'counter{u}.json': hashlib.sha256((source.HERE/f'counter{u}.json').read_bytes()).hexdigest() for u in sorted(source.PAIR)},
              'renderer_sha256': hashlib.sha256(renderer_path.read_bytes()).hexdigest(),
              'generator_sha256': hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
              'pynauty_version': pynauty.__version__,
              'Lean_build_required': True, 'empty_board_claimed': False,
              'seconds': round(time.monotonic()-begun, 3),
              'peak_rss_kib': resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    (output/'generation.json').write_text(json.dumps(report, indent=2)+'\n')
    print(json.dumps({k: v for k, v in report.items() if k != 'files'}, sort_keys=True), flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    generate(args.output.resolve())
