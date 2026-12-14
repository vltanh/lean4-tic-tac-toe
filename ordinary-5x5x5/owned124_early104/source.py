"""A completed pure H7 reply source; virtual O wins never stop a policy."""
if not __debug__:
    raise RuntimeError('Assertions required')
from array import array
from copy import deepcopy
import hashlib
import json
from pathlib import Path
import sys
if __package__:
    from . import domains as d
else:
    import domains as d

HERE,ROOT,CASE,BOARD,BASE,BEFORE = d.HERE,d.ROOT,d.CASE,d.BOARD,d.BASE,d.BEFORE
sys.path[:0] = [str(CASE),str(CASE/'strategy_extensions')]
from last4_early104_guards import runtime
proof,v,response = runtime.proof,runtime.proof.v,runtime.proof.response
assert set(map(frozenset,v.LINES)) == set(d.LINES)
FORMAT = 'OWNED124-EARLY104-SOURCE-V1'
LATE_FORMAT = 'OWNED124-EARLY104-FINITE-V1'
VERIFIED = 'OWNED124-EARLY104-VERIFIED-V1'

class MissingSourceContract(RuntimeError):
    pass

def folder(root=None):
    return (Path(root) if root is not None else HERE/'complete').resolve()

def meta(path):
    h,size = hashlib.sha256(),0
    with Path(path).open('rb') as stream:
        for part in iter(lambda:stream.read(1<<20),b''):
            h.update(part);size += len(part)
    return {'bytes':size,'sha256':h.hexdigest()}

def read(path):
    with Path(path).open('rb') as stream:
        raw = stream.read((64<<20)+1)
    assert len(raw) <= 64<<20
    def bad(value):
        raise ValueError('Nonfinite JSON')
    return json.loads(raw,object_pairs_hook=v.unique_object,parse_constant=bad)

def flat(cert):
    assert isinstance(cert,list) and len(cert) == 2
    axis,masks = cert
    assert type(axis) is int and axis in range(3)
    assert isinstance(masks,list) and len(masks) == 5
    assert all(type(h) is int and 0 <= h < 1<<25 for h in masks)

def normalize_row(row):
    assert isinstance(row,list) and len(row) == 3
    oo,axis,masks = row
    o = d.cells(oo)
    assert oo == sorted(o) and len(o) == 7 and BEFORE < o and not o & BASE
    flat([axis,masks])
    return [list(oo),axis,list(masks)]

def binary(path):
    raw = Path(path).read_bytes()
    assert len(raw) == 4*d.TOTAL
    out = array('I');out.frombytes(raw)
    assert out.itemsize == 4 and len(out) == d.TOTAL
    if sys.byteorder != 'little':
        out.byteswap()
    return out

def code_inputs():
    paths = {HERE/name for name in ('__init__.py','domains.py','source.py','source_check.cpp',
                                   'finalize.py','verify.py')}
    paths |= {CASE/'last4_early104_guards/runtime.py',CASE/'last4_early104_guards/domains.py',
              CASE/'early81_guard/proof.py',CASE/'bulk_verify/check.cpp',
              CASE/'matching_reduction/hall_components.hpp'}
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
    root = folder(root)
    assert root.is_relative_to(ROOT)
    paths = [root/name for name in ('source.json','source.coverage','late.json')]
    return dict(sorted({**code_inputs(),**{str(p.relative_to(ROOT)):meta(p) for p in paths}}.items()))

def completed_receipt(root=None):
    root = folder(root);path = root/'verified.json'
    if not path.is_file():
        raise MissingSourceContract('The complete early104 source receipt is missing.')
    report = read(path)
    assert report['format'] == VERIFIED and report['complete_source'] is True
    assert report['base_x'] == sorted(BASE) and report['before_o6'] == sorted(BEFORE)
    assert report['raw_positions'] == d.TOTAL and report['nonwinning_positions'] == d.NONWINNING
    assert report['required_route_positions'] == d.REQUIRED and report['optional_index_proved'] == d.OPTIONAL
    assert report['excluded_X_win_indices'] == sorted(d.WINS)
    assert report['direct_positions']+report['finite_positions'] == d.NONWINNING
    assert report['forced_initial_replies_checked'] == 1040 and report['fork_positions_included'] == 6
    assert report['fresh_all_original_local_games'] is True and report['fresh_every_direct_matching'] is True
    assert report['fresh_every_finite_terminal'] is True and report['native_geometry_matches_python'] is True
    assert report['runtime_safe_replies'] == d.NONWINNING and report['runtime_X_win_rejections'] == 3
    assert report['runtime_restored_after_normal_and_nested_exception'] is True
    assert report['no_virtual_OWIN'] is True and report['full_board_DRAW_tested'] is True
    assert type(report['max_reply_remaining']) is int and 0 <= report['max_reply_remaining'] <= 55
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
    assert len(x) == len(o) and not x & o and not d.won(x)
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
    """Structural exhaustion only. The cold gate separately proves every leaf."""
    assert isinstance(node,dict) and set(node) == {'x','o','book','unknown'}
    assert node['x'] == sorted(x) and node['o'] == sorted(o) and node['unknown'] == []
    assert len(x) == len(o) < 62 and not x & o and not d.won(x)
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
    assert maximum <= 62-len(o)
    depths[id(node)] = maximum
    return maximum

