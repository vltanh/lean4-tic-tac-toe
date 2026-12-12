#!/usr/bin/env python3
"""Cold ordinary transport gate for three already completed third sources."""
if not __debug__:
    raise RuntimeError('Assertions must remain enabled')
import argparse
import gc
import json
from pathlib import Path
import random
import resource
import subprocess
import sys
import tempfile
import time
import prior_three as s


def loaded_inputs():
    found = set()
    for module in tuple(sys.modules.values()):
        name = getattr(module,'__file__',None)
        if not name:
            continue
        path = Path(name).resolve()
        if path.suffix == '.py' and path.is_relative_to(s.ROOT):
            found.add(str(path.relative_to(s.ROOT)))
    return found


def fullplay(index):
    a = (0,120,124)[index]
    family = s._SourceBoundFamily()
    before = dict(family.inputs)
    rng = random.Random(9401+index)
    node = family.start(s.d.X2 | {a})
    steps = 0
    while node['kind'] not in ('OWIN','DRAW'):
        x,o = s.shape(node)
        legal = s.BOARD-x-o
        assert legal
        threats = s.d.holes(o,x) & legal
        xp = rng.choice(sorted(threats or legal))
        child = family.advance(node,xp)
        xx,oo = s.shape(child)
        assert xx == x | {xp}
        q = child['reply']
        if q is None:
            assert child['kind'] == 'DRAW' and oo == o and xx|oo == s.BOARD
        else:
            assert q in legal-{xp} and oo == o | {q}
            assert (child['kind'] == 'OWIN') == s.d.won(oo)
        node = child
        steps += 1
        assert steps <= 60
    assert before == s.input_pins()
    modules = loaded_inputs()
    assert modules <= before.keys(), sorted(modules-before.keys())
    family.pin_check()
    family.close()
    return {'fixture':index,'actual_X3':a,'steps':steps,'terminal':node['kind'],
            'source_inputs':before,'loaded_modules':sorted(modules)}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--fixture',type=int,choices=range(3))
    parser.add_argument('--report',type=Path)
    args = parser.parse_args()
    resource.setrlimit(resource.RLIMIT_AS,(512<<20,512<<20))
    if args.fixture is not None:
        result = fullplay(args.fixture)
        if args.report is not None:
            args.report.write_bytes(s.d.encoded(result))
        else:
            print(json.dumps(result,sort_keys=True),flush=True)
        return
    started = time.monotonic()
    original_limit = sys.getrecursionlimit()
    family = s._SourceBoundFamily()
    pins = dict(family.inputs)
    calls = 0
    for a in (0,120,124):
        node = family.start(s.d.X2 | {a})
        x,o = s.shape(node)
        assert len(x) == len(o) == 3
        assert s.image(s.d.PRIOR_CANONICAL[a]) == x
        assert not s.d.won(x) and not s.d.won(o)
        for xp in sorted(s.BOARD-x-o):
            child = family.advance(node,xp)
            xx,oo = s.shape(child)
            assert xx == x | {xp} and len(xx) == len(oo) == 4
            assert child['reply'] in s.BOARD-xx-o and oo == o | {child['reply']}
            calls += 1
        print(json.dumps({'phase':'fourth_interfaces','third':a,'calls':calls}),flush=True)
    assert calls == 357
    family.pin_check()
    loaded = loaded_inputs()
    family.close()
    del family
    gc.collect()
    fullplays = []
    with tempfile.TemporaryDirectory(prefix='second123-prior-') as work:
        for i in range(3):
            output = Path(work)/(str(i)+'.json')
            with (Path(work)/(str(i)+'.log')).open('w') as stream:
                subprocess.run([sys.executable,'-B','-u',str(Path(__file__).resolve()),
                                '--fixture',str(i),'--report',str(output)],
                               stdout=stream,check=True,timeout=600,cwd=s.ROOT)
            phase = json.loads(output.read_text())
            assert phase['source_inputs'] == pins
            loaded.update(phase['loaded_modules'])
            fullplays.append({k:v for k,v in phase.items() if k not in ('source_inputs','loaded_modules')})
            print(json.dumps({'phase':'fullplay','result':fullplays[-1]}),flush=True)
    assert loaded <= pins.keys(), sorted(loaded-pins.keys())
    assert pins == s.input_pins()
    assert original_limit == sys.getrecursionlimit()
    peak = max(resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
               resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss)
    assert peak < 384*1024
    report = {'format':s.FORMAT,'complete_third_interfaces':True,'third_entries':3,
              'actual_X3_choices':[0,120,124],'fourth_interfaces':calls,
              'actual_OWIN_only':True,'opaque_inner_policies_preserved':True,
              'line_preserving_involution_checked':True,'runtime_restored':True,
              'source_archives_replayed_here':False,
              'complete_existing_source_theorems_are_explicit_premises':True,
              'loaded_repository_python_inputs_bound':True,
              'loaded_repository_python_modules':len(loaded),
              'fresh_fixture_subprocesses':3,'fullplays':fullplays,
              'complete_second_opening':False,'empty_board_claimed':False,
              'uniform_early_handoff_round_claimed':False,'proof_inputs':pins}
    target = args.report or s.HERE/'prior_three_verified.json'
    target.write_bytes(s.d.encoded(report))
    print(json.dumps({'complete_third_interfaces':True,'receipt':str(target),
                      'seconds':time.monotonic()-started,'peak_rss_kib':peak}),flush=True)


if __name__ == '__main__':
    main()
