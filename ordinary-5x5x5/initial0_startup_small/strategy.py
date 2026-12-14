"""Constructive ordinary continuation for the exact initial0 startup root."""
if not __debug__:
    raise RuntimeError('Assertions are required.')
from array import array
import gzip
import hashlib
import io
import json
from pathlib import Path
import sys

CASE=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(CASE))
from initial0_startup_small import domains as d
from bulk_verify.verify import unique_object,reject_constant

HERE=Path(__file__).resolve().parent
INPUTS={'source.json.gz':4<<20,'source.coverage.gz':6441*4,'reserves.json.gz':2<<20}


def read_inputs():
    manifest=json.loads((HERE/'manifest.json').read_text(),object_pairs_hook=unique_object,
                        parse_constant=reject_constant)
    assert set(manifest)=={'format','files','source_positions','direct_positions',
                           'deferred_positions','later_replies','maximum_round'}
    assert manifest['format']=='initial0-startup-small-v1'
    assert manifest['source_positions']==6441 and manifest['direct_positions']==6431
    assert manifest['deferred_positions']==10 and manifest['later_replies']==1110
    assert manifest['maximum_round']==8 and set(manifest['files'])==set(INPUTS)
    result={}
    for name,limit in INPUTS.items():
        binding=manifest['files'][name]
        assert set(binding)=={'bytes','sha256','raw_bytes','raw_sha256'}
        assert type(binding['bytes']) is int and 0<binding['bytes']<=4<<20
        assert type(binding['raw_bytes']) is int and 0<binding['raw_bytes']<=limit
        compressed=(HERE/name).read_bytes()
        assert len(compressed)==binding['bytes']
        assert hashlib.sha256(compressed).hexdigest()==binding['sha256']
        with gzip.GzipFile(fileobj=io.BytesIO(compressed)) as source:
            raw=source.read(limit+1)
        assert len(raw)==binding['raw_bytes'] and len(raw)<=limit
        assert hashlib.sha256(raw).hexdigest()==binding['raw_sha256']
        result[name]=raw
    return manifest,result


def transport_certificate(cert,flipped):
    axis,masks=cert
    if not flipped:return [axis,list(masks)]
    other=(1,0,2)[axis];out=[0]*5
    for p in d.BOARD:
        old=d.v.ORIENTED[axis][p]
        if masks[old%5]>>(old//5)&1:
            new=d.v.ORIENTED[other][d.XY[p]]
            out[new%5]|=1<<(new//5)
    return [other,out]


class Family:
    def __init__(self):
        self.manifest,raw=read_inputs()
        self.raw=raw
        self.data=json.loads(raw['source.json.gz'],object_pairs_hook=unique_object,
                             parse_constant=reject_constant)
        self.books=json.loads(raw['reserves.json.gz'],object_pairs_hook=unique_object,
                              parse_constant=reject_constant)
        assert self.data['base_x']==sorted(d.BASE) and self.data['base_o']==sorted(d.BEFORE)
        assert self.data['variables']==list(d.VARIABLES) and self.data['degree']==2
        assert len(raw['source.coverage.gz'])==6441*4
        self.tokens=array('I');self.tokens.frombytes(raw['source.coverage.gz'])
        if sys.byteorder!='little':self.tokens.byteswap()
        zeros={str(i) for i,t in enumerate(self.tokens) if not t}
        assert len(zeros)==10 and set(self.books)==zeros

    def canonical_start(self,x):
        x=frozenset(x);index=d.pair_index(x);token=self.tokens[index]
        if token:
            assert 1<=token<=len(self.data['supports'])
            final,axis,masks=self.data['supports'][token-1]
            o=frozenset(final);reply,=o-d.BEFORE
            assert o==d.BEFORE|{reply} and not x&o
            return reply,{'kind':'handoff','x':x,'o':o,'certificate':[axis,list(masks)]}
        book=self.books[str(index)];o=frozenset(book['o']);reply,=o-d.BEFORE
        assert book['x']==sorted(x) and o==d.BEFORE|{reply} and not x&o
        assert book['unknown']==[] and set(map(int,book['book']))==d.BOARD-x-o
        return reply,{'kind':'canonical_reserve','x':x,'o':o,'index':index}

    def canonical_advance(self,node,xp):
        assert node['kind']=='canonical_reserve' and xp in d.BOARD-node['x']-node['o']
        book=self.books[str(node['index'])]
        assert book['x']==sorted(node['x']) and book['o']==sorted(node['o'])
        reply,cert=book['book'][str(xp)]
        assert reply in d.BOARD-node['x']-node['o']-{xp}
        assert isinstance(cert,list) and len(cert)==2
        return reply,{'kind':'handoff','x':node['x']|{xp},'o':node['o']|{reply},
                      'certificate':[cert[0],list(cert[1])]}


def start(x5,o4,family):
    assert frozenset(x5)==d.BASE and frozenset(o4)==d.K
    return 124,{'kind':'setup','x':d.BASE,'o':d.O5}


def adopt(reply,child,flipped):
    actual={'kind':'handoff' if child['kind']=='handoff' else 'reserve',
            'x':d.image(child['x'],flipped),'o':d.image(child['o'],flipped)}
    if child['kind']=='handoff':
        actual['certificate']=transport_certificate(child['certificate'],flipped)
    else:
        actual.update({'canonical':child,'flipped':flipped})
    return d.point(reply,flipped),actual


def advance(node,xp,family):
    assert type(xp) is int and xp in d.BOARD-node['x']-node['o']
    x=node['x']|{xp};assert not d.won(x)
    if node['kind']=='setup':
        assert node['x']==d.BASE and node['o']==d.O5
        flipped=xp==100;reply=20 if flipped else 100
        assert reply in d.BOARD-x-node['o']
        return reply,{'kind':'source','x':x,'o':node['o']|{reply},'flipped':flipped}
    if node['kind']=='source':
        flipped=node['flipped']
        assert d.image(node['o'],flipped)==d.BEFORE
        reply,child=family.canonical_start(d.image(x,flipped))
        actual_reply,actual=adopt(reply,child,flipped)
    else:
        assert node['kind']=='reserve'
        flipped=node['flipped'];canonical=node['canonical']
        assert d.image(node['x'],flipped)==canonical['x']
        assert d.image(node['o'],flipped)==canonical['o']
        reply,child=family.canonical_advance(canonical,d.point(xp,flipped))
        actual_reply,actual=adopt(reply,child,flipped)
    assert actual_reply in d.BOARD-x-node['o']
    assert actual['x']==x and actual['o']==node['o']|{actual_reply}
    return actual_reply,actual
