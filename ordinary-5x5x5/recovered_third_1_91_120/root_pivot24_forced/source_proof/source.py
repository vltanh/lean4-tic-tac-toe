"""Receipt-bound actual forced-sixth guards with pure virtual sources."""
if not __debug__:
    raise RuntimeError('Assertions required')
from copy import deepcopy
import hashlib
import json
import os
from pathlib import Path
import re
import sys
if __package__:
    from . import domains as d
else:
    import domains as d

HERE,ROOT,CASE,BOARD = d.HERE,d.ROOT,d.CASE,d.BOARD
sys.dont_write_bytecode = True
sys.path[:0] = [str(CASE),str(CASE/'strategy_extensions')]
from last4_early104_guards import runtime
from last4_controller import counter
proof,v,response = runtime.proof,runtime.proof.v,runtime.proof.response
assert set(map(frozenset,v.LINES)) == set(d.LINES)
FORMAT = 'PIVOT24-FORCED-GUARD-SOURCE-V1'
VERIFIED = 'PIVOT24-FORCED-GUARD-VERIFIED-V1'
CODE = ('__init__.py','domains.py','source.py','finalize.py','verify.py','README.md')


class MissingSourceContract(RuntimeError):
    pass


def folder(branch,root=None):
    assert branch in d.BRANCHES
    path = (Path(root) if root is not None else HERE/'complete'/branch).resolve()
    assert path.is_relative_to(ROOT)
    return path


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


encoded = d.encoded


def atomic(path,value):
    path = Path(path);path.parent.mkdir(parents=True,exist_ok=True)
    raw = encoded(value);temp = path.with_name(path.name+'.next')
    with temp.open('wb') as stream:
        assert stream.write(raw) == len(raw);stream.flush();os.fsync(stream.fileno())
    temp.replace(path)


def flat(cert):
    assert isinstance(cert,list) and len(cert) == 2
    assert type(cert[0]) is int and cert[0] in range(3)
    assert isinstance(cert[1],list) and len(cert[1]) == 5
    assert all(type(h) is int and 0 <= h < 1<<25 for h in cert[1])


def code_inputs():
    paths = {HERE/name for name in CODE}
    paths |= {Path(runtime.__file__),CASE/'last4_early104_guards/domains.py',
              Path(proof.__file__),Path(counter.__file__),CASE/'lean-toolchain'}
    paths |= {CASE/name for name in proof.SHARED}
    pending = [CASE/'FiveCube/CounterDefenseGeneral.lean'];seen = set()
    while pending:
        path = pending.pop()
        if path in seen:continue
        assert path.is_file();seen.add(path)
        for name in re.findall(r'^import\s+(\S+)\s*$',path.read_text(),re.M):
            rel = Path(*name.split('.')).with_suffix('.lean')
            imported = next((p for p in (CASE/rel,ROOT/rel) if p.is_file()),None)
            if imported is not None:pending.append(imported)
    paths |= seen
    for path in tuple(paths):
        for parent in path.parents:
            if parent == ROOT:break
            init = parent/'__init__.py'
            if init.is_file():paths.add(init)
    return {str(p.relative_to(ROOT)):meta(p) for p in sorted(paths)}


def input_pins(branch,root=None):
    root = folder(branch,root)
    return dict(sorted({**code_inputs(),str((root/'source.json').relative_to(ROOT)):meta(root/'source.json')}.items()))


def completed_receipt(branch,root=None):
    root = folder(branch,root);path = root/'verified.json'
    if not path.is_file():
        raise MissingSourceContract('The complete forced-sixth guard receipt is missing.')
    r = read(path);n = len(d.roots(branch))
    assert r['format'] == VERIFIED and r['branch'] == branch
    assert r['complete_guard'] is True and r['complete_source'] is True and r['unresolved'] == []
    assert r['root_names'] == sorted(d.roots(branch))
    assert r['geometry'] == d.census(branch)
    assert r['virtual_H8_positions'] == 110*len(d.virtual_markers(branch))*n
    assert r['actual100_positions'] == (0 if branch == 'owned124' else 111*n)
    assert r['distinct_literal_positions'] == len(d.literal_pairs(branch))*n
    assert r['actual_X7_bindings'] == 113*n and r['actual_X8_bindings'] == 12543*n
    assert r['fresh_every_source_terminal'] is True and r['exact_actual_setup_exhausted'] is True
    assert r['generic_two_LocalBook_nonloss'] is True and r['ordinary_handoff_round_bound'] is None
    assert r['actual_OWIN_only'] is True and r['virtual_OWIN_is_not_a_source_terminal'] is True
    assert r['full_board_DRAW_tested'] is True and r['runtime_restored'] is True
    assert r['loaded_repository_python_inputs_bound'] is True
    assert r['earlier_opening_claim'] is False and r['concrete_sources_formalized_in_Lean'] is False
    assert r['proof_inputs'] == input_pins(branch,root)
    return r


