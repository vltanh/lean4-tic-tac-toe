"""Immutable main24 outside-four shadows, including completed carrier H8 sources.

Candidate-only output. No source selector is trusted, and every direct terminal
is checked on its actual board. Copied finite provider nodes stay explicit and
are freshly replayed by the eventual whole main24 source gate.
"""
if not __debug__:raise RuntimeError('Assertions required')
from copy import deepcopy
from pathlib import Path
import argparse,hashlib,json,os,sys,time
HERE=Path(__file__).resolve().parent;PACKAGE_ROOT=HERE.parent
sys.path.insert(0,str(PACKAGE_ROOT))
from source_proof import source as s

def run(a):
    began=time.monotonic();frame=s.d.Frame('main24');snapshot=a.snapshot.resolve();manifest=s.read(snapshot/'manifest.json')
    assert manifest['candidate_only']is True and manifest['complete_source']is False
    for name,pin in manifest['files'].items():assert Path(name).name==name and s.meta(snapshot/name)==pin
    table=s.read(snapshot/'table.json');assert table['frame']==frame.record()and table['candidate_only']is True
    rows=[s.normalize_row(frame,row)for row in table['supports']];tokens=s.binary(snapshot/'table.coverage',frame.total);flags=frame.flags()
    assert (snapshot/'classification.bin').read_bytes()==flags
    targets=[i for i,t in enumerate(tokens)if not t and flags[i]==2]
    indices=sorted(a.indices)if a.indices else targets[a.start:a.start+a.limit]
    assert len(indices)==len(set(indices))and set(indices)<=set(targets)
    pins=s.code_inputs();paths=[Path(__file__),HERE/'README.md',snapshot/'manifest.json',snapshot/'table.json',snapshot/'table.coverage',snapshot/'classification.bin']
    for path in paths:pins[str(path.resolve().relative_to(s.ROOT))]=s.meta(path)
    for h in sorted(s.d.H):
        for name,pin in s.proof_inputs('force'+str(h)).items():assert name not in pins or pins[name]==pin;pins[name]=pin
    output=a.output.resolve();assert not output.exists();output.mkdir(parents=True);(output/'roots').mkdir()
    report={'format':'SHARED91-MAIN-OUTSIDE-FOUR-CANDIDATES-V1','candidate_only':True,'complete_source':False,
            'frame':frame.record(),'baseline_required_four_gaps':len(targets),'selected_indices':indices,
            'complete_indices':[],'unknown':{},'root_files':{},'input_pins':dict(sorted(pins.items())),
            'copied_finite_provider_nodes_are_completed_premises_only_until_whole_source_replay':True,
            'parameters':{'start':a.start,'limit':a.limit,'seconds':a.seconds}}
    providers={};shadows=actual=carrier=finite=0;saved=s.runtime.state();stopped=False
    with s.runtime.bounded_runtime():
        for index in indices:
            if time.monotonic()-began>=a.seconds:stopped=True;break
            x=frame.decode(index);h,=s.d.holes(x,frame.before);o=frame.before|{h};assert len(x&s.d.H)<=1
            node={'x':sorted(x),'o':sorted(o),'book':{},'unknown':[]};legal=sorted(s.BOARD-x-o)
            for xp in legal:
                if time.monotonic()-began>=a.seconds:stopped=True;break
                xx=x|{xp};assert not s.d.won(xx);hs=s.d.holes(xx,o);assert len(hs)<=1
                found=None;origin=None
                # A newly intercepted carrier cannot use a main H7 pure row.
                # Its complete H8 source supplies either the same actual O7
                # or the exact h/H exchange, including any finite child.
                if len(xx&s.d.H)==2:
                    missing,=s.d.H-xx;name='force'+str(missing)
                    if name not in providers:providers[name]=s.Family(name)
                    provider=providers[name];assert provider.BASE<=xx and provider.BEFORE==frame.before|{missing}
                    q,policy=provider.reply(xx)
                    if missing==h:reply=q
                    else:assert q==h;reply=missing
                    assert reply in s.BOARD-xx-o and(not hs or hs=={reply})
                    assert policy['x']==sorted(xx)and policy['o']==sorted(o|{reply})
                    if policy['mode']=='pure':
                        certificate=policy['certificate'];s.v.check_cert(set(xx),set(o|{reply}),certificate)
                        found=[reply,certificate];actual+=1
                    else:
                        assert policy['mode']=='book';raw=provider._node(policy['source_index'],policy['path'])
                        s.check_node(raw,xx,o|{reply},{})
                        found=[reply,deepcopy(raw)];finite+=1
                    carrier+=1;origin={'kind':'completed_carrier_H8','source':name,'source_reply':q,'actual_reply':reply,
                                      'source_index':provider.frame.index_of(xx),'remaining':policy['remaining']}
                else:
                    for erased in sorted(xx-frame.base):
                        shadow=xx-{erased};si=frame.index_of(shadow);token=tokens[si]
                        if not token:continue
                        oo,axis,masks=rows[token-1];oo=frozenset(oo);q,=oo-frame.before;cert=[axis,masks]
                        if oo&xx:continue
                        try:
                            s.v.check_cert(set(shadow),set(oo),cert);shadows+=1
                            if q!=h:assert s.d.holes(xx,oo)=={h}
                            response,child=s.pure_step(s.pure_policy(shadow,oo,cert),erased)
                            assert response is not None and child['mode']=='pure'
                            if q==h:reply=response
                            else:assert response==h;reply=q
                            assert reply in s.BOARD-xx-o and(not hs or hs=={reply})
                            assert child['x']==sorted(xx)and child['o']==sorted(o|{reply})
                            s.v.check_cert(set(xx),set(o|{reply}),child['certificate'])
                        except AssertionError:continue
                        found=[reply,child['certificate']];actual+=1
                        origin={'kind':'deletion_shadow','shadow_index':si,'erased':erased,'shadow_reply':q};break
                if found is not None:
                    node['book'][str(xp)]=found
                    event={'index':index,'xp':xp,'actual_X':sorted(xx),'actual_before_O7':sorted(o),
                           'reply':found[0],'result':found[1],'origin':origin,'candidate_only':True,
                           'actual_flat_public_checked':isinstance(found[1],list),
                           'complete_finite_provider_node':isinstance(found[1],dict)}
                    with (output/'positive.jsonl').open('ab')as stream:
                        stream.write(s.encoded(event));stream.flush();os.fsync(stream.fileno())
            node['unknown']=[xp for xp in legal if str(xp)not in node['book']]
            value={'reply':h,'node':node};rootfile=output/'roots'/f'{index}.json';s.atomic(rootfile,value)
            report['root_files'][str(index)]=s.meta(rootfile)
            if node['unknown']:report['unknown'][str(index)]=list(node['unknown'])
            else:s.check_node(node,x,o,{});report['complete_indices'].append(index)
            report.update(shadow_checks=shadows,actual_flat_checks=actual,carrier_adoptions=carrier,
                          copied_finite_nodes=finite,seconds=time.monotonic()-began)
            s.atomic(output/'report.json',report)
            print(json.dumps({'index':index,'reply':h,'children':len(node['book']),'unknown':len(node['unknown']),
                              'completed_roots':len(report['complete_indices']),'carrier_adoptions':carrier}),flush=True)
            if stopped:break
        for provider in providers.values():provider.pin_check()
    assert s.runtime.state()==saved and all(s.meta(s.ROOT/n)==pin for n,pin in pins.items())
    # Stream complete standard nodes so the materializer never retains all books.
    with (output/'catalog.json').open('xb')as stream:
        stream.write(b'{"candidate_only":true,"complete_source":false,"entries":{');first=True
        for index in report['complete_indices']:
            path=output/'roots'/f'{index}.json';assert s.meta(path)==report['root_files'][str(index)]
            if not first:stream.write(b',')
            stream.write(s.encoded(str(index)).strip()+b':'+path.read_bytes().strip());first=False
        stream.write(b'}}\n');stream.flush();os.fsync(stream.fileno())
    report.update(runtime_restored=True,budget_stopped=stopped,seconds=time.monotonic()-began,
                  catalog=s.meta(output/'catalog.json'),unattempted=[i for i in indices if str(i)not in report['root_files']])
    s.atomic(output/'report.json',report)
    print(json.dumps({'output':str(output),'complete_roots':len(report['complete_indices']),
                      'unknown_children':sum(map(len,report['unknown'].values())),'unattempted':len(report['unattempted']),
                      'seconds':report['seconds'],'candidate_only':True}),flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--snapshot',type=Path,required=True);p.add_argument('--output',type=Path,required=True)
    p.add_argument('--indices',type=int,nargs='*');p.add_argument('--start',type=int,default=0);p.add_argument('--limit',type=int,default=64)
    p.add_argument('--seconds',type=float,default=170);a=p.parse_args();assert a.start>=0 and 1<=a.limit<=5000 and 0<a.seconds<=170
    run(a)
