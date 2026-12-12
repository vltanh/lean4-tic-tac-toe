"""Receipt-bound pure continuations for the96 exact normal-route guards."""
if not __debug__:
    raise RuntimeError('Assertions required')
from copy import deepcopy
import json,os,sys
from pathlib import Path
if __package__:from . import domains as d
else:import domains as d
HERE,ROOT,CASE,BOARD=d.HERE,d.ROOT,d.CASE,d.BOARD
sys.dont_write_bytecode=True
sys.path[:0]=[str(CASE),str(CASE/'strategy_extensions')]
from last4_early104_guards import runtime
proof,v,response=runtime.proof,runtime.proof.v,runtime.proof.response
assert set(map(frozenset,v.LINES))==set(d.LINES)
FORMAT='SECOND123-NORMAL-GUARDS-SOURCE-V1'
VERIFIED='SECOND123-NORMAL-GUARDS-VERIFIED-V1'

class MissingSourceContract(RuntimeError):pass

def cells(raw):
    assert isinstance(raw,(list,tuple,set,frozenset)) and all(type(p)is int and p in BOARD for p in raw)
    value=frozenset(raw);assert len(value)==len(raw);return value

def read(path):
    p=Path(path);assert p.stat().st_size<=16<<20
    def pairs(items):
        result=dict(items);assert len(result)==len(items);return result
    def bad(value):raise ValueError(value)
    return json.loads(p.read_text(),object_pairs_hook=pairs,parse_constant=bad)

def atomic(path,value):
    path=Path(path);path.parent.mkdir(parents=True,exist_ok=True)
    temp=path.with_name(path.name+'.tmp')
    with temp.open('wb')as stream:
        raw=d.encoded(value);assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
    temp.replace(path)

def folder(root=None):return (Path(root)if root is not None else HERE/'complete').resolve()

def code_inputs():
    paths={HERE/n for n in ('domains.py','source.py','finalize.py','verify.py')}
    paths|={Path(runtime.__file__),CASE/'last4_early104_guards/domains.py',Path(proof.__file__)}
    paths|={CASE/n for n in proof.SHARED}
    for path in tuple(paths):
        for parent in path.parents:
            if parent==ROOT:break
            init=parent/'__init__.py'
            if init.is_file():paths.add(init)
    return {str(p.relative_to(ROOT)):d.meta(p)for p in sorted(paths)}

def input_pins(root=None):
    root=folder(root);assert root.is_relative_to(ROOT)
    p=root/'source.json';return {**code_inputs(),str(p.relative_to(ROOT)):d.meta(p)}

def completed_receipt(root=None):
    root=folder(root);p=root/'verified.json'
    if not p.is_file():raise MissingSourceContract('The complete96-guard receipt is missing.')
    report=read(p)
    assert report['format']==VERIFIED and report['complete_source']is True
    assert report['positions']==96 and report['first91_positions']==32 and report['occupied_mate_positions']==64
    assert report['occupied_mate_orderings']==96 and report['fresh_actual_root_checks']==96
    assert report['max_reply_remaining']==0 and report['no_virtual_OWIN']is True
    assert report['independent_geometry_matches']is True and report['all_runtime_entries_bound']is True
    assert report['full_board_DRAWs']==2 and report['runtime_restored']is True
    assert report['loaded_repository_python_inputs_bound']is True
    assert report['proof_inputs']==input_pins(root)
    return report

def proof_inputs(root=None):
    root=folder(root);completed_receipt(root)
    return {**input_pins(root),str((root/'verified.json').relative_to(ROOT)):d.meta(root/'verified.json')}

def pure(x,o,certificate):
    return {'mode':'pure','remaining':0,'x':sorted(x),'o':sorted(o),'certificate':deepcopy(certificate)}

def step(policy,xp):
    assert set(policy)=={'mode','remaining','x','o','certificate'}
    assert policy['mode']=='pure' and policy['remaining']==0
    x,o=cells(policy['x']),cells(policy['o'])
    assert len(x)==len(o) and not x&o and type(xp)is int and xp in BOARD-x-o
    xx=x|{xp};assert not v.won(xx)
    q,certificate=response.defensive_response(xx,o,xp,policy['certificate'])
    if q is None:
        assert certificate=='DRAW' and xx|o==BOARD and len(xx)==63 and len(o)==62
        return None,{'mode':'DRAW','remaining':0,'x':sorted(xx),'o':sorted(o)}
    assert type(q)is int and q in BOARD-xx-o
    return q,pure(xx,o|{q},certificate)

def load(root=None):
    raw=read(folder(root)/'source.json');assert set(raw)=={'format','entries'} and raw['format']==FORMAT
    expected=d.census()['entries'];assert len(raw['entries'])==len(expected)==96
    rows={}
    for task,row in zip(expected,raw['entries']):
        assert set(row)=={'index','x','before','reply','certificate'}
        assert row['index']==task['index'] and row['x']==task['x'] and row['before']==task['before']
        x,o=cells(row['x']),cells(row['before']);q=row['reply'];cert=row['certificate']
        assert len(x)==len(o)+1 and not x&o and not v.won(x)
        assert type(q)is int and q in BOARD-x-o and (not d.holes(x,o)or d.holes(x,o)=={q})
        assert isinstance(cert,list)and len(cert)==2 and type(cert[0])is int and cert[0]in(0,1,2)
        assert isinstance(cert[1],list)and len(cert[1])==5 and all(type(h)is int and 0<=h<1<<25 for h in cert[1])
        key=d.key(x,o);assert key not in rows;rows[key]=deepcopy(row)
    return rows

class _CandidateFamily:
    def __init__(self,root=None):
        self.root=folder(root);self.inputs=input_pins(self.root);self.rows=load(self.root)
    def reply(self,x,before):
        x,o=cells(x),cells(before);row=self.rows[d.key(x,o)];q=row['reply']
        assert row['x']==sorted(x) and row['before']==sorted(o) and q in BOARD-x-o
        return q,pure(x,o|{q},row['certificate'])
    def step(self,policy,xp):return step(policy,xp)
    def pin_check(self):assert self.inputs==input_pins(self.root)

class Family(_CandidateFamily):
    def __init__(self,root=None):
        self.receipt=completed_receipt(root);super().__init__(root)
        self.receipt_pin=d.meta(self.root/'verified.json')
    def pin_check(self):
        super().pin_check();assert self.receipt_pin==d.meta(self.root/'verified.json')
    def proof_inputs(self):
        self.pin_check();return {**self.inputs,str((self.root/'verified.json').relative_to(ROOT)):self.receipt_pin}
