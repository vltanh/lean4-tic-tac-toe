"""Compatibility surface for the broad controller's completed reply contract."""
if not __debug__: raise RuntimeError("Assertions are required.")
from copy import deepcopy
import importlib.util,sys
from pathlib import Path
CODE=Path(__file__).resolve().parent
_spec=importlib.util.spec_from_file_location("broad_small_combined_source",CODE/"combined_source.py")
s=importlib.util.module_from_spec(_spec);sys.modules[_spec.name]=s;_spec.loader.exec_module(s)
HERE=CODE/"complete"
BASE=s.d.BASE
BEFORE=s.d.BEFORE
_shared=None

def reply_node(source_family,x7):
    """Export the same exact source policy in the standard finite-book schema."""
    node=source_family.start(x7);q=node["reply"]
    if node["mode"]=="pure":
        assert node["remaining"]==0
        return q,deepcopy(node)
    assert node["mode"]=="book" and node["remaining"]==1
    x,o=frozenset(node["x"]),frozenset(node["o"])
    assert len(x)==len(o)==7 and o==BEFORE|{q}
    entries={}
    for xp in sorted(s.d.BOARD-x-o):
        child=source_family.advance(node,xp)
        assert child["mode"]=="pure" and child["remaining"]==0
        assert frozenset(child["x"])==x|{xp}
        yy=child["reply"]
        assert yy in s.d.BOARD-x-o-{xp}
        assert frozenset(child["o"])==o|{yy}
        entries[str(xp)]=[yy,deepcopy(child["certificate"])]
    assert len(entries)==111
    book={"x":sorted(x),"o":sorted(o),"book":entries,"unknown":[]}
    return q,{"mode":"book","remaining":1,"x":sorted(x),"o":sorted(o),"node":book}

def _family():
    global _shared
    if _shared is None:
        _shared=s.Family(HERE)
    else:
        assert _shared.proof_inputs()==_shared.pins
        receipt=s.d.read(HERE/"verified.json")
        assert receipt["format"]=="BROAD-SMALL-MIXED-VERIFIED-V1"
        assert receipt["complete_source"]is True
        assert receipt["proof_inputs"]==_shared.pins
    return _shared

def proof_inputs():
    return _family().proof_inputs()

def completed_receipt():
    family=_family();report=s.d.read(HERE/"verified.json")
    assert report["proof_inputs"]==family.pins
    assert report["complete_source"]is True
    assert report["pure_semantics"]is True and report["maximum_handoff_round"]==8
    assert report["fresh_source_replay"]is True and report["actual_parent_binding_gate"]is True
    return {**report,"complete":True,"maximum_source_round":8,
            "candidate_only":False,"virtual_OWIN_accepted":False}

class Family:
    def __init__(self):
        self.source=_family()

    def reply(self,x7):
        return reply_node(self.source,x7)
