#!/usr/bin/env python3
"""Compare independent prefix censuses; does not assert source completeness."""
if not __debug__:
    raise RuntimeError('Assertions must remain enabled')
from collections import Counter
from pathlib import Path
import json
import subprocess
import tempfile
import time
import domains as d


def main():
    started = time.monotonic()
    fourths, early, histories = set(), set(), Counter()
    for a in d.NEW_THIRDS:
        for b in d.BOARD-d.X2-d.O2-{a,0}:
            q, route = d.fourth_reply(a,b)
            x = d.X2 | {a,b}
            (early if route == 'early124' else fourths).add(x)
            histories[route] += 1
    fifths, early33, normal5 = Counter(), set(), set()
    wins, early33_hist, next_hist, forced33_hist = 0, 0, 0, 0
    for x in fourths:
        for p in d.BOARD-x-d.NORMAL_O4:
            fifths[x | {p}] += 1
    for x, multiplicity in fifths.items():
        route, q = d.fifth_route(x)
        if route == 'actual_OWIN':
            wins += multiplicity
        elif route == 'early33':
            early33.add(x)
            early33_hist += multiplicity
        else:
            assert route == 'normal_x6' and q == 33
            normal5.add(x)
            next_hist += multiplicity
            if d.holes(x,d.NORMAL_O4):
                forced33_hist += multiplicity
    sixes = Counter()
    for x in normal5:
        for p in d.BOARD-x-d.NORMAL_O5:
            sixes[x | {p}] += 1
    sources, source_histories = Counter(), Counter()
    for x, count in sixes.items():
        name = d.sixth_route(x)
        sources[name] += 1
        source_histories[name] += count
    result = {'conditional_geometry_only':True, 'complete_second_opening':False,
              'new_third_choices':len(d.NEW_THIRDS), 'fourth_histories':sum(histories.values()),
              'normal_fourth_histories':histories['normal'], 'early124_histories':histories['early124'],
              'normal_x4_sets':len(fourths), 'early124_x4_sets':len(early),
              'normal_x5_histories':sum(fifths.values()), 'normal_x5_sets':len(fifths),
              'actual_O5_win_histories':wins, 'early33_histories':early33_hist,
              'early33_x5_sets':len(early33), 'normal_x6_start_histories':next_hist,
              'normal_x6_start_sets':len(normal5), 'forced_O5_33_histories':forced33_hist,
              'normal_x6_histories':sum(sixes.values()),
              'normal_entry_histories':source_histories['normal'],
              'early91_entry_histories':source_histories['early91'],
              'normal_entry_sets':sources['normal'], 'early91_entry_sets':sources['early91']}
    with tempfile.TemporaryDirectory(prefix='second123-prefix-') as work:
        binary = Path(work)/'geometry'
        subprocess.run(['c++','-O2','-std=c++20',str(d.HERE/'geometry_check.cpp'),'-o',str(binary)],check=True)
        native = json.loads(subprocess.check_output([str(binary)],timeout=120))
    assert result == native, (result,native)
    report = {'format':'SECOND123-NEW-THIRDS-PREFIX-GEOMETRY-V1',
              'independent_Python_and_native_equal':True,
              'earlier_third_interfaces_not_checked_here':True,
              'source_contracts_are_still_separate':True,
              'no_source_or_opening_completion_claim':True,
              'geometry':result,
              'proof_inputs':{str((d.HERE/n).relative_to(d.ROOT)):d.meta(d.HERE/n)
                              for n in ('domains.py','geometry.py','geometry_check.cpp')}}
    (d.HERE/'geometry.json').write_bytes(d.encoded(report))
    print(json.dumps({'geometry':result,'seconds':time.monotonic()-started},sort_keys=True),flush=True)


if __name__ == '__main__':
    main()
