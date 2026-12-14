"""Fresh independent proof and complete actual-controller replay."""
if not __debug__:
    raise RuntimeError('Run this verifier with assertions enabled.')
from array import array
import hashlib
import json
from pathlib import Path
import resource
import subprocess
import sys
import tempfile
from time import monotonic

HERE=Path(__file__).resolve().parent
CASE=HERE.parent
sys.path.insert(0,str(CASE))
from initial0_startup_small import domains as d
from initial0_startup_small import strategy as s
from three_round import verify as v
from bulk_verify import verify as bulk

PROOF_FILES=('three_round/verify.py','four_round/verify.py','bulk_verify/verify.py',
             'bulk_verify/check.cpp','matching_reduction/hall_components.hpp')


def file_bindings():
    paths=[HERE/name for name in ('domains.py','strategy.py','verify.py','manifest.json',
                                 'source.json.gz','source.coverage.gz','reserves.json.gz')]
    paths.extend(CASE/name for name in PROOF_FILES)
    return {str(path.relative_to(CASE)):{'bytes':path.stat().st_size,
            'sha256':hashlib.sha256(path.read_bytes()).hexdigest()} for path in paths}


def verify():
    started=monotonic();hashes=file_bindings();geometric=d.geometry()
    family=s.Family();data=family.data;tokens=family.tokens
    assert data['total']==6441 and data['covered']==6431
    assert all(t==0 or 1<=t<=len(data['supports']) for t in tokens)
    zeros=[i for i,t in enumerate(tokens) if not t]
    assert len(zeros)==10 and len(data['supports'])==582
    old_limit=resource.getrlimit(resource.RLIMIT_AS)
    hard=old_limit[1]
    ceiling=512<<20 if hard==resource.RLIM_INFINITY else min(512<<20,hard)
    resource.setrlimit(resource.RLIMIT_AS,(ceiling,hard))
    original=v.defender;recursive=getattr(original,'recursive_solver',original)
    recursive.cache_clear();v.local_setup.cache_clear();v.cache.clear();v.verified_nodes.clear()
    completed={};calls=0
    def exact(edges):
        nonlocal calls
        if edges not in completed:
            answer=recursive(edges)
            if len(completed)>=8192:completed.clear()
            completed[edges]=answer;calls+=1
            if calls%128==0:recursive.cache_clear()
        return completed[edges]
    exact.recursive_solver=recursive
    v.defender=exact
    try:
        later=0
        for index in zeros:
            x=d.BASE|set(d.PAIRS[index]);holes=d.holes(x,d.BEFORE)
            assert len(holes)==1
            reply,=holes;book=family.books[str(index)]
            assert set(book)=={'x','o','book','unknown'} and book['unknown']==[]
            assert book['x']==sorted(x) and book['o']==sorted(d.BEFORE|{reply})
            assert len(book['book'])==111
            assert all(isinstance(entry,list) and len(entry)==2 and
                       isinstance(entry[1],list) and len(entry[1])==2
                       for entry in book['book'].values())
            v.verified_nodes.clear();v.max_round=0
            v.verify_node(book,(set(x),set(d.BEFORE)|{reply}))
            assert v.max_round==8;later+=111
        assert later==1110
        with tempfile.TemporaryDirectory(prefix='initial0-startup-small-proof-') as tmp:
            temp=Path(tmp);source=temp/'source.json'
            source.write_bytes(family.raw['source.json.gz'])
            loaded,total=bulk.load_table(source)
            assert loaded==data and total==6441
            normalized=temp/'table.txt';bulk.write_normalized(data,normalized)
            checked=array('I',tokens)
            for index in zeros:checked[index]=0xfffffffe
            if sys.byteorder!='little':checked.byteswap()
            coverage=temp/'coverage.bin';coverage.write_bytes(checked.tobytes())
            executable=temp/'check'
            subprocess.run(['c++','-O3','-std=c++20','-DFIVECUBE_BULK_ALLOW_DEFERRED',
                            str(CASE/'bulk_verify/check.cpp'),'-o',str(executable)],check=True)
            subprocess.run([str(executable),str(normalized),str(coverage),
                            '--fresh-matchings'],check=True)

        # Exhaustively bind the physical move order, including the exceptional
        # X6=100 transport, to the just-proved original source allocations.
        reply,initial=s.start(d.BASE,d.K,family)
        assert reply==124 and initial['x']==d.BASE and initial['o']==d.O5
        histories=actual_later=terminal_calls=0
        def terminal(node):
            nonlocal terminal_calls
            assert node['kind']=='handoff' and len(node['x'])==len(node['o'])<=8
            assert not node['x']&node['o'] and not d.won(node['x'])
            cert=node['certificate']
            key=(tuple(sorted(node['x'])),tuple(sorted(node['o'])),json.dumps(cert))
            if key not in v.cache:
                v.check_cert(set(node['x']),set(node['o']),cert);v.cache.add(key)
            terminal_calls+=1
        for xp in d.BOARD-d.BASE-d.O5:
            q6,node=s.advance(initial,xp,family)
            assert q6==(20 if xp==100 else 100)
            assert node['x']==d.BASE|{xp} and node['o']==d.O5|{q6}
            assert not d.won(node['x']) and not d.won(node['o'])
            for yp in d.BOARD-node['x']-node['o']:
                q7,child=s.advance(node,yp,family)
                assert child['x']==node['x']|{yp} and child['o']==node['o']|{q7}
                histories+=1
                if child['kind']=='handoff':terminal(child)
                else:
                    assert child['kind']=='reserve' and not d.won(child['o'])
                    assert d.holes(child['x'],node['o'])=={q7}
                    for zp in d.BOARD-child['x']-child['o']:
                        q8,leaf=s.advance(child,zp,family)
                        assert leaf['x']==child['x']|{zp} and leaf['o']==child['o']|{q8}
                        terminal(leaf);actual_later+=1
        assert histories==12995 and actual_later==2220 and terminal_calls==15195
    finally:
        v.defender=original;recursive.cache_clear();v.local_setup.cache_clear()
        resource.setrlimit(resource.RLIMIT_AS,old_limit)
    assert hashes==file_bindings(),'Proof inputs changed during verification'
    report={'complete':True,'ordinary_root':{'x5':sorted(d.BASE),'o4':sorted(d.K)},
            'maximum_round':8,'source_positions':6441,'direct_positions':6431,
            'deferred_positions':10,'source_later_replies':1110,'source_x_wins':0,
            'allocations':582,'fresh_direct_matchings':6431,
            'physical_x6_choices':115,'physical_x6_x7_histories':histories,
            'physical_x8_responses':actual_later,'actual_terminal_calls':terminal_calls,
            'geometry':geometric,'files':hashes,'seconds':round(monotonic()-started,3),
            'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    (HERE/'verified.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2),flush=True)
    print('VERIFIED complete ordinary fifth-root continuation through O8.',flush=True)
    return report


if __name__=='__main__':
    resource.setrlimit(resource.RLIMIT_AS,(512<<20,512<<20))
    verify()
