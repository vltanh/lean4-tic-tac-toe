"""Exact source reader; all 6,216 actual O8 replies need a complete receipt."""
if not __debug__:raise RuntimeError('Assertions required')
from array import array
import hashlib,json,sys
if __package__:
    from .domains import HERE,ROOT,CASE,BLOCK,BASE,BEFORE,BOARD,VARIABLES,TOTAL,decode,index_of,holes,proof
else:
    from domains import HERE,ROOT,CASE,BLOCK,BASE,BEFORE,BOARD,VARIABLES,TOTAL,decode,index_of,holes,proof
FORMAT='BROAD-OWNS31-FORCED-FLAT-V1'
VERIFIED='BROAD-OWNS31-FORCED-VERIFIED-V1'
def meta(path):
    b=path.read_bytes();return {'bytes':len(b),'sha256':hashlib.sha256(b).hexdigest()}
def read(path):
    def reject(_):raise ValueError('Nonfinite JSON')
    b=path.read_bytes();assert len(b)<16<<20
    return json.loads(b,object_pairs_hook=proof.v.unique_object,parse_constant=reject)
def proof_inputs():
    paths=[HERE/n for n in ('__init__.py','domains.py','source.py','verify.py','source.json','source.coverage')]
    paths += [CASE/'early81_guard/proof.py']+[CASE/n for n in proof.SHARED]
    return {str(p.relative_to(ROOT)):meta(p) for p in sorted(set(paths))}
def load():
    d=read(HERE/'source.json')
    assert set(d)=={'format','block','base_x','before_o','degree','variables','total','supports'}
    assert d['format']==FORMAT and d['block']==BLOCK
    assert d['base_x']==sorted(BASE) and d['before_o']==sorted(BEFORE)
    assert d['degree']==2 and d['variables']==list(VARIABLES) and d['total']==TOTAL
    rows=d['supports'];assert isinstance(rows,list) and rows
    for row in rows:
        assert isinstance(row,list) and len(row)==3
        raw,axis,masks=row;o=proof.v.cells(raw)
        assert BEFORE<o and len(o)==8 and not o&BASE
        assert type(axis)is int and axis in range(3)
        assert isinstance(masks,list) and len(masks)==5
        assert all(type(m)is int and 0<=m<1<<25 for m in masks)
    tokens=array('I');tokens.frombytes((HERE/'source.coverage').read_bytes())
    assert tokens.itemsize==4 and len(tokens)==TOTAL
    if sys.byteorder!='little':tokens.byteswap()
    assert all(0<t<=len(rows) for t in tokens) and set(tokens)==set(range(1,len(rows)+1))
    return d,tokens
def reply_from(table,tokens,x8):
    x=frozenset(x8);i=index_of(x);o,axis,masks=table['supports'][tokens[i]-1];o=frozenset(o)
    q,=o-BEFORE;assert q in BOARD-x-BEFORE and not proof.v.won(x)
    hs=holes(x)
    if hs:assert hs=={q}
    return q,{'mode':'pure','x':sorted(x),'o':sorted(o),'certificate':[axis,list(masks)]}
class Family:
    def __init__(self):
        r=read(HERE/'verified.json')
        assert r['format']==VERIFIED and r['complete'] is True and r['block']==BLOCK
        assert r['source_positions']==TOTAL and r['maximum_source_round']==8
        assert r['fresh_all_local_games'] is True and r['fresh_every_terminal_matching'] is True
        assert r['proof_inputs']==proof_inputs()
        self.table,self.tokens=load()
    def reply(self,x8):return reply_from(self.table,self.tokens,x8)
