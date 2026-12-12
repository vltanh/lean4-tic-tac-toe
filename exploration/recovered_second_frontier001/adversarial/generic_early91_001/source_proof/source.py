"""Complete ordinary reply sources. Pure continuation ignores virtual O wins."""
if not __debug__:
    raise RuntimeError('Assertions required')
from array import array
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
BASE,BEFORE = d.Frame().base,d.Frame().before
sys.dont_write_bytecode = True
sys.path[:0] = [str(CASE),str(CASE/'strategy_extensions')]
from last4_early104_guards import runtime
proof,v,response = runtime.proof,runtime.proof.v,runtime.proof.response
assert set(map(frozenset,v.LINES)) == set(d.LINES)
FORMAT = 'SHARED-EARLY91-SOURCE-V1'
LATE_FORMAT = 'SHARED-EARLY91-FINITE-V1'
VERIFIED = 'SHARED-EARLY91-VERIFIED-V1'


class MissingSourceContract(RuntimeError):
    pass


def folder(name="main24",root=None):
    d.Frame(name)
    return (Path(root) if root is not None else HERE/'complete'/name).resolve()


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


def normalize_row(frame,row):
    assert isinstance(row,list) and len(row) == 3
    raw,axis,masks = row;o = d.cells(raw)
    assert raw == sorted(o) and len(o) == len(frame.before)+1 and frame.before < o and not o & frame.base
    flat([axis,masks])
    return [list(raw),axis,list(masks)]


def binary(path,total):
    raw = Path(path).read_bytes();assert len(raw) == 4*total
    out = array('I');out.frombytes(raw)
    assert out.itemsize == 4 and len(out) == total
    if sys.byteorder != 'little':
        out.byteswap()
    return out


def code_inputs():
    paths = {HERE/name for name in ('__init__.py','domains.py','source.py','source_check.cpp','finalize.py','verify.py')}
    paths |= {Path(runtime.__file__),CASE/'last4_early104_guards/domains.py',Path(proof.__file__)}
    paths |= {CASE/name for name in proof.SHARED}
    paths |= {CASE/'bulk_verify/check.cpp',CASE/'matching_reduction/hall_components.hpp'}
    for path in tuple(paths):
        for parent in path.parents:
            if parent == ROOT:
                break
            initializer = parent/'__init__.py'
            if initializer.is_file():
                paths.add(initializer)
    return {str(p.relative_to(ROOT)):meta(p) for p in sorted(paths)}


def input_pins(name="main24",root=None):
    root = folder(name,root);assert root.is_relative_to(ROOT)
    paths = [root/n for n in ('source.json','source.coverage','late.json')]
    return dict(sorted({**code_inputs(),**{str(p.relative_to(ROOT)):meta(p) for p in paths}}.items()))


def completed_receipt(name="main24",root=None):
    frame = d.Frame(name);root = folder(name,root);path = root/'verified.json'
    if not path.is_file():
        raise MissingSourceContract('The complete '+name+' source receipt is missing.')
    report = read(path)
    assert report['format'] == VERIFIED and report['complete_source'] is True
    assert report['frame'] == frame.record() and report['positions'] == frame.required
    assert report['direct_positions']+report['finite_positions'] == frame.required
    assert report['geometry'] == frame.geometry()
    assert report['fresh_all_original_local_games'] is True
    assert report['fresh_every_direct_matching'] is True
    assert report['fresh_every_finite_terminal'] is True
    assert report['native_geometry_matches_python'] is True
    assert report['runtime_replies'] == frame.required
    assert report['runtime_excluded_rejections'] == frame.total-frame.required
    assert report['forced_initial_replies_checked'] == d.COUNTS[name][2]
    assert report['runtime_restored_after_normal_and_nested_exception'] is True
    assert report['no_virtual_OWIN'] is True and report['full_board_DRAW_tested'] is True
    assert type(report['max_reply_remaining']) is int and 0 <= report['max_reply_remaining'] <= 61-len(frame.before)
    assert report['source_only_no_whole_second_claim'] is True
    assert report['loaded_repository_python_inputs_bound'] is True
    assert report['proof_inputs'] == input_pins(name,root)
    return report


