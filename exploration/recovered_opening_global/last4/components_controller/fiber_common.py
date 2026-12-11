"""Pinned candidate engine; only public actual checking admits new originals."""
if not __debug__:
    raise RuntimeError("Assertions required.")
import importlib.util
import sys
from pathlib import Path
import fiber_domains as d

HERE = d.HERE
encoded = d.encoded
ENGINE_HOME = HERE/"engine"
spec = importlib.util.spec_from_file_location("last4_fiber_hall_engine", ENGINE_HOME/"engine.py")
engine = importlib.util.module_from_spec(spec)
spec.loader.exec_module(engine)
sys.path[:0] = [str(d.CASE), str(d.CASE/"strategy_extensions")]
from early81_guard import proof


def engine_paths():
    return [ENGINE_HOME/"engine.py", ENGINE_HOME/"native_finder.cpp"]


def proof_paths():
    return [d.CASE/"early81_guard/proof.py"]+[d.CASE/name for name in proof.SHARED]
