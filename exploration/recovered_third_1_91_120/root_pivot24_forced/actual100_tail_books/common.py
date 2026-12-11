"""Private discovery dependencies; the final cold source gate imports none."""
import sys
import domains as d
sys.path.insert(0,str(d.HERE/'engine'))
import engine
encoded=d.s.encoded
