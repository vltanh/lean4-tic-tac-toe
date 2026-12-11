"""Real native/public-check regression for interrupted ordered imports."""
if not __debug__:raise RuntimeError('Assertions required.')
from pathlib import Path
import hashlib
import json
import subprocess
import sys
import domains as d

def raw(x):return (json.dumps(x,sort_keys=True,separators=(',',':'))+'\n').encode()
def meta(p):
    b=Path(p).read_bytes();return {'bytes':len(b),'sha256':hashlib.sha256(b).hexdigest()}

def main():
    root=d.HERE/'tests/import_v4001';assert not root.exists();root.mkdir(parents=True)
    fixture=d.HERE/'resume_fixture.json';records=json.loads(fixture.read_text())
    a,b=[r['row'] for r in records]
    bad_a=[a[0],a[1],[0]*5];bad_b=[b[0],b[1],[0]*5]
    before=sorted(d.frame(63)[1]);left=root/'left.json';right=root/'right.json'
    left.write_bytes(raw({'before_o7':before,'supports':[a,bad_a,b]}))
    right.write_bytes(raw({'before_o7':before,'supports':[bad_b,a]}))
    dest=root/'worker'
    base=['--ghost','63','--destination',str(dest.relative_to(d.ROOT)),
          '--skip-catalog','--seconds','35','--queries','0',
          '--import-source',str(left.relative_to(d.ROOT)),
          '--import-source',str(right.relative_to(d.ROOT))]
    prefix='''import sys,json
from pathlib import Path
sys.path.insert(0,str(Path('exploration/recovered_early104_h8').resolve()))
import run_v4 as m
original=m.c.Cover.add
seen=[];rejected=[];gaining=[]
'''
    interruption=prefix+'''def wrapped(self,row,**kw):
 if kw.get('on_checked') is not None:
  seen.append(row)
  if len(seen)==3:raise m.Budget('injected before unprocessed valid import tail')
 try:result=original(self,row,**kw)
 except m.c.CandidateRejected:
  if kw.get('on_checked') is not None:rejected.append(row)
  raise
 if kw.get('on_checked') is not None and result[0]:gaining.append(row)
 return result
m.c.Cover.add=wrapped
m.main()
Path('exploration/recovered_early104_h8/tests/import_v4001/interrupted_trace.json').write_text(json.dumps({'seen':seen,'rejected':rejected,'gaining':gaining}))
'''
    def call(name,code,args):
        command=[sys.executable,'-c',code,*args] if code is not None else [sys.executable,str(d.HERE/'run_v4.py'),*args]
        result=subprocess.run(command,cwd=d.ROOT,capture_output=True,text=True,timeout=50)
        (root/(name+'.log')).write_text(result.stdout+result.stderr)
        return result
    first=call('interrupted',interruption,[*base,'--snapshot','interrupted'])
    assert first.returncode==0,first.stdout+first.stderr
    st=json.loads((dest/'state.json').read_text());trace=json.loads((root/'interrupted_trace.json').read_text())
    assert trace=={'seen':[a,bad_a,b],'rejected':[bad_a],'gaining':[a]},trace
    assert st['import_cursor']=={'source':0,'row':2} and st['imports_done'] is False
    assert st['reconstruction_finished'] is True
    journal=dest/'positive.jsonl';assert st['checked_journal_bytes']==journal.stat().st_size
    assert [json.loads(line)['row'] for line in journal.read_text().splitlines()]==[a]
    saved_state=(dest/'state.json').read_bytes();left_bytes=left.read_bytes()
    left.write_bytes(left_bytes+b' ')
    changed=call('changed_input',None,[*base,'--snapshot','changed_input'])
    assert changed.returncode!=0 and 'AssertionError' in changed.stderr
    assert (dest/'state.json').read_bytes()==saved_state and not (dest/'snapshots/changed_input').exists()
    left.write_bytes(left_bytes)
    reverse=base[:-4]+['--import-source',str(right.relative_to(d.ROOT)),'--import-source',str(left.relative_to(d.ROOT))]
    reordered=call('reordered_input',None,[*reverse,'--snapshot','reordered_input'])
    assert reordered.returncode!=0 and 'AssertionError' in reordered.stderr
    assert (dest/'state.json').read_bytes()==saved_state and not (dest/'snapshots/reordered_input').exists()
    resumed=prefix+'''def wrapped(self,row,**kw):
 if kw.get('on_checked') is not None:seen.append(row)
 try:result=original(self,row,**kw)
 except m.c.CandidateRejected:
  if kw.get('on_checked') is not None:rejected.append(row)
  raise
 if kw.get('on_checked') is not None and result[0]:gaining.append(row)
 return result
m.c.Cover.add=wrapped
m.main()
Path('exploration/recovered_early104_h8/tests/import_v4001/resumed_trace.json').write_text(json.dumps({'seen':seen,'rejected':rejected,'gaining':gaining}))
'''
    second=call('resumed',resumed,[*base,'--snapshot','resumed'])
    assert second.returncode==0,second.stdout+second.stderr
    st2=json.loads((dest/'state.json').read_text());trace2=json.loads((root/'resumed_trace.json').read_text())
    assert trace2=={'seen':[b,bad_b,a],'rejected':[bad_b],'gaining':[b]},trace2
    assert st2['import_cursor']=={'source':2,'row':0} and st2['imports_done'] is True
    assert st2['checked_journal_bytes']==journal.stat().st_size
    assert [json.loads(line)['row'] for line in journal.read_text().splitlines()]==[a,b]
    completed=prefix+'''def wrapped(self,row,**kw):
 if kw.get('on_checked') is not None:raise AssertionError('Completed import was repeated')
 return original(self,row,**kw)
m.c.Cover.add=wrapped
m.main()
'''
    third=call('completed',completed,[*base,'--snapshot','completed'])
    assert third.returncode==0,third.stdout+third.stderr
    st3=json.loads((dest/'state.json').read_text())
    assert st3['import_cursor']=={'source':2,'row':0} and st3['imports_done'] is True
    report={'format':'EARLY104-H8-INTERRUPTED-IMPORT-REGRESSION-V4','passed':True,'complete_source':False,
        'actual_native_and_public_checks':True,'completed_valid_prefix_retained':True,
        'completed_rejected_candidate_cursor_advanced':True,'interrupted_valid_tail_not_skipped':True,
        'resume_rechecks_only_unprocessed_tail':True,'valid_tail_freshly_accepted':True,
        'subsequent_rejected_candidate_processed':True,'completed_import_files_not_repeated':True,
        'changed_file_hash_rejected':True,'changed_file_order_rejected':True,
        'first_import_cursor':st['import_cursor'],'final_import_cursor':st3['import_cursor'],
        'exact_journal_rows':2,'inputs':{str(p.relative_to(d.ROOT)):meta(p) for p in
             (Path(__file__),d.HERE/'run_v4.py',fixture,left,right)},'actual_proof_pins':st3['proof_pins']}
    (root/'verified.json').write_bytes(raw(report));print(json.dumps(report))

if __name__=='__main__':main()
