"""Ordinary second123 composition; public construction needs all complete gates."""
if not __debug__:
    raise RuntimeError('Assertions must remain enabled')
from copy import deepcopy
import gc
import importlib
import json
from pathlib import Path
import sys
if __package__:
    from . import domains as d
else:
    import domains as d
sys.path.insert(0,str(d.ROOT/'ordinary-5x5x5'))
HERE,ROOT,BOARD = d.HERE,d.ROOT,d.BOARD
FORMAT = 'SECOND123-ORDINARY-OPENING-COMPOSITION-VERIFIED-V1'
PREFIX = 'recovered_second_1_123.'
MODULES = {'normal':PREFIX+'adversarial.normal_controller.controller',
           'early33':PREFIX+'winning_attack.offline_recovery001.controller.source',
           'early91':PREFIX+'components.early91_recovery001.controller_proof.controller',
           'early124':PREFIX+'root_early124.controller_proof.controller',
           'prior':PREFIX+'root_opening123.prior_three'}


class MissingSourceContract(RuntimeError):
    pass


def read(path):
    def unique(items):
        answer = dict(items)
        assert len(items) == len(answer)
        return answer
    return json.loads(Path(path).read_text(),object_pairs_hook=unique)


def module(name):
    path = ROOT/'ordinary-5x5x5'/(MODULES[name].replace('.','/')+'.py')
    if not path.is_file():
        raise MissingSourceContract('Missing completed ordinary source: '+name)
    loaded = importlib.import_module(MODULES[name])
    assert Path(loaded.__file__).resolve() == path
    return loaded


def checked(pins):
    assert isinstance(pins,dict) and pins
    for path,pin in pins.items():
        p = (ROOT/path).resolve()
        assert p.is_relative_to(ROOT) and str(p.relative_to(ROOT)) == path
        assert d.meta(p) == pin, ('Changed proof input',path)
    return pins


def merge(*maps):
    result = {}
    for pins in maps:
        for path,pin in checked(pins).items():
            assert path not in result or result[path] == pin
            result[path] = pin
    return dict(sorted(result.items()))


def source_inputs():
    result = []
    for name in MODULES:
        source = module(name)
        source.completed_receipt()
        result.append(source.proof_inputs())
    assert module('normal').BASE == d.A and module('normal').BEFORE == d.NORMAL_O5
    assert module('early33').BASE == d.A | {33} and module('early33').BEFORE == d.NORMAL_O4
    assert module('early91').BASE == d.A | {91} and module('early91').BEFORE == d.NORMAL_O5
    assert module('early124').BASE == d.X2 | {124} and module('early124').BEFORE == d.EARLY124_O4
    return merge(*result)


def input_pins():
    paths = {HERE/name for name in ('domains.py','geometry_check.cpp','geometry.py','geometry.json',
                                   'strategy.py','verify.py')}
    for path in tuple(paths):
        for parent in path.parents:
            if parent == ROOT:
                break
            init = parent/'__init__.py'
            if init.is_file():
                paths.add(init)
    return merge(source_inputs(),{str(p.relative_to(ROOT)):d.meta(p) for p in paths})


def completed_receipt():
    path = HERE/'verified.json'
    if not path.is_file():
        raise MissingSourceContract('The complete ordinary second123 composition receipt is missing')
    r = read(path)
    assert r['format'] == FORMAT and r['complete_second_position'] is True
    assert r['root_X2'] == sorted(d.X2) and r['root_O2'] == sorted(d.O2)
    assert r['third_entry_bindings'] == 121 and r['fourth_interface_bindings'] == 14399
    assert r['all_source_contracts_complete'] is True and r['unresolved'] == []
    assert r['empty_board_claimed'] is False and r['complete_first_position_claimed'] is False
    assert r['proof_inputs'] == input_pins()
    return r


def proof_inputs():
    completed_receipt()
    return {**input_pins(),str((HERE/'verified.json').relative_to(ROOT)):d.meta(HERE/'verified.json')}


def shape(state):
    x,o = d.cells(state['x']),d.cells(state['o'])
    assert d.X2 <= x and d.O2 <= o and not x&o and not d.won(x)
    if state['kind'] == 'DRAW':
        assert state['reply'] is None and x|o == BOARD and len(x) == 63 and len(o) == 62
        assert not d.won(o)
    else:
        assert len(x) == len(o) and type(state['reply']) is int and state['reply'] in o
        assert (state['kind'] == 'OWIN') == d.won(o)
    return x,o


