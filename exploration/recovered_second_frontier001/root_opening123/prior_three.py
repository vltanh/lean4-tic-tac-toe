"""Three ordinary third interfaces from already completed source theorems."""
if not __debug__:
    raise RuntimeError('Assertions must remain enabled')
from copy import deepcopy
from pathlib import Path
import gc
import json
import sys
if __package__:
    from . import domains as d
else:
    import domains as d
sys.path[:0] = [str(d.ROOT),str(d.ROOT/'ordinary-5x5x5'),
               str(d.ROOT/'exploration/recovered_next_global')]
from exploration.recovered_third_1_91_120.opening_lifts import old_fourths as old
from owned124_lifts import source as owned
from broad_counter_openings import strategy as broad

HERE,ROOT,BOARD = d.HERE,d.ROOT,d.BOARD
FORMAT = 'SECOND123-THREE-PRIOR-THIRDS-VERIFIED-V1'


class MissingSourceContract(RuntimeError):
    pass


def image(raw):
    return frozenset(d.TRANSPORT[p] for p in raw)


def input_pins():
    old.completed_receipt()
    owned.completed_receipt()
    broad.completed_receipt()
    paths = {HERE/n for n in ('domains.py','prior_three.py','verify_prior_three.py')}
    paths |= {old.HERE/'old_fourths_verified.json',owned.HERE/'verified.json',broad.HERE/'verified.json'}
    for p in tuple(paths):
        for parent in p.parents:
            if parent == ROOT:
                break
            init = parent/'__init__.py'
            if init.is_file():
                paths.add(init)
    return owned.merge(old.proof_inputs(),owned.proof_inputs(),broad.proof_inputs(),
                       {str(p.relative_to(ROOT)):d.meta(p) for p in paths})


def completed_receipt():
    p = HERE/'prior_three_verified.json'
    if not p.is_file():
        raise MissingSourceContract('The complete three-third interface receipt is missing')
    r = json.loads(p.read_text())
    assert r['format'] == FORMAT and r['complete_third_interfaces'] is True
    assert r['third_entries'] == 3 and r['fourth_interfaces'] == 357
    assert r['complete_second_opening'] is False and r['source_archives_replayed_here'] is False
    assert r['runtime_restored'] is True and r['actual_OWIN_only'] is True
    assert r['proof_inputs'] == input_pins()
    return r


def proof_inputs():
    completed_receipt()
    return {**input_pins(),str((HERE/'prior_three_verified.json').relative_to(ROOT)):d.meta(HERE/'prior_three_verified.json')}


def shape(node):
    x,o = d.cells(node['x']),d.cells(node['o'])
    assert d.X2 <= x and d.O2 <= o and not x&o and not d.won(x)
    if node['kind'] == 'DRAW':
        assert node['reply'] is None and len(x) == 63 and len(o) == 62 and x|o == BOARD
        assert not d.won(o)
    else:
        assert len(x) == len(o) and type(node['reply']) is int and node['reply'] in o
        assert (node['kind'] == 'OWIN') == d.won(o)
    return x,o


class _SourceBoundFamily:
    def __init__(self):
        self.inputs = input_pins()
        self.active = None
        self.family = None

    def close(self):
        if self.family is not None and hasattr(self.family,'close'):
            self.family.close()
        self.family = None
        self.active = None
        gc.collect()

    def provider(self,name):
        assert name in ('old','owned','broad')
        if name != self.active:
            self.close()
            self.family = {'old':old,'owned':owned,'broad':broad}[name].Family()
            self.active = name
        return self.family

    def pin_check(self):
        owned.checked(self.inputs)
        if hasattr(self,'receipt_pin'):
            assert self.receipt_pin == d.meta(HERE/'prior_three_verified.json')

    def proof_inputs(self):
        self.pin_check()
        return {**self.inputs,**({str((HERE/'prior_three_verified.json').relative_to(ROOT)):self.receipt_pin}
                                if hasattr(self,'receipt_pin') else {})}

    def wrap(self,name,inner):
        cx,co = d.cells(inner['x']),d.cells(inner['o'])
        q,kind = inner['reply'],inner['kind']
        x,o = image(cx),image(co)
        if q is None:
            assert kind == 'DRAW'
            result = {'kind':'DRAW','reply':None,'x':sorted(x),'o':sorted(o)}
        else:
            assert type(q) is int and q in co
            assert (kind == 'OWIN') == d.won(co)
            result = {'kind':'OWIN' if kind == 'OWIN' else 'prior_delegate',
                      'reply':d.TRANSPORT[q],'x':sorted(x),'o':sorted(o),
                      'source':name,'inner':deepcopy(inner)}
        shape(result)
        return result

    def start(self,raw):
        x = d.cells(raw,3)
        assert d.X2 <= x
        a, = x-d.X2
        assert a in d.PRIOR_THIRDS
        cx = d.PRIOR_CANONICAL[a]
        if a == 0:
            q = d.TRANSPORT[91]
            result = {'kind':'old_fourth_entry','reply':q,'x':sorted(x),'o':sorted(d.O2|{q})}
        else:
            name = 'broad' if a == 120 else 'owned'
            result = self.wrap(name,self.provider(name).start(cx))
        xx,o = shape(result)
        assert xx == x and o == d.O2 | {result['reply']}
        return result

    def advance(self,node,xp):
        node = deepcopy(node)
        x,o = shape(node)
        assert node['kind'] not in ('OWIN','DRAW') and not d.won(o)
        assert type(xp) is int and xp in BOARD-x-o
        xx = x | {xp}
        assert not d.won(xx)
        if node['kind'] == 'old_fourth_entry':
            assert node == self.start(x)
            child = self.provider('old').start(image(xx))
            result = self.wrap('old',child)
        else:
            assert node['kind'] == 'prior_delegate'
            name,inner = node['source'],node['inner']
            assert self.wrap(name,inner) == node
            child = self.provider(name).advance(deepcopy(inner),d.TRANSPORT[xp])
            result = self.wrap(name,child)
        xxx,oo = shape(result)
        assert xxx == xx
        q = result['reply']
        if q is None:
            assert result['kind'] == 'DRAW' and oo == o
        else:
            assert q in BOARD-xx-o and oo == o|{q}
        return result


class Family(_SourceBoundFamily):
    def __init__(self):
        self.receipt = completed_receipt()
        super().__init__()
        self.receipt_pin = d.meta(HERE/'prior_three_verified.json')
