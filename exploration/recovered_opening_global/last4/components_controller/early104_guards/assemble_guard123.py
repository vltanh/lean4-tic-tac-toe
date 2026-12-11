"""Normalize exact guard123 finite candidates; the public cold gate proves them.

This assembler uses saved selectors only to choose candidate original masks.
It proves no local game. Every emitted finite node is structurally complete,
with exact actual occupied sets and legal forced replies. The unchanged public
pair/guard gates must independently check all terminal certificates afterward.
"""
if not __debug__:
    raise RuntimeError('Assertions required')
import argparse
from collections import Counter
from functools import lru_cache
from pathlib import Path
import shutil
import sys
import time

HERE=Path(__file__).resolve().parent
WORKER=HERE/'worker_v3'
sys.path.insert(0,str(WORKER))
import fiber_domains as d
import quiet123_projection_domain_v2 as h9_domain
import quiet123_h10_domain_v2 as h10_domain


class Pending(Exception):
    pass


def flat(value):
    assert isinstance(value,list)and len(value)==2
    axis,masks=value
    assert type(axis)is int and axis in (0,1,2)
    assert isinstance(masks,list)and len(masks)==5
    assert all(type(m)is int and 0<=m<1<<25 for m in masks)
    return [axis,list(masks)]


@lru_cache(maxsize=8192)
def tactical(x,o):
    return d.status(x,o)


