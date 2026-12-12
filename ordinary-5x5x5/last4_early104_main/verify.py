"""Fresh complete main100 H8 replay, independent of discovery kernels."""
if not __debug__:
    raise RuntimeError('Assertions required.')
from collections import Counter
from pathlib import Path
import argparse
import gc
import hashlib
import json
import os
import resource
import subprocess
import tempfile
import time
if __package__:
    from . import source as s
else:
    import source as s
d,v=s.d,s.v


def encoded(value):return (json.dumps(value,sort_keys=True,indent=2,allow_nan=False)+'\n').encode()


def runtime_state():
    from four_round import verify as four
    import threat_closure_replay as replay
    refs=(v.defender,four.defender,replay.defender,v.local_setup,
          s.proof.lift_response.defender,s.proof.response.defender,
          s.proof.lift_response.setup,s.proof.response.setup,v.cache,v.verified_nodes)
    return tuple(map(id,refs)),(v.nodes,v.terminals,v.max_round),resource.getrlimit(resource.RLIMIT_AS)


def compile_native(root):
    binary=root/'check'
    subprocess.run(['g++','-std=c++20','-O3','-DNDEBUG','-I',str(s.CASE),
                    str(s.HERE/'source_check.cpp'),'-o',str(binary)],check=True,timeout=180)
    return binary


def geometry(ghost):
    frame=d.Frame(ghost);assert set(d.LINES)==set(map(frozenset,v.LINES))
    flags=frame.classify()
    with tempfile.TemporaryDirectory(prefix='main100-geometry-') as name:
        root=Path(name);binary=compile_native(root);output=root/'flags.bin'
        result=subprocess.run([str(binary),'--geometry',str(ghost),str(output)],
                              check=True,capture_output=True,text=True,timeout=180)
        report=json.loads(result.stdout,object_pairs_hook=v.unique_object)
        assert report=={'geometry_only':True,'complete_source':False,'ghost':ghost,
                       'positions':234136,'quiet':233416,'fours':712,'forks':6,'wins':2}
        assert output.read_bytes()==flags
    return {**report,'independent_flags_identical':True,
            'classification_sha256':hashlib.sha256(flags).hexdigest(),
            'excluded_indices':sorted(d.WINS),'source_data_not_admitted':True}


def native_check(family,flags):
    f=family.frame
    with tempfile.TemporaryDirectory(prefix='main100-source-proof-') as name:
        root=Path(name);normalized=root/'source.txt'
        with normalized.open('w') as out:
            out.write(f'5 7 {len(family.rows)}\n')
            out.write(' '.join(map(str,sorted(f.base)))+'\n')
            out.write(' '.join(map(str,sorted(f.before)))+'\n')
            for raw_o,axis,masks in family.rows:
                q,=frozenset(raw_o)-f.before
                out.write(' '.join(map(str,[q,axis,*masks]))+'\n')
        late=root/'late.txt';late.write_text(str(len(family.late))+'\n'+' '.join(map(str,sorted(family.late)))+'\n')
        binary=compile_native(root);output=root/'flags.bin'
        result=subprocess.run([str(binary),str(normalized),str(s.folder(f.ghost)/'source.coverage'),
                               str(late),str(output)],check=True,capture_output=True,text=True,timeout=1800)
        report=json.loads(result.stdout,object_pairs_hook=v.unique_object)
        assert report['complete_direct_and_late_binding'] is True and report['ghost']==f.ghost
        assert report['raw_positions']==d.TOTAL and report['source_positions']==d.REQUIRED
        assert report['direct_positions']==report['fresh_direct_matchings']==d.REQUIRED-len(family.late)
        assert report['late_positions']==len(family.late) and report['used_originals']==len(family.rows)
        assert report['quiet_positions']==233416 and report['current_fours']==712
        assert report['quiet_forks']==6 and report['unreachable_wins']==2
        assert output.read_bytes()==flags
        return report


