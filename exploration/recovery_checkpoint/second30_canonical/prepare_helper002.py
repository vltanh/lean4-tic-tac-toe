"""Correct the inventory format label in a separate helper revision."""
from pathlib import Path

HERE = Path(__file__).resolve().parent
source = (HERE/'prepare_helper001.py').read_text()
changes = [("OUT = HERE / 'replay001'", "OUT = HERE / 'replay002'"),
           ("SECOND30-SECOND94-COMPLETED-INVENTORY-TRANSPORT-V1", "SECOND30-94-COMPLETED-INVENTORY-TRANSPORT-V1")]
for old,new in changes:
    assert source.count(old) == 1
    source = source.replace(old,new)
exec(compile(source,str(HERE/'prepare_helper001.py'),'exec'),
     {'__file__':str(HERE/'prepare_helper001.py'),'__name__':'__main__'})
