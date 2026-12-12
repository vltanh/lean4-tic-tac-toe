"""Fresh pure local-game and actual matching replay at every source position."""
if not __debug__:raise RuntimeError('Assertions required')
import hashlib,json,resource,time
if __package__:
    from .source import HERE,BASE,BEFORE,BLOCK,BOARD,TOTAL,VERIFIED,decode,proof,load,proof_inputs,reply_from,Family,meta
    from .domains import census
else:
    from source import HERE,BASE,BEFORE,BLOCK,BOARD,TOTAL,VERIFIED,decode,proof,load,proof_inputs,reply_from,Family,meta
    from domains import census
def verify():
    started=time.monotonic();pins=proof_inputs();table,cov=load();geometry=census()
    assert geometry['counts']=={'quiet':TOTAL}
    v=proof.v;before=(v.defender,v.nodes,v.terminals,v.max_round,v.cache,v.verified_nodes,resource.getrlimit(resource.RLIMIT_AS))
    used=set();digest=hashlib.sha256();last=time.monotonic()
    with proof.source_runtime():
        for i in range(TOTAL):
            x=decode(i);q,policy=reply_from(table,cov,x);o=BEFORE|{q}
            assert len(x)==len(o)==8 and not x&o and not v.won(x)
            assert policy['mode']=='pure' and policy['x']==sorted(x) and policy['o']==sorted(o)
            v.check_cert(x,o,policy['certificate']);used.add(cov[i])
            digest.update(json.dumps([i,q,policy['certificate']],separators=(',',':')).encode())
            if time.monotonic()-last>=10:
                print(json.dumps({'checked':i+1,'required':TOTAL,'seconds':time.monotonic()-started}),flush=True);last=time.monotonic()
        assert used==set(range(1,len(table['supports'])+1))
    after=(v.defender,v.nodes,v.terminals,v.max_round,v.cache,v.verified_nodes,resource.getrlimit(resource.RLIMIT_AS))
    assert before[0]is after[0] and before[1:4]==after[1:4] and before[4]is after[4] and before[5]is after[5] and before[6]==after[6]
    assert proof_inputs()==pins
    report={'format':VERIFIED,'complete':True,'block':BLOCK,'base_x':sorted(BASE),'before_o':sorted(BEFORE),
        'source_positions':TOTAL,'original_allocations':len(used),'maximum_source_round':8,
        'fresh_all_local_games':True,'fresh_every_terminal_matching':True,'pure_terminal_certificates_only':True,
        'prior_source_theorem_used':False,'discovery_code_imported':False,'saved_matching_imported':False,
        'earlier_opening_claimed':False,'runtime_state_restored':True,'binding_sha256':digest.hexdigest(),'proof_inputs':pins}
    raw=json.dumps(report,sort_keys=True,indent=2)+'\n';path=HERE/'verified.json'
    if path.exists():assert path.read_text()==raw
    else:tmp=HERE/'verified.next.json';tmp.write_text(raw);tmp.replace(path)
    family=Family()
    for i in range(TOTAL):assert family.reply(decode(i))==reply_from(table,cov,decode(i))
    assert proof_inputs()==pins
    print(json.dumps({'complete':True,'block':BLOCK,'positions':TOTAL,'originals':len(used),'verified':meta(path),
        'seconds':time.monotonic()-started,'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss},sort_keys=True),flush=True)
    return report
if __name__=='__main__':verify()
