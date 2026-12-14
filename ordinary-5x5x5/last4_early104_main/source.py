"""Fail-closed main100 H8 sources with arbitrary finite pure continuations."""
if not __debug__:
    raise RuntimeError('Assertions required.')
from array import array
from contextlib import contextmanager
from functools import lru_cache
from pathlib import Path
import hashlib
import json
import sys
if __package__:
    from . import domains as d
else:
    import domains as d

HERE,ROOT,CASE,BOARD=d.HERE,d.ROOT,d.CASE,d.BOARD
sys.path[:0]=[str(CASE),str(CASE/'strategy_extensions')]
from early81_guard import proof
v,response=proof.v,proof.response
FORMAT='EARLY104-MAIN100-H8-SOURCE-V1'
VERIFIED='EARLY104-MAIN100-H8-SOURCE-VERIFIED-V1'


def folder(ghost):
    d.Frame(ghost)
    return HERE/f'ghost{ghost}'/'complete'


def meta(path):
    path=Path(path);digest=hashlib.sha256()
    with path.open('rb') as stream:
        for part in iter(lambda:stream.read(1<<20),b''):digest.update(part)
    return {'bytes':path.stat().st_size,'sha256':digest.hexdigest()}


def read(path):
    path=Path(path);assert path.stat().st_size<=8<<20
    def reject(_):raise ValueError('Nonfinite JSON')
    return json.loads(path.read_text(),object_pairs_hook=v.unique_object,parse_constant=reject)


def cells(value):
    assert isinstance(value,(list,tuple,set,frozenset))
    return frozenset(v.cells(list(value)))


def flat(cert):
    assert isinstance(cert,list) and len(cert)==2
    axis,masks=cert
    assert type(axis)is int and axis in range(3)
    assert isinstance(masks,list) and len(masks)==5
    assert all(type(m)is int and 0<=m<1<<25 for m in masks)


def indexed(value):
    assert isinstance(value,dict)
    result={}
    for key,item in value.items():
        assert isinstance(key,str)
        index=int(key);assert index>=0 and str(index)==key and index not in result
        result[index]=item
    return result


def binary(path):
    raw=Path(path).read_bytes();assert len(raw)==4*d.TOTAL
    values=array('I');values.frombytes(raw);assert values.itemsize==4 and len(values)==d.TOTAL
    if sys.byteorder!='little':values.byteswap()
    return values


def normalize_row(frame,row):
    assert isinstance(row,list) and len(row)==3
    raw,axis,masks=row;o=cells(raw)
    assert isinstance(raw,list) and raw==sorted(o)
    assert len(o)==8 and frame.before<o and not o&frame.base
    q,=o-frame.before;assert q in BOARD-frame.base-frame.before
    flat([axis,masks]);return [sorted(o),axis,list(masks)]


def validate_book(node,x,o,depths=None,path=()):
    """Check exact finite domains and return the remaining response depth."""
    assert isinstance(node,dict) and set(node)=={'x','o','book','unknown'}
    assert node['x']==sorted(x) and node['o']==sorted(o) and node['unknown']==[]
    assert len(x)==len(o) and not x&o and not v.won(set(x))
    book=indexed(node['book']);assert set(book)==BOARD-x-o and book
    depth=0
    for xp,entry in book.items():
        assert isinstance(entry,list) and len(entry)==2
        q,child=entry;xx=x|{xp};assert not v.won(set(xx))
        if q is None:
            assert child=='DRAW' and xx|o==BOARD and len(xx)==63 and len(o)==62
            remaining=0
        else:
            assert type(q)is int and q in BOARD-xx-o
            oo=o|{q}
            if isinstance(child,dict):remaining=validate_book(child,xx,oo,depths,path+(xp,))
            else:flat(child);remaining=0
        depth=max(depth,1+remaining)
    if depths is not None:depths[path]=depth
    return depth


