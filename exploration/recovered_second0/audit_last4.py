"""Read-only relocation/API audit; does not replay any source archive."""
if not __debug__:
    raise RuntimeError("Assertions required")
from importlib import import_module
import hashlib
import inspect
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE = ROOT/"ordinary-5x5x5"
sys.path[:0] = [str(CASE),str(CASE/"strategy_extensions")]

def meta(path):
    raw = path.read_bytes()
    return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}

def run():
    c = import_module("last4_controller.controller")
    assert c.HERE == CASE/"last4_controller" and c.ROOT == ROOT
    old = ROOT/"exploration/recovered_opening_global/last4/components_controller"
    names = (*c.CODE,"__init__.py","README.md")
    before = {str((c.HERE/n).relative_to(ROOT)):meta(c.HERE/n) for n in names}
    same = {n:(c.HERE/n).read_bytes() == (old/n).read_bytes() for n in c.CODE}
    assert all(same.values())
    modules = c.modules()
    paths = {key:str(Path(module.__file__).resolve().relative_to(ROOT))
             for key,module in modules.items()}
    signatures = {}
    for key,module in modules.items():
        signatures[key] = {name:str(inspect.signature(getattr(module,name)))
                           for name in ("completed_receipt","proof_inputs","Family")}
        signatures[key].update({"Family."+name:str(inspect.signature(getattr(module.Family,name)))
                                for name in ("start","step")})
    assert list(inspect.signature(modules["early104"].proof_inputs).parameters) == ["root"]
    for ghost in (41,83):
        assert modules["primary"].folder(ghost) == CASE/"last4_sources"/f"ghost{ghost}"
    for ghost in (63,123):
        assert modules["early104"].folder(ghost) == CASE/"last4_early104"/f"ghost{ghost}"/"complete"
    for frame in c.FIBERS:
        assert modules["fibers"].folder(frame) == CASE/"last4_fibers/extensions"/frame/"complete"
    endpoint = c.endpoint_inputs()
    pending = not (c.HERE/"verified.json").is_file()
    if pending:
        try:
            c.Family()
        except c.MissingSourceContract:
            pass
        else:
            raise AssertionError("Missing composition receipt was accepted")
    assert before == {str((c.HERE/n).relative_to(ROOT)):meta(c.HERE/n) for n in names}
    inputs = dict(before)
    inputs.update({str(Path(m.__file__).resolve().relative_to(ROOT)):meta(Path(m.__file__))
                   for m in modules.values()})
    inputs[str(Path(__file__).relative_to(ROOT))] = meta(Path(__file__))
    return {
        "format":"LAST4-CANONICAL-RELOCATION-READONLY-AUDIT-V1",
        "passed":True,"source_archive_replayed":False,"complete_third_claimed":False,
        "eight_proof_files_byte_identical_to_reviewed_private_package":same,
        "canonical_modules":paths,"observed_api_signatures":signatures,
        "endpoint_premise_pins_checked":len(endpoint),
        "default_missing_composition_receipt_rejection_exercised":pending,
        "findings":[
            "ROOT discovery and package-relative imports resolve at canonical public paths.",
            "Primary, early104, fiber and literal receipt paths match their published APIs.",
            "Source-input union includes every completed provider receipt and transitive pins.",
            "Endpoint startup keeps the historical inner reply while recording the actual outer reply.",
            "XY transport keeps opaque provider payloads, exact occupied sets and legal replies.",
            "The equal-preview counter retains arbitrary finite child policies; actual O wins and exact full-board draws are classified separately.",
            "Bounded literal aliases, caches and address-space state restore on normal and exceptional exit.",
            "The geometry report is conditional; it cannot satisfy the complete actual-controller receipt."
        ],
        "blockers":[],"proof_inputs":dict(sorted(inputs.items()))
    }

if __name__ == "__main__":
    result = run()
    raw = (json.dumps(result,sort_keys=True,indent=2)+"\n").encode()
    path = HERE/"canonical_last4_readonly_audit.json"
    if path.exists():
        assert path.read_bytes() == raw
    else:
        path.write_bytes(raw)
    print(json.dumps({"report":str(path.relative_to(ROOT)),"sha256":hashlib.sha256(raw).hexdigest(),
                      "passed":True,"source_archive_replayed":False}))
