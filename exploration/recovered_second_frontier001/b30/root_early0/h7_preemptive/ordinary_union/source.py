"""Ordinary finite adapter; legacy complete source theorems are explicit premises.

This module never substitutes a pure H7 theorem for inner_seventh's ordinary
H7-to-H8 continuation. Its normal/commuted payload survives until the exact
actual permanent handoff. Only actual O wins terminate play.
"""
if not __debug__:
    raise RuntimeError('Assertions required.')
from copy import deepcopy
from pathlib import Path
import contextlib
import gc
import io
import json
import sys
if __package__: from . import domains as d
else: import domains as d
HERE,ROOT,CASE,BOARD,BASE,BEFORE=d.HERE,d.ROOT,d.CASE,d.BOARD,d.BASE,d.BEFORE
sys.dont_write_bytecode=True
sys.path[:0]=[str(ROOT),str(CASE),str(CASE/'strategy_extensions')]
from exploration.recovered_second_frontier001.adversarial import large_sources as large
from inner_seventh import strategy as inner, domains as old_inner
from both_inner import strategy as both, domains as old_both
runtime,v=large.runtime,large.v
FORMAT='B30-EARLY0-INNER-UNION-VERIFIED-V1'
assert set(map(frozenset,v.LINES))==set(d.LINES)


class MissingSourceContract(RuntimeError): pass


def contracts():
    large.source_contracts()
    assert old_inner.B==d.OLD_INNER and old_inner.C==d.OLD_BEFORE
    assert old_inner.O==d.OLD_BEFORE|{93}
    assert old_both.B==d.OLD_BOTH and old_both.O==d.OLD_BEFORE
    manifest=json.loads((CASE/'both_inner/manifest.json').read_text())
    assert manifest['total']==246905 and manifest['supports']==4881
    assert manifest['x_win_exclusions']==0 and manifest['maximum_round']==7
    assert set(manifest['files'])=={'table.json.gz','table.coverage.gz'}
    for name,sha in manifest['files'].items():
        assert d.meta(CASE/'both_inner'/name)['sha256']==sha
    return {'named_completed_source_theorems':['inner_seventh','both_inner','normal_companion'],
            'boundary':'Published Python/C++ certificate theorems, not concrete Lean source theorems.',
            'source_coverage_replayed_here':False,
            'inner_seventh_nonwinning':6913330,'both_inner_nonwinning':246905,
            'inner_seventh_ordinary_max_handoff_round':8,'both_inner_handoff_round':7,
            'inner_counter_extension_record_used_only_for_companion_premise':True}


def input_pins():
    contracts(); pins=large.proof_inputs()
    paths={HERE/name for name in ('__init__.py','domains.py','source.py','verify.py','census.cjs')}
    for name in ('inner_seventh','both_inner'):
        paths|={CASE/name/file for file in ('README.md','domains.py','strategy.py','verify.py')}
    paths|={CASE/'inner_seventh/guards.json.gz',CASE/'both_inner/manifest.json',
            CASE/'both_inner/table.json.gz',CASE/'both_inner/table.coverage.gz'}
    for path in tuple(paths):
        for parent in path.parents:
            if parent==ROOT: break
            init=parent/'__init__.py'
            if init.is_file(): paths.add(init)
    for path in sorted(paths):
        key=str(path.relative_to(ROOT)); value=d.meta(path)
        assert key not in pins or pins[key]==value
        pins[key]=value
    return pins


def completed_receipt(root=None):
    root=Path(root) if root is not None else HERE
    path=root/'verified.json'
    if not path.is_file(): raise MissingSourceContract('The complete ordinary-adapter receipt is missing.')
    report=json.loads(path.read_text())
    assert report['format']==FORMAT and report['complete_ordinary_adapter'] is True
    assert report['geometry']['source_domain_bindings']==246905
    assert report['geometry']['forced_child_bindings']==5328
    assert report['actual_forced_O7_checks']==48 and report['actual_fixture_routes']==4
    assert report['full_ordinary_plays']==4 and report['runtime_restored'] is True
    assert report['loaded_repository_python_inputs_bound'] is True
    assert report['source_contracts']==contracts() and report['proof_inputs']==input_pins()
    assert report['earlier_opening_claim'] is False and report['independent_geometry_matches'] is True
    return report


def proof_inputs(root=None):
    root=Path(root) if root is not None else HERE
    completed_receipt(root)
    return {**input_pins(),str((root/'verified.json').relative_to(ROOT)):d.meta(root/'verified.json')}


