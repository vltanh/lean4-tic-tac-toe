"""Continue isolated main discovery destinations, with fresh V3 re-admission."""
if not __debug__:
    raise RuntimeError('Assertions required')
import argparse
import hashlib
import json
from pathlib import Path
import subprocess
import sys
from run_early104_neighbors_ci import BASE,ROOT,SEEDS,append_novel


def execute(command,log):
    with log.open('w')as stream:
        process=subprocess.run(command,cwd=ROOT,stdout=stream,stderr=subprocess.STDOUT,timeout=210)
    if process.returncode:
        print(log.read_text()[-4000:],flush=True)
        raise subprocess.CalledProcessError(process.returncode,command)


def reconstruct(ghost,destination,tag):
    for attempt in range(5):
        snapshot=f'{tag}_{attempt:02d}'
        command=[sys.executable,'-B','-u',str(BASE/'run_v3.py'),'--ghost',str(ghost),
                 '--destination',str(destination),'--snapshot',snapshot,'--seconds','170',
                 '--queries','0','--skip-catalog']
        for name,_ in SEEDS:command+=['--import-source',str((BASE/name).relative_to(ROOT))]
        execute(command,BASE/f'finish{ghost}_{snapshot}.log')
        baseline=destination/'snapshots'/snapshot
        report=json.loads((baseline/'report.json').read_text());state=json.loads((baseline/'state.json').read_text())
        print({'ghost':ghost,'snapshot':snapshot,**{k:report[k]for k in('candidate_covered','uncovered','retained_originals','covered_by_kind','seconds')}},flush=True)
        if state['reconstruction_finished']:
            raw=(destination/'positive.jsonl').read_bytes()
            assert state['checked_journal_bytes']==len(raw)
            assert hashlib.sha256(raw).hexdigest()==state['checked_journal_sha256']
            return baseline
    raise RuntimeError('Bounded reconstruction incomplete; resume the remaining untrusted suffix.')


def run(ghost,tag,rounds,imports):
    destination=BASE/f'finish{ghost}'
    for path in imports:
        added=append_novel(destination,path,ghost)
        print({'ghost':ghost,'imported_candidate_rows':added,'source':str(path)},flush=True)
    baseline=reconstruct(ghost,destination,tag+'_initial')
    for turn in range(rounds):
        output=BASE/f'neighbors_main{ghost}_{tag}_{turn:02d}'
        command=[sys.executable,'-B','-u',str(BASE/'repair_main_neighbors.py'),'--ghost',str(ghost),
                 '--baseline',str(baseline),'--output',str(output),'--seconds','170',
                 '--seed',str(316000000+ghost*1000+turn*137)]
        execute(command,output.with_suffix('.log'))
        report=json.loads((output/'report.json').read_text())
        assert report['reconstruction_finished'] and report['candidate_only'] and not report['complete_source']
        print({'phase':'neighbor',**{k:report[k]for k in('ghost','initial','candidate_covered','stats','seconds')}},flush=True)
        append_novel(destination,output/'positive.jsonl',ghost)
        baseline=reconstruct(ghost,destination,f'{tag}_round{turn:02d}')
    print({'ghost':ghost,'final_baseline':str(baseline),'candidate_only':True,'complete_source':False},flush=True)


if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--ghost',type=int,choices=(63,123),required=True)
    parser.add_argument('--tag',required=True);parser.add_argument('--rounds',type=int,default=3)
    parser.add_argument('--import-journal',type=Path,action='append',default=[])
    args=parser.parse_args();assert 1<=args.rounds<=6 and args.tag.isalnum()
    run(args.ghost,args.tag,args.rounds,args.import_journal)
