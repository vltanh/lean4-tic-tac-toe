"""Fixed-O7 quiet source contracts; virtual O wins never end source play."""
if not __debug__:
    raise RuntimeError('Assertions required')
from copy import deepcopy
import hashlib
import json
import os
from pathlib import Path
import sys
if __package__:
    from . import domains as d
else:
    import domains as d
HERE,ROOT,CASE,BOARD=d.HERE,d.ROOT,d.CASE,d.BOARD
sys.dont_write_bytecode=True
sys.path[:0]=[str(CASE),str(CASE/'strategy_extensions')]
from last4_early104_guards import runtime
proof,v,response=runtime.proof,runtime.proof.v,runtime.proof.response
assert set(map(frozenset,v.LINES))==set(d.LINES)
FORMAT='PIVOT24-OWNED124-SOURCE-V1'
VERIFIED='PIVOT24-OWNED124-VERIFIED-V1'
MAX_REMAINING=55

class MissingSourceContract(RuntimeError):
    pass

def folder(marker,root=None):
    d.Frame(marker)
    return (Path(root) if root is not None else HERE/'complete'/f'ghost{marker}').resolve()

def meta(path):
    h,size = hashlib.sha256(),0
    with Path(path).open('rb') as stream:
        for block in iter(lambda:stream.read(1<<20),b''):
            h.update(block);size += len(block)
    return {'bytes':size,'sha256':h.hexdigest()}


def read(path):
    with Path(path).open('rb') as stream:
        raw = stream.read((64<<20)+1)
    assert len(raw) <= 64<<20
    def bad(value):
        raise ValueError('Nonfinite JSON')
    return json.loads(raw,object_pairs_hook=v.unique_object,parse_constant=bad)


def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()


def atomic(path,value):
    path = Path(path);path.parent.mkdir(parents=True,exist_ok=True)
    raw = encoded(value);temp = path.with_name(path.name+'.next')
    with temp.open('wb') as stream:
        assert stream.write(raw) == len(raw);stream.flush();os.fsync(stream.fileno())
    temp.replace(path)


def flat(cert):
    assert isinstance(cert,list) and len(cert) == 2
    axis,masks = cert
    assert type(axis) is int and axis in range(3)
    assert isinstance(masks,list) and len(masks) == 5
    assert all(type(h) is int and 0 <= h < 1<<25 for h in masks)


def pure_policy(x,o,cert):
    flat(cert)
    return {'mode':'pure','remaining':0,'x':sorted(x),'o':sorted(o),
            'certificate':[cert[0],list(cert[1])]}


def pure_step(policy,xp):
    assert set(policy) == {'mode','remaining','x','o','certificate'}
    x,o = d.cells(policy['x']),d.cells(policy['o'])
    assert policy['mode'] == 'pure' and policy['remaining'] == 0
    assert len(x) == len(o) and not x&o and not d.won(x)
    flat(policy['certificate'])
    assert type(xp) is int and xp in BOARD-x-o
    xx = x|{xp};assert not d.won(xx)
    q,cert = response.defensive_response(xx,o,xp,policy['certificate'])
    if q is None:
        assert cert == 'DRAW' and xx|o == BOARD and len(xx) == 63 and len(o) == 62
        return None,{'mode':'DRAW','remaining':0,'x':sorted(xx),'o':sorted(o)}
    assert type(q) is int and q in BOARD-xx-o
    return q,pure_policy(xx,o|{q},cert)


def check_node(node,x,o,depths):
    """Finite structural exhaustion; terminal games are proved by verify.py."""
    assert isinstance(node,dict) and set(node) == {'x','o','book','unknown'}
    assert node['x'] == sorted(x) and node['o'] == sorted(o) and node['unknown'] == []
    assert len(x) == len(o) < 62 and not x&o and not d.won(x)
    book = node['book']
    assert isinstance(book,dict) and set(book) == {str(p) for p in BOARD-x-o}
    maximum = 1
    for key,entry in book.items():
        xp = int(key);assert str(xp) == key
        assert isinstance(entry,list) and len(entry) == 2
        q,child = entry
        assert type(q) is int and q in BOARD-x-o-{xp}
        xx,oo = x|{xp},o|{q};assert not d.won(xx)
        forced = d.holes(xx,o)
        assert len(forced) <= 1 and (not forced or forced == {q})
        if isinstance(child,dict):
            maximum = max(maximum,1+check_node(child,xx,oo,depths))
        else:
            flat(child)
    assert maximum <= min(MAX_REMAINING,62-len(o))
    depths[id(node)] = maximum
    return maximum


def code_inputs():
    paths={HERE/name for name in ('__init__.py','domains.py','source.py','finalize.py','verify.py')}
    paths|={Path(runtime.__file__),CASE/'last4_early104_guards/domains.py',Path(proof.__file__)}
    paths|={CASE/name for name in proof.SHARED}
    for path in tuple(paths):
        for parent in path.parents:
            if parent==ROOT:break
            initializer=parent/'__init__.py'
            if initializer.is_file():paths.add(initializer)
    return {str(p.relative_to(ROOT)):meta(p) for p in sorted(paths)}


