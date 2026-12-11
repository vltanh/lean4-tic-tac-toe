"""Pinned candidate engine boundary; acceptance always uses public exact primitives."""
if not __debug__:
    raise RuntimeError("Assertions required")
import importlib.util,sys
from pathlib import Path
import domains as d
ENGINE_HOME=d.ROOT/"exploration/recovered_last4_quiet/hall_engine"
spec=importlib.util.spec_from_file_location("forced112_hall_engine",ENGINE_HOME/"engine.py")
engine=importlib.util.module_from_spec(spec)
spec.loader.exec_module(engine)
sys.path[:0]=[str(d.CASE),str(d.CASE/"strategy_extensions")]
from early81_guard import proof
def proof_paths():
    return [d.CASE/"early81_guard/proof.py"]+[d.CASE/name for name in proof.SHARED]
def engine_paths():
    return [ENGINE_HOME/"engine.py",ENGINE_HOME/"native_finder.cpp"]
