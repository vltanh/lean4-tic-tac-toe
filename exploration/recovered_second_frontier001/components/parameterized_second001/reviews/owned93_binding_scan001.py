"""Read-only structural and pin audit of the root-owned early91 source union.

No local minimax game, matching certificate, source runtime or native search is
executed. The separately running complete source verifier remains mandatory.
"""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
import hashlib
from itertools import product
import json
from pathlib import Path
import struct

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
B=ROOT/'exploration/recovered_second_frontier001/b30'
P=B/'root_early0/h7_preemptive/root_owned93_repairs001'
PROOF=B/'root_early0/h7_preemptive/source_proof'
COMPLETE=PROOF/'complete/early91_owned93'
SMALL=B/'winning_attack/early0_small001'
PEER=B/'adversarial/early0_owned93_2848/complete001'
BOARD=frozenset(range(125));BASE=frozenset((0,1,30,91,93));BEFORE=frozenset((4,24,31,33,62,120))

def read(p):
    def unique(items):
        d=dict(items);assert len(d)==len(items);return d
    return json.loads(p.read_bytes(),object_pairs_hook=unique)

def meta(p):
    raw=p.read_bytes();return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}

def encoded(x):return (json.dumps(x,sort_keys=True,separators=(',',':'))+'\n').encode()

def recorded(mapping):
    for name,pin in mapping.items():
        path=(ROOT/name).resolve();assert path.is_relative_to(ROOT)
        assert str(path.relative_to(ROOT))==name and meta(path)==pin,('Recorded pin',name)

def binary(path):
    raw=path.read_bytes();assert len(raw)==6441*4;return struct.unpack('<6441I',raw)

def flat(cert):
    assert isinstance(cert,list) and len(cert)==2 and type(cert[0])is int and cert[0] in range(3)
    assert isinstance(cert[1],list) and len(cert[1])==5
    assert all(type(v)is int and 0<=v<1<<25 for v in cert[1])

