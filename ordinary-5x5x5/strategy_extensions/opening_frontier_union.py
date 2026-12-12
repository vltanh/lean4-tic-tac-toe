"""Exact union of three published source-entry families, with explicit policies.

The finite gate checks occupied-set bindings. Completed source theorems are
byte-bound premises; their large archives are not replayed by this module.
"""
if not __debug__:
    raise RuntimeError('Run the opening-frontier checker with assertions enabled.')

from collections import Counter
from pathlib import Path
import argparse
import hashlib
import json
import resource
import sys
import time

HERE=Path(__file__).resolve().parent
CASE=HERE.parent
sys.path[:0]=[str(CASE),str(HERE)]
import opening_known_sources as known

FORMAT='opening-frontier-union-v1'
DATA=HERE/'opening_frontier_union.json'
BOARD,O3,O2=known.BOARD,known.O3,known.O2
UNIFORM_BASE=frozenset((1,4,120))
FOUR_ROOTS=frozenset(((1,24,45,120),(1,104,105,120),
                      (1,4,20,105),(1,4,45,100)))
MissingSourcePolicy=known.MissingSourcePolicy


def relative(path):
    path=Path(path).resolve()
    assert CASE.resolve() in path.parents
    return str(path.relative_to(CASE.resolve()))


def premise_files():
    """Derive the complete required pin list from the two frozen manifests."""
    reuse=known.read_json(HERE/'uniform_endpoint_prefix_reuse.json')
    fourth=known.read_json(CASE/'fourth_24_45/manifest.json')
    names={'strategy_extensions/opening_known_sources.py',
           'strategy_extensions/opening_known_sources.json',
           'strategy_extensions/opening_known_sources.md',
           'strategy_extensions/uniform_endpoint_prefix_reuse.cjs',
           'strategy_extensions/uniform_endpoint_prefix_reuse.json',
           'strategy_extensions/uniform_endpoint_prefix_reuse.md',
           'fourth_24_45/manifest.json','fourth_24_45/README.md','fourth_24_45/proof.tar.gz'}
    for name in reuse['source_hashes']:
        names.add(relative(HERE/name))
    for name in fourth['code']:
        names.add(relative(CASE/'fourth_24_45'/name))
    for name in fourth['dependencies']:
        names.add(relative(CASE/name))
    return names,reuse,fourth


def pin_check(data):
    required,reuse,fourth=premise_files()
    assert set(data['source_pins'])==required
    known.validate_pins(data)
    for name,sha in reuse['source_hashes'].items():
        assert data['source_pins'][relative(HERE/name)]['sha256']==sha
    for section,base in (('code',CASE/'fourth_24_45'),('dependencies',CASE)):
        for name,meta in fourth[section].items():
            assert data['source_pins'][relative(base/name)]==meta
    assert fourth['third_premise']['name']=='opening_known_sources'
    for name,meta in fourth['third_premise']['files'].items():
        assert data['source_pins'][name]==meta
    return reuse,fourth


def third_counts(roots):
    counts=Counter()
    for x in roots:
        assert x.bit_count()==4 and x&known.BIT[1] and not x&known.mask(O3)
        for p in known.cells(x&~known.BIT[1]):
            counts[x^known.BIT[p]]+=1
    return counts


def third_closure(roots):
    return frozenset(x for x,n in third_counts(roots).items() if n==119)


def one_child_residuals(roots):
    rows=[]
    for x,n in sorted(third_counts(roots).items()):
        if n!=118:
            continue
        free=BOARD-set(known.cells(x))-O3
        assert len(free)==119
        missing=[p for p in sorted(free) if x|known.BIT[p] not in roots]
        assert len(missing)==1
        rows.append({'x3':list(known.cells(x)),'missing_x4_cell':missing[0]})
    return rows


def residual_digest(rows):
    return hashlib.sha256(json.dumps(rows,sort_keys=True,separators=(',',':')).encode()).hexdigest()


def wrap(route,child):
    return {'mode':'frontier_source','route':route,
            'kind':child.get('kind',child.get('mode')),
            'x':child['x'],'o':child['o'],'child':child}