def input_pins(marker,root=None):
    root=folder(marker,root);assert root.is_relative_to(ROOT)
    path=root/'source.json'
    return dict(sorted({**code_inputs(),str(path.relative_to(ROOT)):meta(path)}.items()))


def completed_receipt(marker,root=None):
    frame=d.Frame(marker);root=folder(marker,root);path=root/'verified.json'
    if not path.is_file():raise MissingSourceContract('The completed pivot24 source receipt is missing.')
    report=read(path);flags=frame.flags()
    assert report['format']==VERIFIED and report['complete_source'] is True
    assert report['frame']==frame.record() and report['quiet_positions']==frame.target
    assert report['excluded_current_four_indices']==[i for i,flag in enumerate(flags) if flag]
    assert report['direct_positions']+report['finite_positions']==frame.target
    assert report['fresh_every_actual_pure_terminal'] is True and report['independent_geometry_matches_source'] is True
    assert report['runtime_quiet_policies']==frame.target
    assert report['runtime_exclusion_rejections']==frame.total-frame.target
    assert report['runtime_restored_after_normal_and_nested_exception'] is True
    assert report['no_virtual_OWIN'] is True and report['full_board_DRAW_tested'] is True
    assert type(report['max_remaining']) is int and 0<=report['max_remaining']<=55
    assert report['proof_inputs']==input_pins(marker,root)
    return report


def proof_inputs(marker,root=None):
    root=folder(marker,root);completed_receipt(marker,root)
    return {**input_pins(marker,root),str((root/'verified.json').relative_to(ROOT)):meta(root/'verified.json')}


def load(marker,root=None):
    frame=d.Frame(marker);root=folder(marker,root);raw=read(root/'source.json')
    assert isinstance(raw,dict) and set(raw)=={'format','frame','entries'}
    assert raw['format']==FORMAT and raw['frame']==frame.record()
    entries=raw['entries'];flags=frame.flags()
    assert isinstance(entries,dict) and set(entries)=={str(i) for i,flag in enumerate(flags) if not flag}
    depths,maximum={},0
    for key,payload in entries.items():
        index=int(key);assert str(index)==key
        if isinstance(payload,dict):
            maximum=max(maximum,check_node(payload,frame.decode(index),frame.before,depths))
        else:flat(payload)
    return raw,flags,depths,maximum


class _CandidateFamily:
    """Unreceipted data is consumed only by the independent cold gate."""
    def __init__(self,marker,root=None):
        self.frame=d.Frame(marker);self.marker=marker;self.root=folder(marker,root)
        self.base,self.o=self.frame.base,self.frame.before
        self.inputs=input_pins(marker,self.root)
        self.data,self.flags,self.depths,self.max_remaining=load(marker,self.root)
        self.entries=self.data['entries']

    def pin_check(self):
        assert self.inputs==input_pins(self.marker,self.root)

    def _node(self,index,path):
        assert type(index) is int and 0<=index<self.frame.total and not self.flags[index]
        assert isinstance(path,list)
        node=self.entries[str(index)];assert isinstance(node,dict)
        for xp in path:
            assert type(xp) is int and str(xp) in node['book']
            node=node['book'][str(xp)][1];assert isinstance(node,dict)
        return node

    def _policy(self,index,path):
        node=self._node(index,path)
        return {'mode':'book','remaining':self.depths[id(node)],'source_marker':self.marker,
                'source_index':index,'path':list(path),'x':list(node['x']),'o':list(node['o'])}

    def policy(self,raw):
        x=d.cells(raw);index=self.frame.index_of(x)
        assert self.flags[index]==0,'Current-four entry is outside this source contract'
        payload=self.entries[str(index)]
        return self._policy(index,[]) if isinstance(payload,dict) else pure_policy(x,self.o,payload)

    lookup=policy

    def step(self,policy,xp):
        policy=deepcopy(policy)
        if policy.get('mode')=='pure':return pure_step(policy,xp)
        assert policy.get('mode')=='book' and policy['source_marker']==self.marker
        index,path=policy['source_index'],policy['path']
        assert policy==self._policy(index,path)
        node=self._node(index,path);x,o=d.cells(policy['x']),d.cells(policy['o'])
        assert type(xp) is int and xp in BOARD-x-o
        q,child=node['book'][str(xp)];xx,oo=x|{xp},o|{q}
        assert q in BOARD-xx-o and not d.won(xx)
        result=self._policy(index,path+[xp]) if isinstance(child,dict) else pure_policy(xx,oo,child)
        assert result['x']==sorted(xx) and result['o']==sorted(oo)
        assert result['remaining']<policy['remaining']
        return q,result


class Family(_CandidateFamily):
    def __init__(self,marker,root=None):
        self.receipt=completed_receipt(marker,root)
        super().__init__(marker,root)
        self.receipt_pin=meta(self.root/'verified.json')
        assert self.receipt['max_remaining']==self.max_remaining

    def pin_check(self):
        super().pin_check()
        assert self.receipt_pin==meta(self.root/'verified.json')

    def proof_inputs(self):
        self.pin_check()
        return {**self.inputs,str((self.root/'verified.json').relative_to(ROOT)):self.receipt_pin}

