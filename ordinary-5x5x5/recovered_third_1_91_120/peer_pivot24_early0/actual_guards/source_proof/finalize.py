"""Normalize exact untrusted candidate literals; no proof receipt is created."""
if not __debug__:raise RuntimeError('Assertions required')
import argparse
from pathlib import Path
if __package__:from . import source as s
else:import source as s
def run(path,root):
    path=path.resolve();root=s.folder(root);assert not root.exists()
    before=s.meta(path);raw=s.read(path);specs=s.d.specs()
    assert raw['candidate_only'] is True and raw['complete_source'] is False
    assert raw['covered']==119 and raw['total']==119 and raw['missing']==[]
    assert set(raw['entries'])==set(specs)
    entries={}
    for name,(x,o,kind) in specs.items():
        item=raw['entries'][name]
        assert item['x']==sorted(x) and item['before']==sorted(o)
        assert type(item['reply']) is int and item['reply'] in s.BOARD-x-o
        s.flat(item['certificate'])
        entries[name]={key:item[key] for key in ('x','before','reply','certificate')}
    assert s.meta(path)==before
    s.atomic(root/'source.json',{'format':s.FORMAT,'entries':entries})
    s.load(root)
    s.atomic(root/'provenance.json',{'candidate_only':True,'complete_source':False,
             'input':{str(path.relative_to(s.ROOT)):before},'source':s.meta(root/'source.json')})
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--candidate',type=Path,required=True)
    p.add_argument('--root',type=Path);a=p.parse_args();run(a.candidate,a.root)