class Assembly:
    def __init__(self, extra_alternates=None, h078_repairs=None):
        self.inputs={}
        self.memo={}
        self.retained_nodes=[]
        self.pending=Counter()
        self.extra_alternates=extra_alternates
        self.h078_repairs=h078_repairs
        self.f=d.frame('own100_123')
        self.x6,self.o7=self.f['base'],self.f['before']
        self.raw=self.read(HERE/'tail/own100_123_002/table.json')
        self.coverage=self.read(HERE/'tail/own100_123_002/coverage.json')
        assert self.raw['frame']=='own100_123'and self.raw['required']==6216
        assert self.raw['base_x']==sorted(self.x6)and self.raw['before_o7']==sorted(self.o7)
        assert len(self.coverage)==6216
        assert all(type(t)is int and 0<=t<=len(self.raw['supports'])for t in self.coverage)
        assert sum(bool(t)for t in self.coverage)==5442
        self.h9=h9_domain.frame()
        self.h9_index={x:i for i,x in enumerate(self.h9['roots'])}
        self.normal_domain=self.read(HERE/'quiet123_h9/projection_v3_domain001.json')
        self.normal_parents=set(self.normal_domain['parents'])
        assert len(self.normal_parents)==632
        self.normal=self.load_table(HERE/'quiet123_h9/projection_v2_fill002',self.h9['roots'],self.h9['before'],'before_o8')
        bridges=self.read(HERE/'quiet123_h9/peer_forced124_bridges001.json')
        self.h9_late={int(i):entry for i,entry in bridges['late'].items()}
        self.h10=h10_domain.frames()
        self.h10_index={name:{x:i for i,x in enumerate(f['roots'])}for name,f in self.h10.items()}
        self.h10_tables={}
        for name,f in self.h10.items():
            folder=HERE/'quiet123_h10'/(name+'_v3_seed001')
            if name=='h078':folder=HERE/'quiet123_h10/h078_fill001'
            self.h10_tables[name]=self.load_table(folder,f['roots'],f['before'],'before_o9')
        h028=self.read(HERE/'peer_normal_h028/complete001/catalog.json')
        assert h028['unknown']==[]and h028['frame']=='h028'
        self.h028_repairs={int(i):entry for i,entry in h028['entries'].items()}
        assert len(self.h028_repairs)==72
        self.fixed_shared=self.read(HERE/'root_shared076079_123/complete001/book.json')
        self.forced=self.read(HERE/'peer_forced123/complete001/catalog.json')['entries']
        self.alternates=self.read(HERE/'peer_quiet_alternates123/complete001/catalog.json')['entries']
        self.new_alternates=None if extra_alternates is None else self.read(extra_alternates)['entries']
        self.h078=None if h078_repairs is None else self.read(h078_repairs)['entries']
        owned=self.read(HERE/'quiet123_h9/owned12452_neighbors001/table.json')
        self.owned_base=self.x6|{124}
        self.owned_before=self.o7|{52}
        vs=tuple(sorted(d.BOARD-self.owned_base-self.owned_before))
        assert len(vs)==110 and owned['variables']==list(vs)
        self.owned_roots=tuple(self.owned_base|{vs[i],vs[j]}for j in range(1,110)for i in range(j))
        assert len(self.owned_roots)==5995
        self.owned_index={x:i for i,x in enumerate(self.owned_roots)}
        self.owned_table=(owned['supports'],owned['coverage'])
        repairs=self.read(HERE/'peer_owned12452/complete001/catalog.json')
        assert repairs['unknown']==[]and repairs['frame']=='own12452'
        self.owned_repairs={int(i):entry for i,entry in repairs['entries'].items()}
        assert len(self.owned_repairs)==24
        self.marker=self.read(HERE/'root_marker112_123/complete001/book.json')
        self.owned52=self.read(HERE/'root_owned12452_123/complete001/book.json')
        for p in [Path(__file__),*map(Path,h9_domain.paths()),*map(Path,h10_domain.paths())]:
            self.pin(p)

    def pin(self,path):
        path=Path(path).resolve();path.relative_to(d.ROOT)
        self.inputs[str(path.relative_to(d.ROOT))]=d.meta(path)

    def read(self,path):
        path=Path(path).resolve();self.pin(path)
        return d.read(path)

    def load_table(self,folder,roots,before,field):
        table=self.read(folder/'table.json')
        assert table['candidate_only']is True and table['complete_source']is False
        assert table[field]==sorted(before)and table['required']==len(roots)
        coverage=table.get('coverage')
        if coverage is None:coverage=self.read(folder/'coverage.json')
        assert len(coverage)==len(roots)
        assert all(type(t)is int and 0<=t<=len(table['supports'])for t in coverage)
        return table['supports'],coverage

    def entry(self,x,o_before,value):
        assert isinstance(value,list)and len(value)==2
        q,child=value
        assert type(q)is int and q in d.BOARD-x-o_before
        state=tactical(x,o_before)
        assert not state['win']and len(state['holes'])<=1
        assert not state['holes']or state['holes']==[q]
        oo=o_before|{q}
        assert len(x)==len(oo)and not x&oo
        return [q,flat(child)if isinstance(child,list)else self.node(child,x,oo)]

    def node(self,value,x,o):
        assert isinstance(value,dict)
        key=(id(value),x,o)
        if key in self.memo:return self.memo[key]
        self.retained_nodes.append(value) # prevent identity reuse for temporary nodes
        assert set(value)in({'x','o','book'},{'x','o','book','unknown'})
        assert value['x']==sorted(x)and value['o']==sorted(o)
        assert value.get('unknown',[])==[]
        assert len(x)==len(o)and not x&o and not tactical(x,o)['win']
        raw=value['book']
        assert isinstance(raw,dict)and set(raw)=={str(p)for p in d.BOARD-x-o}
        book={str(p):self.entry(x|{p},o,raw[str(p)])for p in sorted(d.BOARD-x-o)}
        result={'x':sorted(x),'o':sorted(o),'book':book,'unknown':[]}
        self.memo[key]=result
        return result

    def table_entry(self,x,before,table,index):
        rows,coverage=table
        token=coverage[index]
        if not token:return None
        raw_o,axis,masks=rows[token-1]
        o=frozenset(raw_o)
        assert len(o)==len(before)+1 and before<o and not x&o
        q,=o-before
        return self.entry(x,before,[q,[axis,masks]])

    def catalog_entry(self,x,before,entry):
        if isinstance(entry,dict):
            assert set(entry)=={'reply','node'}
            entry=[entry['reply'],entry['node']]
        return self.entry(x,before,entry)

    @lru_cache(maxsize=None)
    def h10_entry(self,name,index):
        f=self.h10[name];x=f['roots'][index];before=f['before']
        hit=self.table_entry(x,before,self.h10_tables[name],index)
        if hit is not None:return hit
        if name=='h028':return self.catalog_entry(x,before,self.h028_repairs[index])
        if name=='h023':raise AssertionError('h023 table is complete')
        if name=='h078'and index in (394,439,565,1168):
            if self.h078 is None:raise Pending('four h078 continuations')
            return self.catalog_entry(x,before,self.h078[str(index)])
        # These are exchanges of the same two geometrically forced O moves.
        for other in ('h028','h078','h076','h079'):
            if other==name or x not in self.h10_index[other]:continue
            j=self.h10_index[other][x]
            q=tactical(x,before)['holes']
            qq=tactical(x,self.h10[other]['before'])['holes']
            if len(q)!=1 or len(qq)!=1:continue
            if before|set(q)!=self.h10[other]['before']|set(qq):continue
            if other=='h028':
                source=self.h10_entry(other,j)
            elif other=='h078'and(name=='h076'):
                source=self.h10_entry(other,j)
            else:continue
            assert source[0]==qq[0]
            return self.entry(x,before,[q[0],source[1]])
        if (name,index)in(('h076',195),('h079',216)):
            q,=tactical(x,before)['holes']
            return self.entry(x,before,[q,self.fixed_shared])
        raise AssertionError(('Unassigned H10 gap',name,index,sorted(x)))

    @lru_cache(maxsize=None)
    def normal_entry(self,index):
        x=self.h9['roots'][index];before=self.h9['before']
        hit=self.table_entry(x,before,self.normal,index)
        if hit is not None:return hit
        if index in self.h9_late:return self.catalog_entry(x,before,self.h9_late[index])
        q,=tactical(x,before)['holes'];name='h'+str(q).zfill(3)
        f=self.h10[name]
        assert index in f['parent_indices']and before|{q}==f['before']
        book={str(p):self.h10_entry(name,self.h10_index[name][x|{p}])for p in sorted(d.BOARD-x-f['before'])}
        node={'x':sorted(x),'o':sorted(f['before']),'book':book,'unknown':[]}
        return self.entry(x,before,[q,node])

    @lru_cache(maxsize=None)
    def owned_entry(self,index):
        x=self.owned_roots[index]
        hit=self.table_entry(x,self.owned_before,self.owned_table,index)
        if hit is not None:return hit
        if index in self.owned_repairs:return self.catalog_entry(x,self.owned_before,self.owned_repairs[index])
        marker_x=frozenset(self.marker['x'])
        assert marker_x<x and len(x-marker_x)==1
        assert self.marker['o']==sorted(self.owned_before)
        p,=x-marker_x
        return self.entry(x,self.owned_before,self.marker['book'][str(p)])

    def h8(self,index):
        x=self.f['roots'][index]
        if str(index)in self.forced:return self.catalog_entry(x,self.o7,self.forced[str(index)])
        if str(index)in self.alternates:return self.catalog_entry(x,self.o7,self.alternates[str(index)])
        if index in(4141,4232):
            if self.new_alternates is None:raise Pending('two additional O8 alternatives')
            return self.catalog_entry(x,self.o7,self.new_alternates[str(index)])
        if 124 in x:
            if 52 in x:return self.entry(x,self.o7,[24,self.owned52])
            q=52;o=self.o7|{q}
            book={str(p):self.owned_entry(self.owned_index[x|{p}])for p in sorted(d.BOARD-x-o)}
        else:
            assert index in self.normal_parents
            q=124;o=self.o7|{q}
            book={str(p):self.normal_entry(self.h9_index[x|{p}])for p in sorted(d.BOARD-x-o)}
        return self.entry(x,self.o7,[q,{'x':sorted(x),'o':sorted(o),'book':book,'unknown':[]}])

    def build(self):
        late={};pending=[]
        for index,token in enumerate(self.coverage):
            if token:continue
            try:q,node=self.h8(index)
            except Pending as exc:
                pending.append(index);self.pending[str(exc)]+=1;continue
            assert isinstance(node,dict)
            late[str(index)]={'reply':q,'node':node}
        assert len(late)+len(pending)==774
        assert all(d.meta(d.ROOT/name)==pin for name,pin in self.inputs.items())
        return late,pending


