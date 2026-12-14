"""Generate kernel-checkable proofs for the complete 113-response source book.

The Python code selects explicit local strategies and crossing pairs. Lean
checks those proof terms, every actual position, and the complete response
domain. No external solver result is installed as a Lean axiom.
"""
if not __debug__:
    raise RuntimeError('Assertions required.')
from pathlib import Path
from time import monotonic
import argparse, hashlib, importlib.util, json, resource, sys

HERE = Path(__file__).resolve().parent
CASE, ROOT = HERE.parent, HERE.parent.parent
sys.path[:0] = [str(HERE), str(CASE)]
import generate_h24_guard as g
from early81_guard import proof
from three_round import lift_response as lift

MODULE = 'FiveCube.Take31Postblock'
BASE = frozenset({0, 1, 61, 91, 104, 121})
BEFORE = frozenset({4, 20, 31, 33, 43, 62})


def meta(path):
    raw = path.read_bytes()
    return {'bytes': len(raw), 'sha256': hashlib.sha256(raw).hexdigest()}


def generate(output):
    begun = monotonic()
    assert output.is_dir() and not list(output.glob('*.lean'))
    source = output/'source.json'; book = proof.read(source)
    assert set(book) == {'x', 'o', 'book', 'unknown'} and book['unknown'] == []
    assert book['x'] == sorted(BASE) and book['o'] == sorted(BEFORE)
    assert set(proof.v.indexed_book(book['book'])) == proof.BOARD-BASE-BEFORE
    renderer_path = ROOT/'TicTacToe/3D/Normal/Six/generate_lean_certificate.py'
    spec = importlib.util.spec_from_file_location('take31_local_renderer', renderer_path)
    renderer = importlib.util.module_from_spec(spec); spec.loader.exec_module(renderer)
    paths = [source, Path(__file__), Path(g.__file__), renderer_path,
             CASE/'three_round/verify.py', CASE/'three_round/lift_response.py',
             CASE/'four_round/verify.py', CASE/'early81_guard/proof.py',
             CASE/'endpoint0_120/proof.py']
    pinned = [(p, meta(p)) for p in paths]
    pins = {('source.json' if p == source else str(p.relative_to(ROOT))): pin
            for p, pin in pinned}
    rows, leaves = {}, []
    with proof.source_runtime() as defend:
        proof.v.verify_node(book, (set(BASE), set(BEFORE)))
        def visit(family):
            if family in rows: return
            assert len(rows) < 30000 and defend(family)
            if not family: rows[family] = []; return
            pairs = g.pairing(family)
            if pairs is not None: rows[family] = {'pairs': pairs}; return
            n = max(family).bit_length()
            assert all(e.bit_count() >= 2 for e in family)
            for edge in family:
                if edge.bit_count() != 2: continue
                p, q = g.points(edge)
                child, layout = g.normalize(e&~edge for e in family if e&edge != edge)
                if defend(child):
                    visit(child); rows[family] = [p, q, list(child), list(layout)]; return
            replies = []
            for p in range(n):
                short = [e&~(1 << p) for e in family]
                threats = {e for e in short if e.bit_count() == 1}; assert len(threats) <= 1
                choices = g.points(next(iter(threats))) if threats else tuple(q for q in range(n) if q != p)
                for q in choices:
                    child, layout = g.normalize(e for e in short if not e >> q & 1)
                    if defend(child):
                        visit(child); replies.append([p, q, list(child), list(layout)]); break
                else: raise AssertionError(('missing exact local reply', family, p))
            rows[family] = replies
        for xp in sorted(proof.BOARD-BASE-BEFORE):
            q, cert = book['book'][str(xp)]
            x, o = BASE|{xp}, BEFORE|{q}
            assert type(q) is int and q in proof.BOARD-x-BEFORE
            assert not proof.v.won(x) and not proof.v.won(o)
            axis, masks = cert
            support, planar, pairs = lift.setup(x, o, axis, tuple(masks))
            mapped = proof.v.ORIENTED[axis]
            components = [[frozenset(p for p in support if mapped[p]%5 == layer and edge >> (mapped[p]//5) & 1)
                           for edge in edges] for layer, edges in enumerate(planar) if edges]
            components += [[frozenset(pair)] for pair in pairs]
            bindings = []
            for component in components:
                occupied = sorted({p for edge in component for p in edge})
                rank = {p: i for i, p in enumerate(occupied)}
                raw = [sum(1 << rank[p] for p in edge) for edge in component]
                family, layout = g.normalize(raw); visit(family)
                bindings.append((family, [occupied[i] for i in layout]))
            leaves.append((xp, q, bindings))
        assert len(leaves) == 113
        lift.setup.cache_clear()
    ordered = sorted(rows, key=lambda f: (max(f).bit_length() if f else 0, f))
    labels = {f: i for i, f in enumerate(ordered)}
    def header(imports):
        return [*['import '+m for m in imports], '', 'namespace '+MODULE, '',
                'open TicTacToe.LocalFamilies', '', 'set_option maxRecDepth 12000',
                'set_option maxHeartbeats 0', '']
    def save(name, text):
        (output/(name+'.lean')).write_text('\n'.join([*text, '', 'end '+MODULE, '']))
    for offset in range(0, len(ordered), 112):
        index = offset//112
        previous = MODULE+'.Local'+str(index-1) if index else 'FiveCube.BitboardDefense'
        text = header([previous])
        for f in ordered[offset:offset+112]:
            if isinstance(rows[f], dict):
                pairs = rows[f]['pairs']; rendered = renderer.family_code(f)
                parts = ', '.join(renderer.part(pair, [3]) for pair in pairs)
                term = renderer.proof_tuple(['split_pair']*len(pairs))
                text += [f'theorem defense{labels[f]} : Defense {max(f).bit_length()} {rendered} :=',
                         f'  from_parts {rendered} [{parts}] {term} (by decide +kernel)', '']
            else:
                text.extend(line.replace('public theorem', 'theorem')
                            for line in renderer.local_row(f, rows[f], labels))
        save('Local'+str(index), text)
    positions = header(['FiveCube.CounterDefense'])
    positions += [f'def x6 : Nat := {g.mask(BASE):#x}', f'def o6 : Nat := {g.mask(BEFORE):#x}',
        f'def o5 : Nat := {g.mask(BEFORE-{31}):#x}', 'def reply6 : Fin 125 := 31', '',
        'theorem reply6_eq : TicTacToe.Bitboard.put o5 reply6 = o6 := by decide +kernel', '',
        'def moves : List (Fin 125 × Fin 125) :=', '  '+str([(p, q) for p, q, _ in leaves]), '',
        'theorem moves_checked : checksMoves BitboardDefense.targets x6 o6 moves = true := by',
        '  decide +kernel', '']
    save('Positions', positions)
    last_local = MODULE+'.Local'+str((len(ordered)-1)//112)
    modules = []
    for offset in range(0, len(leaves), 16):
        name = 'Leaves'+str(offset//16); previous = modules[-1] if modules else last_local
        modules.append(MODULE+'.'+name); text = header([previous, MODULE+'.Positions'])
        for i, (xp, q, bindings) in enumerate(leaves[offset:offset+16], offset):
            parts = [renderer.part(layout, f) for f, layout in bindings]
            proofs = [f'defense{labels[f]}' for f, _ in bindings]
            x = f'(TicTacToe.Bitboard.put x6 ({xp} : Fin 125))'
            o = f'(TicTacToe.Bitboard.put o6 ({q} : Fin 125))'
            text += [f'def parts{i} : List (Part 125) :=', '  ['+',\n   '.join(parts)+']', '',
                f'theorem parts{i}_defended : PartsProofs parts{i} :=', '  '+renderer.proof_tuple(proofs), '',
                f'theorem response{i} : SixCube.LocalBook (@Win 125 BitboardDefense.targets)',
                f'    (marked {x}) (marked {o}) :=',
                f'  compose BitboardDefense.targets {x} {o} parts{i} parts{i}_defended (by decide +kernel)', '']
        save(name, text)
    text = header([modules[-1]])
    text += ['theorem all_responses : MoveProofs BitboardDefense.targets x6 o6 moves :=',
        '  '+renderer.proof_tuple(['response'+str(i) for i in range(len(leaves))]), '',
        'theorem numeric_book : SixCube.LocalBook (@Win 125 BitboardDefense.targets)',
        '    (marked x6) (marked o6) :=',
        '  with_moves BitboardDefense.targets x6 o6 moves moves_checked all_responses', '',
        'theorem complete_book : SixCube.LocalBook HasLine',
        '    (BitboardDefense.marks x6) (BitboardDefense.marks o6) :=',
        '  BitboardDefense.book x6 o6 numeric_book', '',
        'theorem nonloss_after_O6 (fuel : Nat) :',
        '    ¬XWins fuel true (BitboardDefense.marks x6) (BitboardDefense.marks o6) :=',
        '  LocalDefense.book_nonloss fuel _ _ complete_book', '',
        'theorem nonloss_before_O6 (fuel : Nat) :',
        '    ¬XWins fuel false (BitboardDefense.marks x6) (BitboardDefense.marks o5) := by',
        '  apply CounterDefense.reply_nonloss fuel _ _ (cellOf reply6)',
        '  · exact nonloss_after_O6 0',
        '  · exact (CounterDefense.vacant_cell x6 o5 (cellOf reply6)).mp (by decide +kernel)',
        '  · intro n',
        '    simpa only [← reply6_eq, BitboardDefense.marks_put] using nonloss_after_O6 n']
    save('Strategy', text)
    assert all(meta(p) == pin for p, pin in pinned)
    files = {p.name: meta(p) for p in sorted(output.glob('*.lean'))}
    report = {'format': 'five-cube-take31-postblock-generation-v1', 'source_positions': 113,
        'base_x6': sorted(BASE), 'before_o6': sorted(BEFORE), 'local_proofs': len(rows),
        'maximum_local_cells': max(max(f).bit_length() if f else 0 for f in rows),
        'component_uses': sum(len(b) for _, _, b in leaves), 'files': files,
        'total_bytes': sum(v['bytes'] for v in files.values()), 'inputs': pins,
        'pynauty_version': g.pynauty.__version__, 'Lean_build_required': True,
        'complete_596_postblock_controller_formalized': False, 'empty_board_claimed': False,
        'seconds': round(monotonic()-begun, 3),
        'peak_rss_kib': resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    (output/'generation.json').write_text(json.dumps(report, sort_keys=True, indent=2)+'\n')
    print(json.dumps({k: v for k, v in report.items() if k not in ('files', 'inputs')}, sort_keys=True), flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(); parser.add_argument('--output', type=Path, required=True)
    generate(parser.parse_args().output.resolve())
