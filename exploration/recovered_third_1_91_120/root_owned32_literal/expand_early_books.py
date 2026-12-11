"""Fresh exact-board shadow checks for the two adaptive tail domains."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
import json
import time
import engine
from pilot import BOARD
HERE=Path(__file__).resolve().parent

def main():
    out=HERE/'early_books_expanded001';assert not out.exists();out.mkdir();started=time.monotonic()
    paths=[HERE/'early100_book17_001/report.json',HERE/'early100_book121_001/report.json',HERE/'early100_book121_alt104_001/report.json']
    pins={str(p.relative_to(engine.ROOT)):engine.meta(p) for p in [Path(__file__),HERE/'engine.py',HERE/'pilot.py',*paths]}
    catalog={};counts={};missing={}
    with engine.limits(),engine.source_runtime():
        for path in paths:
            r=json.loads(path.read_text());kind=str(r['early100_cell'])+':'+str(r['reply_o7']);base=frozenset(r['base_x7']);o=frozenset(r['before_o7']);targets=set(r['targets']);originals={}
            for row in r['entries']:
                assert row['target'] in targets and row['x8']==sorted(base|{row['target']}) and row['before_o7']==sorted(o)
                assert row['reply'] in BOARD-base-o-{row['target']}
                originals[(row['reply'],json.dumps(row['certificate'],separators=(',',':')))]=row
            saved=[]
            for row in originals.values():
                q=row['reply'];cert=row['certificate'];oo=o|{q}
                engine.check_certificate(base|{row['target']},oo,cert)
                local,cross=engine.v.local_setup(oo,cert[0],tuple(cert[1]));assert not local&(base|oo)
                saved.append((q,cert,local,cross))
            entries={}
            for xp in sorted(targets):
                for q,cert,local,cross in saved:
                    if xp==q or xp in local:continue
                    if engine.v.covers_twice(cross,BOARD-base-{xp}-o-{q}-local):
                        engine.check_certificate(base|{xp},o|{q},cert)
                        entries[str(xp)]={'reply':q,'certificate':cert};break
            catalog[kind]={'base_x':sorted(base),'before_o':sorted(o),'entries':entries}
            missing[kind]=sorted(targets-set(map(int,entries)));counts[kind]={'covered':len(entries),'targets':len(targets),'originals':len(originals)}
            print(json.dumps({'kind':kind,**counts[kind],'missing':missing[kind]}),flush=True)
    assert all(engine.meta(engine.ROOT/n)==pin for n,pin in pins.items())
    engine.atomic_json(out/'catalog.json',catalog)
    engine.atomic_json(out/'report.json',{'format':'OWN32-EXPANDED-TAIL-CANDIDATES-V1','candidate_only':True,'complete_source':False,'counts':counts,'missing':missing,'fresh_original_local_games_and_actual_matchings':True,'proof_inputs':pins,'seconds':time.monotonic()-started})

if __name__=='__main__':main()
