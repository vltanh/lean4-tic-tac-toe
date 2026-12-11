"""Fresh alternate O replies for the eight residual adaptive tails."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
import json
import time
import engine
from pilot import MASKS,choices,append
HERE=Path(__file__).resolve().parent

def main():
    out=HERE/'tail_repairs001';assert not out.exists();out.mkdir()
    rp=HERE/'tails_expanded001/report.json';cp=HERE/'tails_expanded001/catalog.json';r=json.loads(rp.read_text());catalog=json.loads(cp.read_text());masks=json.loads(MASKS.read_text())['masks']
    for family in catalog.values():
        for entry in family['entries'].values():masks.extend(entry['certificate'][1])
    pins={str(p.relative_to(engine.ROOT)):engine.meta(p) for p in (Path(__file__),HERE/'engine.py',HERE/'pilot.py',HERE/'native_finder.cpp',MASKS,rp,cp)}
    started=time.monotonic();entries=[];attempts=[]
    with engine.limits(),engine.source_runtime():
        with engine.Finder(masks,seed=1409,local_calls=4000000,options=1024) as finder:
            for kind in ('early100','book81'):
                base=frozenset(catalog[kind]['base_x']);o=frozenset(catalog[kind]['before_o'])
                for xp in r['missing'][kind]:
                    x=base|{xp};solved=False
                    for q in choices(x,o)[:12]:
                        if time.monotonic()-started>=165:break
                        cert=finder.fixed(x,o|{q},seconds=1.5,growth=48,nodes=1000000,axes=(0,1,2),check=True)
                        row={'kind':kind,'target':xp,'reply':q,'result':'POSITIVE' if cert else 'UNKNOWN','statistics':finder.statistics};attempts.append(row);append(out/'attempts.jsonl',row)
                        if cert is not None:
                            row={'kind':kind,'target':xp,'x':sorted(x),'before_o':sorted(o),'reply':q,'certificate':cert,'fresh_public_actual_check':True};entries.append(row);append(out/'positives.jsonl',row);solved=True;break
                    print(json.dumps({'kind':kind,'target':xp,'positive':solved,'positives':len(entries),'targets':8}),flush=True)
                    if time.monotonic()-started>=165:break
    assert all(engine.meta(engine.ROOT/n)==pin for n,pin in pins.items())
    engine.atomic_json(out/'report.json',{'format':'OWN32-TAIL-REPAIR-CANDIDATES-V1','candidate_only':True,'complete_source':False,'entries':entries,'attempts':attempts,'bounded_misses_mean':'UNKNOWN','proof_inputs':pins,'seconds':time.monotonic()-started})

if __name__=='__main__':main()