def proof_inputs(branch,root=None):
    root = folder(branch,root);completed_receipt(branch,root)
    return {**input_pins(branch,root),str((root/'verified.json').relative_to(ROOT)):meta(root/'verified.json')}


def pure_policy(x,o,cert):
    flat(cert)
    return {'mode':'pure','remaining':0,'x':sorted(x),'o':sorted(o),
            'certificate':[cert[0],list(cert[1])]}


def pure_step(policy,xp):
    assert set(policy) == {'mode','remaining','x','o','certificate'}
    x,o = d.cells(policy['x']),d.cells(policy['o'])
    assert policy['mode'] == 'pure' and policy['remaining'] == 0
    assert len(x) == len(o) and not x&o and not d.won(x)
    flat(policy['certificate']);assert type(xp) is int and xp in BOARD-x-o
    xx = x|{xp};assert not d.won(xx)
    q,cert = response.defensive_response(xx,o,xp,policy['certificate'])
    if q is None:
        assert cert == 'DRAW' and xx|o == BOARD and len(xx) == 63 and len(o) == 62
        return None,{'mode':'DRAW','remaining':0,'x':sorted(xx),'o':sorted(o)}
    assert type(q) is int and q in BOARD-xx-o
    return q,pure_policy(xx,o|{q},cert)


def check_node(node,x,o,depths):
    assert isinstance(node,dict) and set(node) == {'x','o','book','unknown'}
    assert node['x'] == sorted(x) and node['o'] == sorted(o) and node['unknown'] == []
    assert len(x) == len(o) < 62 and not x&o and not d.won(x)
    assert isinstance(node['book'],dict) and set(node['book']) == {str(p) for p in BOARD-x-o}
    maximum = 1
    for key,entry in node['book'].items():
        xp = int(key);assert str(xp) == key
        assert isinstance(entry,list) and len(entry) == 2
        q,child = entry;assert type(q) is int and q in BOARD-x-o-{xp}
        xx,oo = x|{xp},o|{q};assert not d.won(xx)
        forced = d.holes(xx,o);assert len(forced) <= 1 and (not forced or forced == {q})
        if isinstance(child,dict):maximum = max(maximum,1+check_node(child,xx,oo,depths))
        else:flat(child)
    assert maximum <= 62-len(o)
    depths[id(node)] = maximum
    return maximum


def validate(branch,raw):
    assert isinstance(raw,dict) and set(raw) == {'format','branch','roots'}
    assert raw['format'] == FORMAT and raw['branch'] == branch
    assert set(raw['roots']) == set(d.roots(branch))
    depths = {};maximum = 0
    for name,(x6,before,h) in d.roots(branch).items():
        row = raw['roots'][name]
        assert set(row) == {'x6','before_o5','forced_o6','virtual','literals','actual100'}
        assert row['x6'] == sorted(x6) and row['before_o5'] == sorted(before) and row['forced_o6'] == h
        assert set(row['virtual']) == {str(r) for r in d.virtual_markers(branch)}
        for marker in d.virtual_markers(branch):
            base,o,variables = d.frame(branch,name,marker);frame = row['virtual'][str(marker)]
            assert set(frame) == {'base_x7','o8','entries'}
            assert frame['base_x7'] == sorted(base) and frame['o8'] == sorted(o)
            assert set(frame['entries']) == {str(p) for p in variables}
            for p in variables:
                assert d.quiet(base|{p},o)
                flat(frame['entries'][str(p)])
        assert set(row['literals']) == {d.pair_key(pair) for pair in d.literal_pairs(branch)}
        for pair in d.literal_pairs(branch):
            x,before7 = d.literal(branch,name,pair);entry = row['literals'][d.pair_key(pair)]
            assert set(entry) == {'x8','before_o7','reply','payload'}
            assert entry['x8'] == sorted(x) and entry['before_o7'] == sorted(before7)
            q,payload = entry['reply'],entry['payload']
            assert type(q) is int and q in BOARD-x-before7
            o = before7|{q};forced = d.holes(x,before7)
            if payload == 'OWIN':assert d.won(o)
            else:
                assert len(forced) <= 1 and (not forced or forced == {q})
                if isinstance(payload,dict):maximum = max(maximum,check_node(payload,x,o,depths))
                else:flat(payload)
        if branch == 'owned124':
            assert row['actual100'] is None
        else:
            base,before7,variables = d.actual100_frame(branch,name)
            entries = row['actual100']
            assert set(entries) == {'base_x7','before_o7','entries'}
            assert entries['base_x7'] == sorted(base) and entries['before_o7'] == sorted(before7)
            assert set(entries['entries']) == {str(p) for p in variables}
            for p in variables:
                x = base|{p};entry = entries['entries'][str(p)]
                assert isinstance(entry,list) and len(entry) == 2 and not d.won(x)
                q,payload = entry;assert type(q) is int and q in BOARD-x-before7
                o = before7|{q};forced = d.holes(x,before7)
                if payload == 'OWIN':assert d.won(o)
                else:
                    assert len(forced) <= 1 and (not forced or forced == {q})
                    if isinstance(payload,dict):maximum = max(maximum,check_node(payload,x,o,depths))
                    else:flat(payload)
    return depths,maximum