def replay_book(family,index,node,policy,path,digest):
    x,o=s.cells(node['x']),s.cells(node['o'])
    assert policy==family._book(index,path)
    counts=Counter(nodes=1)
    for xp,(q,child) in sorted(s.indexed(node['book']).items()):
        xx=x|{xp};assert not v.won(set(xx))
        actual_q,actual_child=family.step(policy,xp)
        assert actual_q==q and s.cells(actual_child['x'])==xx
        if q is None:
            assert child=='DRAW' and actual_child['mode']=='DRAW' and xx|o==s.BOARD
            assert len(xx)==63 and len(o)==62 and s.cells(actual_child['o'])==o
            counts['draw_leaves']+=1
        else:
            assert type(q)is int and q in s.BOARD-xx-o;oo=o|{q}
            assert s.cells(actual_child['o'])==oo
            if isinstance(child,dict):
                counts.update(replay_book(family,index,child,actual_child,path+(xp,),digest))
            else:
                s.flat(child);v.check_cert(set(xx),set(oo),child)
                assert actual_child==s.pure_policy(xx,oo,child);counts['flat_leaves']+=1
        assert actual_child['remaining']<policy['remaining']
        digest.update(json.dumps([index,list(path),xp,q,actual_child['remaining']],separators=(',',':')).encode())
        counts['actual_steps']+=1
    return counts


def full_play(family,policy):
    start=len(policy['x']);steps=0;virtual_wins=0
    while policy['mode']!='DRAW':
        x,o=s.cells(policy['x']),s.cells(policy['o'])
        available=sorted(s.BOARD-x-o);assert available
        xp=available[0] if steps%2==0 else available[-1]
        q,child=family.step(policy,xp);xx,oo=s.cells(child['x']),s.cells(child['o'])
        assert xx==x|{xp} and not v.won(set(xx))
        if q is None:assert child['mode']=='DRAW' and oo==o and xx|o==s.BOARD
        else:
            assert q in s.BOARD-xx-o and oo==o|{q}
            assert child['remaining']<policy['remaining'] or child['remaining']==policy['remaining']==0
            virtual_wins+=v.won(set(oo))
        policy=child;steps+=1;assert steps<=63-start
    assert steps==63-start
    return {'steps':steps,'full_board_X':63,'full_board_O':62,'virtual_O_wins_ignored':virtual_wins}


