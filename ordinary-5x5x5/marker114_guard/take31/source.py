"""Complete take31 source reader: pure O7 or one complete pure O8 book."""
if not __debug__:raise RuntimeError('Assertions required')
from array import array
import copy,hashlib,json,sys
if __package__:
 from .domains import HERE,ROOT,CASE,BASE,BEFORE,BOARD,VARIABLES,PAIRS,decode,index_of,holes,proof
else:
 from domains import HERE,ROOT,CASE,BASE,BEFORE,BOARD,VARIABLES,PAIRS,decode,index_of,holes,proof

def meta(path):
 raw=path.read_bytes();return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}

def read(path):
 raw=path.read_bytes();assert len(raw)<=16<<20
 def reject(_):raise ValueError('Nonfinite JSON')
 return json.loads(raw,object_pairs_hook=proof.v.unique_object,parse_constant=reject)

def proof_inputs():
 paths=[HERE/n for n in ('__init__.py','domains.py','source.py','verify.py','source.json','source.coverage','source_late.json')]
 paths += [CASE/'early81_guard/proof.py']+[CASE/n for n in proof.SHARED]
 return {str(p.relative_to(ROOT)):meta(p) for p in sorted(set(paths))}

def flat(cert):
 assert isinstance(cert,list) and len(cert)==2
 axis,masks=cert;assert type(axis)is int and axis in range(3)
 assert isinstance(masks,list) and len(masks)==5
 assert all(type(m)is int and 0<=m<1<<25 for m in masks)

def validate_book(record,index):
 assert isinstance(record,dict) and set(record)=={'reply','node'}
 x=decode(index);q=record['reply'];assert type(q)is int and q in BOARD-x-BEFORE
 hs=holes(x)
 if hs:assert hs=={q}
 o=BEFORE|{q};node=record['node']
 assert isinstance(node,dict) and set(node)=={'x','o','book','unknown'} and node['unknown']==[]
 assert node['x']==sorted(x) and node['o']==sorted(o)
 book=proof.v.indexed_book(node['book']);assert set(book)==BOARD-x-o and len(book)==111
 for xp,entry in book.items():
  assert isinstance(entry,list) and len(entry)==2
  yp,cert=entry;assert type(yp)is int and yp in BOARD-x-o-{xp};flat(cert)
 return q,node

def load():
 table=read(HERE/'source.json')
 assert set(table)=={'format','base_x','base_o','degree','variables','total','supports'}
 assert table['format']=='RECOVERED-FIBER114-TAKE31-MIXED-V1'
 assert table['base_x']==sorted(BASE) and table['base_o']==sorted(BEFORE)
 assert table['degree']==2 and table['variables']==list(VARIABLES) and table['total']==6441
 rows=table['supports'];assert isinstance(rows,list)
 for row in rows:
  assert isinstance(row,list) and len(row)==3
  o=proof.v.cells(row[0]);assert BEFORE<o and len(o)==7 and not o&BASE;flat(row[1:])
 cov=array('I');cov.frombytes((HERE/'source.coverage').read_bytes());assert cov.itemsize==4 and len(cov)==6441
 if sys.byteorder!='little':cov.byteswap()
 assert all(0<=t<=len(rows) for t in cov)
 assert set(cov)-{0}==set(range(1,len(rows)+1))
 late=proof.v.indexed_book(read(HERE/'source_late.json'))
 assert set(late)=={i for i,t in enumerate(cov) if not t}
 for i,record in late.items():validate_book(record,i)
 return table,cov,late

def reply_from(table,cov,late,x7):
 x=frozenset(x7);index=index_of(x);assert not proof.v.won(x)
 token=cov[index]
 if token:
  oo,axis,masks=table['supports'][token-1];o=frozenset(oo);q,=o-BEFORE
  assert q in BOARD-x-BEFORE
  hs=holes(x)
  if hs:assert hs=={q}
  return q,{'mode':'pure','x':sorted(x),'o':sorted(o),'certificate':[axis,list(masks)]}
 q,node=validate_book(late[index],index)
 return q,{'mode':'book','x':sorted(x),'o':sorted(BEFORE|{q}),'node':copy.deepcopy(node)}

class Family:
 def __init__(self):
  receipt=read(HERE/'verified.json')
  assert receipt['format']=='RECOVERED-FIBER114-TAKE31-VERIFIED-V1'
  assert receipt['complete'] is True and receipt['source_positions']==6441
  assert receipt['fresh_every_terminal_matching'] is True and receipt['fresh_all_local_games'] is True
  assert receipt['proof_inputs']==proof_inputs()
  self.table,self.coverage,self.late=load()
 def reply(self,x7):return reply_from(self.table,self.coverage,self.late,x7)