class _SourceBoundFamily:
    """Only the complete composition verifier may construct this private class."""
    def __init__(self):
        self.inputs = input_pins()
        self.current_name = None
        self.current_family = None

    def close(self):
        if self.current_family is not None and hasattr(self.current_family,'close'):
            self.current_family.close()
        self.current_name = None
        self.current_family = None
        gc.collect()

    def provider(self,name):
        assert name in MODULES
        if name != self.current_name:
            self.close()
            self.current_family = module(name).Family()
            self.current_name = name
        return self.current_family

    def pin_check(self):
        checked(self.inputs)
        if hasattr(self,'receipt_pin'):
            assert self.receipt_pin == d.meta(HERE/'verified.json')

    def proof_inputs(self):
        self.pin_check()
        return {**self.inputs,**({str((HERE/'verified.json').relative_to(ROOT)):self.receipt_pin}
                                if hasattr(self,'receipt_pin') else {})}

    def start(self):
        return {'kind':'second','reply':31,'x':sorted(d.X2),'o':sorted(d.O2)}

    def wrap(self,name,q,inner):
        x,o = d.cells(inner['x']),d.cells(inner['o'])
        kind = inner.get('kind',inner.get('mode'))
        assert isinstance(kind,str)
        if 'reply' in inner:
            assert inner['reply'] == q
        result = {'kind':kind if kind in ('OWIN','DRAW') else 'delegate',
                  'reply':q,'x':sorted(x),'o':sorted(o)}
        if result['kind'] == 'delegate':
            result.update(source=name,inner=deepcopy(inner))
        shape(result)
        return result

    def _advance(self,node,xp,x,o,xx):
        kind = node['kind']
        if kind == 'second':
            assert node == self.start()
            if xp in d.PRIOR_THIRDS:
                child = self.provider('prior').start(xx)
                return self.wrap('prior',child['reply'],child)
            assert xp in d.NEW_THIRDS
            return {'kind':'fourth','reply':0,'third':xp,'x':sorted(xx),'o':sorted(o|{0})}
        if kind == 'fourth':
            a = node['third']
            assert x == d.X2 | {a} and o == d.O2 | {0}
            q,route = d.fourth_reply(a,xp)
            return {'kind':'early124_fifth' if route == 'early124' else 'normal_fifth',
                    'reply':q,'x':sorted(xx),'o':sorted(o|{q})}
        if kind == 'early124_fifth':
            assert len(x) == 4 and d.X2 | {124} <= x and o == d.EARLY124_O4
            q,child = self.provider('early124').start(xx)
            return self.wrap('early124',q,child)
        if kind == 'normal_fifth':
            assert len(x) == 4 and d.X2 <= x and o == d.NORMAL_O4
            route,q = d.fifth_route(xx)
            if route == 'actual_OWIN':
                return {'kind':'OWIN','reply':q,'x':sorted(xx),'o':sorted(o|{q})}
            if route == 'early33':
                q,child = self.provider('early33').start(xx)
                return self.wrap('early33',q,child)
            assert route == 'normal_x6' and q == 33
            return {'kind':'normal_sixth','reply':33,'x':sorted(xx),'o':sorted(o|{33})}
        if kind == 'normal_sixth':
            assert len(x) == 5 and d.A <= x and o == d.NORMAL_O5
            name = d.sixth_route(xx)
            q,child = self.provider(name).start(xx)
            return self.wrap(name,q,child)
        assert kind == 'delegate'
        name,inner = node['source'],node['inner']
        assert self.wrap(name,node['reply'],inner) == node
        family = self.provider(name)
        if name == 'prior':
            child = family.advance(deepcopy(inner),xp)
            q = child['reply']
        else:
            q,child = family.step(deepcopy(inner),xp)
        return self.wrap(name,q,child)

    def advance(self,node,xp):
        node = deepcopy(node)
        x,o = shape(node)
        assert node['kind'] not in ('OWIN','DRAW') and not d.won(o)
        assert type(xp) is int and xp in BOARD-x-o
        xx = x | {xp}
        assert not d.won(xx)
        result = self._advance(node,xp,x,o,xx)
        xxx,oo = shape(result)
        assert xxx == xx
        q = result['reply']
        if q is None:
            assert result['kind'] == 'DRAW' and oo == o
        else:
            assert q in BOARD-xx-o and oo == o | {q}
        return result


class Family(_SourceBoundFamily):
    def __init__(self):
        self.receipt = completed_receipt()
        super().__init__()
        self.receipt_pin = d.meta(HERE/'verified.json')