def run(ghost):
    started=time.monotonic();before_runtime=runtime_state()
    with s.bounded_runtime():
        family=s._SourceFamily(ghost);f,pins=family.frame,family.inputs
        assert set(d.LINES)==set(map(frozenset,v.LINES));flags=f.classify()
        witnesses={}
        for index,token in enumerate(family.tokens):
            if token==d.WIN:assert flags[index]==1 and index in d.WINS
            elif token:assert flags[index]!=1;witnesses.setdefault(token,index)
            else:assert flags[index]!=1 and index in family.late
        assert set(witnesses)==set(range(1,len(family.rows)+1))
        witness_digest,book_digest,reply_digest=hashlib.sha256(),hashlib.sha256(),hashlib.sha256()
        last=time.monotonic()
        for token,row in enumerate(family.rows,1):
            x=f.decode(witnesses[token]);raw_o,axis,masks=row;o=frozenset(raw_o);q,=o-f.before
            assert q in s.BOARD-x-f.before and not v.won(set(x))
            v.check_cert(set(x),set(o),[axis,masks])
            witness_digest.update(json.dumps([token,witnesses[token],row],separators=(',',':')).encode())
            if time.monotonic()-last>=10:
                gc.collect();print(json.dumps({'phase':'fresh_local_games','ghost':ghost,'originals':token,
                    'total':len(family.rows),'seconds':time.monotonic()-started}),flush=True);last=time.monotonic()
        # Complete pure books are proved before zeros are delegated to native replay.
        books=Counter()
        for index,record in sorted(family.late.items()):
            x=f.decode(index);q,policy=family.reply(x)
            assert q==record['reply'] and policy==family._book(index)
            books.update(replay_book(family,index,record['node'],policy,(),book_digest))
        native=native_check(family,flags);gc.collect()
        print(json.dumps({'phase':'all_direct_matchings_passed',**native}),flush=True)
        observed=Counter();first_pure=None
        for index,token in enumerate(family.tokens):
            x=f.decode(index)
            if token==d.WIN:
                try:family.reply(x)
                except AssertionError:pass
                else:raise AssertionError('Unreachable X win accepted.')
                continue
            q,policy=family.reply(x)
            assert type(q)is int and q in s.BOARD-x-f.before
            assert s.cells(policy['x'])==x and s.cells(policy['o'])==f.before|{q}
            if flags[index]==2:assert d.status(x,f.before)['holes']==[q]
            if token:
                row=family.rows[token-1]
                assert policy==s.pure_policy(x,frozenset(row[0]),[row[1],row[2]])
                if first_pure is None:first_pure=policy
            else:assert policy==family._book(index)
            observed[policy['remaining']]+=1
            reply_digest.update(json.dumps([index,q,policy['mode'],policy['remaining']],separators=(',',':')).encode())
        assert sum(observed.values())==d.REQUIRED and max(observed)==family.max_reply_remaining
        fixtures=[]
        if first_pure is not None:fixtures.append(full_play(family,first_pure))
        if family.late:fixtures.append(full_play(family,family._book(min(family.late))))
        family.pin_check();inner=runtime_state()
        try:
            with s.bounded_runtime():raise RuntimeError('deliberate restoration probe')
        except RuntimeError as error:assert str(error)=='deliberate restoration probe'
        assert runtime_state()==inner
    assert runtime_state()==before_runtime and s.source_inputs(ghost)==pins
    assert resource.getrusage(resource.RUSAGE_SELF).ru_maxrss<=240*1024
    report={'format':s.VERIFIED,'complete_source':True,'ghost':ghost,
        'raw_positions':d.TOTAL,'source_positions':d.REQUIRED,'unreachable_X_wins':sorted(d.WINS),
        'direct_source_positions':d.REQUIRED-len(family.late),'complete_finite_books':len(family.late),
        'fresh_book_counts':dict(books),'retained_originals':len(family.rows),
        'max_reply_remaining':family.max_reply_remaining,'maximum_source_round':8+family.max_reply_remaining,
        'fresh_all_original_local_games':True,'fresh_every_direct_matching':True,'fresh_every_book_terminal':True,
        'complete_reply_and_finite_step_gate':True,'no_virtual_OWIN_shortcuts':True,
        'all_required_reply_calls':d.REQUIRED,'remaining_counts':dict(observed),'full_board_fixtures':fixtures,
        'original_witness_sha256':witness_digest.hexdigest(),'book_step_sha256':book_digest.hexdigest(),
        'reply_binding_sha256':reply_digest.hexdigest(),'classification_sha256':hashlib.sha256(flags).hexdigest(),
        'native':native,'saved_matching_or_minimax_answers_used':False,'discovery_modules_imported':False,
        'prior_source_receipt_used':False,'runtime_aliases_counters_and_AS_restored':True,
        'unresolved':[],'proof_inputs':pins}
    return report,{'seconds':time.monotonic()-started,'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}


def install(path,content):
    path.parent.mkdir(parents=True,exist_ok=True)
    if path.exists():assert path.read_bytes()==content;return
    with tempfile.NamedTemporaryFile(dir=path.parent,prefix='.main100-',delete=False) as f:
        temporary=Path(f.name);f.write(content);f.flush();os.fsync(f.fileno())
    try:
        try:os.link(temporary,path)
        except FileExistsError:assert path.read_bytes()==content
    finally:temporary.unlink(missing_ok=True)


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--ghost',type=int,choices=(63,123),required=True)
    ap.add_argument('--geometry-only',action='store_true');args=ap.parse_args()
    if args.geometry_only:print(json.dumps(geometry(args.ghost),sort_keys=True));return
    pins=s.source_inputs(args.ghost);report,metrics=run(args.ghost);assert report['proof_inputs']==pins
    target=s.folder(args.ghost)/'verified.json';install(target,encoded(report));s.Family(args.ghost).pin_check()
    print(json.dumps({'complete_source':True,'ghost':args.ghost,'receipt':s.meta(target),**metrics}),flush=True)


if __name__=='__main__':main()