def validate_late(entries,tokens,flags):
    assert isinstance(entries,dict)
    depths,max_depth = {},0
    for key,entry in entries.items():
        assert isinstance(key,str) and str(int(key)) == key
        index = int(key);assert 0 <= index < d.TOTAL and flags[index] != 1 and tokens[index] == 0
        assert isinstance(entry,dict) and set(entry) == {'reply','node'}
        x = d.decode(index);q = entry['reply']
        assert type(q) is int and q in BOARD-x-BEFORE
        forced = d.holes(x,BEFORE)
        assert len(forced) <= 1 and (not forced or forced == {q})
        max_depth = max(max_depth,check_node(entry['node'],x,BEFORE|{q},depths))
    return depths,max_depth

def load(root=None):
    root = folder(root);raw = read(root/'source.json');late = read(root/'late.json')
    assert isinstance(raw,dict) and set(raw) == {'format','frame','supports'}
    assert raw['format'] == FORMAT and raw['frame'] == d.frame()
    assert isinstance(raw['supports'],list) and len(raw['supports']) <= d.NONWINNING
    rows = [normalize_row(row) for row in raw['supports']]
    assert rows == raw['supports'] and len({d.encoded(row) for row in rows}) == len(rows)
    assert isinstance(late,dict) and set(late) == {'format','entries'} and late['format'] == LATE_FORMAT
    tokens,flags = binary(root/'source.coverage'),d.flags()
    assert all(0 <= token <= len(rows) for token in tokens)
    assert set(tokens)-{0} == set(range(1,len(rows)+1))
    depths,maximum = validate_late(late['entries'],tokens,flags)
    keys = {int(k) for k in late['entries']}
    for index,token in enumerate(tokens):
        assert bool(token)+int(index in keys) == int(flags[index] != 1)
    assert sum(bool(t) for t in tokens)+len(keys) == d.NONWINNING
    return raw,tokens,flags,late['entries'],depths,maximum

class _CandidateFamily:
    """Unreceipted data is consumed only by the exhaustive independent gate."""
    def __init__(self,root=None):
        self.root = folder(root);self.inputs = input_pins(self.root)
        self.data,self.tokens,self.flags,self.late,self.depths,self.max_reply_remaining = load(self.root)
        self.rows = self.data['supports']
        self.replies = [next(iter(frozenset(row[0])-BEFORE)) for row in self.rows]

    def pin_check(self):
        assert self.inputs == input_pins(self.root)

    def _node(self,index,path):
        assert type(index) is int and str(index) in self.late and isinstance(path,list)
        node = self.late[str(index)]['node']
        for xp in path:
            assert type(xp) is int and str(xp) in node['book']
            node = node['book'][str(xp)][1]
            assert isinstance(node,dict)
        return node

    def _policy(self,index,path):
        node = self._node(index,path)
        return {'mode':'book','remaining':self.depths[id(node)],'source_index':index,
                'path':list(path),'x':list(node['x']),'o':list(node['o'])}

    def reply(self,raw):
        x = d.cells(raw);index = d.index_of(x)
        assert self.flags[index] != 1
        token = self.tokens[index]
        if token:
            oo,axis,masks = self.rows[token-1];q = self.replies[token-1]
            policy = pure_policy(x,frozenset(oo),[axis,masks])
        else:
            q = self.late[str(index)]['reply'];policy = self._policy(index,[])
        assert q in BOARD-x-BEFORE and policy['x'] == sorted(x) and policy['o'] == sorted(BEFORE|{q})
        if self.flags[index] == 2:
            assert d.holes(x,BEFORE) == {q}
        return q,policy

    def step(self,policy,xp):
        policy = deepcopy(policy)
        if policy.get('mode') == 'pure':
            return pure_step(policy,xp)
        assert policy.get('mode') == 'book'
        index,path = policy['source_index'],policy['path']
        assert policy == self._policy(index,path)
        node = self._node(index,path);x,o = d.cells(policy['x']),d.cells(policy['o'])
        assert type(xp) is int and xp in BOARD-x-o
        q,child = node['book'][str(xp)];xx,oo = x|{xp},o|{q}
        assert q in BOARD-xx-o and not d.won(xx)
        if isinstance(child,dict):
            result = self._policy(index,path+[xp])
        else:
            result = pure_policy(xx,oo,child)
        assert result['x'] == sorted(xx) and result['o'] == sorted(oo)
        assert result['remaining'] < policy['remaining']
        return q,result

class Family(_CandidateFamily):
    def __init__(self,root=None):
        self.receipt = completed_receipt(root)
        super().__init__(root)
        self.receipt_pin = meta(self.root/'verified.json')
        assert self.receipt['max_reply_remaining'] == self.max_reply_remaining

    def pin_check(self):
        super().pin_check()
        assert self.receipt_pin == meta(self.root/'verified.json')

    def proof_inputs(self):
        self.pin_check()
        return {**self.inputs,str((self.root/'verified.json').relative_to(ROOT)):self.receipt_pin}