class Family:
    """Cheap source-entry selector; never silently constructs the uniform gate."""
    def __init__(self,path=DATA):
        self.path=Path(path)
        self.data_sha256=known.file_hash(self.path)
        self.data=data=known.read_json(self.path)
        assert set(data)=={'format','source_pins','expected','new_entries','third_roots','one_child_residuals'}
        assert data['format']==FORMAT
        reuse,fourth=pin_check(data)
        self.known=known.Family()
        old=set(self.known.entries)
        assert len(old)==45688 and len(self.known.thirds)==269
        self.uniform=frozenset(known.mask(UNIFORM_BASE|{p})
                               for p in BOARD-UNIFORM_BASE-O3-{0})
        self.fourth=frozenset(known.mask(x) for x in FOUR_ROOTS)
        assert len(self.uniform)==118 and len(self.uniform&old)==4
        assert self.fourth.isdisjoint(old|self.uniform)
        assert len(self.fourth)==4
        self.entries={x:'known' for x in old}
        for x in self.uniform:
            self.entries.setdefault(x,'uniform_endpoint_prefix')
        for x in self.fourth:
            self.entries.setdefault(x,'fourth_24_45')
        self.new=frozenset(set(self.entries)-old)
        assert Counter(self.entries[x] for x in self.new)=={
            'uniform_endpoint_prefix':114,'fourth_24_45':4}
        assert len(self.entries)==45806
        self.thirds=third_closure(self.entries)
        assert len(self.thirds)==274 and self.known.thirds<=self.thirds
        self.residuals=one_child_residuals(self.entries)
        assert len(self.residuals)==474
        assert Counter(row['missing_x4_cell'] for row in self.residuals)=={0:1,4:456,120:17}
        assert [row['x3'] for row in self.residuals if row['missing_x4_cell']==0]==[[1,4,120]]
        assert self.residuals==data['one_child_residuals']
        assert known.mask({0,1,4,120}) not in self.entries
        assert known.mask({1,4,120}) not in self.thirds
        assert data['expected']=={
            'known_fourth_roots':45688,'known_third_roots':269,
            'uniform_source_fourth_roots':118,'uniform_new_fourth_roots':114,
            'fourth2445_new_roots':4,'fourth_roots':45806,'third_roots':274,
            'fourth_sha256':known.set_digest(self.entries),
            'third_sha256':known.set_digest(self.thirds),
            'one_child_residuals':474,'one_child_missing_cells':{'0':1,'4':456,'120':17},
            'one_child_residuals_sha256':residual_digest(self.residuals)}
        self._fourth_family=None
        rows=[self.entry_record(x) for x in sorted(self.new)]
        assert rows==data['new_entries']
        assert [list(known.cells(x)) for x in sorted(self.thirds)]==data['third_roots']
        # Reconstruct the incoming CJS union from its exact old baseline,
        # rather than trusting its saved success flags or summing counts.
        incoming=self.known.baseline|self.uniform
        assert reuse['format']=='uniform-endpoint-prefix-reuse-v1'
        assert reuse['complete_source_policies_are_explicit_premises'] is True
        assert reuse['source_archives_replayed_here'] is False
        assert len(incoming)==reuse['fourth']['complete']==45242
        assert known.set_digest(incoming)==reuse['fourth']['exact_set_sha256']
        assert {known.mask(x) for x in reuse['fourth']['new_roots']}==self.uniform-self.known.baseline
        assert {known.mask(x) for x in reuse['third']['roots']}==third_closure(incoming)
        assert set(map(tuple,fourth['scope']['fourth_roots']))==FOUR_ROOTS
        assert fourth['scope']['maximum_round']==9
        source=known.read_json(HERE/'uniform_endpoint_prefix_replay.json')
        assert source['format']=='uniform-endpoint-prefix-v1'
        assert source['root_fixed_X']==sorted(UNIFORM_BASE) and source['root_O3']==sorted(O3)
        assert source['allowed_fourth_X_cells']==sorted(BOARD-UNIFORM_BASE-O3-{0})
        assert source['complete_fourth_roots']==118 and source['actual_O4']==0
        assert source['ordinary_handoff_or_win_by_O']==10
        assert source['legal_fifth_histories']==13806
        assert source['source_bindings']=={'normal_bindings':13572,'exception_bindings':234}
        self.source_receipt=source
        assert known.file_hash(self.path)==self.data_sha256

    def entry_record(self,x):
        route=self.entries[x]
        if route=='known':
            return self.known.serialized_entry(x)
        if route=='uniform_endpoint_prefix':
            q=0
        else:
            from fourth_24_45.strategy import start
            q=start(known.cells(x))['reply']
        return {'source':route,'x4':list(known.cells(x)),'o3':sorted(O3),'reply4':q}

    def fourth_entry(self,raw):
        x=known.mask(known.points(raw,4))
        assert x&known.BIT[1] and not x&known.mask(O3)
        if x not in self.entries:
            raise KeyError('No completed fourth source in this union')
        route=self.entries[x]
        if route=='known':
            q,child=self.known.fourth_entry(known.cells(x))
        elif route=='uniform_endpoint_prefix':
            import uniform_endpoint_prefix as uniform
            child=uniform.initial(known.cells(x));q=child['reply']
        else:
            from fourth_24_45.strategy import start
            child=start(known.cells(x));q=child['reply']
        assert type(q) is int and q in BOARD-set(known.cells(x))-O3
        assert child['x']==list(known.cells(x)) and child['o']==sorted(O3|{q})
        assert known.quiet(x,known.mask(O3|{q}))
        return q,wrap(route,child)

    def third_entry(self,raw):
        x=known.mask(known.points(raw,3))
        assert x&known.BIT[1] and not x&known.mask(O2)
        if x not in self.thirds:
            raise KeyError('No complete all-children third root in this union')
        assert not x&known.BIT[91]
        return 91,{'mode':'frontier_fourth','x':list(known.cells(x)),'o':sorted(O3)}

    def uniform_fifth_binding(self,node,xp):
        """A checked source entry, not a fabricated continuing Family object."""
        import uniform_endpoint_prefix as uniform
        assert node['route']=='uniform_endpoint_prefix'
        x,o=known.points(node['x'],4),known.points(node['o'],4)
        assert node['child']==uniform.initial(x) and o==O3|{0}
        assert type(xp) is int and xp in BOARD-x-o
        xx=x|{xp}
        assert not known.won(known.mask(xx)) and known.quiet(known.mask(xx),known.mask(o))
        if 124 in xx:
            a,=xx-uniform.exception.BASE
            state=uniform.exception.initial(a);source='uniform_endpoint_exception'
        else:
            state=uniform.normal.initial(xx);source='opposite_normal_prefix'
        q=state['reply']
        assert type(q) is int and q in BOARD-xx-o
        assert state['x']==sorted(xx) and state['o']==sorted(o|{q})
        return {'kind':'source_entry','source':source,'reply':q,
                'x':state['x'],'o':state['o'],'requires_verified_uniform_family':True}


