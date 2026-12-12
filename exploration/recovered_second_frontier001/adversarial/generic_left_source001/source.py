"""Completed pure H8 replies from self-contained original masks only."""
if not __debug__: raise RuntimeError('Assertions required')
from pathlib import Path
import hashlib, json, struct, sys
if __package__:
    from . import domains as d, native
else:
    import domains as d, native

HERE,ROOT,CASE,BOARD,BASE,BEFORE=d.HERE,d.ROOT,d.CASE,d.BOARD,d.BASE,d.BEFORE
sys.path[:0]=[str(CASE),str(CASE/'strategy_extensions')]
from last4_early104_guards import runtime
proof,v,response=runtime.proof,runtime.proof.v,runtime.proof.response
assert set(map(frozenset,v.LINES))==set(d.LINES)
FORMAT='GENERIC-LEFT-ORIGINAL-MASKS-V1'
VERIFIED='GENERIC-LEFT-COMPLETE-PURE-SOURCE-V1'
MAGIC=b'D5POOL1\0'
RECORD=struct.Struct('<BB5I')
SHARD_SIZE=20000
CODE=('__init__.py','domains.py','source.py','native.py','rows.hpp','lookup.cpp','source_check.cpp','finalize.py','verify.py')

class MissingSourceContract(RuntimeError):pass

