"""Fresh canonical default contracts after each complete dependency gate."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import hashlib
import importlib
import json
from pathlib import Path
import sys

MODULES={
 "early120":"recovered_third_1_33_63.early120.source",
 "fourth124":"recovered_third_1_33_63.fourth124.source",
 "third633":"recovered_third_1_33_63.opening.source",
}
COUNTS={"early120":24,"fourth124":937,"third633":989}

def meta(path):
    raw=Path(path).read_bytes()
    return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--root",type=Path,required=True)
    p.add_argument("--stage",choices=tuple(MODULES),required=True)
    p.add_argument("--report",type=Path,required=True)
    a=p.parse_args();root=a.root.resolve()
    assert root==a.root.absolute() and (root/"ordinary-5x5x5/FiveCube/Board.lean").is_file()
    sys.dont_write_bytecode=True
    sys.path[:0]=[str(root),str(root/"ordinary-5x5x5"),str(root/"ordinary-5x5x5/strategy_extensions")]
    module=importlib.import_module(MODULES[a.stage])
    assert module.ROOT==root
    receipt=module.completed_receipt();family=module.Family()
    receipt_path=(module.HERE/"complete/early120/verified.json" if a.stage=="early120"
                  else module.HERE/"verified.json")
    pins=family.proof_inputs()
    expected={**receipt["proof_inputs"],str(receipt_path.relative_to(root)):meta(receipt_path)}
    assert pins==expected and len(pins)==COUNTS[a.stage]
    runtime=module.runtime if a.stage=="early120" else family.runtime
    old=runtime.state();digest=hashlib.sha256();root_reply=None;calls=0
    try:
        with runtime.bounded_runtime():
            if a.stage=="early120":
                assert receipt["complete_source"] is True and receipt["max_reply_remaining"]==0
                for index in (0,6327,6439,6440):
                    x=family.frame.decode(index)
                    q,state=family.reply(x)
                    assert state["x"]==sorted(x) and state["o"]==sorted(family.BEFORE|{q})
                    assert q in module.BOARD-x-family.BEFORE
                    holes=module.d.holes(x,family.BEFORE)
                    assert not holes or holes=={q}
                    xp=min(module.BOARD-set(state["x"])-set(state["o"]))
                    qq,child=family.step(state,xp)
                    assert type(qq) is int and qq in module.BOARD-set(state["x"])-set(state["o"])-{xp}
                    assert child["x"]==sorted(x|{xp}) and child["o"]==sorted(family.BEFORE|{q,qq})
                    digest.update(module.encoded([index,q,state,xp,qq,child]));calls+=1
                assert calls==4
            else:
                root_reply,state=family.start()
                assert root_reply==(93 if a.stage=="fourth124" else 0)
                for xp in sorted(module.BOARD-set(state["x"])-set(state["o"])):
                    reply,child=family.step(state,xp)
                    assert child["x"]==sorted(set(state["x"])|{xp})
                    assert child["o"]==sorted(set(state["o"])|{reply}) and child["reply"]==reply
                    assert type(reply) is int and reply in module.BOARD-set(state["x"])-set(state["o"])-{xp}
                    digest.update(module.d.encoded([xp,reply,child]));calls+=1
                assert calls==(117 if a.stage=="fourth124" else 119)
            runtime.collect_and_check()
        assert runtime.state()==old
        family.pin_check();assert pins==module.proof_inputs()
        for name,pin in pins.items():
            path=root/name
            assert not Path(name).is_absolute() and path.resolve()==path
            assert meta(path)==pin
        loaded=set()
        for item in tuple(sys.modules.values()):
            raw=getattr(item,"__file__",None)
            if raw:
                path=Path(raw).resolve()
                if path.is_file() and path.is_relative_to(root):
                    name=str(path.relative_to(root))
                    assert name in pins and meta(path)==pins[name],("Unbound canonical module",name)
                    loaded.add(name)
        report={"format":"THIRD633-CANONICAL-DEFAULT-CHECK-V1","stage":a.stage,
                "complete_default_contract":True,"receipt":meta(receipt_path),
                "root_reply":root_reply,"first_callbacks":calls,"binding_sha256":digest.hexdigest(),
                "runtime_restored":True,"proof_inputs":pins,
                "loaded_repository_python_modules":sorted(loaded),
                "validation_helper":meta(Path(__file__).resolve())}
    finally:
        assert runtime.state()==old
        close=getattr(family,"close",None)
        if close is not None:close()
    assert not a.report.exists()
    module.atomic(a.report,report)
    print(json.dumps({"stage":a.stage,"complete_default_contract":True,"inputs":len(pins),
                      "first_callbacks":calls,"report":meta(a.report)},sort_keys=True),flush=True)

if __name__=="__main__":
    main()