def advance(node,xp,family,*,uniform_family=None,fourth_family=None,known_source_family=None):
    """Actual continuation when the selected source supplies its policy.

    Uniform continuations require an injected, fully checked Family. Other
    missing prior callbacks retain opening_known_sources.MissingSourcePolicy.
    """
    assert isinstance(family,Family)
    x,o=known.points(node['x']),known.points(node['o'])
    assert len(x)==len(o) and not x&o and not known.won(known.mask(x)) and not known.won(known.mask(o))
    assert type(xp) is int and xp in BOARD-x-o
    xx=x|{xp};assert not known.won(known.mask(xx))
    if node['mode']=='frontier_fourth':
        assert len(x)==3 and o==O3 and known.mask(x) in family.thirds
        return family.fourth_entry(xx)
    assert node['mode']=='frontier_source'
    child=node['child'];route=node['route']
    assert child['x']==sorted(x) and child['o']==sorted(o)
    if route=='known':
        q,result=known.advance(child,xp,family.known,source_family=known_source_family)
    elif route=='uniform_endpoint_prefix':
        import uniform_endpoint_prefix as uniform
        if uniform_family is None:
            raise MissingSourcePolicy('Supply a fully checked uniform_endpoint_prefix.Family for this continuation.')
        assert isinstance(uniform_family,uniform.Family)
        result=uniform_family.advance(child,xp);q=result['reply']
    else:
        assert route=='fourth_24_45'
        from fourth_24_45 import strategy as fourth
        if fourth_family is None:
            if family._fourth_family is None:
                family._fourth_family=fourth.Family()
            fourth_family=family._fourth_family
        assert isinstance(fourth_family,fourth.Family)
        result=fourth.advance(child,xp,fourth_family);q=result['reply']
    assert q is None or type(q) is int and q in BOARD-xx-o
    assert result['x']==sorted(xx) and result['o']==sorted(o if q is None else o|{q})
    return q,wrap(route,result)


