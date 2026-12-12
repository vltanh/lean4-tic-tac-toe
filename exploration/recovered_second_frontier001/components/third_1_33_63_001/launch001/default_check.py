"""Fresh default constructors after the two complete ordinary gates."""
if not __debug__:
    raise RuntimeError("Assertions required")
from pathlib import Path
import argparse
import hashlib
import importlib
import json
import sys
HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
sys.path[:0] = [str(ROOT),str(ROOT/"ordinary-5x5x5"),str(ROOT/"ordinary-5x5x5/strategy_extensions")]
MODULES = {
 "fourth":"exploration.recovered_second_frontier001.components.remaining_fourth124_001.controller_proof.source",
 "third":"exploration.recovered_second_frontier001.components.third_1_33_63_001.source",
}

def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--stage",choices=tuple(MODULES),required=True)
    p.add_argument("--report",type=Path,required=True)
    a = p.parse_args();module = importlib.import_module(MODULES[a.stage])
    assert module.ROOT==ROOT
    receipt = module.completed_receipt();family = module.Family()
    pins = family.proof_inputs()
    receipt_path = module.HERE/"verified.json"
    expected = module.merge(receipt["proof_inputs"],{str(receipt_path.relative_to(ROOT)):module.meta(receipt_path)})
    assert pins==expected
    old = family.runtime.state()
    try:
        with family.runtime.bounded_runtime():
            q,state = family.start()
            assert q==(93 if a.stage=="fourth" else 0)
            count = 0;digest = hashlib.sha256()
            for xp in sorted(module.BOARD-set(state["x"])-set(state["o"])):
                reply,child = family.step(state,xp)
                assert child["x"]==sorted(set(state["x"])|{xp})
                assert child["o"]==sorted(set(state["o"])|{reply}) and child["reply"]==reply
                assert type(reply) is int and reply in module.BOARD-set(state["x"])-set(state["o"])-{xp}
                digest.update(module.d.encoded([xp,reply,child]));count += 1
            assert count==(117 if a.stage=="fourth" else 119)
            family.runtime.collect_and_check()
        assert family.runtime.state()==old
        family.pin_check();assert pins==module.proof_inputs()
        validation = module.merge(pins,{str(Path(__file__).resolve().relative_to(ROOT)):module.meta(__file__)})
        loaded = set()
        for item in tuple(sys.modules.values()):
            raw = getattr(item,"__file__",None)
            if raw:
                path = Path(raw).resolve()
                if path.is_file() and path.is_relative_to(ROOT):
                    loaded.add(str(path.relative_to(ROOT)))
        assert loaded<=set(validation),sorted(loaded-set(validation))
        report = {"format":"ORDINARY633-DEFAULT-CHECK-V1","stage":a.stage,
                  "complete_default_contract":True,"receipt":module.meta(receipt_path),
                  "root_reply":q,"first_callbacks":count,"binding_sha256":digest.hexdigest(),
                  "runtime_restored":True,"proof_inputs":pins,
                  "validation_inputs":validation,"loaded_repository_python_modules":sorted(loaded),
                  "complete_second_claimed":False,"first_class_claimed":False,
                  "empty_board_claimed":False,"concrete_Lean_instance_claimed":False}
    finally:
        assert family.runtime.state()==old
        family.close()
    module.atomic(a.report,report)
    print(json.dumps({"stage":a.stage,"complete_default_contract":True,"inputs":len(pins),
                      "first_callbacks":count,"report":module.meta(a.report)},sort_keys=True),flush=True)

if __name__=="__main__":
    main()
