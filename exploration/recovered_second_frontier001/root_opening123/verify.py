#!/usr/bin/env python3
"""Full ordinary opening composition from completed source contracts only."""
if not __debug__:
    raise RuntimeError('Assertions must remain enabled')
from collections import Counter
import argparse
import gc
import hashlib
import json
from pathlib import Path
import random
import resource
import subprocess
import sys
import tempfile
import time
HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
sys.path.insert(0,str(ROOT))
from exploration.recovered_second_frontier001.root_opening123 import strategy as s

FIXTURES = ((0,), (120,), (124,), (93,10,11,12), (93,120,4,10),
            (93,33,10), (93,91,10,11), (10,124,11), (10,124,4), (10,124,91))


def loaded_inputs():
    result = set()
    for module in tuple(sys.modules.values()):
        name = getattr(module,'__file__',None)
        if not name:
            continue
        path = Path(name).resolve()
        if path.suffix == '.py' and path.is_relative_to(s.ROOT):
            result.add(str(path.relative_to(s.ROOT)))
    return result


def fullplay(index):
    family = s._SourceBoundFamily()
    pins = dict(family.inputs)
    node = family.start()
    rng = random.Random(123031+index)
    prefix = FIXTURES[index]
    steps, providers = 0, set()
    while node['kind'] not in ('OWIN','DRAW'):
        x,o = s.shape(node)
        legal = s.BOARD-x-o
        assert legal
        if steps < len(prefix):
            xp = prefix[steps]
            assert xp in legal, (index,steps,xp,node)
        else:
            threats = s.d.holes(o,x) & legal
            xp = rng.choice(sorted(threats or legal))
        node = family.advance(node,xp)
        if node['kind'] == 'delegate':
            providers.add(node['source'])
        steps += 1
        assert steps <= 61
    assert steps >= len(prefix)
    assert pins == s.input_pins()
    loaded = loaded_inputs()
    assert loaded <= pins.keys(), sorted(loaded-pins.keys())
    family.pin_check()
    family.close()
    return {'fixture':index,'prefix':list(prefix),'steps':steps,'terminal':node['kind'],
            'providers':sorted(providers),'proof_inputs':pins,'loaded_modules':sorted(loaded)}


