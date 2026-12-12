"""Cold local replay and exact full union, followed by actual runtime fixtures."""
if not __debug__:raise RuntimeError('Assertions required')
from pathlib import Path
import argparse, gc, hashlib, json, os, random, resource, subprocess, sys, tempfile, time
if __package__:
    from . import source as s
else:
    import source as s
d=s.d

def write(path,data):
    with Path(path).open('xb')as stream:
        stream.write(s.encoded(data));stream.flush();os.fsync(stream.fileno())

def current_pins(pins):assert all(s.meta(s.ROOT/n)==pin for n,pin in pins.items())

def loaded_inputs_bound(pins):
    loaded=set()
    for module in tuple(sys.modules.values()):
        name=getattr(module,'__file__',None)
        if not name:continue
        path=Path(name).resolve()
        if path.suffix=='.py' and path.is_relative_to(s.ROOT):loaded.add(str(path.relative_to(s.ROOT)))
    assert loaded<=set(pins),sorted(loaded-set(pins))
    current_pins(pins)
    return len(loaded)

def exception_restoration():
    before=s.runtime.state()
    class Sentinel(Exception):pass
    try:
        with s.runtime.bounded_runtime():
            with s.runtime.bounded_runtime():raise Sentinel()
    except Sentinel:pass
    assert s.runtime.state()==before

def local_shard(root,start,end,pinfile,report):
    pins=s.read(pinfile);assert pins==s.input_pins(root)
    data=s.source_metadata(root);raw,rows=s.read_pool(root/'originals.bin')
    assert rows==data['rows'] and (start,end)in s.shard_ranges(rows)
    before=s.runtime.state();began=time.monotonic();checked=0
    try:
        with s.runtime.bounded_runtime():
            seen_replies=set()
            for offset in range(start,end):
                q,axis,*masks=s.RECORD.unpack_from(raw,16+offset*s.RECORD.size)
                assert q in s.BOARD-s.BASE-s.BEFORE and axis in range(3)and all(m<1<<25 for m in masks)
                final=s.BEFORE|{q}
                if q not in seen_replies:assert not d.won(final);seen_replies.add(q)
                local,_=s.v.local_setup(final,axis,tuple(masks))
                assert not local&(s.BASE|final)
                checked+=1
                if checked%1000==0:
                    s.runtime.collect_and_check()
                    print(json.dumps({'phase':'fresh_local_games','start':start,'checked':checked,'rows':end-start,'seconds':time.monotonic()-began}),flush=True)
    finally:assert s.runtime.state()==before
    assert checked==end-start;exception_restoration();loaded_inputs_bound(pins)
    write(report,{'format':'GENERIC-LEFT-LOCAL-SHARD-V1','start':start,'end':end,'rows':checked,
        'fresh_all_original_local_games':True,'runtime_restored':True,'loaded_python_inputs_bound':True,
        'proof_inputs':pins})
    print(json.dumps({'phase':'local_shard_passed','start':start,'end':end,'seconds':time.monotonic()-began}),flush=True)

def replay_shards(root,rows,pins,work,workers):
    pinfile=work/'inputs.json';write(pinfile,pins)
    pending=list(enumerate(s.shard_ranges(rows)));active={};finished={};last=time.monotonic()
    try:
        while pending or active:
            while pending and len(active)<workers:
                number,(a,b)=pending.pop(0);report=work/f'locals_{number:03d}.json';log=(work/f'locals_{number:03d}.log').open('wb')
                process=subprocess.Popen([sys.executable,'-B','-u',str(Path(__file__).resolve()),'--root',str(root),
                    '--local-shard',str(a),str(b),'--input-pins',str(pinfile),'--report',str(report)],stdout=log,stderr=subprocess.STDOUT)
                active[number]=(process,log,report,a,b)
            for number,(process,log,report,a,b)in list(active.items()):
                status=process.poll()
                if status is None:continue
                log.close();del active[number]
                assert status==0,(number,status,(work/f'locals_{number:03d}.log').read_text()[-6000:])
                result=s.read(report)
                assert result=={'format':'GENERIC-LEFT-LOCAL-SHARD-V1','start':a,'end':b,'rows':b-a,
                    'fresh_all_original_local_games':True,'runtime_restored':True,'loaded_python_inputs_bound':True,'proof_inputs':pins}
                finished[number]={'start':a,'end':b,'rows':b-a}
                print(json.dumps({'phase':'completed_local_shard','shard':number,'completed':len(finished),'total':len(s.shard_ranges(rows))}),flush=True)
            if time.monotonic()-last>=30:
                print(json.dumps({'phase':'local_replay_running','completed':len(finished),'active':sorted(active),'pending':len(pending)}),flush=True);last=time.monotonic()
            if active:time.sleep(0.2)
    finally:
        for process,log,*_ in active.values():
            if process.poll()is None:process.terminate();process.wait()
            log.close()
    result=[finished[i]for i in range(len(s.shard_ranges(rows)))]
    assert result==[{'start':a,'end':b,'rows':b-a}for a,b in s.shard_ranges(rows)]
    current_pins(pins);return result