def validate_late(frame,index,record):
    assert type(index)is int and 0<=index<d.TOTAL and index not in d.WINS
    assert isinstance(record,dict) and set(record)=={'reply','node'}
    x,q=frame.decode(index),record['reply']
    assert type(q)is int and q in BOARD-x-frame.before
    status=d.status(x,frame.before);assert status['kind']!='win'
    if status['holes']:assert status['holes']==[q]
    depths={};validate_book(record['node'],x,frame.before|{q},depths)
    return depths


def source_inputs(ghost):
    root=folder(ghost)
    paths=[HERE/n for n in ('__init__.py','domains.py','source.py','source_check.cpp','verify.py','finalize.py')]
    paths += [root/n for n in ('source.json','source.coverage','source_late.json')]
    paths += [CASE/'early81_guard/proof.py',CASE/'bulk_verify/check.cpp',CASE/'matching_reduction/hall_components.hpp']
    paths += [CASE/n for n in proof.SHARED]
    for path in tuple(paths):
        for parent in path.parents:
            if parent==ROOT:break
            init=parent/'__init__.py'
            if init.is_file():paths.append(init)
    return {str(p.relative_to(ROOT)):meta(p) for p in sorted(set(paths))}


@contextmanager
def bounded_runtime():
    with proof.response_runtime():
        old=v.local_setup;local=lru_cache(maxsize=2048)(getattr(old,'__wrapped__',old))
        v.local_setup=local
        try:yield
        finally:local.cache_clear();v.local_setup=old


def load(ghost):
    frame,root=d.Frame(ghost),folder(ghost);data=read(root/'source.json')
    assert isinstance(data,dict) and set(data)=={'format','ghost','base_x5','before_o7','variables','degree','total','supports'}
    assert data['format']==FORMAT and data['ghost']==ghost
    assert data['base_x5']==sorted(frame.base) and data['before_o7']==sorted(frame.before)
    assert data['variables']==list(frame.variables) and data['degree']==3 and data['total']==d.TOTAL
    assert isinstance(data['supports'],list) and len(data['supports'])<=200000
    rows=[normalize_row(frame,row) for row in data['supports']];assert rows==data['supports']
    tokens=binary(root/'source.coverage')
    assert {i for i,t in enumerate(tokens) if t==d.WIN}==d.WINS
    assert all(t in (0,d.WIN) or 1<=t<=len(rows) for t in tokens)
    assert set(tokens)-{0,d.WIN}==set(range(1,len(rows)+1))
    late=indexed(read(root/'source_late.json'))
    assert set(late)=={i for i,t in enumerate(tokens) if not t}
    depths={i:validate_late(frame,i,record) for i,record in late.items()}
    return frame,data,tokens,late,depths


def completed_receipt(ghost):
    report=read(folder(ghost)/'verified.json')
    assert report['format']==VERIFIED and report['complete_source'] is True
    assert report['ghost']==ghost and report['raw_positions']==d.TOTAL
    assert report['source_positions']==d.REQUIRED and report['unreachable_X_wins']==sorted(d.WINS)
    assert report['direct_source_positions']+report['complete_finite_books']==d.REQUIRED
    assert report['fresh_all_original_local_games'] is True
    assert report['fresh_every_direct_matching'] is True and report['fresh_every_book_terminal'] is True
    assert report['complete_reply_and_finite_step_gate'] is True
    assert type(report['max_reply_remaining'])is int and 0<=report['max_reply_remaining']<=55
    assert report['maximum_source_round']==8+report['max_reply_remaining']
    assert report['no_virtual_OWIN_shortcuts'] is True and report['unresolved']==[]
    assert report['proof_inputs']==source_inputs(ghost)
    return report


def proof_inputs(ghost=None):
    result={}
    for g in ((63,123) if ghost is None else (ghost,)):
        completed_receipt(g)
        current=source_inputs(g);path=folder(g)/'verified.json'
        current[str(path.relative_to(ROOT))]=meta(path)
        for name,pin in current.items():
            assert name not in result or result[name]==pin
            result[name]=pin
    return dict(sorted(result.items()))


def pure_policy(x,o,cert):
    flat(cert)
    return {'mode':'pure','remaining':0,'x':sorted(x),'o':sorted(o),
            'certificate':[cert[0],list(cert[1])]}