def census(family):
    normal4,early4 = {},{}
    third_calls,fourth_calls = 0,0
    root = family.start()
    for a in sorted(s.d.NEW_THIRDS)+sorted(s.d.PRIOR_THIRDS):
        third = family.advance(root,a)
        x,o = s.shape(third)
        assert x == s.d.X2 | {a} and len(o) == 3
        third_calls += 1
        for b in sorted(s.BOARD-x-o):
            fourth = family.advance(third,b)
            xx,oo = s.shape(fourth)
            assert xx == x | {b} and len(oo) == 4
            fourth_calls += 1
            if a in s.d.NEW_THIRDS:
                target = early4 if fourth['kind'] == 'early124_fifth' else normal4
                assert fourth['kind'] in ('early124_fifth','normal_fifth')
                key = tuple(sorted(xx))
                if key in target:
                    assert target[key] == fourth
                target[key] = fourth
    assert third_calls == 121 and fourth_calls == 14399
    assert len(normal4) == 7021 and len(early4) == 118
    family.close()
    print(json.dumps({'phase':'all_third_fourth_bindings','thirds':third_calls,'fourths':fourth_calls}),flush=True)

    normal5 = {}
    early33,early124 = set(),set()
    counts = Counter()
    digest = hashlib.sha256()
    for raw,node in sorted(normal4.items()):
        x,o = s.shape(node)
        for xp in sorted(s.BOARD-x-o):
            child = family.advance(node,xp)
            xx,oo = s.shape(child)
            counts['normal_X5_histories'] += 1
            if child['kind'] == 'OWIN':
                assert child['reply'] == 93 and s.d.won(oo)
                counts['actual_O5_wins'] += 1
            elif child['kind'] == 'delegate':
                assert child['source'] == 'early33'
                early33.add(tuple(sorted(xx)))
                counts['early33_X5_histories'] += 1
            else:
                assert child['kind'] == 'normal_sixth' and child['reply'] == 33 and oo == s.d.NORMAL_O5
                key = tuple(sorted(xx))
                if key in normal5:
                    assert child == normal5[key]
                normal5[key] = child
                counts['normal_X6_start_histories'] += 1
            digest.update(s.d.encoded([raw,xp,child['reply'],child['kind']]))
    assert counts['normal_X5_histories'] == 821457
    assert counts['actual_O5_wins'] == 800748
    assert counts['early33_X5_histories'] == 351 and len(early33) == 117
    assert counts['normal_X6_start_histories'] == 20358 and len(normal5) == 6786
    family.close()
    del normal4
    gc.collect()
    print(json.dumps({'phase':'normal_fifths','actual_calls':821457}),flush=True)

    for raw,node in sorted(early4.items()):
        x,o = s.shape(node)
        for xp in sorted(s.BOARD-x-o):
            child = family.advance(node,xp)
            xx,oo = s.shape(child)
            assert child['kind'] == 'OWIN' or (child['kind'] == 'delegate' and child['source'] == 'early124')
            assert xx == x | {xp} and oo == o | {child['reply']}
            early124.add(tuple(sorted(xx)))
            counts['early124_X5_histories'] += 1
            digest.update(s.d.encoded([raw,xp,child['reply'],child['kind']]))
    assert counts['early124_X5_histories'] == 13806 and len(early124) == 6903
    family.close()
    del early4
    gc.collect()
    print(json.dumps({'phase':'early124_fifths','actual_calls':13806}),flush=True)

    # The runtime sixth-entry branch uses only the resulting actual X6 set
    # and the fixed O5. Enumerate every ordered binding, then call each exact
    # occupied-set interface once, grouped by its completed source provider.
    entries = {'normal':{},'early91':{}}
    for raw,node in sorted(normal5.items()):
        x,o = s.shape(node)
        for xp in sorted(s.BOARD-x-o):
            xx = x | {xp}
            name = s.d.sixth_route(xx)
            key = tuple(sorted(xx))
            entries[name].setdefault(key,xp)
            counts['normal_X6_histories'] += 1
            counts[name+'_X6_bindings'] += 1
            digest.update(s.d.encoded([raw,xp,name,key]))
    assert counts['normal_X6_histories'] == 780390
    assert counts['normal_X6_bindings'] == 760380 and counts['early91_X6_bindings'] == 20010
    assert len(entries['normal']) == 253460 and len(entries['early91']) == 6670
    for name in ('normal','early91'):
        for raw,xp in sorted(entries[name].items()):
            x = frozenset(raw)-{xp}
            node = normal5[tuple(sorted(x))]
            child = family.advance(node,xp)
            xx,oo = s.shape(child)
            assert xx == frozenset(raw) and oo == s.d.NORMAL_O5 | {child['reply']}
            assert child['kind'] == 'OWIN' or (child['kind'] == 'delegate' and child['source'] == name)
            counts[name+'_distinct_actual_entries'] += 1
        family.close()
        print(json.dumps({'phase':name+'_sixths','actual_calls':len(entries[name])}),flush=True)
    return {'third_entry_bindings':third_calls,'fourth_interface_bindings':fourth_calls,
            'counts':dict(sorted(counts.items())), 'actual_binding_sha256':digest.hexdigest(),
            'source_domains':{'early33_fifths':117,'early124_fifths':6903,
                              'normal_sixths':253460,'early91_sixths':6670,'prior_thirds':3}}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--fixture',type=int,choices=range(len(FIXTURES)))
    parser.add_argument('--report',type=Path)
    args = parser.parse_args()
    resource.setrlimit(resource.RLIMIT_AS,(512<<20,512<<20))
    if args.fixture is not None:
        assert args.report is not None
        args.report.write_bytes(s.d.encoded(fullplay(args.fixture)))
        return
    started = time.monotonic()
    geometry_path = s.HERE/'geometry.json'
    expected_geometry = geometry_path.read_bytes()
    subprocess.run([sys.executable,'-B','-u',str(s.HERE/'geometry.py')],check=True,cwd=s.ROOT,timeout=180)
    assert geometry_path.read_bytes() == expected_geometry
    family = s._SourceBoundFamily()
    pins = dict(family.inputs)
    counts = census(family)
    family.pin_check()
    loaded = loaded_inputs()
    family.close()
    del family
    gc.collect()
    plays = []
    with tempfile.TemporaryDirectory(prefix='second123-full-') as work:
        for i in range(len(FIXTURES)):
            phase_path = Path(work)/(str(i)+'.json')
            with (Path(work)/(str(i)+'.log')).open('w') as log:
                subprocess.run([sys.executable,'-B','-u',str(Path(__file__).resolve()),
                                '--fixture',str(i),'--report',str(phase_path)],
                               stdout=log,check=True,timeout=900,cwd=s.ROOT)
            phase = s.read(phase_path)
            assert phase['proof_inputs'] == pins
            loaded.update(phase['loaded_modules'])
            plays.append({k:v for k,v in phase.items() if k not in ('proof_inputs','loaded_modules')})
            print(json.dumps({'phase':'fresh_fullplay','result':plays[-1]}),flush=True)
    assert loaded <= pins.keys(), sorted(loaded-pins.keys())
    assert pins == s.input_pins()
    peak = max(resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
               resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss)
    assert peak < 384*1024
    report = {'format':s.FORMAT,'complete_second_position':True,
              'root_X2':sorted(s.d.X2),'root_O2':sorted(s.d.O2),**counts,
              'all_source_contracts_complete':True,'unresolved':[],
              'fresh_prefix_geometry_equal':True,'all_ordered_entry_bindings_checked':True,
              'repeated_sixth_bindings_use_exact_occupied_sets':True,
              'opaque_inner_policies_preserved':True,'actual_OWIN_only':True,
              'fresh_fixture_subprocesses':len(plays),'fullplays':plays,
              'loaded_repository_python_inputs_bound':True,
              'loaded_repository_python_modules':len(loaded),
              'complete_first_position_claimed':False,'empty_board_claimed':False,
              'uniform_early_handoff_round_claimed':False,'proof_inputs':pins}
    target = args.report or s.HERE/'verified.json'
    target.write_bytes(s.d.encoded(report))
    print(json.dumps({'complete_second_position':True,'receipt':str(target),
                      'seconds':time.monotonic()-started,'peak_rss_kib':peak}),flush=True)


if __name__ == '__main__':
    main()
