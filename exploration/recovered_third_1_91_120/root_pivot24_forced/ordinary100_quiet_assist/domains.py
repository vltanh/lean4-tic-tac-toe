"""Exact single quiet H7 obligation; all discovery outcomes remain candidates."""
if not __debug__:raise RuntimeError('Assertions required')
from pathlib import Path
from itertools import combinations
import sys
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if(p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
sys.path.insert(0,str(ROOT))
from exploration.recovered_third_1_91_120.peer_pivot24_early0.early100_ordinary.source_proof import source as s
CASE,BOARD,LINES=s.CASE,s.BOARD,s.d.LINES
INDEX=170
X=frozenset((0,1,19,20,91,100,120));BEFORE=frozenset((24,31,33,62,81,124))
FRAME=s.d.Frame('early100');assert FRAME.decode(INDEX)==X and FRAME.before==BEFORE
SNAPSHOT=HERE.parents[1]/'peer_pivot24_early0/early100_ordinary/tail001/snapshots/pass003'
meta,read=s.meta,s.read
def status(x,o):
    state=s.d.status(x,o)
    return {'win':state['kind']=='X_win','holes':state['holes'],'fork':state['kind']=='fork'}
def seed():
    manifest=read(SNAPSHOT/'manifest.json')
    assert manifest['candidate_only']is True and manifest['complete_source']is False
    for name,pin in manifest['files'].items():assert Path(name).name==name and meta(SNAPSHOT/name)==pin
    table=read(SNAPSHOT/'table.json');assert table['candidate_only']is True and table['complete_source']is False
    assert table['frame']==FRAME.record()
    rows=[s.normalize_row(FRAME,row)for row in table['supports']]
    tokens=s.binary(SNAPSHOT/'table.coverage',FRAME.total)
    assert not tokens[INDEX] and sum(bool(t)for t in tokens)==6431
    assert all(0<=t<=len(rows)for t in tokens)
    return rows,tokens