def proof_inputs(name="main24",root=None):
    root = folder(name,root);completed_receipt(name,root)
    return {**input_pins(name,root),str((root/'verified.json').relative_to(ROOT)):meta(root/'verified.json')}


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
    """Structural exhaustion only; the cold gate proves every actual leaf."""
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


def load(name="main24",root=None):
    frame = d.Frame(name);root = folder(name,root)
    raw,late = read(root/'source.json'),read(root/'late.json')
    assert isinstance(raw,dict) and set(raw) == {'format','frame','supports'}
    assert raw['format'] == FORMAT and raw['frame'] == frame.record()
    assert isinstance(raw['supports'],list) and len(raw['supports']) <= frame.required
    rows = [normalize_row(frame,row) for row in raw['supports']]
    assert rows == raw['supports'] and len({encoded(row) for row in rows}) == len(rows)
    assert isinstance(late,dict) and set(late) == {'format','entries'} and late['format'] == LATE_FORMAT
    entries = late['entries'];assert isinstance(entries,dict)
    tokens = binary(root/'source.coverage',frame.total)
    assert all(0 <= token <= len(rows) for token in tokens)
    assert set(tokens)-{0} == set(range(1,len(rows)+1))
    flags=frame.flags()
    depths,maximum = {},0
    for key,entry in entries.items():
        assert isinstance(key,str) and str(int(key)) == key
        index = int(key);assert 0 <= index < frame.total and tokens[index] == 0 and flags[index] not in (1,4)
        assert isinstance(entry,dict) and set(entry) == {'reply','node'}
        x = frame.decode(index);q = entry['reply']
        assert type(q) is int and q in BOARD-x-frame.before
        forced=d.holes(x,frame.before);assert len(forced)<=1 and (not forced or forced=={q})
        maximum = max(maximum,check_node(entry['node'],x,frame.before|{q},depths))
    keys = {int(k) for k in entries}
    assert all(bool(token)+int(index in keys) == int(flags[index] not in (1,4)) for index,token in enumerate(tokens))
    assert sum(bool(token) for token in tokens)+len(keys)==frame.required
    return raw,tokens,entries,depths,maximum


class _CandidateFamily:
    """Unreceipted data is consumed only by the exhaustive independent gate."""
    def __init__(self,name="main24",root=None):
        self.frame = d.Frame(name);self.name = name;self.root = folder(name,root)
        self.BASE,self.BEFORE = self.frame.base,self.frame.before
        self.inputs = input_pins(name,self.root)
        self.data,self.tokens,self.late,self.depths,self.max_reply_remaining = load(name,self.root)
        self.rows = self.data['supports']
        self.flags=self.frame.flags()
        self.replies = [next(iter(frozenset(row[0])-self.BEFORE)) for row in self.rows]

    def pin_check(self):
        assert self.inputs == input_pins(self.name,self.root)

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
        x = d.cells(raw);index = self.frame.index_of(x)
        assert self.flags[index] not in (1,4), 'Position outside this exact source domain'
        token = self.tokens[index]
        if token:
            oo,axis,masks = self.rows[token-1];q = self.replies[token-1]
            policy = pure_policy(x,frozenset(oo),[axis,masks])
        else:
            q = self.late[str(index)]['reply'];policy = self._policy(index,[])
        assert q in BOARD-x-self.BEFORE
        forced=d.holes(x,self.BEFORE);assert len(forced)<=1 and (not forced or forced=={q})
        assert policy['x'] == sorted(x) and policy['o'] == sorted(self.BEFORE|{q})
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
        result = self._policy(index,path+[xp]) if isinstance(child,dict) else pure_policy(xx,oo,child)
        assert result['x'] == sorted(xx) and result['o'] == sorted(oo)
        assert result['remaining'] < policy['remaining']
        return q,result


class Family(_CandidateFamily):
    def __init__(self,name="main24",root=None):
        self.receipt = completed_receipt(name,root)
        super().__init__(name,root)
        self.receipt_pin = meta(self.root/'verified.json')
        assert self.receipt['max_reply_remaining'] == self.max_reply_remaining

    def pin_check(self):
        super().pin_check()
        assert self.receipt_pin == meta(self.root/'verified.json')

    def proof_inputs(self):
        self.pin_check()
        return {**self.inputs,str((self.root/'verified.json').relative_to(ROOT)):self.receipt_pin}