def verify(path=DATA):
    begun=time.monotonic();prior=resource.getrlimit(resource.RLIMIT_AS)
    cap=min([512<<20]+[v for v in prior if v!=resource.RLIM_INFINITY])
    resource.setrlimit(resource.RLIMIT_AS,(cap,prior[1]))
    try:
        family=Family(path)
        counts=Counter();fifth=Counter();uniform_domains=Counter()
        for x in sorted(family.new):
            q,node=family.fourth_entry(known.cells(x))
            counts[str(q)]+=1
            for p in sorted(BOARD-set(node['x'])-set(node['o'])):
                if node['route']=='uniform_endpoint_prefix':
                    entry=family.uniform_fifth_binding(node,p)
                    uniform_domains[entry['source']]+=1
                    fifth['uniform_source_entry_bindings']+=1
                else:
                    reply,child=advance(node,p,family)
                    assert child['x']==sorted(set(node['x'])|{p})
                    fifth['fourth2445_actual_O5_calls']+=1
        assert counts=={'0':116,'20':1,'100':1}
        assert fifth=={'uniform_source_entry_bindings':13338,'fourth2445_actual_O5_calls':468}
        assert uniform_domains=={'opposite_normal_prefix':13108,'uniform_endpoint_exception':230}
        # Explicitly test the absent-policy boundary without constructing the
        # expensive uniform verifier or pretending that a source entry is it.
        uniform_x=next(x for x in family.new if family.entries[x]=='uniform_endpoint_prefix')
        _,node=family.fourth_entry(known.cells(uniform_x))
        p=min(BOARD-set(node['x'])-set(node['o']))
        try:
            advance(node,p,family)
        except MissingSourcePolicy:
            pass
        else:
            raise AssertionError('Uniform source policy must be supplied explicitly')
        third_routes=Counter()
        for x in sorted(family.thirds):
            q,node=family.third_entry(known.cells(x));assert q==91
            free=BOARD-set(node['x'])-O3;assert len(free)==119
            for p in sorted(free):
                reply,entry=advance(node,p,family)
                assert known.mask(entry['x'])==x|known.BIT[p]
                assert reply in BOARD-set(entry['x'])-O3
                third_routes[entry['route']]+=1
        assert sum(third_routes.values())==32606
        assert third_routes=={'known':32601,'uniform_endpoint_prefix':1,'fourth_24_45':4}
        pin_check(family.data)
        known.validate_pins(family.known.data)
        assert known.file_hash(family.path)==family.data_sha256
        return {'format':FORMAT,'complete_source_entry_union':True,
                'fourth_roots':45806,'third_roots':274,'maximum_ordinary_round':10,
                'fourth_sha256':known.set_digest(family.entries),'third_sha256':known.set_digest(family.thirds),
                'new_fourth_routes':{'uniform_endpoint_prefix':114,'fourth_24_45':4},
                'new_actual_O4_replies':dict(counts),'new_X5_bindings':dict(fifth),
                'uniform_X5_source_entries':dict(uniform_domains),
                'actual_third_X4_bindings':sum(third_routes.values()),'third_child_routes':dict(third_routes),
                'one_child_residuals':len(family.residuals),
                'one_child_missing_cells':{'0':1,'4':456,'120':17},
                'one_child_residuals_sha256':residual_digest(family.residuals),
                'one_child_rows_bound_in_data':True,
                'endpoint0_completed':False,'third_1_4_120_completed':False,
                'source_premises_bound_by_bytes':True,'old_source_archives_replayed_here':False,
                'uniform_family_constructed_here':False,'missing_policy_boundary_tested':True,
                'complete_default_game_policy_exported':False,
                'new_source_certificates_claimed':False,'empty_board_solution_claimed':False,
                'lean_source_policy_bridge_proved':False,
                'data_sha256':family.data_sha256,'seconds':round(time.monotonic()-begun,3),
                'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    finally:
        resource.setrlimit(resource.RLIMIT_AS,prior)


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--report',type=Path)
    args=parser.parse_args();report=verify();text=json.dumps(report,indent=2,sort_keys=True)+'\n'
    if args.report:args.report.write_text(text)
    print(text,end='')