def main():
    directions=[v for v in product((-1,0,1),repeat=3) if any(v) and next(x for x in v if x)!=-1]
    lines=set()
    for v in directions:
        for start in product(range(5),repeat=3):
            points=[tuple(start[j]+k*v[j] for j in range(3))for k in range(5)]
            if all(0<=q<5 for t in points for q in t):
                lines.add(frozenset(25*t[0]+5*t[1]+t[2]for t in points))
    assert len(lines)==109
    def status(x,o):
        assert not x&o
        won=any(line<=x for line in lines)
        holes={next(iter(line-x))for line in lines if not line&o and len(line&x)==4}
        return won,holes
    variables=sorted(BOARD-BASE-BEFORE)
    roots=[BASE|{variables[i],variables[j]}for j in range(1,len(variables))for i in range(j)]
    assert len(variables)==114 and len(roots)==6441
    flags=[]
    for x in roots:
        won,holes=status(x,BEFORE)
        assert not won and len(holes)<=1
        flags.append(2 if holes else 0)
    assert Counter(flags)=={0:6438,2:3}
    assignment=read(SMALL/'early91_root_tail8_tasks001.json')
    baseline=ROOT/assignment['snapshot']
    for n,p in assignment['snapshot_pins'].items():assert meta(baseline/n)==p
    baseline_manifest=read(baseline/'manifest.json')
    for n,p in baseline_manifest['files'].items():assert meta(baseline/n)==p
    baseline_table=read(baseline/'table.json');before=binary(baseline/'table.coverage')
    zeros={i for i,t in enumerate(before)if not t}
    assert zeros=={1013,2848,3485,3568,4117,5476,5519,5945}
    assert zeros=={r['index']for r in assignment['tasks']}
    for task in assignment['tasks']:
        x=roots[task['index']];holes=status(x,BEFORE)[1]
        assert task['x']==sorted(x) and task['before_o']==sorted(BEFORE)
        assert task['forced_reply']==(next(iter(holes))if holes else None)

    small,peer=[read(P/n)for n in ('small_candidate001.json','peer_candidate001.json')]
    for data in (small,peer):
        assert data['candidate_only']is True and data['complete_source']is False
        recorded(data['inputs'])
    assert small['excluded_peer_root']==2848 and small['direct']=={}
    assert small['partial_entries']=={} and small['remaining_leaf_count']==0
    assert set(map(int,small['entries']))==zeros-{2848}
    assert set(peer['direct'])=={'2848'} and peer['entries']=={}
    peer_source,peer_receipt,peer_release=[read(PEER/n)for n in ('source.json','verified.json','release.json')]
    assert peer_receipt['complete_assigned_subset']is True and peer_release['complete_assigned_subset']is True
    assert peer_receipt['indices']==peer_source['indices']==[2848]
    assert peer_source['direct']==peer['direct'] and peer_source['entries']=={}
    assert peer_source['base_x']==sorted(BASE) and peer_source['before_o6']==sorted(BEFORE)
    for pins in (peer_release['files'],peer_release['transitive_proof_inputs'],peer_receipt['proof_inputs']):recorded(pins)
    assert str((PEER/'source.json').relative_to(ROOT))in peer_receipt['proof_inputs']
    assert str((PEER/'verified.json').relative_to(ROOT))in peer_release['files']
    q,certificate=peer['direct']['2848'];assert q==75 and q in BOARD-roots[2848]-BEFORE
    flat(certificate)

    leaf_count=0;parent_replies={}
    for key,entry in small['entries'].items():
        i=int(key);x=roots[i];q=entry['reply'];node=entry['node']
        assert set(entry)=={'reply','node'} and type(q)is int and q in BOARD-x-BEFORE
        assert not status(x,BEFORE)[1] or status(x,BEFORE)[1]=={q}
        assert node['x']==sorted(x) and node['o']==sorted(BEFORE|{q}) and node['unknown']==[]
        assert set(node['book'])=={str(p)for p in BOARD-x-BEFORE-{q}}
        assert len(node['book'])==111
        for xp,(reply,cert)in node['book'].items():
            xx=x|{int(xp)};oo=BEFORE|{q};won,holes=status(xx,oo)
            assert not won and type(reply)is int and reply in BOARD-xx-oo
            assert not holes or holes=={reply}
            flat(cert);leaf_count+=1
        parent_replies[key]=q
    assert leaf_count==777

    merged=P/'merged001';manifest=read(merged/'manifest.json')
    for n,p in manifest['files'].items():assert meta(merged/n)==p
    table,late,report=[read(merged/n)for n in ('table.json','late.json','report.json')]
    recorded(report['inputs']);recorded(table['inputs'])
    assert report['candidate_only']is True and report['complete_source']is False
    assert report['unresolved']==[] and report['saved_selectors_used']is False
    assert report['new_direct_actual_checks']==1 and report['prior_original_local_games_replayed']is False
    assert late['entries']==small['entries']
    tokens=binary(merged/'table.coverage')
    assert {i for i,t in enumerate(tokens)if not t}==zeros-{2848}
    assert sum(bool(t)for t in tokens)==6434 and len(table['supports'])==603
    assert table['frame']['base_x']==sorted(BASE) and table['frame']['before_o']==sorted(BEFORE)
    assert table['frame']['variables']==variables and table['frame']['degree']==2 and table['frame']['raw']==6441
    assert list((merged/'classification.bin').read_bytes())==flags
    for i,t in enumerate(before):
        if t:assert baseline_table['supports'][t-1]==table['supports'][tokens[i]-1]
    assert table['supports'][tokens[2848]-1]==[sorted(BEFORE|{75}),*certificate]

    source,normalized_late,provenance=[read(COMPLETE/n)for n in ('source.json','late.json','provenance.json')]
    recorded(provenance['candidate_input_pins'])
    assert provenance['candidate_only']is True and provenance['complete_source']is False
    assert source['frame']==table['frame'] and normalized_late['entries']==late['entries']
    normalized=binary(COMPLETE/'source.coverage')
    assert {i for i,t in enumerate(normalized)if not t}==zeros-{2848}
    assert len(source['supports'])==603
    for i,t in enumerate(tokens):
        if t:assert source['supports'][normalized[i]-1]==table['supports'][t-1]
    selected=[P/'finish_small001.py',P/'admit_peer001.py',P/'small_candidate001.json',P/'peer_candidate001.json',
              SMALL/'merge_repairs.py',SMALL/'early91_root_tail8_tasks001.json',PROOF/'finalize.py',PROOF/'source.py',PROOF/'verify.py',
              baseline/'table.json',baseline/'table.coverage',baseline/'manifest.json',
              merged/'manifest.json',merged/'table.json',merged/'table.coverage',merged/'late.json',merged/'report.json',
              COMPLETE/'source.json',COMPLETE/'source.coverage',COMPLETE/'late.json',COMPLETE/'provenance.json',
              PEER/'source.json',PEER/'verified.json',PEER/'release.json',Path(__file__)]
    result={'format':'B30-EARLY91-OWNED93-BINDING-READONLY-V1','static_boundary_review':'passed',
            'independent_lines':109,'independent_colex_roots':6441,'quiet_roots':6438,'forced_roots':3,
            'baseline_direct':6433,'baseline_zero_indices':sorted(zeros),'peer_direct_index':2848,'peer_actual_reply':75,
            'finite_parent_replies':parent_replies,'finite_parent_count':7,'exact_H8_bindings':777,
            'merged_direct':6434,'retained_originals':603,'normalized_direct_rows_and_finite_payloads_exact':True,
            'zero_complement_exact_and_disjoint':True,'all_recorded_input_hashes_checked':True,
            'new_direct_admission_is_actual_public_checked_before_native_commit':True,
            'old_originals_remain_candidates_until_cold_gate':True,'default_complete_source_requires_full_receipt':True,
            'certificate_games_or_native_search_replayed':False,'source_or_controller_completeness_claimed_by_this_review':False,
            'proof_inputs':{str(p.relative_to(ROOT)):meta(p)for p in selected}}
    output=HERE/'b30_early91_owned93_binding_readonly.json'
    raw=encoded(result)
    if output.exists():assert output.read_bytes()==raw
    else:
        with output.open('xb')as stream:stream.write(raw)
    print(json.dumps({'review':str(output.relative_to(ROOT)),**meta(output),'direct':6434,'books':7,'leaves':777},sort_keys=True))

if __name__=='__main__':main()
