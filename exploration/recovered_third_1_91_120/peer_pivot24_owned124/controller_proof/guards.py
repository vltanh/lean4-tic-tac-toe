"""Strict actual both-endpoint and post-four finite guard contracts."""
if not __debug__:
    raise RuntimeError('Assertions required')
from copy import deepcopy
from pathlib import Path
import sys
if __package__:
    from . import domains as d
else:
    import domains as d
sys.dont_write_bytecode=True
sys.path.insert(0,str(d.ROOT))
from exploration.recovered_third_1_91_120.peer_pivot24_owned124.source_proof import source as qsource
HERE,ROOT,CASE,BOARD=d.HERE,d.ROOT,d.CASE,d.BOARD
runtime,proof,v=qsource.runtime,qsource.proof,qsource.v
meta,read,atomic,encoded,flat=qsource.meta,qsource.read,qsource.atomic,qsource.encoded,qsource.flat
pure_policy,pure_step=qsource.pure_policy,qsource.pure_step
MissingSourceContract=qsource.MissingSourceContract
FORMAT='PIVOT24-OWNED124-ACTUAL-GUARDS-V1'
VERIFIED='PIVOT24-OWNED124-ACTUAL-GUARDS-VERIFIED-V1'
MAX_REMAINING=8
assert set(d.LINES)==set(map(frozenset,v.LINES))


def folder(root=None):
    out=(Path(root) if root is not None else HERE/'complete').resolve()
    assert out.is_relative_to(ROOT)
    return out


def code_inputs():
    paths={HERE/name for name in ('__init__.py','domains.py','guards.py','finalize_guards.py','verify_guards.py')}
    pins=qsource.code_inputs()
    for path in tuple(paths):
        for parent in path.parents:
            if parent==ROOT:break
            init=parent/'__init__.py'
            if init.is_file():paths.add(init)
    pins.update({str(p.relative_to(ROOT)):meta(p) for p in paths})
    return dict(sorted(pins.items()))


def input_pins(root=None):
    path=folder(root)/'guards.json'
    return dict(sorted({**code_inputs(),str(path.relative_to(ROOT)):meta(path)}.items()))


def check_node(node,x,o,depths):
    assert isinstance(node,dict) and set(node)=={'x','o','book','unknown'}
    assert node['x']==sorted(x) and node['o']==sorted(o) and node['unknown']==[]
    assert len(x)==len(o)<62 and not x&o and not d.won(x)
    assert set(node['book'])=={str(p) for p in BOARD-x-o}
    maximum=1
    for key,entry in node['book'].items():
        xp=int(key);assert str(xp)==key
        assert isinstance(entry,list) and len(entry)==2
        q,child=entry;xx=x|{xp}
        assert type(q) is int and q in BOARD-xx-o and not d.won(xx)
        forced=d.holes(xx,o)
        assert len(forced)<=1 and (not forced or forced=={q})
        if isinstance(child,dict):maximum=max(maximum,1+check_node(child,xx,o|{q},depths))
        else:flat(child)
    assert maximum<=min(MAX_REMAINING,62-len(o));depths[id(node)]=maximum
    return maximum


def validate(raw):
    assert isinstance(raw,dict) and set(raw)=={'format','both','forced'}
    assert raw['format']==FORMAT and set(raw['both'])=={'81','100'}
    depths={};maximum=0
    for marker in (81,100):
        frame=d.BothFrame(marker);row=raw['both'][str(marker)]
        assert set(row)=={'frame','entries'} and row['frame']==frame.record()
        assert set(row['entries'])=={str(p) for p in frame.variables}
        for xp,x in frame.positions():
            assert d.status(x,frame.before)=='quiet'
            entry=row['entries'][str(xp)]
            assert isinstance(entry,list) and len(entry)==2
            q,child=entry
            assert type(q) is int and q in BOARD-x-frame.before
            if isinstance(child,dict):maximum=max(maximum,check_node(child,x,frame.before|{q},depths))
            else:flat(child)
    specs={k:r for k,r in d.forced_sevenths().items() if r['route']=='endpoint_guard'}
    assert set(raw['forced'])==set(specs)
    for key,spec in specs.items():
        row=raw['forced'][key]
        assert set(row)=={'spec','node'} and row['spec']==spec
        x,o=d.cells(spec['x7']),d.cells(spec['before_o6'])
        assert d.holes(x,o)=={spec['hole']}
        maximum=max(maximum,check_node(row['node'],x,o|{spec['hole']},depths))
    return depths,maximum


