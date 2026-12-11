"""Completed flat pure guards; virtual O wins never terminate a source."""
if not __debug__:raise RuntimeError('Assertions required')
from copy import deepcopy
import hashlib,json,os,sys
from pathlib import Path
if __package__:from . import domains as d
else:import domains as d
HERE,ROOT,CASE,BOARD=d.HERE,d.ROOT,d.CASE,d.BOARD
sys.dont_write_bytecode=True
sys.path[:0]=[str(CASE),str(CASE/'strategy_extensions')]
from last4_early104_guards import runtime
proof,v,response=runtime.proof,runtime.proof.v,runtime.proof.response
assert set(map(frozenset,v.LINES))==set(d.LINES)
FORMAT='EARLY0-ACTUAL-GUARD-PURE-SOURCE-V1'
VERIFIED='EARLY0-ACTUAL-GUARD-PURE-VERIFIED-V1'
class MissingSourceContract(RuntimeError):pass
def folder(root=None):return (Path(root) if root is not None else HERE/'complete001').resolve()
def meta(path):
    h=hashlib.sha256();size=0
    with Path(path).open('rb') as stream:
        for block in iter(lambda:stream.read(1<<20),b''):h.update(block);size+=len(block)
    return {'bytes':size,'sha256':h.hexdigest()}
def read(path):
    raw=Path(path).read_bytes();assert len(raw)<=16<<20
    def reject(value):raise ValueError('Nonfinite JSON')
    return json.loads(raw,object_pairs_hook=v.unique_object,parse_constant=reject)
def encoded(value):return (json.dumps(value,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()
def atomic(path,value):
    path=Path(path);path.parent.mkdir(parents=True,exist_ok=True);raw=encoded(value)
    temp=path.with_name(path.name+'.next')
    with temp.open('wb') as stream:
        assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
    temp.replace(path)
def flat(cert):
    assert isinstance(cert,list) and len(cert)==2 and type(cert[0]) is int and cert[0] in range(3)
    assert isinstance(cert[1],list) and len(cert[1])==5
    assert all(type(h) is int and 0<=h<1<<25 for h in cert[1])
def code_inputs():
    paths={HERE/n for n in ('__init__.py','domains.py','source.py','finalize.py','verify.py')}
    paths|={Path(runtime.__file__),CASE/'last4_early104_guards/domains.py',Path(proof.__file__)}
    paths|={CASE/n for n in proof.SHARED}
    for path in tuple(paths):
        for parent in path.parents:
            if parent==ROOT:break
            init=parent/'__init__.py'
            if init.is_file():paths.add(init)
    return {str(p.relative_to(ROOT)):meta(p) for p in sorted(paths)}
def input_pins(root=None):
    root=folder(root);root.relative_to(ROOT)
    return dict(sorted({**code_inputs(),str((root/'source.json').relative_to(ROOT)):meta(root/'source.json')}.items()))
def completed_receipt(root=None):
    path=folder(root)/'verified.json'
    if not path.is_file():raise MissingSourceContract('The119-source cold receipt is missing.')
    r=read(path)
    assert r['format']==VERIFIED and r['complete_source'] is True
    assert r['both_H7_positions']==113 and r['mate_H8_positions']==6
    assert r['fresh_source_certificates']==119 and r['runtime_initial_bindings']==119
    assert r['independent_geometry'] is True and r['max_reply_remaining']==0
    assert r['pure_continuation_checked'] is True and r['full_board_DRAW_fixtures']>=2
    assert r['no_virtual_OWIN'] is True and r['runtime_restored'] is True
    assert r['earlier_controller_claim'] is False and r['proof_inputs']==input_pins(root)
    return r
def proof_inputs(root=None):
    completed_receipt(root);path=folder(root)/'verified.json'
    return {**input_pins(root),str(path.relative_to(ROOT)):meta(path)}
def pure(x,o,cert):
    flat(cert)
    return {'mode':'pure','remaining':0,'x':sorted(x),'o':sorted(o),'certificate':deepcopy(cert)}
def pure_step(policy,xp):
    assert set(policy)=={'mode','remaining','x','o','certificate'}
    x,o=d.cells(policy['x']),d.cells(policy['o'])
    assert policy['mode']=='pure' and policy['remaining']==0
    assert len(x)==len(o) and not x&o and not d.won(x)
    flat(policy['certificate']);assert type(xp) is int and xp in BOARD-x-o
    xx=x|{xp};assert not d.won(xx)
    q,cert=response.defensive_response(xx,o,xp,policy['certificate'])
    if q is None:
        assert cert=='DRAW' and xx|o==BOARD and len(xx)==63 and len(o)==62
        return None,{'mode':'DRAW','remaining':0,'x':sorted(xx),'o':sorted(o)}
    assert type(q) is int and q in BOARD-xx-o
    return q,pure(xx,o|{q},cert)
def load(root=None):
    raw=read(folder(root)/'source.json');specs=d.specs()
    assert set(raw)=={'format','entries'} and raw['format']==FORMAT
    entries=raw['entries'];assert isinstance(entries,dict) and set(entries)==set(specs)
    for name,(x,o,kind) in specs.items():
        entry=entries[name]
        assert set(entry)=={'x','before','reply','certificate'}
        assert entry['x']==sorted(x) and entry['before']==sorted(o)
        assert type(entry['reply']) is int and entry['reply'] in BOARD-x-o
        flat(entry['certificate'])
    return entries,specs
class _CandidateFamily:
    def __init__(self,root=None):
        self.root=folder(root);self.inputs=input_pins(root)
        self.entries,self.specs=load(root);self.max_reply_remaining=self.max_remaining=0
        self.by_x={x:name for name,(x,o,kind) in self.specs.items()}
    def pin_check(self):assert self.inputs==input_pins(self.root)
    def reply(self,raw,kind=None):
        x=d.cells(raw);name=self.by_x[x];xx,o,actual_kind=self.specs[name]
        assert xx==x and (kind is None or kind==actual_kind)
        entry=self.entries[name];q=entry['reply']
        return q,pure(x,o|{q},entry['certificate'])
    def reply_both(self,x):return self.reply(x,'both')
    def reply_mate(self,x):return self.reply(x,'mate')
    def step(self,policy,xp):return pure_step(policy,xp)
class Family(_CandidateFamily):
    def __init__(self,root=None):
        self.receipt=completed_receipt(root);super().__init__(root)
        self.receipt_pin=meta(self.root/'verified.json')
    def pin_check(self):
        super().pin_check();assert self.receipt_pin==meta(self.root/'verified.json')
    def proof_inputs(self):
        self.pin_check();return {**self.inputs,str((self.root/'verified.json').relative_to(ROOT)):self.receipt_pin}