def terminal(x,o,certificate):
    x,o=d.cells(x),d.cells(o)
    assert len(x)==len(o) and not x&o and not d.won(x)
    v.check_cert(set(x),set(o),certificate)
    if d.won(o): return {'mode':'OWIN','remaining':0,'x':sorted(x),'o':sorted(o)}
    return large.pure(x,o,certificate)


class _PremiseBoundFamily:
    def __init__(self):
        self.inputs=input_pins(); self.families={}
    def pin_check(self): assert self.inputs==input_pins()
    def proof_inputs(self): self.pin_check(); return self.inputs.copy()
    def close(self): self.families.clear(); inner.pull_back.cache_clear(); gc.collect()
    def _family(self,name):
        assert name in ('inner_seventh','both_inner')
        if name not in self.families:
            with contextlib.redirect_stdout(io.StringIO()):
                self.families[name]=inner.Family() if name=='inner_seventh' else both.Family()
        return self.families[name]
    def _wrap(self,node):
        old_x,old_o=d.cells(node['x']),d.cells(node['o'])
        x,o=d.image(old_x),d.image(old_o)
        assert len(x)==len(o) and not x&o and not d.won(x)
        mode=node['mode']
        if mode in ('handoff','OWIN'):
            cert=large.transport_certificate(node['certificate'],d.MOTION)
            if mode=='OWIN': assert d.won(o)
            return terminal(x,o,cert)
        assert mode in ('normal','commuted') and len(x)==7 and not d.won(o)
        return {'mode':'dispatch','remaining':1,'x':sorted(x),'o':sorted(o),
                'provider':'inner_seventh','payload':deepcopy(node)}
    def reply(self,x7,required=None):
        x=d.position(x7); old_x=d.image(x); hs=d.holes(x,BEFORE)
        assert len(hs)<=1
        if required is not None: assert type(required) is int and hs=={required}
        if 124 in x:
            q,cert=self._family('both_inner').find(old_x)
            node={'mode':'handoff','x':sorted(old_x),'o':sorted(d.OLD_BEFORE|{q}),
                  'certificate':cert}
        else:
            with contextlib.redirect_stdout(io.StringIO()):
                q,node=inner.start(old_x,self._family('inner_seventh'))
        actual=d.MOTION[q]
        assert actual in BOARD-x-BEFORE and (not hs or hs=={actual})
        assert required is None or actual==required
        wrapped=self._wrap(node)
        assert set(wrapped['x'])==x and set(wrapped['o'])==BEFORE|{actual}
        return actual,wrapped
    start=reply
    def step(self,node,xp):
        x,o=d.cells(node['x']),d.cells(node['o'])
        assert len(x)==len(o) and not x&o and not d.won(x) and not d.won(o)
        assert type(xp) is int and xp in BOARD-x-o
        xx=x|{xp}; assert not d.won(xx)
        if node['mode']=='pure':
            q,child=large.step(node,xp)
            if q is None:
                assert child['mode']=='DRAW' and xx|o==BOARD
                return q,child
            assert q in BOARD-xx-o
            if d.won(o|{q}):
                child={'mode':'OWIN','remaining':0,'x':sorted(xx),'o':sorted(o|{q})}
            return q,child
        assert node['mode']=='dispatch' and node['remaining']==1
        assert node['provider']=='inner_seventh' and len(x)==7
        payload=node['payload']
        assert payload['mode'] in ('normal','commuted')
        assert d.image(d.cells(payload['x']))==x and d.image(d.cells(payload['o']))==o
        with contextlib.redirect_stdout(io.StringIO()):
            q,child=inner.advance(deepcopy(payload),d.MOTION[xp],self._family('inner_seventh'))
        q=d.MOTION[q]; assert q in BOARD-xx-o
        wrapped=self._wrap(child)
        assert wrapped['mode'] in ('pure','OWIN') and wrapped['remaining']==0
        assert set(wrapped['x'])==xx and set(wrapped['o'])==o|{q}
        return q,wrapped


class Family(_PremiseBoundFamily):
    def __init__(self,root=None):
        self.receipt=completed_receipt(root)
        self.root=Path(root) if root is not None else HERE
        self.receipt_pin=d.meta(self.root/'verified.json')
        super().__init__()
    def pin_check(self):
        super().pin_check()
        assert d.meta(self.root/'verified.json')==self.receipt_pin
    def proof_inputs(self):
        self.pin_check()
        return {**self.inputs,str((self.root/'verified.json').relative_to(ROOT)):self.receipt_pin}