def completed_receipt(root=None):
    path=folder(root)/'guards_verified.json'
    if not path.is_file():raise MissingSourceContract('The completed actual pivot24 guard receipt is missing.')
    r=read(path)
    assert r['format']==VERIFIED and r['complete_source'] is True
    assert r['both_H7_positions']==226 and r['forced_H7_roots']==12
    assert r['forced_first_H8_bindings']==1332
    assert r['fresh_every_actual_pure_terminal'] is True
    assert r['all_runtime_entries_and_finite_callbacks_checked'] is True
    assert r['virtual_OWIN_is_not_a_terminal'] is True and r['full_board_DRAW_tested'] is True
    assert r['runtime_restored_after_normal_and_nested_exception'] is True
    assert r['loaded_repository_python_inputs_bound'] is True
    assert type(r['max_remaining']) is int and 0<=r['max_remaining']<=MAX_REMAINING
    assert r['earlier_opening_claim'] is False and r['proof_inputs']==input_pins(root)
    return r


def proof_inputs(root=None):
    completed_receipt(root);path=folder(root)/'guards_verified.json'
    return {**input_pins(root),str(path.relative_to(ROOT)):meta(path)}


class _CandidateFamily:
    """Only a fresh source gate may consume data without a completed receipt."""
    def __init__(self,root=None):
        self.root=folder(root);self.inputs=input_pins(self.root)
        self.data=read(self.root/'guards.json')
        self.depths,self.max_remaining=validate(self.data)
    def pin_check(self):assert self.inputs==input_pins(self.root)
    def _payload(self,origin):
        assert isinstance(origin,list)
        if origin[0]=='both':
            assert len(origin)==3 and origin[1] in (81,100) and type(origin[2]) is int
            return self.data['both'][str(origin[1])]['entries'][str(origin[2])][1]
        assert origin[0]=='forced' and len(origin)==2 and origin[1] in self.data['forced']
        return self.data['forced'][origin[1]]['node']
    def _node(self,origin,path):
        node=self._payload(origin);assert isinstance(node,dict) and isinstance(path,list)
        for xp in path:
            assert type(xp) is int and str(xp) in node['book']
            node=node['book'][str(xp)][1];assert isinstance(node,dict)
        return node
    def _book(self,origin,path):
        node=self._node(origin,path)
        return {'mode':'book','remaining':self.depths[id(node)],'actual_guard_origin':list(origin),
                'path':list(path),'x':list(node['x']),'o':list(node['o'])}
    def reply_both(self,marker,raw):
        f=d.BothFrame(marker);x=d.cells(raw);xp=f.extra(x)
        q,payload=self.data['both'][str(marker)]['entries'][str(xp)]
        policy=self._book(['both',marker,xp],[]) if isinstance(payload,dict) else pure_policy(x,f.before|{q},payload)
        return q,policy
    def forced(self,raw):
        x=d.cells(raw);key=d.key(x);spec=self.data['forced'][key]['spec']
        assert spec['x7']==sorted(x)
        return spec['hole'],self._book(['forced',key],[])
    def step(self,policy,xp):
        policy=deepcopy(policy)
        if policy.get('mode')=='pure':return pure_step(policy,xp)
        assert policy.get('mode')=='book' and 'actual_guard_origin' in policy
        origin,path=policy['actual_guard_origin'],policy['path']
        assert policy==self._book(origin,path)
        x,o=d.cells(policy['x']),d.cells(policy['o'])
        assert type(xp) is int and xp in BOARD-x-o
        q,payload=self._node(origin,path)['book'][str(xp)];xx,oo=x|{xp},o|{q}
        assert q in BOARD-xx-o and not d.won(xx)
        result=self._book(origin,path+[xp]) if isinstance(payload,dict) else pure_policy(xx,oo,payload)
        assert result['x']==sorted(xx) and result['o']==sorted(oo) and result['remaining']<policy['remaining']
        return q,result


class Family(_CandidateFamily):
    def __init__(self,root=None):
        self.receipt=completed_receipt(root);super().__init__(root)
        self.receipt_pin=meta(self.root/'guards_verified.json')
        assert self.receipt['max_remaining']==self.max_remaining
    def pin_check(self):
        super().pin_check();assert self.receipt_pin==meta(self.root/'guards_verified.json')
    def proof_inputs(self):
        self.pin_check()
        return {**self.inputs,str((self.root/'guards_verified.json').relative_to(ROOT)):self.receipt_pin}
