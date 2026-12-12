"""Strict original-allocation inputs for the initially-owned0 outer source.

The default constructor rejects the pending manifest.  Coverage is never a
premise of its own: the public gate solves every local game and reconstructs
every assigned crossing matching, including the shared H8 continuations.
"""
if not __debug__:
    raise RuntimeError('Assertions are required.')

from array import array
import hashlib
import io
import json
from math import comb
from pathlib import Path
import re
import subprocess
import sys
import tarfile
import tempfile
import zlib

from initial0_prefix import domains as d
from three_round import verify as v
from bulk_verify import verify as bulk

HERE=Path(__file__).resolve().parent
CASE=HERE.parent
FORMAT='initial0-prefix-v1'
WIN,DEFERRED=0xffffffff,0xfffffffe
BASE=d.B|{124}
BEFORE=d.OUTER
TOTAL=246905
FILES={'README.md','domains.py','strategy.py','setup.py','sources.py','verify.py','data.tar.gz'}
PREMISES={
    'initial0_normal/manifest.json','corner_prefix/manifest.json',
    'initial0_corner_roots/manifest.json','initial0_startup_small/manifest.json',
    'initial0_startup_small/domains.py','initial0_startup_small/strategy.py',
    'initial0_startup_small/verify.py','three_round/verify.py','four_round/verify.py',
    'bulk_verify/verify.py','bulk_verify/check.cpp','matching_reduction/hall_components.hpp',
}


def parse(raw):
    def bad(value): raise ValueError('Nonfinite JSON: '+value)
    return json.loads(raw,object_pairs_hook=v.unique_object,parse_constant=bad)


def cells(value):
    assert isinstance(value,(list,tuple,set,frozenset))
    return frozenset(v.cells(list(value)))


def meta_check(raw,meta):
    assert set(meta)=={'bytes','sha256'}
    assert type(meta['bytes']) is int and meta['bytes']>0
    assert isinstance(meta['sha256'],str) and re.fullmatch('[0-9a-f]{64}',meta['sha256'])
    assert len(raw)==meta['bytes'] and hashlib.sha256(raw).hexdigest()==meta['sha256']


def checked_files():
    raw=(HERE/'manifest.json').read_bytes();manifest=parse(raw)
    if manifest.get('complete') is not True:
        raise RuntimeError('initial0_prefix awaits the complete independently replayed outer source.')
    assert set(manifest)=={'format','complete','initial_roots','maximum_round','source',
                           'shared','deferred','members','files','premises'}
    assert manifest['format']==FORMAT and manifest['initial_roots']==6783 and manifest['maximum_round']==10
    source=manifest['source']
    assert set(source)=={'base_x','base_o','degree','total','winning_exclusions','supports'}
    assert source['base_x']==sorted(BASE) and source['base_o']==sorted(BEFORE)
    assert source['degree']==3 and source['total']==TOTAL and source['winning_exclusions']==3
    assert type(source['supports']) is int and 0<source['supports']<DEFERRED
    assert set(manifest['files'])==FILES and set(manifest['premises'])==PREMISES
    hashes={'initial0_prefix/manifest.json':hashlib.sha256(raw).hexdigest()}
    for name,meta in manifest['files'].items():
        content=(HERE/name).read_bytes();meta_check(content,meta)
        if name=='data.tar.gz':assert len(content)<=2<<20
        hashes['initial0_prefix/'+name]=hashlib.sha256(content).hexdigest()
    for name,meta in manifest['premises'].items():
        content=(CASE/name).read_bytes();meta_check(content,meta)
        hashes[name]=hashlib.sha256(content).hexdigest()
    assert isinstance(manifest['shared'],dict) and isinstance(manifest['deferred'],dict)
    expected={'outer.json','outer.coverage'}
    for label,frame in manifest['shared'].items():
        assert re.fullmatch('[a-z][a-z0-9_]{0,31}',label)
        assert set(frame)=={'base_x','base_o','degree','total','supports','late'}
        b,o=cells(frame['base_x']),cells(frame['base_o'])
        assert len(b)==6 and len(o)==7 and BASE<=b and BEFORE<o and not b&o
        assert frame['degree']==2 and frame['total']==6216
        assert type(frame['supports']) is int and 0<frame['supports']<DEFERRED
        expected|={label+'.json',label+'.coverage'}
        assert isinstance(frame['late'],dict)
        for key,row in frame['late'].items():
            assert isinstance(key,str) and key.isdecimal() and str(int(key))==key and 0<=int(key)<6216
            assert set(row)=={'reply','book'} and type(row['reply']) is int
            assert row['reply'] in d.BOARD-b-o
            assert row['book']==label+'_late_'+key+'.json'
            expected.add(row['book'])
    for key,row in manifest['deferred'].items():
        assert isinstance(key,str) and key.isdecimal() and str(int(key))==key and 0<=int(key)<TOTAL
        assert set(row)=={'kind','reply','target'}
        assert type(row['reply']) is int and row['reply'] in d.BOARD-BASE-BEFORE
        if row['kind']=='book':
            assert row['target']==key
            expected.add('book_'+key+'.json')
        else:
            assert row['kind']=='shared' and row['target'] in manifest['shared']
            assert cells(manifest['shared'][row['target']]['base_o'])==BEFORE|{row['reply']}
    assert set(manifest['members'])==expected
    return manifest,hashes


