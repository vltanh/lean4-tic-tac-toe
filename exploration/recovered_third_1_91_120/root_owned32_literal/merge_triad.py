"""Freshly check all finite triad entries against the discovered original supports."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
import json
import time
import engine
from pilot import X5,O4,BOARD
HERE=Path(__file__).resolve().parent
R=frozenset((43,81,100))

def main():
    out=HERE/'expanded002';assert not out.exists();out.mkdir();started=time.monotonic()
    sources=[]
    for marker in sorted(R):
        path=HERE/f'triad{marker}/positives.jsonl';assert path.is_file()
        rows=[json.loads(line) for line in path.read_text().splitlines() if line]
        
        for repair in ('repair000','repair001'):
            rp=HERE/repair/'report.json'
            extra=json.loads(rp.read_text())['entries']
            rows.extend(row for row in extra if row['marker']==marker)
        sources.append((marker,path,rows))
    inputs={str(p.relative_to(engine.ROOT)):engine.meta(p) for p in [Path(__file__),HERE/'engine.py',HERE/'pilot.py',*[p for _,p,_ in sources],HERE/'repair000/report.json',HERE/'repair001/report.json']}
    catalog={};counts={};missing={}
    with engine.limits(),engine.source_runtime():
        for marker,path,rows in sources:
            base=X5|{marker};o=O4|{24}|(R-{marker});targets=BOARD-base-o
            assert len(targets)==112
            originals={json.dumps(row['certificate'],separators=(',',':')):row for row in rows}
            saved=[]
            for row in originals.values():
                assert row['xp'] in targets and row['x7']==sorted(base|{row['xp']}) and row['o7']==sorted(o)
                cert=row['certificate'];engine.check_certificate(base|{row['xp']},o,cert)
                local,cross=engine.v.local_setup(frozenset(o),cert[0],tuple(cert[1]));assert not local&(base|o)
                saved.append((cert,local,cross))
            entries={}
            for xp in sorted(targets):
                for cert,local,cross in saved:
                    if xp in local:continue
                    if engine.v.covers_twice(cross,BOARD-base-{xp}-o-local):
                        engine.check_certificate(base|{xp},o,cert)
                        entries[str(xp)]=cert;break
            catalog[str(marker)]={'base_x6':sorted(base),'o7':sorted(o),'entries':entries}
            counts[str(marker)]={'originals':len(originals),'covered':len(entries),'targets':112}
            missing[str(marker)]=sorted(targets-set(map(int,entries)))
            print(json.dumps({'marker':marker,**counts[str(marker)],'missing':missing[str(marker)]}),flush=True)
    assert all(engine.meta(engine.ROOT/n)==pin for n,pin in inputs.items())
    engine.atomic_json(out/'catalog.json',catalog)
    engine.atomic_json(out/'report.json',{'format':'OWN32-EXPANDED-TRIAD-CANDIDATES-V1','candidate_only':True,'complete_source':False,'counts':counts,'missing':missing,'fresh_original_games_and_all_actual_matchings':True,'proof_inputs':inputs,'seconds':time.monotonic()-started})

if __name__=='__main__':main()
