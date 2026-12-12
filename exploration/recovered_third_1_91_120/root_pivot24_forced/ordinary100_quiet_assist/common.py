"""Private candidate-only imports."""
import sys
from pathlib import Path
import domains as d
sys.path.insert(0,str(Path(__file__).resolve().parent/'engine'))
import engine
encoded=d.s.encoded