def geometry_check(checker,work):
    output=work/'native_geometry.json'
    subprocess.run([str(checker),'--geometry',str(output)],check=True)
    native=s.read(output);assert native==d.geometry()
    return native

def runtime_checks(root,pins):
    before=s.runtime.state();plays=[];virtual_wins=0;checked=0
    with s.runtime.bounded_runtime():
        family=s._SourceBoundFamily(root);wins,doubles=d.exclusions()
        for excluded in (wins,doubles):
            for index in excluded:
                x=d.decode(index)
                try:family.reply(x)
                except AssertionError:pass
                else:raise AssertionError('Excluded root accepted by Python runtime')
                try:family._lookup.find(x)
                except ValueError:pass
                else:raise AssertionError('Excluded root accepted by native runtime')
        forced,forks=d.tactical_samples()
        for hole,x in forced.items():
            q,node=family.reply(x);assert q==hole and node['x']==sorted(x)and node['o']==sorted(s.BEFORE|{q});checked+=1
        for index,x in forks.items():
            q,node=family.reply(x)
            triples=[line-x for line in d.LIVE if len(line&x)==3]
            restrictions=[a|b for i,a in enumerate(triples)for b in triples[:i]if len(a&b)==1]
            assert restrictions and all(q in r for r in restrictions)
            assert node['mode']=='pure'and node['remaining']==0;checked+=1
        quiet=next(d.decode(i)for i in range(d.TOTAL)if i not in wins|doubles and not d.holes(d.decode(i)))
        high=next(d.decode(i)for i in range(d.TOTAL-1,-1,-1)if i not in wins|doubles)
        starts=[('quiet',quiet),('forced',next(iter(forced.values()))),('quiet_fork',next(iter(forks.values()))),('high_index',high)]
        for game,(label,x)in enumerate(starts):
            q,node=family.reply(x);trace=[];rng=random.Random(8191+game);turns=0
            while node['mode']=='pure':
                xx,oo=set(node['x']),set(node['o']);legal=sorted(s.BOARD-xx-oo)
                if game==0:xp=legal[0]
                elif game==1:xp=legal[-1]
                elif game==2:xp=max(legal,key=lambda p:(max((len((xx|{p})&line)for line in d.LINES if not line&oo),default=0),-p))
                else:xp=legal[rng.randrange(len(legal))]
                if d.won(oo):virtual_wins+=1
                reply,child=family.step(node,xp);turns+=1
                assert child['x']==sorted(xx|{xp})and not d.won(xx|{xp})
                if reply is None:
                    assert child['mode']=='DRAW'and child['o']==sorted(oo)and xx|{xp}|oo==s.BOARD
                else:
                    assert reply in s.BOARD-xx-oo-{xp}and child['o']==sorted(oo|{reply})
                    assert child['mode']=='pure'and child['remaining']==0
                    s.v.check_cert(set(child['x']),set(child['o']),child['certificate']);checked+=1
                trace.append([xp,reply]);node=child
            assert node['mode']=='DRAW'and len(node['x'])==63 and len(node['o'])==62 and turns==55
            plays.append({'label':label,'index':d.index(x),'result':'DRAW','final_X':63,'final_O':62,
                          'turns':turns,'trace_sha256':hashlib.sha256(s.encoded(trace)).hexdigest()})
            print(json.dumps({'phase':'pure_full_board_play','label':label,'turns':turns}),flush=True)
            s.runtime.collect_and_check()
        assert virtual_wins>0
        family.pin_check();family.close();del family
        s.runtime.collect_and_check()
    assert s.runtime.state()==before;exception_restoration();loaded_inputs_bound(pins)
    return {'excluded_win_rejections':len(wins),'excluded_double_four_rejections':len(doubles),
            'forced_lookup_count':len(forced),'quiet_fork_lookup_count':len(forks),'fullplays':plays,
            'virtual_O_win_continuations':virtual_wins,'fresh_runtime_certificate_checks':checked}

