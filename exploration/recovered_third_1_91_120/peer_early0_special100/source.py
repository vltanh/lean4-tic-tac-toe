"""Completed pure finite policies at the six exact equal-turn H7 roots."""
if not __debug__:raise RuntimeError('Assertions required')
from copy import deepcopy
import hashlib,json,os,sys
from pathlib import Path
if __package__:
    from . import domains as d
else:
    import domains as d
HERE,ROOT,CASE,BOARD=d.HERE,d.ROOT,d.CASE,d.BOARD
sys.dont_write_bytecode=True;sys.path[:0]=[str(CASE),str(CASE/'strategy_extensions')]
from last4_early104_guards import runtime
proof,v,response=runtime.proof,runtime.proof.v,runtime.proof.response
assert set(map(frozenset,v.LINES))==set(d.LINES)
FORMAT='EARLY0-SPECIAL100-PURE-SOURCES-V1'
VERIFIED='EARLY0-SPECIAL100-PURE-VERIFIED-V1'
CODE=('__init__.py','domains.py','source.py','assemble.py','verify.py')

class MissingSourceContract(RuntimeError):pass

def folder(root=None):
    p=(Path(root)if root is not None else HERE/'complete001').resolve();assert p.is_relative_to(ROOT);return p

def meta(path):
    h=hashlib.sha256();size=0
    with Path(path).open('rb')as f:
        for block in iter(lambda:f.read(1<<20),b''):h.update(block);size+=len(block)
    return {'bytes':size,'sha256':h.hexdigest()}

def read(path):
    with Path(path).open('rb')as f:raw=f.read((64<<20)+1)
    assert len(raw)<=64<<20
    def bad(_):raise ValueError('Nonfinite JSON')
    return json.loads(raw,object_pairs_hook=v.unique_object,parse_constant=bad)