def load(branch,root=None):
    raw = read(folder(branch,root)/'source.json')
    depths,maximum = validate(branch,raw)
    return raw,depths,maximum


class _CandidateFamily:
    """Only the fresh combined source/composition gate uses unreceipted data."""
    def __init__(self,branch,root=None):
        self.branch,self.root = branch,folder(branch,root)
        self.inputs = input_pins(branch,self.root)
        self.data,self.depths,self.max_actual_policy_remaining = load(branch,self.root)
        self.roots = d.roots(branch)
        self.by_x = {x:name for name,(x,_,_) in self.roots.items()}
        self.counter = counter.Counter(pure_step)

    def pin_check(self):
        assert self.inputs == input_pins(self.branch,self.root)

    def virtual(self,name,marker,raw):
        x = d.cells(raw);base,o,variables = d.frame(self.branch,name,marker)
        assert len(x) == 8 and base <= x and not x&o
        p = next(iter(x-base));assert p in variables
        cert = self.data['roots'][name]['virtual'][str(marker)]['entries'][str(p)]
        return pure_policy(x,o,cert)

    def _payload(self,name,kind,key):
        assert kind in ('literal','actual100')
        row = self.data['roots'][name]
        return row['literals'][key]['payload'] if kind == 'literal' else row['actual100']['entries'][key][1]

    def _finite_node(self,name,kind,key,path):
        node = self._payload(name,kind,key)
        assert isinstance(node,dict) and isinstance(path,list)
        for xp in path:
            assert type(xp) is int and str(xp) in node['book']
            node = node['book'][str(xp)][1];assert isinstance(node,dict)
        return node

    def _finite_policy(self,name,kind,key,path):
        node = self._finite_node(name,kind,key,path)
        return {'mode':'book','remaining':self.depths[id(node)],'root_name':name,
                'entry_kind':kind,'entry_key':key,'path':list(path),'x':list(node['x']),'o':list(node['o'])}

    def literal(self,name,pair):
        key = d.pair_key(pair);entry = self.data['roots'][name]['literals'][key]
        x,before = d.literal(self.branch,name,pair);q,payload = entry['reply'],entry['payload']
        if payload == 'OWIN':return q,None
        policy = self._finite_policy(name,'literal',key,[]) if isinstance(payload,dict) else pure_policy(x,before|{q},payload)
        return q,policy

    def actual100(self,name,raw):
        x = d.cells(raw);base,before,variables = d.actual100_frame(self.branch,name)
        assert len(x) == 8 and base <= x and not x&before
        p = next(iter(x-base));assert p in variables
        q,payload = self.data['roots'][name]['actual100']['entries'][str(p)]
        if payload == 'OWIN':return q,None
        policy = self._finite_policy(name,'actual100',str(p),[]) if isinstance(payload,dict) else pure_policy(x,before|{q},payload)
        return q,policy

    def policy_step(self,policy,xp):
        if policy.get('mode') == 'pure':return pure_step(policy,xp)
        assert policy.get('mode') == 'book'
        name,kind,key,path = policy['root_name'],policy['entry_kind'],policy['entry_key'],policy['path']
        assert policy == self._finite_policy(name,kind,key,path)
        node = self._finite_node(name,kind,key,path);x,o = d.cells(policy['x']),d.cells(policy['o'])
        assert type(xp) is int and xp in BOARD-x-o
        q,child = node['book'][str(xp)];xx,oo = x|{xp},o|{q}
        assert q in BOARD-xx-o and not d.won(xx)
        result = self._finite_policy(name,kind,key,path+[xp]) if isinstance(child,dict) else pure_policy(xx,oo,child)
        assert result['x'] == sorted(xx) and result['o'] == sorted(oo)
        assert result['remaining'] < policy['remaining']
        return q,result

    def start(self,raw):
        x = d.cells(raw);name = self.by_x[x];xx,before,h = self.roots[name]
        assert x == xx and d.holes(x,before) == {h}
        node = {'kind':'initial','root_name':name,'reply':h,'x':sorted(x),'o':sorted(before|{h})}
        return h,node

    def _counter_wrap(self,name,inner):
        if inner['kind'] in ('OWIN','DRAW'):
            return {**deepcopy(inner),'root_name':name}
        assert inner['kind'] in ('dual','pending','policy')
        return {'kind':'counter','root_name':name,'reply':inner['reply'],
                'x':list(inner['x']),'o':list(inner['o']),'inner':deepcopy(inner)}

    def _literal_wrap(self,name,q,policy):
        x,o = d.cells(policy['x']),d.cells(policy['o'])
        if q is None:
            assert policy['mode'] == 'DRAW' and x|o == BOARD and len(x) == 63 and len(o) == 62
            return {'kind':'DRAW','root_name':name,'reply':None,'x':sorted(x),'o':sorted(o)}
        if d.won(o):return {'kind':'OWIN','root_name':name,'reply':q,'x':sorted(x),'o':sorted(o)}
        return {'kind':'literal','root_name':name,'reply':q,'x':sorted(x),'o':sorted(o),'policy':deepcopy(policy)}

    def step(self,state,xp):
        state = deepcopy(state);name = state['root_name']
        assert name in self.roots
        x,o = d.cells(state['x']),d.cells(state['o'])
        assert len(x) == len(o) and not x&o and not d.won(x) and not d.won(o)
        assert type(xp) is int and xp in BOARD-x-o
        xx = x|{xp};assert not d.won(xx)
        kind = state['kind'];x6,before,h = self.roots[name]
        if kind == 'initial':
            assert state == self.start(x)[1]
            if xp not in d.R:
                left = self.virtual(name,43,xx|{43});right = self.virtual(name,81,xx|{81})
                result = self._counter_wrap(name,self.counter.dual(xx,o|{100},43,81,left,right,100))
            else:
                q = max(d.R-{xp});mate = next(iter(d.R-{xp,q}))
                result = {'kind':'intercept','root_name':name,'reply':q,'marker':xp,'mate':mate,
                          'x':sorted(xx),'o':sorted(o|{q})}
        elif kind == 'intercept':
            marker,mate = state['marker'],state['mate'];q7 = max(d.R-{marker})
            assert marker in d.R and mate == next(iter(d.R-{marker,q7}))
            assert x == x6|{marker} and o == before|{h,q7} and state['reply'] == q7
            if (self.branch == 'early0' and marker == 100) or xp == mate:
                q,policy = (self.actual100(name,xx) if self.branch == 'early0' and marker == 100
                            else self.literal(name,tuple(sorted((marker,mate)))))
                if policy is None:
                    assert d.won(o|{q})
                    result = {'kind':'OWIN','root_name':name,'reply':q,'x':sorted(xx),'o':sorted(o|{q})}
                else:result = self._literal_wrap(name,q,policy)
            else:
                policy = self.virtual(name,marker,xx)
                assert policy['o'] == sorted(o|{mate})
                result = self._counter_wrap(name,self.counter.adopt(mate,policy))
        elif kind == 'counter':
            inner = state['inner'];assert state == self._counter_wrap(name,inner)
            result = self._counter_wrap(name,self.counter.advance(inner,xp))
        else:
            assert kind == 'literal'
            policy = state['policy'];assert policy['x'] == sorted(x) and policy['o'] == sorted(o)
            q,child = self.policy_step(policy,xp);result = self._literal_wrap(name,q,child)
        assert d.cells(result['x']) == xx
        q = result['reply']
        if q is None:
            assert result['kind'] == 'DRAW' and d.cells(result['o']) == o and xx|o == BOARD
            assert len(xx) == 63 and len(o) == 62
        else:
            assert type(q) is int and q in BOARD-xx-o and d.cells(result['o']) == o|{q}
            assert (result['kind'] == 'OWIN') == d.won(o|{q})
        return q,result

    def advance(self,state,xp):
        return self.step(state,xp)[1]


class Family(_CandidateFamily):
    def __init__(self,branch,root=None):
        self.receipt = completed_receipt(branch,root)
        super().__init__(branch,root)
        self.receipt_pin = meta(self.root/'verified.json')
        assert self.receipt['max_actual_policy_remaining'] == self.max_actual_policy_remaining

    def pin_check(self):
        super().pin_check()
        assert self.receipt_pin == meta(self.root/'verified.json')

    def proof_inputs(self):
        self.pin_check()
        return {**self.inputs,str((self.root/'verified.json').relative_to(ROOT)):self.receipt_pin}
