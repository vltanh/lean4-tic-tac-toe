"""All nonwinning broad owns31 X7 entries: pure O7 or one pure O8 response."""
if not __debug__:raise RuntimeError('Assertions required')
from array import array
from pathlib import Path
import copy,hashlib,json,sys
HERE=Path(__file__).resolve().parent
if not __package__:
    sys.path.insert(0,str(HERE.parent.parent));__package__=HERE.parent.name+'.'+HERE.name
from .domains import ROOT,CASE,BASE,BEFORE,BOARD,VARIABLES,TOTAL,REQUIRED,EXCLUDED,decode,index_of,holes,proof
from ..owns31_forced121 import source as forced121
from ..owns31_forced61 import source as forced61
FORCED={61:forced61,121:forced121}
FORMAT='BROAD-OWNS31-MIXED-SOURCE-V1';VERIFIED='BROAD-OWNS31-VERIFIED-V1'
def meta(path):
    b=path.read_bytes();return {'bytes':len(b),'sha256':hashlib.sha256(b).hexdigest()}
def read(path):
    def reject(_):raise ValueError('Nonfinite JSON')
    b=path.read_bytes();assert len(b)<32<<20
    return json.loads(b,object_pairs_hook=proof.v.unique_object,parse_constant=reject)
def proof_inputs():
    paths=[HERE/n for n in ('__init__.py','domains.py','source.py','controller.py','actual.py','verify.py','source.json','source.coverage','source_late.json')]
    result={str(p.relative_to(ROOT)):meta(p) for p in paths}
    for source in FORCED.values():
        result.update(source.proof_inputs());p=source.HERE/'verified.json';result[str(p.relative_to(ROOT))]=meta(p)
    return dict(sorted(result.items()))
def flat(cert):
    assert isinstance(cert,list) and len(cert)==2
    axis,masks=cert;assert type(axis)is int and axis in range(3)
    assert isinstance(masks,list) and len(masks)==5
    assert all(type(m)is int and 0<=m<1<<25 for m in masks)
def validate_record(i,record):
    x=decode(i);q=record['reply'];assert type(q)is int and q in BOARD-x-BEFORE
    hs=holes(x)
    if hs:assert hs=={q}
    if record['kind']=='forced':
        assert set(record)=={'kind','reply'} and q in FORCED and hs=={q}
        source=FORCED[q];assert source.BASE<=x and source.BEFORE==BEFORE|{q}
        return
    assert set(record)=={'kind','reply','node'} and record['kind']=='book' and not hs
    node=record['node'];assert set(node)=={'x','o','book','unknown'} and node['unknown']==[]
    o=BEFORE|{q};assert node['x']==sorted(x) and node['o']==sorted(o)
    book=proof.v.indexed_book(node['book']);assert set(book)==BOARD-x-o and len(book)==111
    for xp,entry in book.items():
        assert isinstance(entry,list) and len(entry)==2
        yp,cert=entry;assert type(yp)is int and yp in BOARD-x-o-{xp};flat(cert)
def load():
    data=read(HERE/'source.json')
    assert set(data)=={'format','base_x','before_o','degree','variables','total','required','excluded','supports'}
    assert data['format']==FORMAT and data['base_x']==sorted(BASE) and data['before_o']==sorted(BEFORE)
    assert data['degree']==2 and data['variables']==list(VARIABLES) and data['total']==TOTAL
    assert data['required']==len(REQUIRED) and data['excluded']==sorted(EXCLUDED)
    rows=data['supports'];assert isinstance(rows,list) and rows
    for row in rows:
        assert isinstance(row,list) and len(row)==3
        o=proof.v.cells(row[0]);assert BEFORE<o and len(o)==7 and not o&BASE;flat(row[1:])
    cov=array('I');cov.frombytes((HERE/'source.coverage').read_bytes());assert cov.itemsize==4 and len(cov)==TOTAL
    if sys.byteorder!='little':cov.byteswap()
    assert all(0<=t<=len(rows) for t in cov) and all(not cov[i] for i in EXCLUDED)
    assert set(cov)-{0}==set(range(1,len(rows)+1))
    late=proof.v.indexed_book(read(HERE/'source_late.json'))
    assert set(late)=={i for i in REQUIRED if not cov[i]}
    for i,record in late.items():validate_record(i,record)
    return data,cov,late
def completed_receipt():
    r=read(HERE/'verified.json')
    assert r['format']==VERIFIED and r['complete'] is True and r['source_positions']==6440
    assert r['maximum_source_round']==8 and r['fresh_all_local_games'] is True
    assert r['fresh_every_terminal_matching'] is True and r['complete_actual_controller_gate'] is True
    assert r['proof_inputs']==proof_inputs()
    return r
class _SourceFamily:
    def __init__(self):
        self.inputs=proof_inputs();self.table,self.coverage,self.late=load()
        self.forced={h:source.Family() for h,source in FORCED.items()}
    def pin_check(self):assert proof_inputs()==self.inputs
    def reply(self,x7):
        x=frozenset(x7);i=index_of(x);assert i in REQUIRED and not proof.v.won(x)
        token=self.coverage[i]
        if token:
            raw,axis,masks=self.table['supports'][token-1];o=frozenset(raw);q,=o-BEFORE
            assert q in BOARD-x-BEFORE
            hs=holes(x)
            if hs:assert hs=={q}
            return q,{'mode':'pure','x':sorted(x),'o':sorted(o),'certificate':[axis,list(masks)]}
        record=self.late[i];validate_record(i,record);q=record['reply'];o=BEFORE|{q}
        if record['kind']=='book':node=copy.deepcopy(record['node'])
        else:
            book={}
            for xp in sorted(BOARD-x-o):
                yp,child=self.forced[q].reply(x|{xp})
                assert child['mode']=='pure' and child['x']==sorted(x|{xp}) and child['o']==sorted(o|{yp})
                assert yp in BOARD-x-o-{xp};book[str(xp)]=[yp,child['certificate']]
            node={'x':sorted(x),'o':sorted(o),'book':book,'unknown':[]}
        return q,{'mode':'book','x':sorted(x),'o':sorted(o),'node':node}
class Family(_SourceFamily):
    def __init__(self):completed_receipt();super().__init__()
