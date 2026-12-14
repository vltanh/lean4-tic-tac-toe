"""Fresh byte-identical replay of one published third633 dependency gate."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import hashlib
import json
import os
from pathlib import Path
import signal
import subprocess
import sys
import tempfile
import time

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
PREFIX="ordinary-5x5x5/recovered_third_1_33_63"
assert str(HERE.relative_to(ROOT))==PREFIX
GATES={
 "early120":("early120/verify.py",["--frame","early120"],"early120/complete/early120/verified.json",900,23,"complete_source"),
 "fourth124":("fourth124/verify.py",[],"fourth124/verified.json",4500,936,"complete_ordinary_fourth"),
 "third633":("opening/verify.py",[],"opening/verified.json",2700,988,"complete_ordinary_third"),
}
CANCELLED=False

def sha(raw):
    return hashlib.sha256(raw).hexdigest()

def meta(path):
    path=Path(path)
    assert path.is_file() and not path.is_symlink()
    size=0;h=hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda:stream.read(1<<20),b""):
            size+=len(block);h.update(block)
    return {"bytes":size,"sha256":h.hexdigest()}

def recheck(pins):
    for name,pin in pins.items():
        path=ROOT/name
        assert not Path(name).is_absolute() and path.resolve()==path
        assert meta(path)==pin,("Changed proof input",name)

def requested(sig,frame):
    global CANCELLED
    CANCELLED=True

def stop(proc):
    if proc is None:
        return
    try:os.killpg(proc.pid,signal.SIGTERM)
    except ProcessLookupError:pass
    until=time.monotonic()+3
    while proc.poll() is None and time.monotonic()<until:
        time.sleep(.05)
    try:os.killpg(proc.pid,signal.SIGKILL)
    except ProcessLookupError:pass
    proc.wait(timeout=10)

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("gate",choices=tuple(GATES))
    args=parser.parse_args()
    entry,flags,receipt_name,seconds,count,complete=GATES[args.gate]
    archived=HERE/receipt_name
    expected=archived.read_bytes()
    def unique(items):
        result=dict(items);assert len(result)==len(items);return result
    def bad(value):raise ValueError(value)
    receipt=json.loads(expected,object_pairs_hook=unique,parse_constant=bad)
    assert receipt[complete] is True and len(receipt["proof_inputs"])==count
    recheck(receipt["proof_inputs"])
    old={s:signal.getsignal(s) for s in (signal.SIGTERM,signal.SIGINT)}
    for s in old:signal.signal(s,requested)
    proc=None
    try:
        with tempfile.TemporaryDirectory(prefix="third633-ci-",dir=ROOT) as temporary:
            report=Path(temporary)/"verified.json"
            command=[sys.executable,"-B","-u",str(HERE/entry),*flags,"--report",str(report)]
            if CANCELLED:raise InterruptedError("Cancellation requested")
            proc=subprocess.Popen(command,cwd=ROOT,start_new_session=True,
                env={**os.environ,"PYTHONDONTWRITEBYTECODE":"1","PYTHONNOUSERSITE":"1",
                     "PYTHONHASHSEED":"0","PYTHONOPTIMIZE":""})
            if CANCELLED:raise InterruptedError("Cancellation requested")
            deadline=time.monotonic()+seconds
            while proc.poll() is None:
                if CANCELLED:raise InterruptedError("Cancellation requested")
                if time.monotonic()>deadline:raise TimeoutError("Canonical full gate timed out")
                time.sleep(.1)
            if CANCELLED:raise InterruptedError("Cancellation requested")
            assert proc.returncode==0,("Full gate failed",args.gate,proc.returncode)
            stop(proc);proc=None
            assert report.read_bytes()==expected,("Deterministic receipt mismatch",args.gate)
            assert archived.read_bytes()==expected,"Archived receipt changed"
            recheck(receipt["proof_inputs"])
            print(json.dumps({"gate":args.gate,"fresh_full_gate":True,"receipt_byte_identical":True,
                              "proof_input_count":count,"receipt_sha256":sha(expected)},sort_keys=True),flush=True)
    finally:
        stop(proc)
        for s,handler in old.items():signal.signal(s,handler)

if __name__=="__main__":
    main()
