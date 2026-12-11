"""Discovery uses an isolated Finder; only public exact checks accept positives."""
if not __debug__:
    raise RuntimeError('Assertions required')
import importlib.util,sys
import domains as d
spec=importlib.util.spec_from_file_location('fiber_h9_candidate_engine',d.ENGINE_HOME/'engine.py')
engine=importlib.util.module_from_spec(spec);spec.loader.exec_module(engine)
sys.path[:0]=[str(d.CASE),str(d.CASE/'strategy_extensions')]
from early81_guard import proof
def proof_paths():
    return [d.CASE/'early81_guard/proof.py']+[d.CASE/p for p in proof.SHARED]
def engine_paths():
    return [d.ENGINE_HOME/'engine.py',d.ENGINE_HOME/'native_finder.cpp']
