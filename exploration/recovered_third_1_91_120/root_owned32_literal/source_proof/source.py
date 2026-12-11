"""Completed virtual sources and ordinary replies for the owned32 fifth."""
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

HERE,ROOT,CASE,BOARD = d.HERE,d.ROOT,d.CASE,d.BOARD
sys.dont_write_bytecode = True
sys.path[:0] = [str(CASE),str(CASE/'strategy_extensions')]
from last4_early104_guards import runtime
proof,v,response = runtime.proof,runtime.proof.v,runtime.proof.response
assert set(map(frozenset,v.LINES)) == set(d.LINES)
FORMAT = 'OWN32-TRIAD-SOURCE-V1'
VERIFIED = 'OWN32-TRIAD-SOURCE-VERIFIED-V1'
MAX_REMAINING = 8


class MissingSourceContract(RuntimeError):
    pass


def folder(root=None):
    return (Path(root) if root is not None else HERE/'complete').resolve()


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


def code_inputs():
    paths = {HERE/name for name in ('__init__.py','domains.py','source.py','finalize.py','verify.py')}
    paths |= {Path(runtime.__file__),CASE/'last4_early104_guards/domains.py',Path(proof.__file__)}
    paths |= {CASE/name for name in proof.SHARED}
    for path in tuple(paths):
        for parent in path.parents:
            if parent == ROOT:
                break
            initializer = parent/'__init__.py'
            if initializer.is_file():
                paths.add(initializer)
    return {str(p.relative_to(ROOT)):meta(p) for p in sorted(paths)}


def input_pins(root=None):
    root = folder(root);assert root.is_relative_to(ROOT)
    return dict(sorted({**code_inputs(),str((root/'source.json').relative_to(ROOT)):meta(root/'source.json')}.items()))


def completed_receipt(root=None):
    root = folder(root);path = root/'verified.json'
    if not path.is_file():
        raise MissingSourceContract('The complete owned32 source receipt is missing.')
    report = read(path)
    assert report['format'] == VERIFIED and report['complete_source'] is True
    assert report['x5'] == sorted(d.X5) and report['o4'] == sorted(d.O4) and report['first_reply'] == 24
    assert report['virtual_positions'] == {'43':112,'81':112}
    assert report['early100_positions'] == 113 and report['literal_positions'] == 1
    assert report['all_initial_positions_quiet'] is True and report['excluded_positions'] == []
    assert report['fresh_every_actual_pure_terminal'] is True and report['all_runtime_bindings_checked'] is True
    assert report['runtime_restored_after_normal_and_nested_exception'] is True
    assert report['no_virtual_OWIN'] is True and report['full_board_DRAW_tested'] is True
    assert set(report['max_remaining_by_marker']) == {'43','81','100'}
    assert all(type(n) is int and 0 <= n <= MAX_REMAINING for n in report['max_remaining_by_marker'].values())
    assert report['proof_inputs'] == input_pins(root)
    return report


def proof_inputs(root=None):
    root = folder(root);completed_receipt(root)
    return {**input_pins(root),str((root/'verified.json').relative_to(ROOT)):meta(root/'verified.json')}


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


def load(root=None):
    root = folder(root);raw = read(root/'source.json')
    assert isinstance(raw,dict) and set(raw) == {'format','virtual','early100','literal43_81'}
    assert raw['format'] == FORMAT and set(raw['virtual']) == {'43','81'}
    depths,maximum = {},{}
    for marker in (43,81,100):
        base,before,variables = d.frame(marker)
        data = raw['early100'] if marker == 100 else raw['virtual'][str(marker)]
        assert isinstance(data,dict) and set(data) == ({'base_x6','before_o6','entries'} if marker == 100 else {'base_x6','o7','entries'})
        assert data['base_x6'] == sorted(base)
        assert data['before_o6' if marker == 100 else 'o7'] == sorted(before)
        assert isinstance(data['entries'],dict) and set(data['entries']) == {str(p) for p in variables}
        best = 0
        for p in variables:
            x = base|{p};payload = data['entries'][str(p)]
            if marker == 100:
                assert isinstance(payload,list) and len(payload) == 2
                q,payload = payload
                assert type(q) is int and q in BOARD-x-before
                o = before|{q}
            else:
                o = before
            assert d.quiet(x,before)
            if isinstance(payload,dict):
                best = max(best,check_node(payload,x,o,depths))
            else:
                flat(payload)
        maximum[str(marker)] = best
    record = raw['literal43_81'];x,before,q = d.literal()
    assert isinstance(record,dict) and set(record) == {'x7','before_o6','reply','certificate'}
    assert record['x7'] == sorted(x) and record['before_o6'] == sorted(before) and record['reply'] == q
    assert q in BOARD-x-before and d.quiet(x,before)
    flat(record['certificate'])
    return raw,depths,maximum


