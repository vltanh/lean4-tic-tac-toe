"""Cold exhaustive actual-board replay for all 6,554 literal H7 inputs."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
import argparse
import hashlib
import json
import random
import resource
import sys
import time
if __package__:
    from . import source as s
else:
    import source as s


def loaded_bound(pins):
    loaded = set()
    for module in tuple(sys.modules.values()):
        name = getattr(module,'__file__',None)
        if name:
            p = Path(name).resolve()
            if p.suffix=='.py' and p.is_relative_to(s.ROOT):
                loaded.add(str(p.relative_to(s.ROOT)))
    assert loaded <= set(pins),sorted(loaded-set(pins))
    assert all(s.meta(s.ROOT/n)==pin for n,pin in pins.items())
    return len(loaded)


def main(report):
    began = time.monotonic()
    assert not report.exists()
    pins = s.input_pins()
    geometry = s.d.build()
    assert geometry == s.read(s.d.HERE/'geometry001.json')
    old = s.runtime.state()
    counts, plays, continued, virtual = {}, [], 0, 0
    with s.runtime.bounded_runtime():
        families = {name:s._SourceBoundFamily(name) for name in s.FRAMES}
        for name,family in families.items():
            count = 0
            for index,x in s.d.positions(name):
                assert family.index(x)==(x,index)
                q,node = family.reply(x)
                assert node['x']==sorted(x) and node['o']==sorted(family.BEFORE | {q})
                assert node['mode']=='pure' and node['remaining']==0
                count += 1
                if count%200==0:
                    s.runtime.collect_and_check()
            assert count==family.total
            counts[name] = count
            print(json.dumps({'phase':'fresh_source_passed','frame':name,'actual_roots':count}),flush=True)
            try:
                family.reply(sorted(family.BASE))
            except AssertionError:
                pass
            else:
                raise AssertionError('Short source root accepted')
        starts = [('main',0),('main',6440),('intercept4',0),('intercept4',81)]
        for game,(name,index) in enumerate(starts):
            family = families[name]
            x = next(x for i,x in s.d.positions(name) if i==index)
            q,node = family.reply(x)
            trace,turns = [],0
            rng = random.Random(655400+game)
            while node['mode']=='pure':
                xx,oo = frozenset(node['x']),frozenset(node['o'])
                legal = sorted(s.BOARD-xx-oo)
                xp = legal[0] if game==0 else legal[-1] if game==1 else legal[rng.randrange(len(legal))]
                virtual += s.d.g.won(oo)
                q,child = family.step(node,xp)
                turns += 1
                assert child['x']==sorted(xx | {xp}) and not s.d.g.won(xx | {xp})
                if q is None:
                    assert child['mode']=='DRAW' and child['o']==sorted(oo) and xx | {xp} | oo==s.BOARD
                else:
                    assert q in s.BOARD-xx-oo-{xp} and child['o']==sorted(oo | {q})
                    s.v.check_cert(set(child['x']),set(child['o']),child['certificate'])
                    continued += 1
                trace.append([xp,q])
                node = child
            assert turns==56 and len(node['x'])==63 and len(node['o'])==62
            plays.append({'frame':name,'index':index,'terminal':'DRAW','turns':turns,
                          'final_X':63,'final_O':62,'trace_sha256':hashlib.sha256(s.encoded(trace)).hexdigest()})
            s.runtime.collect_and_check()
        for family in families.values():
            family.pin_check()
            family.close()
    assert s.runtime.state()==old and virtual>0
    class Sentinel(Exception):
        pass
    try:
        with s.runtime.bounded_runtime():
            with s.runtime.bounded_runtime():
                raise Sentinel()
    except Sentinel:
        pass
    assert s.runtime.state()==old
    loaded = loaded_bound(pins)
    data = s.source_data()
    receipt = {'format':s.VERIFIED,'complete_both_H7_sources':True,'positions':counts,
               'fresh_actual_root_certificates':sum(counts.values()),'max_reply_remaining':0,
               'original_rows':{n:len(f['rows']) for n,f in data['frames'].items()},
               'geometry':geometry,'fresh_exact_geometry':True,'fullplays':plays,
               'continued_actual_certificates':continued,'virtual_O_win_continuations':virtual,
               'no_virtual_OWIN':True,'full_board_DRAW_only':True,
               'runtime_restored_after_normal_and_nested_exception':True,
               'all_loaded_repository_python_inputs_bound':True,
               'loaded_repository_python_modules':loaded,'proof_inputs':pins,
               'complete_ordinary_fifth_claimed':False,'empty_board_claimed':False,'new_Lean_instance':False}
    with report.open('xb') as stream:
        stream.write(s.encoded(receipt))
    print(json.dumps({'passed':True,'positions':counts,'seconds':time.monotonic()-began,
                      'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
                      'receipt':s.meta(report)},sort_keys=True),flush=True)


if __name__ == '__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--report',type=Path,default=s.HERE/'verified.json')
    main(p.parse_args().report)