def pure_step(policy,xp):
    x,o=cells(policy['x']),cells(policy['o'])
    assert policy['mode']=='pure' and policy['remaining']==0
    assert len(x)==len(o) and not x&o and not v.won(set(x))
    assert type(xp)is int and xp in BOARD-x-o
    xx=x|{xp};assert not v.won(set(xx))
    q,cert=response.defensive_response(xx,o,xp,policy['certificate'])
    if q is None:
        assert cert=='DRAW' and xx|o==BOARD and len(xx)==63 and len(o)==62
        return None,{'mode':'DRAW','remaining':0,'x':sorted(xx),'o':sorted(o)}
    assert type(q)is int and q in BOARD-xx-o
    return q,pure_policy(xx,o|{q},cert)


class _SourceFamily:
    """Unreceipted reader used only by the independent complete verifier."""
    def __init__(self,ghost):
        self.ghost=ghost;self.inputs=source_inputs(ghost)
        self.frame,self.data,self.tokens,self.late,self.depths=load(ghost)
        self.base,self.before=self.frame.base,self.frame.before
        self.rows=self.data['supports']
        self.max_reply_remaining=max((depths[()] for depths in self.depths.values()),default=0)

    def pin_check(self):assert source_inputs(self.ghost)==self.inputs
    def proof_inputs(self):self.pin_check();return dict(self.inputs)

    def _node(self,index,path):
        node=self.late[index]['node']
        for xp in path:
            node=node['book'][str(xp)][1];assert isinstance(node,dict)
        return node

    def _book(self,index,path=()):
        node=self._node(index,path)
        return {'mode':'book','remaining':self.depths[index][path],'ghost':self.ghost,
                'source_index':index,'path':list(path),'x':list(node['x']),'o':list(node['o'])}

    def reply(self,raw):
        x=cells(raw);index=self.frame.index_of(x)
        assert index not in d.WINS and not v.won(set(x))
        token=self.tokens[index]
        if token:
            assert token!=d.WIN
            raw_o,axis,masks=self.rows[token-1];o=frozenset(raw_o);q,=o-self.before
            assert q in BOARD-x-self.before
            return q,pure_policy(x,o,[axis,masks])
        return self.late[index]['reply'],self._book(index)

    def step(self,policy,xp):
        if policy['mode']=='pure':return pure_step(policy,xp)
        assert policy['mode']=='book' and policy['ghost']==self.ghost
        index,path=policy['source_index'],tuple(policy['path'])
        assert type(index)is int and index in self.late and all(type(p)is int for p in path)
        assert policy==self._book(index,path)
        x,o=cells(policy['x']),cells(policy['o'])
        assert type(xp)is int and xp in BOARD-x-o
        xx=x|{xp};assert not v.won(set(xx))
        q,child=self._node(index,path)['book'][str(xp)]
        if q is None:
            assert child=='DRAW' and xx|o==BOARD and len(xx)==63 and len(o)==62
            result={'mode':'DRAW','remaining':0,'x':sorted(xx),'o':sorted(o)}
        else:
            assert type(q)is int and q in BOARD-xx-o
            result=self._book(index,path+(xp,)) if isinstance(child,dict) else pure_policy(xx,o|{q},child)
            assert cells(result['x'])==xx and cells(result['o'])==o|{q}
        assert result['remaining']<policy['remaining']
        return q,result


class Family(_SourceFamily):
    def __init__(self,ghost):
        self.receipt=completed_receipt(ghost)
        self.receipt_pin=meta(folder(ghost)/'verified.json')
        super().__init__(ghost)
        assert self.receipt['max_reply_remaining']==self.max_reply_remaining

    def pin_check(self):
        super().pin_check()
        assert meta(folder(self.ghost)/'verified.json')==self.receipt_pin

    def proof_inputs(self):
        self.pin_check();result=dict(self.inputs)
        result[str((folder(self.ghost)/'verified.json').relative_to(ROOT))]=self.receipt_pin
        return dict(sorted(result.items()))