class _CandidateFamily:
    """Unreceipted data is accessible only to the independent source gate."""
    def __init__(self,marker,root=None):
        self.base,self.before,self.variables = d.frame(marker)
        self.marker,self.root = marker,folder(root)
        self.inputs = input_pins(self.root)
        self.data,self.depths,self.maximum = load(self.root)
        self.max_remaining = self.maximum[str(marker)]
        self.entries = (self.data['early100'] if marker == 100 else self.data['virtual'][str(marker)])['entries']

    def pin_check(self):
        assert self.inputs == input_pins(self.root)

    def _payload(self,p):
        payload = self.entries[str(p)]
        return payload[1] if self.marker == 100 else payload

    def _node(self,p,path):
        assert type(p) is int and p in self.variables and isinstance(path,list)
        node = self._payload(p);assert isinstance(node,dict)
        for xp in path:
            assert type(xp) is int and str(xp) in node['book']
            node = node['book'][str(xp)][1];assert isinstance(node,dict)
        return node

    def _policy(self,p,path):
        node = self._node(p,path)
        return {'mode':'book','remaining':self.depths[id(node)],'source_marker':self.marker,
                'source_cell':p,'path':list(path),'x':list(node['x']),'o':list(node['o'])}

    def _initial(self,raw):
        x = d.cells(raw)
        assert len(x) == 7 and self.base <= x and not x&self.before
        p = next(iter(x-self.base));assert p in self.variables
        payload = self._payload(p)
        q = self.entries[str(p)][0] if self.marker == 100 else None
        o = self.before|{q} if q is not None else self.before
        policy = self._policy(p,[]) if isinstance(payload,dict) else pure_policy(x,o,payload)
        assert policy['x'] == sorted(x) and policy['o'] == sorted(o)
        return q,policy

    def lookup(self,raw):
        assert self.marker in (43,81)
        q,policy = self._initial(raw);assert q is None
        return policy

    def reply(self,raw):
        assert self.marker == 100
        q,policy = self._initial(raw)
        assert type(q) is int and q in BOARD-d.cells(raw)-self.before
        return q,policy

    def literal_reply(self,raw,before):
        x,o,q = d.literal();assert d.cells(raw) == x and d.cells(before) == o
        return q,pure_policy(x,o|{q},self.data['literal43_81']['certificate'])

    def step(self,policy,xp):
        policy = deepcopy(policy)
        if policy.get('mode') == 'pure':
            return pure_step(policy,xp)
        assert policy.get('mode') == 'book' and policy['source_marker'] == self.marker
        p,path = policy['source_cell'],policy['path']
        assert policy == self._policy(p,path)
        node = self._node(p,path);x,o = d.cells(policy['x']),d.cells(policy['o'])
        assert type(xp) is int and xp in BOARD-x-o
        q,child = node['book'][str(xp)];xx,oo = x|{xp},o|{q}
        assert q in BOARD-xx-o and not d.won(xx)
        result = self._policy(p,path+[xp]) if isinstance(child,dict) else pure_policy(xx,oo,child)
        assert result['x'] == sorted(xx) and result['o'] == sorted(oo)
        assert result['remaining'] < policy['remaining']
        return q,result


class Family(_CandidateFamily):
    def __init__(self,marker,root=None):
        self.receipt = completed_receipt(root)
        super().__init__(marker,root)
        self.receipt_pin = meta(self.root/'verified.json')
        assert self.receipt['max_remaining_by_marker'] == self.maximum

    def pin_check(self):
        super().pin_check()
        assert self.receipt_pin == meta(self.root/'verified.json')

    def proof_inputs(self):
        self.pin_check()
        return {**self.inputs,str((self.root/'verified.json').relative_to(ROOT)):self.receipt_pin}
