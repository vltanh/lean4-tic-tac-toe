"""Operational regression: an interrupted restart cannot approve unseen bytes."""
if not __debug__:
    raise RuntimeError('Assertions required.')
from pathlib import Path
import hashlib
import json
import subprocess
import sys
import domains as d


def raw(value):return (json.dumps(value,sort_keys=True,separators=(',',':'))+'\n').encode()
def meta(path):
    b=Path(path).read_bytes();return {'bytes':len(b),'sha256':hashlib.sha256(b).hexdigest()}


def main():
    fixture=d.HERE/'resume_fixture.json';rows=json.loads(fixture.read_text())
    assert len(rows)==2 and all(r['ghost']==63 and r['public_checked'] is True for r in rows)
    root=d.HERE/'tests/resume_v4001';assert not root.exists(),'Fresh test destination required.'
    root.mkdir(parents=True)
    good=[raw(r) for r in rows]
    bad=json.loads(json.dumps(rows[1]));bad['row'][2]=[0]*5
    journal=root/'positive.jsonl';journal.write_bytes(good[0]+raw(bad))
    base=['--ghost','63','--destination',str(root.relative_to(d.ROOT)),
          '--skip-catalog','--seconds','30','--queries','0']
    code='''import sys
from pathlib import Path
sys.path.insert(0,str(Path("exploration/recovered_early104_h8").resolve()))
import run_v4 as m
original=m.engine.check_certificate
calls=0
def interrupted(x,o,certificate):
 global calls
 calls+=1
 if calls==2:raise m.Budget("injected before second untrusted record")
 return original(x,o,certificate)
m.engine.check_certificate=interrupted
m.main()
'''
    first=subprocess.run([sys.executable,'-c',code,*base,'--snapshot','interrupted'],
                         cwd=d.ROOT,capture_output=True,text=True,timeout=45)
    (root/'interrupted.log').write_text(first.stdout+first.stderr)
    assert first.returncode==0,first.stderr
    state=json.loads((root/'state.json').read_text())
    assert state['reconstruction_finished'] is False
    assert state['last_completed_offset']==state['checked_journal_bytes']==len(good[0])
    assert state['checked_journal_bytes']<journal.stat().st_size
    assert state['checked_journal_sha256']==hashlib.sha256(good[0]).hexdigest()
    saved_state=(root/'state.json').read_bytes()
    command=[sys.executable,str(d.HERE/'run_v4.py'),*base,'--snapshot','bad_tail']
    rejected=subprocess.run(command,cwd=d.ROOT,capture_output=True,text=True,timeout=45)
    (root/'rejected_tail.log').write_text(rejected.stdout+rejected.stderr)
    assert rejected.returncode!=0 and 'AssertionError' in rejected.stderr
    assert (root/'state.json').read_bytes()==saved_state
    assert not (root/'snapshots/bad_tail').exists()
    journal.write_bytes(b''.join(good))
    final=subprocess.run([sys.executable,str(d.HERE/'run_v4.py'),*base,'--snapshot','valid_tail'],
                         cwd=d.ROOT,capture_output=True,text=True,timeout=45)
    (root/'valid_tail.log').write_text(final.stdout+final.stderr)
    assert final.returncode==0,final.stderr
    state2=json.loads((root/'state.json').read_text())
    assert state2['reconstruction_finished'] is True
    assert state2['checked_journal_bytes']==journal.stat().st_size
    assert state2['checked_journal_sha256']==hashlib.sha256(journal.read_bytes()).hexdigest()
    report={'format':'EARLY104-H8-RESTART-REGRESSION-V4','passed':True,
            'source_claimed':False,'injected_interruption_after_actual_first_record':True,
            'unseen_invalid_tail_not_promoted':True,'invalid_tail_freshly_rejected_on_resume':True,
            'old_state_preserved_after_rejection':True,'valid_replacement_tail_freshly_accepted':True,
            'first_prefix_bytes':len(good[0]),'bad_journal_bytes':len(good[0])+len(raw(bad)),
            'final_checked_bytes':state2['checked_journal_bytes'],
            'inputs':{str(p.relative_to(d.ROOT)):meta(p) for p in (Path(__file__),d.HERE/'run_v4.py',fixture)},
            'actual_proof_pins':state2['proof_pins']}
    (root/'verified.json').write_bytes(raw(report));print(json.dumps(report))


if __name__=='__main__':main()
