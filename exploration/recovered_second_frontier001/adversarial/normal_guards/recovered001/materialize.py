"""Freshly recover the lost96 flat guard inputs; outputs remain candidates."""
if not __debug__: raise RuntimeError('Assertions required.')
from pathlib import Path
import hashlib,json,os,sys,time
HERE=Path(__file__).resolve().parent
GUARD=HERE.parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE=ROOT/'ordinary-5x5x5'
sys.dont_write_bytecode=True
sys.path[:0]=[str(GUARD),str(ROOT),str(CASE),str(CASE/'strategy_extensions')]
import domains as d
from last4_early104_guards import runtime
from exploration.recovered_second_frontier001.winning_attack.offline_recovery001.proof_small import source as double
from engine import engine
v,response=runtime.proof.v,runtime.proof.response


def pins():
    result=double.proof_inputs('double123')
    paths={Path(__file__),Path(d.__file__),HERE/'engine/engine.py',HERE/'engine/native_finder.cpp',
           CASE/'six_121/first_block.json',Path(runtime.__file__),CASE/'last4_early104_guards/domains.py'}
    paths|={CASE/p for p in runtime.proof.SHARED}
    for p in tuple(paths):
        for parent in p.parents:
            if parent==ROOT:break
            init=parent/'__init__.py'
            if init.is_file():paths.add(init)
    for p in paths:result[str(p.relative_to(ROOT))]=d.meta(p)
    return result


def append(row):
    with (HERE/'positive.jsonl').open('ab',buffering=0) as stream:
        raw=d.encoded(row); assert stream.write(raw)==len(raw); os.fsync(stream.fileno())


def crop(cert,x,o):
    axis,masks=cert;masks=list(masks)
    for p in x|o:
        q=v.ORIENTED[axis][p];masks[q%5]&=~(1<<(q//5))
    return [axis,masks]


def d4(mask):
    result=[]
    for swap in (False,True):
        for fx in (False,True):
            for fy in (False,True):
                out=0
                for p in range(25):
                    if mask>>p&1:
                        a,b=divmod(p,5)
                        if swap:a,b=b,a
                        if fx:a=4-a
                        if fy:b=4-b
                        out|=1<<(5*a+b)
                result.append(out)
    return result


def main():
    started=time.monotonic(); original=pins();tasks=d.census()['entries']; accepted={}
    donors=json.loads((CASE/'six_121/first_block.json').read_text())['rows']
    masks={h for row in donors for m in row['certificate'][1] for h in d4(m)}
    before=runtime.state()
    with runtime.bounded_runtime():
        family=double.Family('double123')
        for row in family.rows:
            masks.update(h for m in row[2] for h in d4(m))
        if (HERE/'positive.jsonl').exists():
            for line in (HERE/'positive.jsonl').read_text().splitlines():
                row=json.loads(line);task=tasks[row['index']]
                assert row['x']==task['x'] and row['before']==task['before']
                x,o=set(row['x']),set(row['before']);q=row['reply']
                assert q in d.BOARD-x-o
                v.check_cert(x,o|{q},row['certificate']);accepted[row['index']]=row
        def admit(task,q,cert,method):
            x,o=set(task['x']),set(task['before'])
            assert type(q)is int and q in d.BOARD-x-o and (not d.holes(x,o)or d.holes(x,o)=={q})
            v.check_cert(x,o|{q},cert)
            row={'index':task['index'],'x':sorted(x),'before':sorted(o),'reply':q,
                 'certificate':cert,'method':method,'public_checked':True,'candidate_only':True}
            append(row);accepted[row['index']]=row
            masks.update(cert[1]); print(json.dumps({'accepted':len(accepted),'index':row['index'],'method':method}),flush=True)
        for task in tasks:
            if task['index']in accepted:continue
            x,o=frozenset(task['x']),frozenset(task['before'])
            if task['kind']=='occupied_mate':
                h=task['hole'];assert o==d.O6|{h}
                for erased in sorted(x-d.DOUBLE):
                    xx=x-{erased};q,policy=family.reply(xx)
                    assert policy['mode']=='pure' and policy['remaining']==0
                    v.check_cert(set(xx),set(d.O6|{q}),policy['certificate'])
                    if q==erased:continue
                    r,child=family.step(policy,erased)
                    assert child['mode']=='pure' and r is not None
                    if q==h: actual=r
                    else:
                        assert d.holes(x,d.O6|{q})=={h} and r==h
                        actual=q
                    assert set(child['x'])==x and set(child['o'])==o|{actual}
                    admit(task,actual,child['certificate'],'completed_double123_actual_shadow')
                    break
            else:
                for old in donors:
                    if old['hole']!=task['hole']:continue
                    q=old['reply']
                    if q in x|o:continue
                    cert=crop(old['certificate'],x,o|{q})
                    try:v.check_cert(set(x),set(o|{q}),cert)
                    except AssertionError:continue
                    admit(task,q,cert,'fresh_old_first_block_mask');break
        # One bounded isolated search pass. Every miss stays explicitly UNKNOWN.
        with engine.Finder(sorted(masks),seed=1239131,local_calls=200000,options=128) as finder:
            for task in tasks:
                if task['index']in accepted:continue
                x,o=frozenset(task['x']),frozenset(task['before'])
                preferred=[43,81,41,83,104,20,24,21,101,23,103,118,96,79,91,93,33,31]
                choices=[q for q in preferred if q in d.BOARD-x-o]
                for q in choices:
                    if time.monotonic()-started>170:break
                    cert=finder.fixed(x,o|{q},seconds=2,growth=4,nodes=500000,axes=(0,1,2))
                    if cert is not None:
                        admit(task,q,cert,'fresh_native_fixed');break
                if time.monotonic()-started>170:break
        family.pin_check()
        assert original==pins()
    assert runtime.state()==before
    result={'format':'SECOND123-NORMAL-GUARD-RECOVERY-CANDIDATE-V1','candidate_only':True,
            'positions':96,'covered':len(accepted),'entries':[accepted[i]for i in sorted(accepted)],
            'unknown':[t['index']for t in tasks if t['index']not in accepted],
            'input_pins':original,'seconds':time.monotonic()-started}
    (HERE/'candidate.json').write_bytes(d.encoded(result))
    print(json.dumps({'candidate_covered':len(accepted),'unknown':result['unknown'],'seconds':result['seconds']}),flush=True)


if __name__=='__main__':main()
