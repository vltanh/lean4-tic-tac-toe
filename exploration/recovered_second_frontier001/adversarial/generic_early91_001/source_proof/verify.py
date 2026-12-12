"""Fresh independent local games, matchings, finite leaves and actual bindings."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
import argparse
import hashlib
import json
import os
from pathlib import Path
import resource
import subprocess
import sys
import tempfile
import time
if __package__:
    from . import source as s
else:
    import source as s

def progress(phase,**counts):
    print(json.dumps({'phase':phase,**counts,**s.runtime.collect_and_check()},sort_keys=True),flush=True)

def loaded_inputs_bound(pins):
    loaded=set()
    for module in tuple(sys.modules.values()):
        raw=getattr(module,'__file__',None)
        if not raw:continue
        path=Path(raw).resolve()
        if path.suffix!='.py' or not path.is_relative_to(s.ROOT):continue
        name=str(path.relative_to(s.ROOT))
        assert name in pins and s.meta(path)==pins[name],('Unbound loaded repository code',name)
        loaded.add(name)
    return sorted(loaded)

def compile_checker(path):
    subprocess.run(['g++','-O3','-std=c++20','-I',str(s.CASE),
                    str(s.HERE/'source_check.cpp'),'-o',str(path)],check=True)

def native_gate(family,temporary):
    normalized,flags,exe = temporary/'source.txt',temporary/'flags.bin',temporary/'checker'
    with normalized.open('w') as stream:
        stream.write(f'{len(family.rows)} {len(family.late)}\n')
        for oo,axis,masks in family.rows:
            q, = frozenset(oo)-family.BEFORE
            stream.write(' '.join(map(str,[q,axis,*masks]))+'\n')
        for key in sorted(family.late,key=int):
            stream.write(f"{key} {family.late[key]['reply']}\n")
    compile_checker(exe)
    result = subprocess.run([str(exe),family.name,str(normalized),str(family.root/'source.coverage'),str(flags)],
                            check=True,capture_output=True,text=True)
    native = json.loads(result.stdout)
    assert native['complete_matching_binding_gate'] is True and native['geometry_only'] is False
    assert native['required_positions'] == family.frame.required and native['forced_replies_checked'] == s.d.COUNTS[family.name][2]
    assert native['direct_positions'] == sum(bool(t) for t in family.tokens)
    assert native['late_positions'] == len(family.late) and native['used_originals'] == len(family.rows)
    assert native['fresh_actual_matchings'] == native['direct_positions']
    assert flags.read_bytes() == family.flags
    return native

def replay_tree(family,index,path,counts):
    policy = family._policy(index,path)
    node = family._node(index,path)
    x,o = s.d.cells(policy['x']),s.d.cells(policy['o'])
    counts[f'nodes_after_O{len(o)}'] += 1
    assert set(node['book']) == {str(xp) for xp in s.BOARD-x-o}
    for xp in sorted(s.BOARD-x-o):
        q,child = family.step(policy,xp)
        stored_q,stored_child = node['book'][str(xp)]
        assert q == stored_q and q in s.BOARD-x-o-{xp}
        xx,oo = x|{xp},o|{q}
        assert not s.d.won(xx) and child['x'] == sorted(xx) and child['o'] == sorted(oo)
        forced = s.d.holes(xx,o)
        assert len(forced) <= 1 and (not forced or forced == {q})
        assert child['remaining'] < policy['remaining']
        counts[f'bindings_to_O{len(oo)}'] += 1
        if isinstance(stored_child,dict):
            assert child == family._policy(index,path+[xp])
            replay_tree(family,index,path+[xp],counts)
        else:
            assert child == s.pure_policy(xx,oo,stored_child)
            s.v.check_cert(set(xx),set(oo),stored_child)
            counts[f'pure_O{len(oo)}'] += 1

def continue_to_draw(family,policy):
    calls = virtual_wins = finite = 0
    while policy['mode'] != 'DRAW':
        x,o = s.d.cells(policy['x']),s.d.cells(policy['o'])
        available = s.BOARD-x-o
        if policy['mode'] == 'book':
            node = family._node(policy['source_index'],policy['path'])
            def child_depth(xp):
                value = node['book'][str(xp)][1]
                return family.depths[id(value)] if isinstance(value,dict) else 0
            xp = min(available,key=lambda p:(-child_depth(p),p))
            finite += 1
        else:
            xp = min(available)
        q,child = family.step(policy,xp)
        assert child['x'] == sorted(x|{xp})
        if q is None:
            assert child['mode'] == 'DRAW' and child['o'] == sorted(o)
        else:
            assert q in available-{xp} and child['o'] == sorted(o|{q})
            if child['mode'] == 'pure':
                s.v.check_cert(set(child['x']),set(child['o']),child['certificate'])
            virtual_wins += s.d.won(child['o'])
        policy = child;calls += 1
        assert calls <= 56
    assert len(policy['x']) == 63 and len(policy['o']) == 62
    assert s.d.cells(policy['x'])|s.d.cells(policy['o']) == s.BOARD and not s.d.won(policy['x'])
    return {'calls':calls,'finite_steps':finite,'virtual_O_win_steps':virtual_wins,'result':'DRAW'}

def run(name='main24',root=None):
    started = time.monotonic();root = s.folder(name,root);frame=s.d.Frame(name)
    before = s.input_pins(name,root);saved = s.runtime.state()
    with s.runtime.bounded_runtime():
        family = s._CandidateFamily(name,root);assert family.inputs == before
        geometry = frame.geometry()
        first = {}
        for index,token in enumerate(family.tokens):
            if token and token not in first:
                first[token] = index
        assert set(first) == set(range(1,len(family.rows)+1))
        for token in sorted(first):
            x = frame.decode(first[token]);oo,axis,masks = family.rows[token-1]
            q, = frozenset(oo)-family.BEFORE
            assert q in s.BOARD-x-frame.before
            forced = s.d.holes(x,frame.before)
            assert len(forced) <= 1 and (not forced or forced == {q})
            s.v.check_cert(set(x),set(oo),[axis,masks])
            if token%200 == 0:
                progress('fresh_local_originals',checked=token,total=len(family.rows))
        with tempfile.TemporaryDirectory(prefix='shared-early91-proof-') as temp:
            native = native_gate(family,Path(temp))
        counts = Counter()
        for key in sorted(family.late,key=int):
            replay_tree(family,int(key),[],counts)
        progress('source_certificate_checks_complete',direct=native['direct_positions'],finite=len(family.late))

        looked_up = rejected = forced_count = 0
        binding = hashlib.sha256();samples = {};axes = set()
        stride = max(1,frame.required//32)
        for index,x in frame.positions():
            assert frame.index_of(x) == index and frame.decode(index) == x
            if family.flags[index] in (1,4):
                try:
                    family.reply(x)
                except AssertionError:
                    rejected += 1
                else:
                    raise AssertionError('Excluded win/carrier position accepted')
                continue
            q,policy = family.reply(x);token = family.tokens[index]
            assert q in s.BOARD-x-frame.before and policy['x'] == sorted(x)
            assert policy['o'] == sorted(frame.before|{q}) and policy['mode'] in ('pure','book')
            if token:
                oo,axis,masks = family.rows[token-1]
                assert policy == s.pure_policy(x,frozenset(oo),[axis,masks])
                if (looked_up%stride == 0 and looked_up//stride < 32) or axis not in axes:
                    samples[index] = policy
                axes.add(axis)
            else:
                assert policy == family._policy(index,[])
            if family.flags[index] == 2:
                assert s.d.holes(x,frame.before) == {q};forced_count += 1
            binding.update(s.d.encoded([index,token,q,policy['remaining']]))
            looked_up += 1
        assert looked_up == frame.required and rejected == frame.total-frame.required and forced_count == s.d.COUNTS[name][2]
        assert axes == {row[1] for row in family.rows}
        continued = 0
        for index,policy in sorted(samples.items()):
            x,o = s.d.cells(policy['x']),s.d.cells(policy['o']);xp = min(s.BOARD-x-o)
            q,child = family.step(policy,xp)
            assert q in s.BOARD-x-o-{xp} and child['x'] == sorted(x|{xp}) and child['o'] == sorted(o|{q})
            assert child['mode'] == 'pure' and child['remaining'] == 0
            s.v.check_cert(set(child['x']),set(child['o']),child['certificate']);continued += 1
        fixtures = {}
        if samples:
            fixtures[min(samples)] = samples[min(samples)]
        if family.late:
            key = min(family.late,key=lambda k:(-family.depths[id(family.late[k]['node'])],int(k)))
            fixtures[int(key)] = family._policy(int(key),[])
        assert fixtures
        plays = [dict(index=index,**continue_to_draw(family,policy)) for index,policy in sorted(fixtures.items())]
        family.pin_check()
        local_originals,max_remaining = len(family.rows),family.max_reply_remaining
        late_count = len(family.late)
        del family
        progress('complete_source_bindings',nonwinning=looked_up,forced=forced_count)
    assert s.runtime.state() == saved and s.input_pins(name,root) == before
    loaded=loaded_inputs_bound(before)
    class Exit(Exception):
        pass
    try:
        with s.runtime.bounded_runtime():
            with s.runtime.bounded_runtime():
                raise Exit()
    except Exit:
        pass
    assert s.runtime.state() == saved
    report = {'format':s.VERIFIED,'complete_source':True,'frame':frame.record(),
              'positions':frame.required,'geometry':geometry,'direct_positions':native['direct_positions'],
              'finite_positions':late_count,'max_reply_remaining':max_remaining,
              'forced_initial_replies_checked':forced_count,
              'fresh_all_original_local_games':True,'fresh_every_direct_matching':True,
              'fresh_every_finite_terminal':True,'native_geometry_matches_python':True,
              'local_originals':local_originals,'native':native,'finite_tree_counts':dict(sorted(counts.items())),
              'runtime_replies':looked_up,'runtime_excluded_rejections':rejected,
              'runtime_binding_sha256':binding.hexdigest(),'sampled_pure_continuations':continued,
              'continued_sample_indices':sorted(samples),'sampled_certificate_axes':sorted(axes),
              'full_board_plays':plays,'full_board_DRAW_tested':True,'no_virtual_OWIN':True,
              'runtime_restored_after_normal_and_nested_exception':True,
              'source_only_no_whole_second_claim':True,
              'loaded_repository_python_inputs_bound':True,'loaded_repository_python_inputs':loaded,'proof_inputs':before}
    performance = {'seconds':time.monotonic()-started,
                   'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
                   **s.runtime.collect_and_check()}
    return report,performance

def geometry_only(name):
    frame=s.d.Frame(name)
    pins = s.code_inputs();before = s.runtime.state()
    with s.runtime.bounded_runtime():
        report = frame.geometry()
        with tempfile.TemporaryDirectory(prefix='shared-early91-geometry-') as temp:
            temp = Path(temp);exe,flags = temp/'checker',temp/'flags.bin'
            compile_checker(exe)
            result = subprocess.run([str(exe),name,'--geometry-only','unused',str(flags)],check=True,capture_output=True,text=True)
            native = json.loads(result.stdout)
            assert native['geometry_only'] is True and native['complete_matching_binding_gate'] is False
            assert flags.read_bytes() == frame.flags()
    assert s.runtime.state() == before and s.code_inputs() == pins
    return {'complete_source':False,'source_certificate_replay':False,
            'native_geometry_matches_python':True,**report,'native':native,'proof_inputs':pins}

def install(path,report):
    path = Path(path).resolve();raw = s.d.encoded(report)
    assert path not in {(s.ROOT/name).resolve() for name in report['proof_inputs']}
    if path.exists():
        assert path.read_bytes() == raw, 'Existing receipt differs from this exact replay'
    else:
        path.parent.mkdir(parents=True,exist_ok=True)
        temporary = path.with_name(path.name+'.next')
        with temporary.open('wb') as stream:
            assert stream.write(raw) == len(raw);stream.flush();os.fsync(stream.fileno())
        temporary.replace(path)
    return raw

if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--frame',choices=s.d.NAMES,default='main24')
    parser.add_argument('--root',type=Path)
    parser.add_argument('--report',type=Path)
    parser.add_argument('--geometry-only',action='store_true')
    args = parser.parse_args()
    if args.geometry_only:
        assert args.report is None or args.report.name != 'verified.json'
        report,performance = geometry_only(args.frame),{}
        output = args.report
    else:
        report,performance = run(args.frame,args.root)
        output = args.report or s.folder(args.frame,args.root)/'verified.json'
    if output is None:
        print(json.dumps(report,sort_keys=True),flush=True)
    else:
        raw = install(output,report)
        if not args.geometry_only and output.resolve() == (s.folder(args.frame,args.root)/'verified.json').resolve():
            s.completed_receipt(args.frame,args.root)
        print(json.dumps({'report':str(output),'sha256':hashlib.sha256(raw).hexdigest(),
                          'complete_source':report['complete_source'],**performance},sort_keys=True),flush=True)
