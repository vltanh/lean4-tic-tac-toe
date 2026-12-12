"""Normalize complete candidate originals and exact finite reserves for replay.

This assembler is not a source proof. The fresh default verifier is mandatory.
"""
if not __debug__:
    raise RuntimeError('Assertions required.')
from array import array
from pathlib import Path
import argparse
import json
import sys
if __package__:
    from . import source as s
else:
    import source as s


def raw(value):return (json.dumps(value,sort_keys=True,separators=(',',':'))+'\n').encode()


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--ghost',type=int,choices=(63,123),required=True)
    ap.add_argument('--table',type=Path,required=True);ap.add_argument('--coverage',type=Path,required=True)
    ap.add_argument('--late',type=Path,action='append',default=[]);args=ap.parse_args()
    f=s.d.Frame(args.ghost);paths=[args.table,args.coverage,*args.late]
    pins={str(p.resolve()):s.meta(p) for p in paths}
    data=s.read(args.table);assert data['ghost']==args.ghost and data['before_o7']==sorted(f.before)
    rows=[s.normalize_row(f,r) for r in data['supports']];tokens=s.binary(args.coverage)
    late={}
    for p in args.late:
        obj=s.read(p)
        if obj.get('format')=='EARLY104-MAIN-H8-PURE-H9-RESERVES-V1':records=obj['roots'][str(args.ghost)]
        else:records=obj
        for index,record in s.indexed(records).items():
            s.validate_late(f,index,record)
            assert index not in late or late[index]==record;late[index]=record
    flags=f.classify()
    for index,token in enumerate(tokens):
        if flags[index]==1:
            assert index in s.d.WINS and token in (0,s.d.WIN);tokens[index]=s.d.WIN
        elif index in late:tokens[index]=0
        else:assert 1<=token<=len(rows),('Missing actual H8 policy',index)
    assert {i for i,t in enumerate(tokens) if not t}==set(late)
    used=sorted(set(tokens)-{0,s.d.WIN});mapping={old:new for new,old in enumerate(used,1)}
    kept=[rows[i-1] for i in used]
    values=array('I',(mapping[t] if t not in (0,s.d.WIN) else t for t in tokens))
    if sys.byteorder!='little':values.byteswap()
    normalized={'format':s.FORMAT,'ghost':args.ghost,'base_x5':sorted(f.base),'before_o7':sorted(f.before),
                'variables':list(f.variables),'degree':3,'total':s.d.TOTAL,'supports':kept}
    outputs={'source.json':raw(normalized),'source.coverage':values.tobytes(),
             'source_late.json':raw({str(i):v for i,v in sorted(late.items())})}
    assert {str(p.resolve()):s.meta(p) for p in paths}==pins
    root=s.folder(args.ghost);root.mkdir(parents=True,exist_ok=True)
    for name,content in outputs.items():
        path=root/name
        if path.exists():assert path.read_bytes()==content,'Existing normalized data differs.'
    for name,content in outputs.items():
        path=root/name
        if not path.exists():path.write_bytes(content)
    s.load(args.ghost)
    print(json.dumps({'candidate_data_normalized':True,'complete_source':False,'ghost':args.ghost,
                      'originals':len(kept),'direct':s.d.REQUIRED-len(late),'finite_books':len(late),
                      'fresh_default_gate_required':True,'inputs':pins,
                      'outputs':{name:s.meta(root/name) for name in outputs}},sort_keys=True))


if __name__=='__main__':main()