def encoded(value):return (json.dumps(value,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()

def meta(path):
    h=hashlib.sha256();size=0
    with Path(path).open('rb')as stream:
        for part in iter(lambda:stream.read(1<<20),b''):h.update(part);size+=len(part)
    return {'bytes':size,'sha256':h.hexdigest()}

def read(path):
    raw=Path(path).read_bytes();assert len(raw)<=16<<20
    def bad(value):raise ValueError('Nonfinite JSON value')
    return json.loads(raw,object_pairs_hook=v.unique_object,parse_constant=bad)

def folder(root=None):
    result=(Path(root)if root is not None else HERE/'complete').resolve()
    assert result.is_relative_to(ROOT)
    return result

def code_inputs():
    paths={HERE/n for n in CODE}|set(native.dependencies())
    paths|={Path(runtime.__file__),Path(proof.__file__),CASE/'last4_early104_guards/domains.py'}
    paths|={CASE/n for n in proof.SHARED}
    for p in tuple(paths):
        for parent in p.parents:
            if parent==ROOT:break
            if (parent/'__init__.py').is_file():paths.add(parent/'__init__.py')
    return {str(p.relative_to(ROOT)):meta(p)for p in sorted(paths)}

def input_pins(root=None):
    root=folder(root)
    return dict(sorted({**code_inputs(),**{str((root/n).relative_to(ROOT)):meta(root/n)for n in ('source.json','originals.bin')}}.items()))

def source_metadata(root=None):
    root=folder(root);data=read(root/'source.json')
    assert set(data)=={'format','base_x','before_o7','total','target','rows','pool'}
    assert data['format']==FORMAT and data['base_x']==sorted(BASE) and data['before_o7']==sorted(BEFORE)
    assert data['total']==d.TOTAL and data['target']==d.TARGET
    assert type(data['rows'])is int and 0<data['rows']<=5000000
    assert data['pool']=={'file':'originals.bin',**meta(root/'originals.bin')}
    assert data['pool']['bytes']==16+RECORD.size*data['rows']
    with (root/'originals.bin').open('rb')as stream:
        header=stream.read(16)
    assert header[:8]==MAGIC and struct.unpack('<Q',header[8:])[0]==data['rows']
    return data

def read_pool(path):
    raw=Path(path).read_bytes();assert 16<=len(raw)<=16+5000000*RECORD.size and raw[:8]==MAGIC
    count,=struct.unpack('<Q',raw[8:16]);assert 0<count<=5000000 and len(raw)==16+RECORD.size*count
    return raw,count

def normalize_record(record):
    assert len(record)==7
    q,axis,*masks=record
    assert type(q)is int and q in BOARD-BASE-BEFORE and type(axis)is int and axis in range(3)
    assert all(type(m)is int and 0<=m<1<<25 for m in masks)
    final=BEFORE|{q};assert not d.won(final)
    local=set()
    for p in BOARD:
        pos=v.ORIENTED[axis][p]
        if masks[pos%5]>>(pos//5)&1:local.add(p)
    assert not local&(BASE|final)
    return q,axis,tuple(masks)

def shard_ranges(rows):return [(i,min(rows,i+SHARD_SIZE))for i in range(0,rows,SHARD_SIZE)]

def completed_receipt(root=None):
    root=folder(root);path=root/'verified.json'
    if not path.is_file():raise MissingSourceContract('The complete generic-left cold source receipt is missing')
    report=read(path);data=source_metadata(root)
    assert report['format']==VERIFIED and report['complete_source']is True
    assert report['geometry']==d.geometry() and report['rows']==data['rows']
    assert report['max_reply_remaining']==0 and report['safe_positions']==d.TARGET
    for key in ('fresh_all_original_local_games','fresh_union_from_empty','native_geometry_matches_python',
                'runtime_restored_after_normal_and_nested_exception','loaded_python_inputs_bound',
                'no_virtual_OWIN','full_board_DRAW_tested'):
        assert report[key]is True
    assert report['local_shards']==[{'start':a,'end':b,'rows':b-a}for a,b in shard_ranges(data['rows'])]
    assert report['native']['rows']==data['rows'] and report['native']['covered']==d.TARGET and report['native']['target']==d.TARGET
    assert report['excluded_win_rejections']==1164 and report['excluded_double_four_rejections']==18
    assert report['forced_lookup_count']>0 and report['quiet_fork_lookup_count']==16
    assert len(report['fullplays'])==4 and all(p['result']=='DRAW' and p['final_X']==63 and p['final_O']==62 for p in report['fullplays'])
    assert report['virtual_O_win_continuations']>0
    assert report['proof_inputs']==input_pins(root)
    return report

def proof_inputs(root=None):
    root=folder(root);completed_receipt(root)
    return {**input_pins(root),str((root/'verified.json').relative_to(ROOT)):meta(root/'verified.json')}

def flat(cert):
    assert isinstance(cert,list)and len(cert)==2
    axis,masks=cert
    assert type(axis)is int and axis in range(3)and isinstance(masks,list)and len(masks)==5
    assert all(type(m)is int and 0<=m<1<<25 for m in masks)

def pure(x,o,cert):
    flat(cert)
    return {'mode':'pure','remaining':0,'x':sorted(x),'o':sorted(o),'certificate':[cert[0],list(cert[1])]}

def pure_step(node,xp):
    assert set(node)=={'mode','remaining','x','o','certificate'} and node['mode']=='pure' and node['remaining']==0
    x,o=d.cells(node['x']),d.cells(node['o']);assert len(x)==len(o) and not x&o and not d.won(x)
    flat(node['certificate']);assert type(xp)is int and xp in BOARD-x-o
    xx=x|{xp};assert not d.won(xx)
    q,cert=response.defensive_response(xx,o,xp,node['certificate'])
    if q is None:
        assert cert=='DRAW' and xx|o==BOARD and len(xx)==63 and len(o)==62
        return None,{'mode':'DRAW','remaining':0,'x':sorted(xx),'o':sorted(o)}
    assert type(q)is int and q in BOARD-xx-o
    forced=d.holes(xx,o);assert len(forced)<=1 and (not forced or forced=={q})
    return q,pure(xx,o|{q},cert)

class _SourceBoundFamily:
    """Unreceipted input is private to the independent cold verifier."""
    def __init__(self,root=None):
        self.root=folder(root);self.data=source_metadata(self.root)
        self._pins=input_pins(self.root);self._lookup=native.Lookup(self.root/'originals.bin')
        assert self._lookup.rows==self.data['rows'];self.pin_check()
    def close(self):
        if getattr(self,'_lookup',None)is not None:self._lookup.close()
    def __del__(self):self.close()
    def proof_inputs(self):return dict(self._pins)
    def pin_check(self):assert all(meta(ROOT/n)==pin for n,pin in self._pins.items())
    def reply(self,x8):
        x=d.position(x8);_,q,cert=self._lookup.find(x)
        assert q in BOARD-x-BEFORE
        forced=d.holes(x);assert not forced or forced=={q}
        v.check_cert(set(x),set(BEFORE|{q}),cert)
        return q,pure(x,BEFORE|{q},cert)
    def step(self,node,xp):return pure_step(node,xp)

class Family(_SourceBoundFamily):
    def __init__(self,root=None):
        self.receipt=completed_receipt(root)
        super().__init__(root)
        self._pins[str((self.root/'verified.json').relative_to(ROOT))]=meta(self.root/'verified.json')
        assert self._pins==proof_inputs(self.root);self.pin_check()