class Archive:
    def __init__(self,manifest):
        self.raw={}
        compressed=(HERE/'data.tar.gz').read_bytes()
        inflater=zlib.decompressobj(16+zlib.MAX_WBITS)
        raw=inflater.decompress(compressed,(72<<20)+1)
        assert len(raw)<=72<<20 and inflater.eof
        assert not inflater.unconsumed_tail and not inflater.unused_data
        with tarfile.open(fileobj=io.BytesIO(raw),mode='r:') as archive:
            members=archive.getmembers()
            assert len(members)==len(manifest['members'])
            assert {m.name for m in members}==set(manifest['members'])
            assert sum(m.size for m in members)<=64<<20
            for member in members:
                assert member.isfile() and 0<member.size<=32<<20
                assert '/' not in member.name and '\\' not in member.name
                with archive.extractfile(member) as incoming:raw=incoming.read(member.size+1)
                assert len(raw)==member.size
                meta_check(raw,manifest['members'][member.name]);self.raw[member.name]=raw


class Table:
    def __init__(self,label,frame,archive):
        self.label=label;self.frame=frame;self.base=cells(frame['base_x']);self.before=cells(frame['base_o'])
        self.degree=frame['degree'];self.total=frame['total']
        self.raw=archive.raw[label+'.json'];self.data=parse(self.raw)
        assert set(self.data)=={'base_x','base_o','degree','variables','supports','total'}
        for name in ('base_x','base_o','degree','total'):assert self.data[name]==frame[name]
        self.variables=tuple(sorted(d.BOARD-self.base-self.before))
        self.ranks={p:i for i,p in enumerate(self.variables)}
        assert self.data['variables']==list(self.variables) and comb(len(self.variables),self.degree)==self.total
        assert len(self.base)+self.degree==len(self.before)+1
        assert len(self.data['supports'])==frame['supports']
        for row in self.data['supports']:
            assert isinstance(row,list) and len(row)==3
            final,axis,masks=row;oo=cells(final)
            assert len(oo)==len(self.before)+1 and self.before<oo and not oo&self.base
            assert final==sorted(oo) and type(axis) is int and axis in range(3)
            assert isinstance(masks,list) and len(masks)==5 and all(type(m) is int and 0<=m<1<<25 for m in masks)
        raw=archive.raw[label+'.coverage'];assert len(raw)==4*self.total
        self.tokens=array('I');self.tokens.frombytes(raw)
        if sys.byteorder!='little':self.tokens.byteswap()
        if label=='outer':
            assert all(t in (0,WIN) or 1<=t<=len(self.data['supports']) for t in self.tokens)
        else:
            assert all(t==0 or 1<=t<=len(self.data['supports']) for t in self.tokens)
            assert {str(i) for i,t in enumerate(self.tokens) if not t}==set(frame['late'])

    def decode(self,index):
        assert type(index) is int and 0<=index<self.total
        extras=set();remaining=index;limit=len(self.variables)-1
        for k in range(self.degree,0,-1):
            while comb(limit,k)>remaining:limit-=1
            extras.add(self.variables[limit]);remaining-=comb(limit,k);limit-=1
        assert remaining==0 and len(extras)==self.degree
        return self.base|extras

    def index(self,x):
        x=cells(x)
        assert len(x)==len(self.base)+self.degree and self.base<=x and not x&self.before
        extras=sorted(x-self.base);assert all(p in self.ranks for p in extras)
        return sum(comb(self.ranks[p],k) for k,p in enumerate(extras,1))

    def find(self,x):
        x=cells(x);token=self.tokens[self.index(x)]
        assert 1<=token<=len(self.data['supports']) and not d.won(x)
        final,axis,masks=self.data['supports'][token-1];oo=cells(final);q,=oo-self.before
        assert oo==self.before|{q} and q in d.BOARD-x-self.before
        return q,[axis,list(masks)]


