#!/usr/bin/env python3
"""Fresh canonical replay of the complete ordinary midpoint fourth."""
if not __debug__:
    raise RuntimeError("Assertions required")
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
ROOT = CASE.parent
PACKAGE = "shared_early33_ordinary"
GEOMETRY = (
    ("geometry.guards","geometry/guards.json"),
    ("geometry.earlier_fours","geometry/earlier_fours.json"),
    ("literal123.geometry","literal123/geometry001.json"),
)
CHECKS = (
    ("guards.verify","guards/verified.json",()),
    ("collision.verify","collision/complete/collision/verified.json",("--frame","collision")),
    ("literal123.source_proof.verify","literal123/source_proof/verified.json",()),
    ("literal123.controller_proof.verify","literal123/controller_proof/verified.json",()),
    ("midpoint117.verify","midpoint117/verified.json",()),
)

def read(path):
    def unique(items):
        value = dict(items)
        assert len(value) == len(items)
        return value
    return json.loads(Path(path).read_bytes(),object_pairs_hook=unique)

def meta(path):
    h,size = hashlib.sha256(),0
    with Path(path).open("rb") as stream:
        for part in iter(lambda:stream.read(1<<20),b""):
            h.update(part);size += len(part)
    return {"bytes":size,"sha256":h.hexdigest()}

def check_pins(release):
    assert release["format"] == "SHARED-EARLY33-ORDINARY-PUBLIC-RELEASE-V1"
    assert release["complete_ordinary_fourth"] is True
    assert len(release["proof_files"]) == 38
    assert len(release["external_proof_inputs"]) == 27
    for name,pin in {**release["proof_files"],**release["external_proof_inputs"]}.items():
        path = ROOT/name
        assert path.resolve().is_relative_to(ROOT) and not path.is_symlink()
        assert meta(path) == pin, name

def run(args,timeout=2700):
    env = dict(os.environ,PYTHONNOUSERSITE="1",PYTHONDONTWRITEBYTECODE="1",
               PYTHONUNBUFFERED="1",PYTHONHASHSEED="0",PYTHONOPTIMIZE="",PYTHONPATH=str(CASE))
    subprocess.run([sys.executable,"-B","-u",*args],cwd=CASE,env=env,
                   check=True,timeout=timeout)

def main():
    assert sys.version_info[:2] == (3,11)
    release = read(HERE/"release.json")
    check_pins(release)
    for module,name in GEOMETRY:
        code = ("import importlib,json;from pathlib import Path;"
                "m=importlib.import_module("+repr(PACKAGE+"."+module)+");"
                "assert m.build()==json.loads(Path("+repr(str(HERE/name))+").read_bytes())")
        run(["-c",code],timeout=300)
    with tempfile.TemporaryDirectory(prefix="five-midpoint117-ci-") as temporary:
        for number,(module,name,extra) in enumerate(CHECKS):
            report = Path(temporary)/("report"+str(number)+".json")
            run([str(HERE/(module.replace(".","/")+".py")),*extra,"--report",str(report)])
            assert report.read_bytes() == (HERE/name).read_bytes(),name
    code = """from shared_early33_ordinary.midpoint117 import source as s
f=s.Family()
try:
    q,n=f.start()
    assert q==124 and n["kind"]=="await_fifth"
    q,n=f.step(n,3)
    assert q==123 and n["kind"]=="literal"
    q,n=f.start_fifth(s.BASE|{123})
    assert q==3 and n["kind"]=="await_sixth"
    pins=f.proof_inputs()
    assert len(pins)==63 and all(n.startswith("ordinary-5x5x5/") for n in pins)
    assert f.config=={"provider":"canonical","root":None}
finally:
    f.close()
"""
    run(["-c",code],timeout=480)
    check_pins(release)
    print("Complete ordinary midpoint fourth: fresh canonical replay passed.",flush=True)

if __name__ == "__main__":
    main()