def run(a):
    began=time.monotonic();root=s.folder(a.root);report=a.report or root/'verified.json'
    assert not report.exists()
    pins=s.code_inputs()if a.geometry else s.input_pins(root)
    _,checker=s.native.build(fresh=True)
    with tempfile.TemporaryDirectory(prefix='generic_left_gate_',dir=s.HERE/'build')as temp:
        work=Path(temp);geometry=geometry_check(checker,work)
        if a.geometry:
            loaded_inputs_bound(pins)
            write(report,{'format':'GENERIC-LEFT-CONDITIONAL-GEOMETRY-V1','geometry_only':True,'complete_source':False,
                          'geometry':geometry,'proof_inputs':pins});return
        data=s.source_metadata(root);raw,rows=s.read_pool(root/'originals.bin')
        assert rows==data['rows']
        records={raw[i:i+s.RECORD.size]for i in range(16,len(raw),s.RECORD.size)}
        assert len(records)==rows;del records,raw
        locals_checked=replay_shards(root,rows,pins,work,a.workers)
        native_report=work/'native_full.json'
        print(json.dumps({'phase':'fresh_full_matching_union','rows':rows,'target':d.TARGET}),flush=True)
        subprocess.run([str(checker),str(root/'originals.bin'),str(native_report)],check=True)
        native=s.read(native_report)
        assert native['format']=='GENERIC-LEFT-NATIVE-FULL-V1'and native['complete']is True and native['geometry']==geometry
        assert native['rows']==rows and native['covered']==native['target']==d.TARGET
        performance={'native_seconds':native.pop('native_seconds'),'native_peak_kib':native.pop('peak_kib')}
        native.pop('geometry');native.pop('format');native.pop('complete')
        runtime=runtime_checks(root,pins)
        current_pins(pins);loaded_inputs_bound(pins);s.runtime.collect_and_check()
        receipt={'format':s.VERIFIED,'complete_source':True,'geometry':geometry,'rows':rows,'safe_positions':d.TARGET,
            'max_reply_remaining':0,'fresh_all_original_local_games':True,'fresh_union_from_empty':True,
            'native_geometry_matches_python':True,'local_shards':locals_checked,'native':native,**runtime,
            'runtime_restored_after_normal_and_nested_exception':True,'loaded_python_inputs_bound':True,
            'no_virtual_OWIN':True,'full_board_DRAW_tested':True,'proof_inputs':pins}
        write(report,receipt)
        print(json.dumps({'phase':'PASSED','safe_positions':d.TARGET,'rows':rows,'seconds':time.monotonic()-began,
                          'python_peak_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,**performance}),flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--root',type=Path,default=s.HERE/'complete');p.add_argument('--report',type=Path)
    p.add_argument('--geometry',action='store_true');p.add_argument('--workers',type=int,default=2)
    p.add_argument('--local-shard',type=int,nargs=2);p.add_argument('--input-pins',type=Path)
    a=p.parse_args();assert 1<=a.workers<=4
    if a.local_shard:
        assert not a.geometry and a.report is not None and a.input_pins is not None
        local_shard(s.folder(a.root),*a.local_shard,a.input_pins,a.report)
    else:run(a)
