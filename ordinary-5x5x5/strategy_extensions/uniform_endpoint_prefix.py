"""Complete O4=0 continuation for 118 fourth roots with X={1,4,120,a}."""
from collections import Counter
from pathlib import Path
import argparse
import hashlib
import json
import sys
import time

if not __debug__:
    raise RuntimeError('Run with Python assertions enabled.')
HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE.parent)]
import opposite_normal_prefix as normal
import uniform_endpoint_exception as exception

BOARD, LINES = exception.BOARD, exception.LINES
BASE = frozenset((1,4,120))
O3 = frozenset((33,62,91))
O4 = O3 | {0}
ROOT_CELLS = tuple(sorted(BOARD-BASE-O3-{0}))


def initial(raw):
    x = exception.cells(raw,4)
    assert BASE <= x and not x&O4 and not exception.won(x)
    return {'kind':'uniform_endpoint_four','reply':0,'x':sorted(x),'o':sorted(O4)}


class Family:
    def __init__(self, *, compiler='c++'):
        self.normal = normal.Family(compiler=compiler)
        self.exception = exception.Family()

    def start(self, x4):
        return initial(x4)

    def advance(self, state, xp):
        if state['kind'] == 'uniform_endpoint_four':
            x,o = exception.cells(state['x']),exception.cells(state['o'])
            assert state == initial(x)
            assert type(xp) is int and xp in BOARD-x-o
            xx = x | {xp}
            assert not exception.won(xx) and not exception.holes(xx,o)
            if 124 in xx:
                a, = xx-exception.BASE
                result = exception.initial(a)
            else:
                result = self.normal.start(xx)
            assert exception.cells(result['x']) == xx
            assert exception.cells(result['o']) == o | {result['reply']}
            return result
        if state['kind'].startswith('opposite_normal_'):
            return self.normal.advance(state,xp)
        return exception.advance(state,xp,self.exception)


def geometry():
    assert len(ROOT_CELLS) == 118 and 0 not in ROOT_CELLS
    assert all(line & O4 or len(line & BASE) <= 1 for line in LINES)
    # Two additional X marks therefore leave every live carrier at size≤3.
    assert BASE == normal.BASE and O4 == normal.O4 == exception.O4
    assert exception.BASE == BASE | {124}
    assert normal.D == O4 | {124}
    return {'fourth_roots':118,'excluded_fourth_X_cell':0,
            'live_fixed_X_bound':1,'fifth_live_X_bound':3}


def verify(compiler='c++'):
    start = time.monotonic()
    g = geometry()
    family = Family(compiler=compiler)
    print('Freshly verified both child source families.',file=sys.stderr,flush=True)
    counts = Counter()
    normal_roots,exception_roots = set(),set()
    for a in ROOT_CELLS:
        state = family.start(BASE | {a})
        assert state['reply'] == 0
        for b in sorted(BOARD-exception.cells(state['x'])-O4):
            result = family.advance(state,b)
            exception.check_step(state,b,result)
            key = tuple(result['x'])
            if 124 in result['x']:
                exception_roots.add(key)
                counts['exception_bindings'] += 1
                assert set(result['x']) == exception.BASE | (set(result['x'])-exception.BASE)
            else:
                normal_roots.add(key)
                counts['normal_bindings'] += 1
                assert result == normal.initial(result['x'])
    assert len(normal_roots) == 6786 and len(exception_roots) == 117
    assert counts == {'normal_bindings':13572,'exception_bindings':234}
    assert sum(counts.values()) == 118*117 == 13806
    fixtures = []
    for a,moves in ((121,(124,34,122,64,2,41)),(124,(121,122,34,64,2,41)),
                    (20,(124,100,2)),(104,(124,112,100,2)),(2,(3,31,5))):
        state = family.start(BASE | {a})
        for p in moves:
            result = family.advance(state,p)
            state = exception.check_step(state,p,result)
        assert state['kind'] in ('permanent','OWIN') and len(state['o']) <= 10
        fixtures.append({'fourth_extra':a,'actual_X_moves':list(moves),
                         'result':state['kind'],'round':len(state['o'])})
    # The normal constructor checks every original and opposite permanent
    # source afresh. The exception constructor checks all of its ordinary
    # direct and later source domains. These imports retain their proved
    # continuing controllers; no result flag from a saved replay is used.
    paths = [Path(__file__),HERE/'uniform_endpoint_exception.py',
        HERE/'uniform_endpoint_exception.json',HERE/'opposite_normal_prefix.py']
    inputs = {str(p.relative_to(HERE.parent)):hashlib.sha256(p.read_bytes()).hexdigest() for p in paths}
    inputs.update(family.normal.input_hashes)
    return {'format':'uniform-endpoint-prefix-v1','complete_fourth_roots':118,
        'root_fixed_X':sorted(BASE),'root_O3':sorted(O3),'allowed_fourth_X_cells':list(ROOT_CELLS),
        'actual_O4':0,'ordinary_handoff_or_win_by_O':10,'geometry':g,
        'legal_fifth_histories':sum(counts.values()),'source_bindings':dict(counts),
        'distinct_normal_fifth_roots':6786,'distinct_exceptional_fifth_roots':117,
        'fresh_child_source_replays':True,'actual_traces':fixtures,'proof_inputs':inputs,
        'seconds':round(time.monotonic()-start,3),'empty_board_solution_claimed':False,
        'ordinary_Lean_theorem_claimed':False}


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--compiler',default='c++')
    parser.add_argument('--report',type=Path)
    args=parser.parse_args();report=verify(args.compiler);text=json.dumps(report,indent=2)+'\n'
    if args.report:args.report.write_text(text)
    print(text,end='')


if __name__ == '__main__':
    main()
