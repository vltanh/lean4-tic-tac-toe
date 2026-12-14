"""Fresh all-position source replay, independent of discovery and saved matchings."""
if not __debug__:raise RuntimeError('Assertions required')
import hashlib,json,resource,time
if __package__:
 from .source import HERE,BASE,BEFORE,BOARD,VARIABLES,PAIRS,decode,index_of,holes,proof,load,proof_inputs,reply_from,Family,meta
 from .domains import regenerate
else:
 from source import HERE,BASE,BEFORE,BOARD,VARIABLES,PAIRS,decode,index_of,holes,proof,load,proof_inputs,reply_from,Family,meta
 from domains import regenerate

def verify():
 start=time.monotonic();inputs=proof_inputs();table,cov,late=load();geometry=regenerate()
 assert geometry['counts']=={'quiet':6435,'four':6}
 v=proof.v;before=(v.defender,v.nodes,v.terminals,v.max_round,v.cache,v.verified_nodes,resource.getrlimit(resource.RLIMIT_AS))
 used=set();direct=books=forced=0;binding=hashlib.sha256();last=time.monotonic()
 with proof.source_runtime():
  for index in range(6441):
   x=decode(index);assert not v.won(x) and not x&BEFORE
   q,policy=reply_from(table,cov,late,x);o=BEFORE|{q}
   assert q in BOARD-x-BEFORE and policy['x']==sorted(x) and policy['o']==sorted(o)
   hs=holes(x)
   if hs:forced+=1;assert hs=={q}
   if cov[index]:
    assert policy['mode']=='pure';v.check_cert(x,o,policy['certificate']);used.add(cov[index]);direct+=1
   else:
    assert policy['mode']=='book';node=policy['node'];assert node==late[index]['node']
    v.verify_node(node,(set(x),set(o)));books+=1
   binding.update(json.dumps([index,q,policy['mode'],sorted(x),sorted(o)],separators=(',',':')).encode())
   if time.monotonic()-last>=10:
    print(json.dumps({'parents':index+1,'required':6441,'direct':direct,'books':books,'used_originals':len(used),'seconds':time.monotonic()-start}),flush=True);last=time.monotonic()
  assert direct+books==6441 and books==len(late) and forced==6
  assert used==set(range(1,len(table['supports'])+1))
  assert v.nodes==books and v.terminals==111*books and v.max_round<=(8 if books else 0)
 after=(v.defender,v.nodes,v.terminals,v.max_round,v.cache,v.verified_nodes,resource.getrlimit(resource.RLIMIT_AS))
 assert before[0]is after[0] and before[1:4]==after[1:4] and before[4]is after[4] and before[5]is after[5] and before[6]==after[6]
 assert proof_inputs()==inputs
 report={'format':'RECOVERED-FIBER114-TAKE31-VERIFIED-V1','complete':True,'scope':'All6441 actual X7 states containing {0,1,91,104,114}, before O6={4,20,31,33,43,62}; no earlier controller claim.','source_positions':6441,'direct_H7_replies':direct,'complete_H8_books':books,'pure_H8_leaves':111*books,'forced_parent_positions':forced,'original_allocations':len(used),'fresh_every_terminal_matching':True,'fresh_all_local_games':True,'prior_source_theorem_used':False,'pure_terminal_certificates_only':True,'maximum_source_round':8 if books else 7,'actual_reply_bindings':6441,'binding_sha256':binding.hexdigest(),'verifier_state_and_AS_restored':True,'proof_inputs':inputs}
 raw=json.dumps(report,sort_keys=True,indent=2)+'\n';p=HERE/'verified.json'
 if p.exists():assert p.read_text()==raw
 else:q=HERE/'verified.next.json';q.write_text(raw);q.replace(p)
 family=Family()
 for i in range(6441):assert family.reply(decode(i))==reply_from(table,cov,late,decode(i))
 assert proof_inputs()==inputs
 print(json.dumps({'complete':True,'source_positions':6441,'direct_H7':direct,'books':books,'pure_H8':111*books,'original_allocations':len(used),'seconds':time.monotonic()-start,'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,'verified':meta(p)},sort_keys=True),flush=True)
 return report
if __name__=='__main__':verify()
