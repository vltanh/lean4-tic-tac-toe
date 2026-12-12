"""Candidate frame adapter; independent cold proof is separate."""
import importlib.util,sys
from pathlib import Path
HERE=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('_early91_recovery_geometry',HERE.parent/'source_proof/domains.py')
g=importlib.util.module_from_spec(spec);sys.modules[spec.name]=g;spec.loader.exec_module(g)
ROOT,CASE,BOARD,LINES=g.ROOT,g.CASE,g.BOARD,g.LINES
def select(name):
    global FRAME,BASE,BEFORE,VARIABLES,TOTAL
    FRAME=g.Frame(name);BASE,BEFORE,VARIABLES,TOTAL=FRAME.base,FRAME.before,FRAME.variables,FRAME.total
def frame():return FRAME.record()
def decode(i):return FRAME.decode(i)
def index_of(x):return FRAME.index_of(x)
def status(x):
    kind,holes=g.classify(x,BEFORE)
    return {'kind':('quiet','X_win','four','fork')[kind],'holes':sorted(holes)}
def replies(x,preferred=(41,83,104,4,81,119,109,120,121,51,53,61,71,73)):
    x=g.cells(x);s=status(x);assert s['kind']!='X_win'
    if s['holes']:return s['holes']
    rank={p:i for i,p in enumerate(preferred)}
    return sorted(BOARD-x-BEFORE,key=lambda p:(rank.get(p,100),p))
select('main24')
