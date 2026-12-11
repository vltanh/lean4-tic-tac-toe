"""Normalize the exact six requested finite candidates; no receipt is created."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
import hashlib
import json
from shadow_books import HERE,ROOT,SOURCE,d,e,TARGETS

def main():
    tasks_path=SOURCE/'root_forced_tasks.json';candidate=HERE/'tails001/report.json'
    tasks=json.loads(tasks_path.read_text());data=json.loads(candidate.read_text())
    assert data['candidate_only'] is True and data['complete_source'] is False and data['unknown']=={}
    assert tasks['indices']==list(TARGETS) and set(data['entries'])==set(map(str,TARGETS))
    entries={};children=0
    for task in tasks['tasks']:
        key=str(task['index']);h,node=data['entries'][key]
        assert h==task['reply'] and node['x']==task['x7'] and node['o']==task['o7'] and node['unknown']==[]
        assert set(node['book'])==set(map(str,task['next_X'])) and len(node['book'])==111
        x,o=frozenset(node['x']),frozenset(node['o'])
        assert d.status(x,frozenset(task['before_o6']))['holes']==[h]
        for p,(q,cert) in node['book'].items():
            xx=x|{int(p)};assert q in d.BOARD-xx-o and d.status(xx,o)['kind']!='X_win'
            assert isinstance(cert,list) and len(cert)==2 and type(cert[0])is int and cert[0]in(0,1,2)
            assert len(cert[1])==5 and all(type(v)is int and 0<=v<1<<25 for v in cert[1])
            children+=1
        entries[key]={'reply':h,'node':node}
    assert children==666
    paths=[Path(__file__),HERE/'shadow_books.py',HERE/'fill_tails.py',candidate,tasks_path]
    pins={str(p.relative_to(ROOT)):e.meta(p) for p in paths}
    result={'format':'THIRD31-EARLY0-ORDINARY100-FINITE-V1','candidate_only':True,
            'complete_source':False,'entries':entries,'unresolved':[],
            'root_count':6,'pure_leaf_count':666,'max_remaining':1,'proof_inputs':pins}
    out=HERE/'complete_candidates001.json';assert not out.exists();e.atomic_json(out,result)
    print(json.dumps({'path':str(out.relative_to(ROOT)),**e.meta(out),'roots':6,'pure_leaves':666}),flush=True)

if __name__=='__main__':main()