def main(a):
    started=time.monotonic();out=a.output.resolve();out.relative_to(d.ROOT)
    assert not out.exists();out.mkdir(parents=True)
    asm=Assembly(a.extra_alternates,a.h078_repairs)
    late,pending=asm.build()
    report={'format':'OWN100-123-CANDIDATE-ASSEMBLY-V1','candidate_only':True,
            'complete_source':False,'initial_pure_candidates':5442,
            'complete_finite_candidate_roots':len(late),'pending_indices':pending,
            'pending_categories':dict(asm.pending),'inputs':asm.inputs,
            'public_cold_source_gate_required':True}
    if pending:
        assert a.allow_incomplete,'Every missing H8 source must be complete before finalization.'
        d.atomic(out/'late_partial.json',{'candidate_only':True,'complete_source':False,
                 'frame':'own100_123','entries':late,'unknown':pending},immutable=True)
    else:
        snapshot=out/'snapshot';snapshot.mkdir()
        origin=HERE/'tail/own100_123_002'
        for name in('table.json','coverage.json'):shutil.copyfile(origin/name,snapshot/name)
        d.atomic(snapshot/'progress.json',{'candidate_only':True,'complete_source':False,
                 'candidate_coverage':5442,'required':6216,
                 'originals_and_selectors_copied_from':str(origin.relative_to(d.ROOT))},immutable=True)
        d.atomic(snapshot/'manifest.json',{'candidate_only':True,'complete_source':False,
                 'files':{name:d.meta(snapshot/name)for name in('table.json','coverage.json','progress.json')},
                 'inputs':asm.inputs},immutable=True)
        d.atomic(out/'late.json',{'format':'LAST4-FIBER-H9-LATE-CANDIDATES-V1',
                 'frame':'own100_123','late':late},immutable=True)
    d.atomic(out/'assembly.json',report,immutable=True)
    print({'complete_finite_candidates':len(late),'pending':len(pending),
           'pending_categories':dict(asm.pending),'seconds':time.monotonic()-started,
           'bytes':{p.name:p.stat().st_size for p in out.iterdir()if p.is_file()}},flush=True)


if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--output',type=Path,required=True)
    p.add_argument('--extra-alternates',type=Path)
    p.add_argument('--h078-repairs',type=Path)
    p.add_argument('--allow-incomplete',action='store_true')
    main(p.parse_args())