class Family:
    def __init__(self):
        self.manifest,self.hashes=checked_files();self.archive=Archive(self.manifest)
        self.outer=Table('outer',self.manifest['source'],self.archive)
        self.shared={name:Table(name,frame,self.archive) for name,frame in self.manifest['shared'].items()}
        self.shared_books={}
        for label,table in self.shared.items():
            for key,row in table.frame['late'].items():
                x=table.decode(int(key));o=table.before|{row['reply']}
                assert len(x)==len(o)==8 and not x&o and not d.won(x) and not d.won(o)
                assert d.holes(x,table.before)=={row['reply']}
                book=parse(self.archive.raw[row['book']])
                assert set(book)=={'x','o','book','unknown'} and book['unknown']==[]
                assert book['x']==sorted(x) and book['o']==sorted(o)
                assert set(v.indexed_book(book['book']))==d.BOARD-x-o and len(book['book'])==109
                for xp,entry in v.indexed_book(book['book']).items():
                    assert isinstance(entry,list) and len(entry)==2
                    q,cert=entry;assert type(q) is int and q in d.BOARD-x-o-{xp}
                    assert isinstance(cert,list) and len(cert)==2
                self.shared_books[label,key]=book
        zeros={str(i) for i,t in enumerate(self.outer.tokens) if not t}
        assert zeros==set(self.manifest['deferred'])
        self.books={}
        for key,row in self.manifest['deferred'].items():
            x=self.outer.decode(int(key));o=BEFORE|{row['reply']}
            assert not x&o and not d.won(x) and not d.won(o)
            hs=d.holes(x,BEFORE);assert len(hs)<=1 and (not hs or hs=={row['reply']})
            assert all(not d.won(x|{p}) for p in d.BOARD-x-o)
            if row['kind']=='shared':
                table=self.shared[row['target']]
                assert table.before==o and table.base<=x and len(x-table.base)==1
            else:
                book=parse(self.archive.raw['book_'+key+'.json'])
                assert set(book)=={'x','o','book','unknown'} and book['unknown']==[]
                assert book['x']==sorted(x) and book['o']==sorted(o)
                assert set(v.indexed_book(book['book']))==d.BOARD-x-o
                assert len(book['book'])==111
                for xp,entry in v.indexed_book(book['book']).items():
                    assert isinstance(entry,list) and len(entry)==2
                    q,cert=entry;assert type(q) is int and q in d.BOARD-x-o-{xp}
                    assert isinstance(cert,list) and len(cert)==2
                self.books[key]=book

    def start(self,x7):
        x=cells(x7);i=self.outer.index(x);token=self.outer.tokens[i]
        assert len(x)==7 and not d.won(x) and token!=WIN
        if token:
            q,cert=self.outer.find(x)
            return q,{'kind':'handoff','x':sorted(x),'o':sorted(BEFORE|{q}),'certificate':cert}
        row=self.manifest['deferred'][str(i)];q=row['reply']
        node={'kind':'reserve' if row['kind']=='book' else 'shared',
              'x':sorted(x),'o':sorted(BEFORE|{q}),'index':i,'target':row['target']}
        return q,node

    def advance(self,node,xp):
        x,o=cells(node['x']),cells(node['o'])
        assert type(xp) is int and xp in d.BOARD-x-o
        if node['kind']=='shared_late':
            assert len(x)==len(o)==8 and type(node['shared_index']) is int
            label=node['target'];table=self.shared[label];key=str(node['shared_index'])
            assert table.index(x)==node['shared_index'] and not table.tokens[node['shared_index']]
            row=table.frame['late'][key]
            assert o==table.before|{row['reply']}
            xx=x|{xp};assert not d.won(xx)
            q,cert=self.shared_books[label,key]['book'][str(xp)]
            assert q in d.BOARD-xx-o
            return q,{'kind':'handoff','x':sorted(xx),'o':sorted(o|{q}),
                      'certificate':[cert[0],list(cert[1])]}
        assert len(x)==len(o)==7
        assert self.outer.index(x)==node['index']
        row=self.manifest['deferred'][str(node['index'])]
        assert row['target']==node['target'] and o==BEFORE|{row['reply']}
        xx=x|{xp};assert not d.won(xx)
        if row['kind']=='book':
            assert node['kind']=='reserve'
            q,cert=self.books[row['target']]['book'][str(xp)]
        else:
            assert node['kind']=='shared'
            table=self.shared[row['target']];assert table.before==o
            shared_index=table.index(xx)
            if not table.tokens[shared_index]:
                late=table.frame['late'][str(shared_index)];q=late['reply']
                assert q in d.BOARD-xx-o
                return q,{'kind':'shared_late','x':sorted(xx),'o':sorted(o|{q}),
                          'target':row['target'],'shared_index':shared_index}
            q,cert=table.find(xx)
        assert q in d.BOARD-xx-o
        return q,{'kind':'handoff','x':sorted(xx),'o':sorted(o|{q}),
                  'certificate':[cert[0],list(cert[1])]}


def start(x7,family):return family.start(x7)
def advance(node,xp,family):return family.advance(node,xp)


