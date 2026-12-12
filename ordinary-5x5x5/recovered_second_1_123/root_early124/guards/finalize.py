"""Normalize the exact48 candidate guards without issuing a source receipt."""
if not __debug__:raise RuntimeError('Assertions required.')
from argparse import ArgumentParser
from pathlib import Path
import json
if __package__:from . import source as s
else:import source as s


def run(candidate,root=None):
    root=s.folder(root); raw=s.read(Path(candidate)); tasks=s.d.census()['entries']
    assert raw['candidate_only']is True and raw['missing']==[] and len(raw['entries'])==48
    proposals={s.d.key(row['x'],row['before_o']):row for row in raw['entries']}
    assert len(proposals)==48
    rows=[]
    for task in tasks:
        row=proposals[s.d.key(task['x'],task['before'])]
        assert row['x7']==task['x7'] and row['hole']==task['hole']
        x,o=s.cells(row['x']),s.cells(row['before_o']);q=row['reply'];cert=row['certificate']
        assert type(q)is int and q in s.BOARD-x-o and not s.v.won(x)
        assert not s.d.holes(x,o)or s.d.holes(x,o)=={q}
        assert isinstance(cert,list)and len(cert)==2 and type(cert[0])is int and cert[0]in(0,1,2)
        assert isinstance(cert[1],list)and len(cert[1])==5 and all(type(h)is int and 0<=h<1<<25 for h in cert[1])
        rows.append({'index':task['index'],'x':task['x'],'before':task['before'],'reply':q,'certificate':cert})
    target=root/'source.json'
    assert not target.exists(),'Refusing to replace a normalized source input.'
    s.atomic(target,{'format':s.FORMAT,'entries':rows})
    s.load(root)
    print(json.dumps({'candidate_positions':48,'source':str(target),'pin':s.d.meta(target),
                      'complete_source_claim':False}),flush=True)


if __name__=='__main__':
    parser=ArgumentParser(description=__doc__)
    parser.add_argument('candidate',type=Path)
    parser.add_argument('--root',type=Path)
    args=parser.parse_args();run(args.candidate,args.root)