def encoded(value):return (json.dumps(value,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()

def atomic(path,value):
    path=Path(path);path.parent.mkdir(parents=True,exist_ok=True);temp=path.with_name(path.name+'.next');raw=encoded(value)
    with temp.open('wb')as f:assert f.write(raw)==len(raw);f.flush();os.fsync(f.fileno())
    temp.replace(path)

def flat(cert):
    assert isinstance(cert,list)and len(cert)==2 and type(cert[0])is int and cert[0]in range(3)
    assert isinstance(cert[1],list)and len(cert[1])==5 and all(type(m)is int and 0<=m<1<<25 for m in cert[1])

def code_inputs():
    paths={HERE/n for n in CODE}|{d.TASKS,Path(runtime.__file__),CASE/'last4_early104_guards/domains.py',Path(proof.__file__)}
    paths|={CASE/n for n in proof.SHARED}
    for path in tuple(paths):
        for parent in path.parents:
            if parent==ROOT:break
            init=parent/'__init__.py'
            if init.is_file():paths.add(init)
    return {str(p.relative_to(ROOT)):meta(p)for p in sorted(paths)}

def input_pins(root=None):
    p=folder(root)/'catalog.json';return dict(sorted({**code_inputs(),str(p.relative_to(ROOT)):meta(p)}.items()))

def completed_receipt(root=None):
    p=folder(root)/'verified.json'
    if not p.is_file():raise MissingSourceContract('The six-source cold receipt is missing')
    r=read(p);assert r['format']==VERIFIED and r['complete_source']is True and r['roots']==6 and r['unresolved']==[]
    assert r['indices']==sorted(d.PAIRS)and r['pure_MB']is True and r['virtual_OWIN_accepted']is False
    assert r['every_actual_terminal_freshly_checked']is True and r['exact_legal_child_exhaustion']is True
    assert r['runtime_restored']is True and r['full_board_DRAW_tested']is True
    assert r['earlier_opening_claim']is False and r['proof_inputs']==input_pins(root)
    return r

def proof_inputs(root=None):
    completed_receipt(root);p=folder(root)/'verified.json';return {**input_pins(root),str(p.relative_to(ROOT)):meta(p)}

def pure(x,o,cert):
    flat(cert);return {'mode':'pure','remaining':0,'x':sorted(x),'o':sorted(o),'certificate':[cert[0],list(cert[1])]}

def pure_step(policy,xp):
    x,o=frozenset(policy['x']),frozenset(policy['o']);assert policy==pure(x,o,policy['certificate'])
    assert len(x)==len(o)and not x&o and not v.won(set(x))and type(xp)is int and xp in BOARD-x-o
    xx=x|{xp};assert not v.won(set(xx));q,cert=response.defensive_response(xx,o,xp,policy['certificate'])
    if q is None:
        assert cert=='DRAW'and xx|o==BOARD and len(xx)==63 and len(o)==62
        return None,{'mode':'DRAW','remaining':0,'x':sorted(xx),'o':sorted(o)}
    assert type(q)is int and q in BOARD-xx-o
    return q,pure(xx,o|{q},cert)

def shape(node,x,o,depths):
    assert isinstance(node,dict)and set(node)=={'x','o','book','unknown'}
    assert node['x']==sorted(x)and node['o']==sorted(o)and node['unknown']==[]
    assert len(x)==len(o)<62 and not x&o and not v.won(set(x))
    assert isinstance(node['book'],dict)and set(node['book'])=={str(p)for p in BOARD-x-o}
    depth=1
    for key,entry in node['book'].items():
        xp=int(key);assert key==str(xp)and isinstance(entry,list)and len(entry)==2
        q,child=entry;assert type(q)is int and q in BOARD-x-o-{xp}
        xx,oo=x|{xp},o|{q};state=d.status(xx,o);assert not state['win']and len(state['holes'])<=1
        assert not state['holes']or state['holes']==[q]
        if isinstance(child,dict):depth=max(depth,1+shape(child,xx,oo,depths))
        else:flat(child)
    assert depth<=62-len(o);depths[id(node)]=depth;return depth

def validate(raw):
    assert isinstance(raw,dict)and set(raw)=={'format','entries'}and raw['format']==FORMAT
    assert set(raw['entries'])=={str(i)for i in d.PAIRS};depths={};maximum=0
    for i,task in d.tasks().items():
        row=raw['entries'][str(i)];assert set(row)=={'x','o','payload'}
        assert row['x']==task['x']and row['o']==task['o'];x,o=frozenset(row['x']),frozenset(row['o'])
        if isinstance(row['payload'],dict):maximum=max(maximum,shape(row['payload'],x,o,depths))
        else:flat(row['payload'])
    return depths,maximum

class _CandidateFamily:
    def __init__(self,root=None):
        self.root=folder(root);self.inputs=input_pins(self.root);self.data=read(self.root/'catalog.json')
        self.depths,self.max_remaining=validate(self.data)
        self.indices={frozenset(row['x']):i for i,row in d.tasks().items()}
    def pin_check(self):assert self.inputs==input_pins(self.root)
    def _node(self,index,path):
        assert type(index)is int and index in d.PAIRS and isinstance(path,list)
        node=self.data['entries'][str(index)]['payload'];assert isinstance(node,dict)
        for xp in path:
            assert type(xp)is int and str(xp)in node['book'];node=node['book'][str(xp)][1];assert isinstance(node,dict)
        return node
    def _policy(self,index,path):
        node=self._node(index,path)
        return {'mode':'book','remaining':self.depths[id(node)],'source_index':index,'path':list(path),'x':list(node['x']),'o':list(node['o'])}
    def policy(self,raw):
        x=frozenset(v.cells(list(raw)));index=self.indices[x];row=self.data['entries'][str(index)]
        return self._policy(index,[])if isinstance(row['payload'],dict)else pure(x,d.O,row['payload'])
    def step(self,policy,xp):
        policy=deepcopy(policy)
        if policy.get('mode')=='pure':return pure_step(policy,xp)
        assert policy.get('mode')=='book'
        index,path=policy['source_index'],policy['path'];assert policy==self._policy(index,path)
        node=self._node(index,path);x,o=frozenset(policy['x']),frozenset(policy['o'])
        assert type(xp)is int and xp in BOARD-x-o
        q,child=node['book'][str(xp)];xx,oo=x|{xp},o|{q};assert q in BOARD-xx-o and not v.won(set(xx))
        result=self._policy(index,path+[xp])if isinstance(child,dict)else pure(xx,oo,child)
        assert result['x']==sorted(xx)and result['o']==sorted(oo)and result['remaining']<policy['remaining']
        return q,result

class Family(_CandidateFamily):
    def __init__(self,root=None):
        self.receipt=completed_receipt(root);super().__init__(root);self.receipt_pin=meta(self.root/'verified.json')
        assert self.receipt['max_remaining']==self.max_remaining
    def pin_check(self):
        super().pin_check();assert self.receipt_pin==meta(self.root/'verified.json')
    def proof_inputs(self):
        self.pin_check();return {**self.inputs,str((self.root/'verified.json').relative_to(ROOT)):self.receipt_pin}