def verify_sources(family,compiler='c++',replay=True):
    table=family.outer
    wins={i for i,t in enumerate(table.tokens) if t==WIN}
    regenerated=set()
    for line in d.LINES:
        if line&BEFORE:continue
        missing=line-BASE
        if len(missing)==3:regenerated.add(table.index(BASE|missing))
        else:assert len(missing)>3
    assert wins==regenerated and len(wins)==3
    deferred={i for i,t in enumerate(table.tokens) if not t}
    assert deferred=={int(k) for k in family.manifest['deferred']}
    expected_tables={'outer':table,**family.shared}
    tables_report={}
    with tempfile.TemporaryDirectory(prefix='initial0-prefix-sources-') as temporary:
        tmp=Path(temporary);executable=tmp/'check'
        if replay:
            subprocess.run([compiler,'-O3','-std=c++20','-DFIVECUBE_BULK_ALLOW_DEFERRED',
                            str(CASE/'bulk_verify/check.cpp'),'-o',str(executable)],check=True)
        for name,current in expected_tables.items():
            current_deferred={i for i,t in enumerate(current.tokens) if not t}
            if name=='outer':assert current_deferred==deferred
            else:assert current_deferred==set(map(int,current.frame['late']))
            raw=tmp/(name+'.json');raw.write_bytes(current.raw)
            if replay:
                loaded,total=bulk.load_table(raw)
                assert loaded==current.data and total==current.total
                normalized=tmp/(name+'.txt');bulk.write_normalized(loaded,normalized)
                values=array('I',current.tokens)
                for index in current_deferred:values[index]=DEFERRED
                if sys.byteorder!='little':values.byteswap()
                coverage=tmp/(name+'.coverage');coverage.write_bytes(values.tobytes())
                subprocess.run([str(executable),str(normalized),str(coverage),'--audit-hall'],check=True)
            tables_report[name]={'positions':current.total,'supports':len(current.data['supports']),
                                 'deferred_positions':len(current_deferred),
                                 'fresh_local_games_and_matchings':replay}
    shared_later_replies=0
    for (label,key),book in family.shared_books.items():
        current=family.shared[label];x=current.decode(int(key))
        q=current.frame['late'][key]['reply'];o=current.before|{q}
        if replay:
            v.verified_nodes.clear();v.max_round=0
            v.verify_node(book,(set(x),set(o)));assert v.max_round==9
        node={'kind':'shared_late','x':sorted(x),'o':sorted(o),
              'target':label,'shared_index':int(key)}
        for xp in d.BOARD-x-o:
            yp,leaf=family.advance(node,xp)
            assert [yp,leaf['certificate']]==book['book'][str(xp)]
            assert cells(leaf['x'])==x|{xp} and cells(leaf['o'])==o|{yp}
            assert leaf['kind']=='handoff' and len(leaf['o'])==9
            shared_later_replies+=1
    assert shared_later_replies==109*len(family.shared_books)
    book_replies=shared_replies=shared_later_bindings=0
    for key,row in sorted(family.manifest['deferred'].items(),key=lambda p:int(p[0])):
        x=table.decode(int(key));q,node=family.start(x)
        assert q==row['reply'] and cells(node['x'])==x and cells(node['o'])==BEFORE|{q}
        if row['kind']=='book' and replay:
            v.verified_nodes.clear();v.max_round=0
            v.verify_node(family.books[key],(set(x),set(BEFORE)|{q}))
            assert v.max_round==8
        for xp in d.BOARD-x-cells(node['o']):
            yp,leaf=family.advance(node,xp)
            assert cells(leaf['x'])==x|{xp} and cells(leaf['o'])==BEFORE|{q,yp}
            assert len(leaf['o'])==8
            if leaf['kind']=='shared_late':
                assert row['kind']=='shared' and leaf['target']==row['target']
                book=family.shared_books[leaf['target'],str(leaf['shared_index'])]
                assert book['x']==leaf['x'] and book['o']==leaf['o']
                shared_later_bindings+=1
            else:assert leaf['kind']=='handoff'
            if row['kind']=='book':book_replies+=1
            else:shared_replies+=1
        if int(key)%101==0:print('DEFERRED_BINDING',key,flush=True)
    assert book_replies==111*len(family.books)
    assert book_replies+shared_replies==111*len(deferred)
    return {'complete':replay,'raw_positions':TOTAL,'genuine_wins':3,
            'nonwinning_positions':TOTAL-3,'direct_positions':TOTAL-3-len(deferred),
            'deferred_positions':len(deferred),'literal_books':len(family.books),
            'literal_actual_replies':book_replies,'shared_actual_replies':shared_replies,
            'shared_tables':len(family.shared),'shared_late_books':len(family.shared_books),
            'shared_late_bindings':shared_later_bindings,'shared_late_actual_replies':shared_later_replies,
            'tables':tables_report,'maximum_round':9 if family.shared_books else 8}
